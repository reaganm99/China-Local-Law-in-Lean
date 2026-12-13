import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第二十八条（节选）　业主委员会或者新选聘的物业服务企业应当将交接情况报送物业所在地的县（区）物业管理主管部门、街道办事处或者乡镇人民政府备案。
义务履行逐份记录核对
-/
def check_2b54dc849111_28 : Rule :=
  ⟨"业主委员会或者新选聘的物业服务企业", .duty, "将交接情况报送物业所在地的县（区）物业管理主管部门、街道办事处或者乡镇人民政府备案"⟩
theorem rule_2b54dc849111_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b54dc849111_28 s allSeen xs = positive check_2b54dc849111_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b54dc849111_28 x) ∧
    (review check_2b54dc849111_28 s allSeen xs = negative check_2b54dc849111_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b54dc849111_28 xs = .no) :=
  ⟨positive_iff check_2b54dc849111_28 s allSeen xs, negative_iff check_2b54dc849111_28 s allSeen xs⟩
example : tests check_2b54dc849111_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第四十七条（节选）　常务委员会法制工作机构可以就有关具体问题的法规询问，进行研究予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_69034bfeb53f_47 : Rule :=
  ⟨"常务委员会法制工作机构", .permission, "就有关具体问题的法规询问，进行研究予以答复，并报常务委员会备案"⟩
theorem rule_69034bfeb53f_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_69034bfeb53f_47 s allSeen xs = positive check_69034bfeb53f_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_69034bfeb53f_47 x) ∧
    (review check_69034bfeb53f_47 s allSeen xs = negative check_69034bfeb53f_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_69034bfeb53f_47 xs = .no) :=
  ⟨positive_iff check_69034bfeb53f_47 s allSeen xs, negative_iff check_69034bfeb53f_47 s allSeen xs⟩
example : tests check_69034bfeb53f_47 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
