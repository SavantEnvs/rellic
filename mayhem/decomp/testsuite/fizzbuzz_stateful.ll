; ModuleID = 'fizzbuzz_stateful.c'
source_filename = "fizzbuzz_stateful.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@i = dso_local global i32 0, align 4
@.str = private unnamed_addr constant [5 x i8] c"fizz\00", align 1
@.str.1 = private unnamed_addr constant [5 x i8] c"buzz\00", align 1
@.str.2 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.3 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fizzbuzz() #0 {
  %1 = alloca i32, align 4
  %2 = load i32, ptr @i, align 4
  store i32 %2, ptr %1, align 4
  %3 = load i32, ptr @i, align 4
  %4 = srem i32 %3, 3
  %5 = icmp eq i32 %4, 0
  br i1 %5, label %6, label %8

6:                                                ; preds = %0
  store i32 4, ptr @i, align 4
  %7 = call i32 (ptr, ...) @printf(ptr noundef @.str)
  br label %8

8:                                                ; preds = %6, %0
  %9 = load i32, ptr @i, align 4
  %10 = srem i32 %9, 5
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %12, label %14

12:                                               ; preds = %8
  %13 = call i32 (ptr, ...) @printf(ptr noundef @.str.1)
  br label %14

14:                                               ; preds = %12, %8
  %15 = load i32, ptr @i, align 4
  %16 = srem i32 %15, 3
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %18, label %25

18:                                               ; preds = %14
  %19 = load i32, ptr @i, align 4
  %20 = srem i32 %19, 5
  %21 = icmp ne i32 %20, 0
  br i1 %21, label %22, label %25

22:                                               ; preds = %18
  %23 = load i32, ptr @i, align 4
  %24 = call i32 (ptr, ...) @printf(ptr noundef @.str.2, i32 noundef %23)
  br label %25

25:                                               ; preds = %22, %18, %14
  %26 = load i32, ptr %1, align 4
  store i32 %26, ptr @i, align 4
  ret void
}

declare i32 @printf(ptr noundef, ...) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 1, ptr @i, align 4
  br label %2

2:                                                ; preds = %7, %0
  %3 = load i32, ptr @i, align 4
  %4 = icmp slt i32 %3, 16
  br i1 %4, label %5, label %10

5:                                                ; preds = %2
  call void @fizzbuzz()
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.3)
  br label %7

7:                                                ; preds = %5
  %8 = load i32, ptr @i, align 4
  %9 = add nsw i32 %8, 1
  store i32 %9, ptr @i, align 4
  br label %2, !llvm.loop !6

10:                                               ; preds = %2
  %11 = load i32, ptr %1, align 4
  ret i32 %11
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
