import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十六条（节选）　市、县（市、区）市场监督管理部门应当会同有关部门、单位建立健全苹果种质资源保护利用、种植管理、贮藏保鲜、分级、包装、加工、运输、销售等全产业链标准，
会同机构与办理环节
-/
def check_3cef652fa6bf_36 : Rule :=
  ⟨"市、县（市、区）市场监督管理部门应当", "有关部门、单位", "建立健全苹果种质资源保护利用、种植管理、贮藏保鲜、分级、包装、加工、运输、销售等全产业链标准", false⟩
theorem rule_3cef652fa6bf_36 (e : Evidence) :
    review check_3cef652fa6bf_36 e = .matched ↔ confirmed check_3cef652fa6bf_36 e :=
  matched_iff check_3cef652fa6bf_36 e
example : tests check_3cef652fa6bf_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
