import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第二十四条（节选）　建筑垃圾处置费实行政府指导价，由市人民政府城市管理主管部门会同市人民政府物价部门制定。
会同机构与办理环节
-/
def check_06ea1a0f2454_24 : Rule :=
  ⟨"建筑垃圾处置费实行政府指导价，由市人民政府城市管理主管部门", "市人民政府物价部门", "制定", false⟩
theorem rule_06ea1a0f2454_24 (e : Evidence) :
    review check_06ea1a0f2454_24 e = .matched ↔ confirmed check_06ea1a0f2454_24 e :=
  matched_iff check_06ea1a0f2454_24 e
example : tests check_06ea1a0f2454_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
