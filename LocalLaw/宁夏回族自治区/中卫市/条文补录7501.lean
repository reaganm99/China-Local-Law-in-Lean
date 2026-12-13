import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第四十六条（节选）　常务委员会法制工作机构会同有关专门委员会、常务委员会有关工作机构对具体问题的法规询问进行研究予以答复，
会同机构与办理环节
-/
def check_14fac2b78656_46 : Rule :=
  ⟨"常务委员会法制工作机构", "有关专门委员会、常务委员会有关工作机构", "对具体问题的法规询问进行研究予以答复", false⟩
theorem rule_14fac2b78656_46 (e : Evidence) :
    review check_14fac2b78656_46 e = .matched ↔ confirmed check_14fac2b78656_46 e :=
  matched_iff check_14fac2b78656_46 e
example : tests check_14fac2b78656_46 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
