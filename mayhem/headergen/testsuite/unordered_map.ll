; ModuleID = 'unordered_map.cpp'
source_filename = "unordered_map.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define dso_local void @_Z4testSt13unordered_mapIiiSt4hashIiESt8equal_toIiESaISt4pairIKiiEEE(ptr noundef %0) #0 !dbg !26 {
  call void @llvm.dbg.declare(metadata ptr %0, metadata !32, metadata !DIExpression()), !dbg !33
  ret void, !dbg !34
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

attributes #0 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!18, !19, !20, !21, !22, !23, !24}
!llvm.ident = !{!25}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, imports: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "unordered_map.cpp", directory: "/mayhem/tests/tools/headergen", checksumkind: CSK_MD5, checksum: "2be15603f37668c46ba6b418a304ab90")
!2 = !{!3, !8}
!3 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !4, entity: !5, file: !7, line: 58)
!4 = !DINamespace(name: "__gnu_debug", scope: null)
!5 = !DINamespace(name: "__debug", scope: !6)
!6 = !DINamespace(name: "std", scope: null)
!7 = !DIFile(filename: "/usr/bin/../lib/gcc/x86_64-linux-gnu/14/../../../../include/c++/14/debug/debug.h", directory: "", checksumkind: CSK_MD5, checksum: "0a57c7893084ad84a6659d59c4b881dd")
!8 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !6, entity: !9, file: !17, line: 61)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "max_align_t", file: !10, line: 24, baseType: !11)
!10 = !DIFile(filename: "/usr/lib/llvm-16/lib/clang/16/include/__stddef_max_align_t.h", directory: "", checksumkind: CSK_MD5, checksum: "48e8e2456f77e6cda35d245130fa7259")
!11 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !10, line: 19, size: 256, flags: DIFlagTypePassByValue, elements: !12, identifier: "_ZTS11max_align_t")
!12 = !{!13, !15}
!13 = !DIDerivedType(tag: DW_TAG_member, name: "__clang_max_align_nonce1", scope: !11, file: !10, line: 20, baseType: !14, size: 64, align: 64)
!14 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "__clang_max_align_nonce2", scope: !11, file: !10, line: 22, baseType: !16, size: 128, align: 128, offset: 128)
!16 = !DIBasicType(name: "long double", size: 128, encoding: DW_ATE_float)
!17 = !DIFile(filename: "/usr/bin/../lib/gcc/x86_64-linux-gnu/14/../../../../include/c++/14/cstddef", directory: "")
!18 = !{i32 7, !"Dwarf Version", i32 5}
!19 = !{i32 2, !"Debug Info Version", i32 3}
!20 = !{i32 1, !"wchar_size", i32 4}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"PIE Level", i32 2}
!23 = !{i32 7, !"uwtable", i32 2}
!24 = !{i32 7, !"frame-pointer", i32 2}
!25 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!26 = distinct !DISubprogram(name: "test", linkageName: "_Z4testSt13unordered_mapIiiSt4hashIiESt8equal_toIiESaISt4pairIKiiEEE", scope: !1, file: !1, line: 3, type: !27, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!27 = !DISubroutineType(types: !28)
!28 = !{null, !29}
!29 = !DICompositeType(tag: DW_TAG_class_type, name: "unordered_map<int, int, std::hash<int>, std::equal_to<int>, std::allocator<std::pair<const int, int> > >", scope: !6, file: !30, line: 109, size: 448, flags: DIFlagFwdDecl | DIFlagNonTrivial, identifier: "_ZTSSt13unordered_mapIiiSt4hashIiESt8equal_toIiESaISt4pairIKiiEEE")
!30 = !DIFile(filename: "/usr/bin/../lib/gcc/x86_64-linux-gnu/14/../../../../include/c++/14/bits/unordered_map.h", directory: "", checksumkind: CSK_MD5, checksum: "b9acb3112a876e3d1b56d44802b27c56")
!31 = !{}
!32 = !DILocalVariable(name: "f", arg: 1, scope: !26, file: !1, line: 3, type: !29)
!33 = !DILocation(line: 3, column: 40, scope: !26)
!34 = !DILocation(line: 3, column: 44, scope: !26)
