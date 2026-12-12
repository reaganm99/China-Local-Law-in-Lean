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

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府依法开展物业管理的相关工作。
村居委员会职责
-/
def check_a557d4ea7abe_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府依法开展物业管理的相关工作", false⟩
theorem rule_a557d4ea7abe_5 (xs : List Entry) :
    review check_a557d4ea7abe_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a557d4ea7abe_5 x :=
  witness _ _
example : tests check_a557d4ea7abe_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十四条（节选）　任何单位和个人不得擅自改变、损坏水库水功能区和水库水质保护区标识。
普遍禁止
-/
def check_63b72d68c5c6_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变、损坏水库水功能区和水库水质保护区标识", true⟩
theorem rule_63b72d68c5c6_14 (xs : List Entry) :
    review check_63b72d68c5c6_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63b72d68c5c6_14 x :=
  witness _ _
example : tests check_63b72d68c5c6_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十六条（节选）　任何单位和个人不得毁坏或者擅自采伐水库水质保护区范围内的林木。
普遍禁止
-/
def check_63b72d68c5c6_16 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏或者擅自采伐水库水质保护区范围内的林木", true⟩
theorem rule_63b72d68c5c6_16 (xs : List Entry) :
    review check_63b72d68c5c6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63b72d68c5c6_16 x :=
  witness _ _
example : tests check_63b72d68c5c6_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd6113f162a6
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当按照市、县（市、区）人民政府的要求，组织开展本辖区的烟花爆竹燃放管理工作。
乡镇和街道职责
-/
def check_537b6d6201a3_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市、县（市、区）人民政府的要求，组织开展本辖区的烟花爆竹燃放管理工作", false⟩
theorem rule_537b6d6201a3_8 (xs : List Entry) :
    review check_537b6d6201a3_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_537b6d6201a3_8 x :=
  witness _ _
example : tests check_537b6d6201a3_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
