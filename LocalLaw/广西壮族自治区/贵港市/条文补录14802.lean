import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六十条（节选）　需要对地方性法规进行解释的，由市人民代表大会常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，
会同机构与办理环节
-/
def check_220289818c48_60 : Rule :=
  ⟨"需要对地方性法规进行解释的，由市人民代表大会常务委员会法制工作机构", "有关的专门委员会", "研究拟订地方性法规解释草案", false⟩
theorem rule_220289818c48_60 (e : Evidence) :
    review check_220289818c48_60 e = .matched ↔ confirmed check_220289818c48_60 e :=
  matched_iff check_220289818c48_60 e
example : tests check_220289818c48_60 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
