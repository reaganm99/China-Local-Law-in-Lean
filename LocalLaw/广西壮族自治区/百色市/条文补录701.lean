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

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助县（市、区）人民政府及其有关部门做好本辖区内的停车场管理和宣传教育等工作，指导居（村）民委员会、业主委员会开展停车场的管理和服务工作。
乡镇和街道职责
-/
def check_d8bfaac483b1_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助县（市、区）人民政府及其有关部门做好本辖区内的停车场管理和宣传教育等工作，指导居（村）民委员会、业主委员会开展停车场的管理和服务工作", false⟩
theorem rule_d8bfaac483b1_4 (xs : List Entry) :
    review check_d8bfaac483b1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8bfaac483b1_4 x :=
  witness _ _
example : tests check_d8bfaac483b1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第五条（节选）　任何单位和个人不得损毁、涂改或者擅自移动水库水质保护范围内的地理界标、宣传牌、警示标志、防护设施。
普遍禁止
-/
def check_1f6e60c8bd0c_5 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动水库水质保护范围内的地理界标、宣传牌、警示标志、防护设施", true⟩
theorem rule_1f6e60c8bd0c_5 (xs : List Entry) :
    review check_1f6e60c8bd0c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f6e60c8bd0c_5 x :=
  witness _ _
example : tests check_1f6e60c8bd0c_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助市、县（市、区）人民政府文化和旅游主管部门做好本行政区域内非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_7c6bd195432b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助市、县（市、区）人民政府文化和旅游主管部门做好本行政区域内非物质文化遗产保护工作", false⟩
theorem rule_7c6bd195432b_5 (xs : List Entry) :
    review check_7c6bd195432b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c6bd195432b_5 x :=
  witness _ _
example : tests check_7c6bd195432b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
