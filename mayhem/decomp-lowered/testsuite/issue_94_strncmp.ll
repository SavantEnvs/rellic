; ModuleID = 'issue_94_strncmp.c'
source_filename = "issue_94_strncmp.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [6 x i8] c"hello\00", align 1
@.str.1 = private unnamed_addr constant [12 x i8] c"helLO WORLD\00", align 1
@.str.2 = private unnamed_addr constant [70 x i8] c"ASCII value of first unmatched character of str1 is greater than str2\00", align 1
@.str.3 = private unnamed_addr constant [67 x i8] c"ASCII value of first unmatched character of str1 is less than str2\00", align 1
@.str.4 = private unnamed_addr constant [41 x i8] c"Both the strings str1 and str2 are equal\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [20 x i8], align 16
  %3 = alloca [20 x i8], align 16
  store i32 0, ptr %1, align 4
  %4 = getelementptr inbounds [20 x i8], ptr %2, i64 0, i64 0
  %5 = call ptr @strcpy(ptr noundef %4, ptr noundef @.str) #4
  %6 = getelementptr inbounds [20 x i8], ptr %3, i64 0, i64 0
  %7 = call ptr @strcpy(ptr noundef %6, ptr noundef @.str.1) #4
  %8 = getelementptr inbounds [20 x i8], ptr %2, i64 0, i64 0
  %9 = getelementptr inbounds [20 x i8], ptr %3, i64 0, i64 0
  %10 = call i32 @strncmp(ptr noundef %8, ptr noundef %9, i64 noundef 3) #5
  %11 = icmp sgt i32 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %0
  %13 = call i32 (ptr, ...) @printf(ptr noundef @.str.2)
  br label %24

14:                                               ; preds = %0
  %15 = getelementptr inbounds [20 x i8], ptr %2, i64 0, i64 0
  %16 = getelementptr inbounds [20 x i8], ptr %3, i64 0, i64 0
  %17 = call i32 @strncmp(ptr noundef %15, ptr noundef %16, i64 noundef 3) #5
  %18 = icmp slt i32 %17, 0
  br i1 %18, label %19, label %21

19:                                               ; preds = %14
  %20 = call i32 (ptr, ...) @printf(ptr noundef @.str.3)
  br label %23

21:                                               ; preds = %14
  %22 = call i32 (ptr, ...) @printf(ptr noundef @.str.4)
  br label %23

23:                                               ; preds = %21, %19
  br label %24

24:                                               ; preds = %23, %12
  ret i32 0
}

; Function Attrs: nounwind
declare ptr @strcpy(ptr noundef, ptr noundef) #1

; Function Attrs: nounwind willreturn memory(read)
declare i32 @strncmp(ptr noundef, ptr noundef, i64 noundef) #2

declare i32 @printf(ptr noundef, ...) #3

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }
attributes #5 = { nounwind willreturn memory(read) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
