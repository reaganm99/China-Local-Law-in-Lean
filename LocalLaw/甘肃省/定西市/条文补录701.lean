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

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当将气象灾害防御纳入基层网格化管理体系，明确职责和人员，协助开展气象灾害防御知识宣传、应急联络、信息传递、灾情报告与调查、应急处置等工作。
乡镇和街道职责
-/
def check_4ab5d237a6d7_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将气象灾害防御纳入基层网格化管理体系，明确职责和人员，协助开展气象灾害防御知识宣传、应急联络、信息传递、灾情报告与调查、应急处置等工作", false⟩
theorem rule_4ab5d237a6d7_2 (xs : List Entry) :
    review check_4ab5d237a6d7_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ab5d237a6d7_2 x :=
  witness _ _
example : tests check_4ab5d237a6d7_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
