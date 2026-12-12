import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十二条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_6a4070e826e5_52 : Rule :=
  ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_6a4070e826e5_52 (e : Evidence) :
    review check_6a4070e826e5_52 e = .matched ↔ confirmed check_6a4070e826e5_52 e :=
  matched_iff check_6a4070e826e5_52 e
example : tests check_6a4070e826e5_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第六条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_4644d65bf309_6 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_4644d65bf309_6 (e : Evidence) :
    review check_4644d65bf309_6 e = .matched ↔ confirmed check_4644d65bf309_6 e :=
  matched_iff check_4644d65bf309_6 e
example : tests check_4644d65bf309_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十一条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_4644d65bf309_11 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_4644d65bf309_11 (e : Evidence) :
    review check_4644d65bf309_11 e = .matched ↔ confirmed check_4644d65bf309_11 e :=
  matched_iff check_4644d65bf309_11 e
example : tests check_4644d65bf309_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第四十五条（节选）　市人民代表大会会议选举办法由大会全体会议通过。
明示承办与办理环节
-/
def check_4644d65bf309_45 : Rule :=
  ⟨"市人民代表大会会议选举办法", false, .meeting, "大会全体会议", .approval, "通过"⟩
theorem rule_4644d65bf309_45 (e : Evidence) :
    review check_4644d65bf309_45 e = .matched ↔ confirmed check_4644d65bf309_45 e :=
  matched_iff check_4644d65bf309_45 e
example : tests check_4644d65bf309_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十一条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去代表职务的请求被选举他的人民代表大会的常务委员会接受的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_4644d65bf309_51 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去代表职务的请求被选举他的人民代表大会的常务委员会接受的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_4644d65bf309_51 (e : Evidence) :
    review check_4644d65bf309_51 e = .matched ↔ confirmed check_4644d65bf309_51 e :=
  matched_iff check_4644d65bf309_51 e
example : tests check_4644d65bf309_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第六十五条（节选）　市人民代表大会选出的黑龙江省人民代表大会代表名单，由主席团予以公布。
明示承办与办理环节
-/
def check_4644d65bf309_65 : Rule :=
  ⟨"市人民代表大会选出的黑龙江省人民代表大会代表名单，", false, .presidium, "主席团", .publication, "予以公布"⟩
theorem rule_4644d65bf309_65 (e : Evidence) :
    review check_4644d65bf309_65 e = .matched ↔ confirmed check_4644d65bf309_65 e :=
  matched_iff check_4644d65bf309_65 e
example : tests check_4644d65bf309_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第六十六条（节选）　市人民代表大会通过的地方性法规，报经黑龙江省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_4644d65bf309_66 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，报经黑龙江省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_4644d65bf309_66 (e : Evidence) :
    review check_4644d65bf309_66 e = .matched ↔ confirmed check_4644d65bf309_66 e :=
  matched_iff check_4644d65bf309_66 e
example : tests check_4644d65bf309_66 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第二十二条（节选）　公园绿地、广场绿地、生态功能和服务功能突出的绿地以及具有特殊意义和长期保护价值的绿地，由市人民政府提请市人民代表大会常务委员会决定，
明示承办与办理环节
-/
def check_cbc12a4c2d66_22 : Rule :=
  ⟨"公园绿地、广场绿地、生态功能和服务功能突出的绿地以及具有特殊意义和长期保护价值的绿地，", false, .government, "市人民政府", .submission, "提请市人民代表大会常务委员会决定"⟩
theorem rule_cbc12a4c2d66_22 (e : Evidence) :
    review check_cbc12a4c2d66_22 e = .matched ↔ confirmed check_cbc12a4c2d66_22 e :=
  matched_iff check_cbc12a4c2d66_22 e
example : tests check_cbc12a4c2d66_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第二十五条（节选）　违反本条例第十八条、第十九条规定，船舶未在依法公布的码头（停靠点）停靠，或者进出码头（停靠点）未依法报告相关信息的，由牡丹江海事管理机构依法处理。
明示承办与办理环节
-/
def check_e1e2cd7aaa95_25 : Rule :=
  ⟨"违反本条例第十八条、第十九条规定，船舶未在依法公布的码头（停靠点）停靠，或者进出码头（停靠点）未依法报告相关信息的，", false, .agency, "牡丹江海事管理机构", .response, "依法处理"⟩
theorem rule_e1e2cd7aaa95_25 (e : Evidence) :
    review check_e1e2cd7aaa95_25 e = .matched ↔ confirmed check_e1e2cd7aaa95_25 e :=
  matched_iff check_e1e2cd7aaa95_25 e
example : tests check_e1e2cd7aaa95_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二条（节选）　具体范围由牡丹江市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_7621443fc67e_2 : Rule :=
  ⟨"具体范围", false, .government, "牡丹江市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_7621443fc67e_2 (e : Evidence) :
    review check_7621443fc67e_2 e = .matched ↔ confirmed check_7621443fc67e_2 e :=
  matched_iff check_7621443fc67e_2 e
example : tests check_7621443fc67e_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
