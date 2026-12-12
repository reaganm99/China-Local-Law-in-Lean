import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第三十二条（节选）　任何单位和个人不得擅自占用人行道、桥梁、人行天桥、地下通道、公共广场等公共场所从事摆摊设点、加工制作等经营性活动。
普遍禁止
-/
def check_b51ae05c5074_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用人行道、桥梁、人行天桥、地下通道、公共广场等公共场所从事摆摊设点、加工制作等经营性活动", true⟩
theorem rule_b51ae05c5074_32 (xs : List Entry) :
    review check_b51ae05c5074_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b51ae05c5074_32 x :=
  witness _ _
example : tests check_b51ae05c5074_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当在县（区）人民政府及其有关部门的指导下，组织、协调、配合本辖区内煤矸石污染环境防治工作。
乡镇和街道职责
-/
def check_b9de4df9ca9e_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在县（区）人民政府及其有关部门的指导下，组织、协调、配合本辖区内煤矸石污染环境防治工作", false⟩
theorem rule_b9de4df9ca9e_5 (xs : List Entry) :
    review check_b9de4df9ca9e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9de4df9ca9e_5 x :=
  witness _ _
example : tests check_b9de4df9ca9e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
