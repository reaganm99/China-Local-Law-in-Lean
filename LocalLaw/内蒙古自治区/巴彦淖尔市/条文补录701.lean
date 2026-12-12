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

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第二十九条（节选）　各级人民政府及其农牧、生态环境等有关部门应当按照各自职责对农药使用者开展生态环境保护和污染防治培训，增强生态环境保护意识。
各级职责
-/
def check_96e963d41a3b_29 : Rule := ⟨.localLevels, "各级人民政府及其农牧、生态环境等有关部门", "按照各自职责对农药使用者开展生态环境保护和污染防治培训，增强生态环境保护意识", false⟩
theorem rule_96e963d41a3b_29 (xs : List Entry) :
    review check_96e963d41a3b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96e963d41a3b_29 x :=
  witness _ _
example : tests check_96e963d41a3b_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
