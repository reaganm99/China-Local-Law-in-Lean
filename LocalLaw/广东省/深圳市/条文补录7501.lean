import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《深圳市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765c156f18b0
原文节选
第六条（节选）　市人民政府、宝安区和光明区人民政府应当会同东莞市人民政府、相关镇人民政府建立信息共享机制，
会同机构与办理环节
-/
def check_2a2904070819_6 : Rule :=
  ⟨"市人民政府、宝安区和光明区人民政府应当", "东莞市人民政府、相关镇人民政府", "建立信息共享机制", false⟩
theorem rule_2a2904070819_6 (e : Evidence) :
    review check_2a2904070819_6 e = .matched ↔ confirmed check_2a2904070819_6 e :=
  matched_iff check_2a2904070819_6 e
example : tests check_2a2904070819_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十六条（节选）　市主管部门会同有关部门对综合利用企业、项目和产品进行认定。
会同机构与办理环节
-/
def check_b8df6aa54308_46 : Rule :=
  ⟨"市主管部门", "有关部门", "对综合利用企业、项目和产品进行认定", false⟩
theorem rule_b8df6aa54308_46 (e : Evidence) :
    review check_b8df6aa54308_46 e = .matched ↔ confirmed check_b8df6aa54308_46 e :=
  matched_iff check_b8df6aa54308_46 e
example : tests check_b8df6aa54308_46 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
