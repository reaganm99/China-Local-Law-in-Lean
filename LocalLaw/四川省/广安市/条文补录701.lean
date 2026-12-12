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

/- 《广安市公共餐具饮具消毒管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385
原文节选
第二十六条（节选）　任何组织和个人不得阻挠、干涉。
普遍禁止
-/
def check_b074ccfd5f01_26 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠、干涉", true⟩
theorem rule_b074ccfd5f01_26 (xs : List Entry) :
    review check_b074ccfd5f01_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b074ccfd5f01_26 x :=
  witness _ _
example : tests check_b074ccfd5f01_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照县级精神文明建设指导机构的统筹部署，做好本辖区的文明行为促进工作。
乡镇和街道职责
-/
def check_f7999c9f8478_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县级精神文明建设指导机构的统筹部署，做好本辖区的文明行为促进工作", false⟩
theorem rule_f7999c9f8478_6 (xs : List Entry) :
    review check_f7999c9f8478_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7999c9f8478_6 x :=
  witness _ _
example : tests check_f7999c9f8478_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第十九条（节选）　任何组织和个人不得擅自迁移或者拆除。
普遍禁止
-/
def check_23d23624f703_19 : Rule := ⟨.publicActors, "任何组织和个人", "擅自迁移或者拆除", true⟩
theorem rule_23d23624f703_19 (xs : List Entry) :
    review check_23d23624f703_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23d23624f703_19 x :=
  witness _ _
example : tests check_23d23624f703_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
