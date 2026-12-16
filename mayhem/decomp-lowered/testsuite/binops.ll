; ModuleID = 'binops.c'
source_filename = "binops.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @target(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %5 = load i32, ptr %2, align 4
  %6 = urem i32 %5, 4
  store i32 %6, ptr %3, align 4
  store i32 0, ptr %4, align 4
  %7 = load i32, ptr %3, align 4
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %9, label %15

9:                                                ; preds = %1
  %10 = load i32, ptr %2, align 4
  %11 = or i32 %10, -1163210561
  %12 = load i32, ptr %2, align 4
  %13 = xor i32 2, %12
  %14 = mul i32 %11, %13
  store i32 %14, ptr %4, align 4
  br label %41

15:                                               ; preds = %1
  %16 = load i32, ptr %3, align 4
  %17 = icmp eq i32 %16, 1
  br i1 %17, label %18, label %24

18:                                               ; preds = %15
  %19 = load i32, ptr %2, align 4
  %20 = and i32 %19, -1163210561
  %21 = load i32, ptr %2, align 4
  %22 = add i32 3, %21
  %23 = mul i32 %20, %22
  store i32 %23, ptr %4, align 4
  br label %40

24:                                               ; preds = %15
  %25 = load i32, ptr %3, align 4
  %26 = icmp eq i32 %25, 2
  br i1 %26, label %27, label %33

27:                                               ; preds = %24
  %28 = load i32, ptr %2, align 4
  %29 = xor i32 %28, -1163210561
  %30 = load i32, ptr %2, align 4
  %31 = or i32 4, %30
  %32 = mul i32 %29, %31
  store i32 %32, ptr %4, align 4
  br label %39

33:                                               ; preds = %24
  %34 = load i32, ptr %2, align 4
  %35 = add i32 %34, -1163210561
  %36 = load i32, ptr %2, align 4
  %37 = and i32 5, %36
  %38 = mul i32 %35, %37
  store i32 %38, ptr %4, align 4
  br label %39

39:                                               ; preds = %33, %27
  br label %40

40:                                               ; preds = %39, %18
  br label %41

41:                                               ; preds = %40, %9
  %42 = load i32, ptr %4, align 4
  ret i32 %42
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %2 = call i32 @target(i32 noundef -559038737)
  ret i32 %2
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
