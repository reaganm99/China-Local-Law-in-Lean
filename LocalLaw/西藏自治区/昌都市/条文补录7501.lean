import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十三条（节选）　法制委员会应当会同有关的专门委员会、常务委员会工作机构对收到的地方性法规解释要求或者建议进行研究。
会同机构与办理环节
-/
def check_b1817d99a17d_53 : Rule :=
  ⟨"法制委员会应当", "有关的专门委员会、常务委员会工作机构", "对收到的地方性法规解释要求或者建议进行研究", false⟩
theorem rule_b1817d99a17d_53 (e : Evidence) :
    review check_b1817d99a17d_53 e = .matched ↔ confirmed check_b1817d99a17d_53 e :=
  matched_iff check_b1817d99a17d_53 e
example : tests check_b1817d99a17d_53 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
