; ModuleID = 'fwddecl.cpp'
source_filename = "fwddecl.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.bar = type { ptr, ptr, ptr }
%struct.foo = type { ptr }
%struct.baz = type { %struct.foo, ptr }

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z4test3foo3bar3baz(ptr %0, ptr noundef byval(%struct.bar) align 8 %1, ptr %2, ptr %3) #0 !dbg !10 {
  %5 = alloca %struct.foo, align 8
  %6 = alloca %struct.baz, align 8
  %7 = getelementptr inbounds %struct.foo, ptr %5, i32 0, i32 0
  store ptr %0, ptr %7, align 8
  %8 = getelementptr inbounds { ptr, ptr }, ptr %6, i32 0, i32 0
  store ptr %2, ptr %8, align 8
  %9 = getelementptr inbounds { ptr, ptr }, ptr %6, i32 0, i32 1
  store ptr %3, ptr %9, align 8
  call void @llvm.dbg.declare(metadata ptr %5, metadata !29, metadata !DIExpression()), !dbg !30
  call void @llvm.dbg.declare(metadata ptr %1, metadata !31, metadata !DIExpression()), !dbg !32
  call void @llvm.dbg.declare(metadata ptr %6, metadata !33, metadata !DIExpression()), !dbg !34
  ret void, !dbg !35
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "fwddecl.cpp", directory: "/mayhem/tests/tools/headergen", checksumkind: CSK_MD5, checksum: "c694f3cce25b0ec18c70d95f81869019")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!10 = distinct !DISubprogram(name: "test", linkageName: "_Z4test3foo3bar3baz", scope: !1, file: !1, line: 19, type: !11, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!11 = !DISubroutineType(types: !12)
!12 = !{null, !13, !17, !24}
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "foo", file: !1, line: 5, size: 64, flags: DIFlagTypePassByValue, elements: !14, identifier: "_ZTS3foo")
!14 = !{!15}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !13, file: !1, line: 6, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bar", file: !1, line: 9, size: 192, flags: DIFlagTypePassByValue, elements: !18, identifier: "_ZTS3bar")
!18 = !{!19, !21, !22}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !17, file: !1, line: 10, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !17, file: !1, line: 11, baseType: !16, size: 64, offset: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !17, file: !1, line: 12, baseType: !23, size: 64, offset: 128)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "baz", file: !1, line: 15, size: 128, flags: DIFlagTypePassByValue, elements: !25, identifier: "_ZTS3baz")
!25 = !{!26, !27}
!26 = !DIDerivedType(tag: DW_TAG_inheritance, scope: !24, baseType: !13, extraData: i32 0)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !24, file: !1, line: 16, baseType: !20, size: 64, offset: 64)
!28 = !{}
!29 = !DILocalVariable(name: "a", arg: 1, scope: !10, file: !1, line: 19, type: !13)
!30 = !DILocation(line: 19, column: 15, scope: !10)
!31 = !DILocalVariable(name: "b", arg: 2, scope: !10, file: !1, line: 19, type: !17)
!32 = !DILocation(line: 19, column: 22, scope: !10)
!33 = !DILocalVariable(name: "c", arg: 3, scope: !10, file: !1, line: 19, type: !24)
!34 = !DILocation(line: 19, column: 29, scope: !10)
!35 = !DILocation(line: 19, column: 33, scope: !10)
