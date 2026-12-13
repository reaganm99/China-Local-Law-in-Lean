import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第五十六条（节选）　市人大常委会组成人员、市人民代表大会各专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人大常委会组成人员、市人民代表大会专门委员会组成人员的职务相应终止，由主席团予以公告；
明示承办与办理环节
-/
def check_d51fe30272d4_56 : Rule :=
  ⟨"市人大常委会组成人员、市人民代表大会各专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人大常委会组成人员、市人民代表大会专门委员会组成人员的职务相应终止，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_d51fe30272d4_56 (e : Evidence) :
    review check_d51fe30272d4_56 e = .matched ↔ confirmed check_d51fe30272d4_56 e :=
  matched_iff check_d51fe30272d4_56 e
example : tests check_d51fe30272d4_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第八条（节选）　主城区的城市户外广告设置规划由市城市管理主管部门组织编制；
明示承办与办理环节
-/
def check_48c03fe9e630_8 : Rule :=
  ⟨"主城区的城市户外广告设置规划", false, .department, "市城市管理主管部门", .operation, "组织编制"⟩
theorem rule_48c03fe9e630_8 (e : Evidence) :
    review check_48c03fe9e630_8 e = .matched ↔ confirmed check_48c03fe9e630_8 e :=
  matched_iff check_48c03fe9e630_8 e
example : tests check_48c03fe9e630_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十七条（节选）　举办全市范围的大型技术交易会或与外省、自治区、直辖市联合在本市境内举办技术交易会，应由主办单位报经市技术市场主管部门批准；
明示承办与办理环节
-/
def check_a3e27370ee86_17 : Rule :=
  ⟨"举办全市范围的大型技术交易会或与外省、自治区、直辖市联合在本市境内举办技术交易会，应", false, .unit, "主办单位", .submission, "报经市技术市场主管部门批准"⟩
theorem rule_a3e27370ee86_17 (e : Evidence) :
    review check_a3e27370ee86_17 e = .matched ↔ confirmed check_a3e27370ee86_17 e :=
  matched_iff check_a3e27370ee86_17 e
example : tests check_a3e27370ee86_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
