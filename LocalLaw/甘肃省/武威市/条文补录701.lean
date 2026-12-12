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

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当根据市、县（区）人民政府和有关部门的工作安排，落实网格化监管责任，配合做好本辖区内大气污染防治工作。
乡镇和街道职责
-/
def check_ded606e038a1_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据市、县（区）人民政府和有关部门的工作安排，落实网格化监管责任，配合做好本辖区内大气污染防治工作", false⟩
theorem rule_ded606e038a1_4 (xs : List Entry) :
    review check_ded606e038a1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ded606e038a1_4 x :=
  witness _ _
example : tests check_ded606e038a1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十二条（节选）　任何单位和个人不得擅自拆除、闲置或者更改油气回收装置。
普遍禁止
-/
def check_ded606e038a1_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、闲置或者更改油气回收装置", true⟩
theorem rule_ded606e038a1_32 (xs : List Entry) :
    review check_ded606e038a1_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ded606e038a1_32 x :=
  witness _ _
example : tests check_ded606e038a1_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第五十四条（节选）　任何单位和个人不得在排水沟、雨水井、检查井等处倾倒餐厨垃圾、污水、粪便等易产生恶臭气体的污染物。
普遍禁止
-/
def check_ded606e038a1_54 : Rule := ⟨.publicActors, "任何单位和个人", "在排水沟、雨水井、检查井等处倾倒餐厨垃圾、污水、粪便等易产生恶臭气体的污染物", true⟩
theorem rule_ded606e038a1_54 (xs : List Entry) :
    review check_ded606e038a1_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ded606e038a1_54 x :=
  witness _ _
example : tests check_ded606e038a1_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内文明行为促进工作。
乡镇和街道职责
-/
def check_1b3c8297760d_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内文明行为促进工作", false⟩
theorem rule_1b3c8297760d_5 (xs : List Entry) :
    review check_1b3c8297760d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b3c8297760d_5 x :=
  witness _ _
example : tests check_1b3c8297760d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第十五条（节选）　任何单位和个人不得将电动车废旧蓄电池随意丢弃或者以旧充新进行销售。
普遍禁止
-/
def check_c4522fdc9e03_15 : Rule := ⟨.publicActors, "任何单位和个人", "将电动车废旧蓄电池随意丢弃或者以旧充新进行销售", true⟩
theorem rule_c4522fdc9e03_15 (xs : List Entry) :
    review check_c4522fdc9e03_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4522fdc9e03_15 x :=
  witness _ _
example : tests check_c4522fdc9e03_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
