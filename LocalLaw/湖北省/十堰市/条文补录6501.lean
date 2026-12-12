import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第三十二条（节选）　违反本条例，擅自改变山体用途性质或者超出批准范围占用山体进行建设的，由市自然资源主管部门责令恢复原状或者限期退出占用土地、拆除违法建筑物，
明示承办与办理环节
-/
def check_7adbee12c46d_32 : Rule :=
  ⟨"违反本条例，擅自改变山体用途性质或者超出批准范围占用山体进行建设的，", false, .department, "市自然资源主管部门", .order, "责令恢复原状或者限期退出占用土地、拆除违法建筑物"⟩
theorem rule_7adbee12c46d_32 (e : Evidence) :
    review check_7adbee12c46d_32 e = .matched ↔ confirmed check_7adbee12c46d_32 e :=
  matched_iff check_7adbee12c46d_32 e
example : tests check_7adbee12c46d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规由常务委员会解释。
明示承办与办理环节
-/
def check_e85621a53e60_43 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_e85621a53e60_43 (e : Evidence) :
    review check_e85621a53e60_43 e = .matched ↔ confirmed check_e85621a53e60_43 e :=
  matched_iff check_e85621a53e60_43 e
example : tests check_e85621a53e60_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第二十一条（节选）　公共场地、公共设施等户外广告载体的使用权，应当采取招标、拍卖等方式出让，所得收益纳入公共财政管理，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_cc817380cd62_21 : Rule :=
  ⟨"公共场地、公共设施等户外广告载体的使用权，应当采取招标、拍卖等方式出让，所得收益纳入公共财政管理，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_cc817380cd62_21 (e : Evidence) :
    review check_cc817380cd62_21 e = .matched ↔ confirmed check_cc817380cd62_21 e :=
  matched_iff check_cc817380cd62_21 e
example : tests check_cc817380cd62_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
