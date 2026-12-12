import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第二十四条（节选）　信阳毛尖茶每年春季鲜叶的开采日，根据当年信阳群体种及其他主栽品种的茶树生长状况和天气情况确定，由市人民政府统一发布。
明示承办与办理环节
-/
def check_c7aa218003b2_24 : Rule :=
  ⟨"信阳毛尖茶每年春季鲜叶的开采日，根据当年信阳群体种及其他主栽品种的茶树生长状况和天气情况确定，", false, .government, "市人民政府", .publication, "统一发布"⟩
theorem rule_c7aa218003b2_24 (e : Evidence) :
    review check_c7aa218003b2_24 e = .matched ↔ confirmed check_c7aa218003b2_24 e :=
  matched_iff check_c7aa218003b2_24 e
example : tests check_c7aa218003b2_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十五条（节选）　实行政府定价、政府指导价的，应当按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段、路内高于路外等原则，由发展改革部门依法制定收费标准，
明示承办与办理环节
-/
def check_878f8b2750ab_25 : Rule :=
  ⟨"实行政府定价、政府指导价的，应当按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段、路内高于路外等原则，", false, .department, "发展改革部门", .drafting, "依法制定收费标准"⟩
theorem rule_878f8b2750ab_25 (e : Evidence) :
    review check_878f8b2750ab_25 e = .matched ↔ confirmed check_878f8b2750ab_25 e :=
  matched_iff check_878f8b2750ab_25 e
example : tests check_878f8b2750ab_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
