; ModuleID = 'bitops.c'
source_filename = "bitops.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@a = dso_local global i32 255, align 4
@b = dso_local global i32 7, align 4

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %2, align 4
  %3 = load i32, ptr @a, align 4
  %4 = load i32, ptr @b, align 4
  %5 = ashr i32 %3, %4
  %6 = and i32 %5, 1
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %11

8:                                                ; preds = %0
  %9 = load i32, ptr %2, align 4
  %10 = add nsw i32 %9, 1
  store i32 %10, ptr %2, align 4
  br label %11

11:                                               ; preds = %8, %0
  %12 = load i32, ptr @a, align 4
  %13 = load i32, ptr @b, align 4
  %14 = lshr i32 %12, %13
  %15 = xor i32 %14, 1
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %17, label %20

17:                                               ; preds = %11
  %18 = load i32, ptr %2, align 4
  %19 = add nsw i32 %18, 2
  store i32 %19, ptr %2, align 4
  br label %20

20:                                               ; preds = %17, %11
  %21 = load i32, ptr @a, align 4
  %22 = load i32, ptr @b, align 4
  %23 = shl i32 %21, %22
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %26, label %25

25:                                               ; preds = %20
  br i1 true, label %26, label %29

26:                                               ; preds = %25, %20
  %27 = load i32, ptr %2, align 4
  %28 = add nsw i32 %27, 3
  store i32 %28, ptr %2, align 4
  br label %29

29:                                               ; preds = %26, %25
  %30 = load i32, ptr %2, align 4
  ret i32 %30
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
