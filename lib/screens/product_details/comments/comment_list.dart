import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nike_store/data/model/product_comments.dart';
import 'package:nike_store/resources/text_style.dart';
import 'package:nike_store/screens/product_details/comments/bloc/comment_bloc.dart';
import 'package:nike_store/widgets/app_error.dart';

class CommentList extends StatelessWidget {
  final int productId;
  const CommentList({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommentBloc, CommentState>(
      builder: (context, state) {
        if (state is CommentListLoaded) {
          return SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return _CommentItem(comment: state.comments[index]);
            }, childCount: state.comments.length),
          );
        } else if (state is CommentLoading) {
          return SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (state is CommentError) {
          return SliverToBoxAdapter(
            child: AppError(
              error: state.message,
              onPressed: () =>
                  BlocProvider.of<CommentBloc>(context).add(LoadCommentList()),
            ),
          );
        } else {
          return SliverToBoxAdapter(child: SizedBox.shrink());
        }
      },
    );
  }
}

class _CommentItem extends StatelessWidget {
  final ProductComments comment;
  const _CommentItem({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: comment.isPending
              ? Colors.orange
              : const Color.fromARGB(255, 216, 215, 215),
          width: 1,
        ),
      ),
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.fromLTRB(8, 0, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (comment.isPending)
            Align(
              alignment: Alignment.center,
              child: Text(
                'در انتظار تایید مدیر',
                style: AppTextStyle.subTitle.copyWith(
                  backgroundColor: Colors.orange.shade300,
                ),
              ),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  comment.title!,
                  style: AppTextStyle.subTitle,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              Text(comment.date!, style: AppTextStyle.caption),
            ],
          ),
          Text(
            comment.email!,
            style: AppTextStyle.subTitle.copyWith(color: Colors.grey),
          ),
          SizedBox(height: 10),
          Text(
            comment.content!,
            style: AppTextStyle.body.copyWith(height: 1.4),
          ),
        ],
      ),
    );
  }
}
