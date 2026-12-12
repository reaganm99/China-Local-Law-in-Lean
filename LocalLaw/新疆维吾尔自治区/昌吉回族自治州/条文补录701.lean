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

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十八条（节选）　任何组织、个人不得强迫其他组织和公民参与公益活动。
普遍禁止
-/
def check_503b1aa3c4d5_18 : Rule := ⟨.publicActors, "任何组织、个人", "强迫其他组织和公民参与公益活动", true⟩
theorem rule_503b1aa3c4d5_18 (xs : List Entry) :
    review check_503b1aa3c4d5_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_503b1aa3c4d5_18 x :=
  witness _ _
example : tests check_503b1aa3c4d5_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十九条（节选）　任何组织、个人不得利用或者借用公益的名义进行营利性和其他有悖公益宗旨的活动。
普遍禁止
-/
def check_503b1aa3c4d5_19 : Rule := ⟨.publicActors, "任何组织、个人", "利用或者借用公益的名义进行营利性和其他有悖公益宗旨的活动", true⟩
theorem rule_503b1aa3c4d5_19 (xs : List Entry) :
    review check_503b1aa3c4d5_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_503b1aa3c4d5_19 x :=
  witness _ _
example : tests check_503b1aa3c4d5_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
