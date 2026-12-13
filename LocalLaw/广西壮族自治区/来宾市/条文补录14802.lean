import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五十九条（节选）　需要对地方性法规进行解释的，解释草案由常务委员会法制工作机构会同有关的专门委员会研究拟订，
会同机构与办理环节
-/
def check_7e25c278474b_59 : Rule :=
  ⟨"需要对地方性法规进行解释的，解释草案由常务委员会法制工作机构", "有关的专门委员会", "研究拟订", false⟩
theorem rule_7e25c278474b_59 (e : Evidence) :
    review check_7e25c278474b_59 e = .matched ↔ confirmed check_7e25c278474b_59 e :=
  matched_iff check_7e25c278474b_59 e
example : tests check_7e25c278474b_59 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
