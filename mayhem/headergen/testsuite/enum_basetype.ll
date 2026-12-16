; ModuleID = 'enum_basetype.cpp'
source_filename = "enum_basetype.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z4test6myenum7myenum2(i64 noundef %0, i32 noundef %1) #0 !dbg !19 {
  %3 = alloca i64, align 8
  %4 = alloca i32, align 4
  store i64 %0, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %3, metadata !23, metadata !DIExpression()), !dbg !24
  store i32 %1, ptr %4, align 4
  call void @llvm.dbg.declare(metadata ptr %4, metadata !25, metadata !DIExpression()), !dbg !26
  ret void, !dbg !27
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!11, !12, !13, !14, !15, !16, !17}
!llvm.ident = !{!18}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "enum_basetype.cpp", directory: "/mayhem/tests/tools/headergen", checksumkind: CSK_MD5, checksum: "78cc96f65f6b546dae44d16a0f2ca5ef")
!2 = !{!3, !7}
!3 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "myenum", file: !1, line: 1, baseType: !4, size: 64, elements: !5, identifier: "_ZTS6myenum")
!4 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!5 = !{!6}
!6 = !DIEnumerator(name: "MYENUM_VAL", value: 72057594037927936, isUnsigned: true)
!7 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "myenum2", file: !1, line: 2, baseType: !8, size: 32, elements: !9, identifier: "_ZTS7myenum2")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !{!10}
!10 = !DIEnumerator(name: "MYENUM_VAL2", value: 1, isUnsigned: true)
!11 = !{i32 7, !"Dwarf Version", i32 5}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{i32 8, !"PIC Level", i32 2}
!15 = !{i32 7, !"PIE Level", i32 2}
!16 = !{i32 7, !"uwtable", i32 2}
!17 = !{i32 7, !"frame-pointer", i32 2}
!18 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!19 = distinct !DISubprogram(name: "test", linkageName: "_Z4test6myenum7myenum2", scope: !1, file: !1, line: 4, type: !20, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!20 = !DISubroutineType(types: !21)
!21 = !{null, !3, !7}
!22 = !{}
!23 = !DILocalVariable(name: "e", arg: 1, scope: !19, file: !1, line: 4, type: !3)
!24 = !DILocation(line: 4, column: 18, scope: !19)
!25 = !DILocalVariable(name: "f", arg: 2, scope: !19, file: !1, line: 4, type: !7)
!26 = !DILocation(line: 4, column: 29, scope: !19)
!27 = !DILocation(line: 4, column: 33, scope: !19)
