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

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十六条（节选）　任何单位和个人都应当遵守城乡规划，并有对城乡规划工作提出建议、监督城乡规划实施、对违反城乡规划的行为进行检举和控告的权利。
普遍义务
-/
def check_4e29d5ce8ad7_46 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守城乡规划，并有对城乡规划工作提出建议、监督城乡规划实施、对违反城乡规划的行为进行检举和控告的权利", false⟩
theorem rule_4e29d5ce8ad7_46 (xs : List Entry) :
    review check_4e29d5ce8ad7_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e29d5ce8ad7_46 x :=
  witness _ _
example : tests check_4e29d5ce8ad7_46 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
