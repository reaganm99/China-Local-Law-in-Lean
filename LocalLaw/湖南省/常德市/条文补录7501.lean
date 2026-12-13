import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第三十六条（节选）　常务委员会法制工作委员会会同有关专门委员会研究拟订地方性法规解释草案，
会同机构与办理环节
-/
def check_5754e60f6ea6_36 : Rule :=
  ⟨"常务委员会法制工作委员会", "有关专门委员会", "研究拟订地方性法规解释草案", false⟩
theorem rule_5754e60f6ea6_36 (e : Evidence) :
    review check_5754e60f6ea6_36 e = .matched ↔ confirmed check_5754e60f6ea6_36 e :=
  matched_iff check_5754e60f6ea6_36 e
example : tests check_5754e60f6ea6_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
