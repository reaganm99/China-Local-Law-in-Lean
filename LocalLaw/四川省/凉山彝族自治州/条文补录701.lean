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

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府的部署，做好本辖区艾滋病防治工作，加强对长期流动在外、拒绝治疗及失访感染者和病人的核查追踪，动员其接受治疗和管理。
乡镇和街道职责
-/
def check_24060305691a_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府的部署，做好本辖区艾滋病防治工作，加强对长期流动在外、拒绝治疗及失访感染者和病人的核查追踪，动员其接受治疗和管理", false⟩
theorem rule_24060305691a_4 (xs : List Entry) :
    review check_24060305691a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24060305691a_4 x :=
  witness _ _
example : tests check_24060305691a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《凉山彝族自治州民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec
原文节选
第十四条（节选）　任何组织和个人不得因地域、族别及其他因素，人为设置障碍，损害各民族公民平等获得就业机会和平等参与市场竞争的权利。
普遍禁止
-/
def check_663943060dda_14 : Rule := ⟨.publicActors, "任何组织和个人", "因地域、族别及其他因素，人为设置障碍，损害各民族公民平等获得就业机会和平等参与市场竞争的权利", true⟩
theorem rule_663943060dda_14 (xs : List Entry) :
    review check_663943060dda_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_663943060dda_14 x :=
  witness _ _
example : tests check_663943060dda_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
