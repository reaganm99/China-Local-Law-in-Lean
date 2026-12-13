import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第六十三条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_76a43f957cc2_63 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_76a43f957cc2_63 (s allSeen : Fact) (xs : List Entry) :
    (review check_76a43f957cc2_63 s allSeen xs = positive check_76a43f957cc2_63.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76a43f957cc2_63 x) ∧
    (review check_76a43f957cc2_63 s allSeen xs = negative check_76a43f957cc2_63.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76a43f957cc2_63 xs = .no) :=
  ⟨positive_iff check_76a43f957cc2_63 s allSeen xs, negative_iff check_76a43f957cc2_63 s allSeen xs⟩
example : tests check_76a43f957cc2_63 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第二十四条（节选）　市、区人民政府和纪南生态文化旅游区管理委员会及其有关主管部门应当在长湖流域统筹建设城乡垃圾分类收集、运输、处理设施，实现垃圾无害化处理和资源化利用。
义务履行逐份记录核对
-/
def check_da85bf6c716e_24 : Rule :=
  ⟨"市、区人民政府和纪南生态文化旅游区管理委员会及其有关主管部门", .duty, "在长湖流域统筹建设城乡垃圾分类收集、运输、处理设施，实现垃圾无害化处理和资源化利用"⟩
theorem rule_da85bf6c716e_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_da85bf6c716e_24 s allSeen xs = positive check_da85bf6c716e_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_da85bf6c716e_24 x) ∧
    (review check_da85bf6c716e_24 s allSeen xs = negative check_da85bf6c716e_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_da85bf6c716e_24 xs = .no) :=
  ⟨positive_iff check_da85bf6c716e_24 s allSeen xs, negative_iff check_da85bf6c716e_24 s allSeen xs⟩
example : tests check_da85bf6c716e_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
