; ModuleID = 'nested_struct.c'
source_filename = "nested_struct.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct._record = type { i32, %struct._pair, %struct._person }
%struct._pair = type { i32, i32 }
%struct._person = type { ptr, i8 }

@.str = private unnamed_addr constant [4 x i8] c"Bob\00", align 1
@r1 = dso_local global %struct._record { i32 14, %struct._pair { i32 33, i32 42 }, %struct._person { ptr @.str, i8 66 } }, align 8
@.str.1 = private unnamed_addr constant [9 x i8] c"Name: %s\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %2 = load ptr, ptr getelementptr inbounds (%struct._record, ptr @r1, i32 0, i32 2), align 8
  %3 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, ptr noundef %2)
  %4 = load i32, ptr getelementptr inbounds (%struct._record, ptr @r1, i32 0, i32 1, i32 1), align 4
  ret i32 %4
}

declare i32 @printf(ptr noundef, ...) #1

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
