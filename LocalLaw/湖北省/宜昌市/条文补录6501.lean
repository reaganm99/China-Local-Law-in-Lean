import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_661ebb005e7d_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_661ebb005e7d_43 (e : Evidence) :
    review check_661ebb005e7d_43 e = .matched ↔ confirmed check_661ebb005e7d_43 e :=
  matched_iff check_661ebb005e7d_43 e
example : tests check_661ebb005e7d_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第四十三条（节选）　本条例所称一般新建地区、艾家片区和特殊标志性地区、更新地区、山前区域、山后区域、中心地区的具体范围，由市人民政府组织划定并向社会公布。
明示承办与办理环节
-/
def check_6fdaed2cfb66_43 : Rule :=
  ⟨"本条例所称一般新建地区、艾家片区和特殊标志性地区、更新地区、山前区域、山后区域、中心地区的具体范围，", false, .government, "市人民政府", .operation, "组织划定并向社会公布"⟩
theorem rule_6fdaed2cfb66_43 (e : Evidence) :
    review check_6fdaed2cfb66_43 e = .matched ↔ confirmed check_6fdaed2cfb66_43 e :=
  matched_iff check_6fdaed2cfb66_43 e
example : tests check_6fdaed2cfb66_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
