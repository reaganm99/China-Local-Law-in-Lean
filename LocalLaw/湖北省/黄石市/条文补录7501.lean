import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十二条（节选）　市、县（市、区）人民政府水行政主管部门应当会同生态环境等相关部门拟定饮用水水源地名录或者调整名录，
会同机构与办理环节
-/
def check_915e26d67ffc_12 : Rule :=
  ⟨"市、县（市、区）人民政府水行政主管部门应当", "生态环境等相关部门", "拟定饮用水水源地名录或者调整名录", false⟩
theorem rule_915e26d67ffc_12 (e : Evidence) :
    review check_915e26d67ffc_12 e = .matched ↔ confirmed check_915e26d67ffc_12 e :=
  matched_iff check_915e26d67ffc_12 e
example : tests check_915e26d67ffc_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
