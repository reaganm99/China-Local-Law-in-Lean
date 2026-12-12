import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第三十八条（节选）　违反本条例规定，未依法缴纳风景名胜资源费的，由风景区管理机构责令限期缴纳；
明示承办与办理环节
-/
def check_1cd05361d3a9_38 : Rule :=
  ⟨"违反本条例规定，未依法缴纳风景名胜资源费的，", false, .agency, "风景区管理机构", .order, "责令限期缴纳"⟩
theorem rule_1cd05361d3a9_38 (e : Evidence) :
    review check_1cd05361d3a9_38 e = .matched ↔ confirmed check_1cd05361d3a9_38 e :=
  matched_iff check_1cd05361d3a9_38 e
example : tests check_1cd05361d3a9_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第四条（节选）　市人民代表大会常务委员会对代表建议、批评和意见办理工作进行组织、协调和监督，具体工作由其代表工作机构负责。
明示承办与办理环节
-/
def check_521b9a902060_4 : Rule :=
  ⟨"市人民代表大会常务委员会对代表建议、批评和意见办理工作进行组织、协调和监督，具体工作", false, .agency, "其代表工作机构", .operation, "负责"⟩
theorem rule_521b9a902060_4 (e : Evidence) :
    review check_521b9a902060_4 e = .matched ↔ confirmed check_521b9a902060_4 e :=
  matched_iff check_521b9a902060_4 e
example : tests check_521b9a902060_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三十二条（节选）　地方性法规案在审议过程中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_c2deb917b3d7_32 : Rule :=
  ⟨"地方性法规案在审议过程中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_c2deb917b3d7_32 (e : Evidence) :
    review check_c2deb917b3d7_32 e = .matched ↔ confirmed check_c2deb917b3d7_32 e :=
  matched_iff check_c2deb917b3d7_32 e
example : tests check_c2deb917b3d7_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第三十一条（节选）　本条例实施前已经使用的地名，由市民政部门编制地名录，
明示承办与办理环节
-/
def check_9d4a8e95732d_31 : Rule :=
  ⟨"本条例实施前已经使用的地名，", false, .department, "市民政部门", .drafting, "编制地名录"⟩
theorem rule_9d4a8e95732d_31 (e : Evidence) :
    review check_9d4a8e95732d_31 e = .matched ↔ confirmed check_9d4a8e95732d_31 e :=
  matched_iff check_9d4a8e95732d_31 e
example : tests check_9d4a8e95732d_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文节选
第十条（节选）　申请城市建筑外立面装饰装修的，由城市管理主管部门统一受理，
明示承办与办理环节
-/
def check_c7341430f932_10 : Rule :=
  ⟨"申请城市建筑外立面装饰装修的，", false, .department, "城市管理主管部门", .operation, "统一受理"⟩
theorem rule_c7341430f932_10 (e : Evidence) :
    review check_c7341430f932_10 e = .matched ↔ confirmed check_c7341430f932_10 e :=
  matched_iff check_c7341430f932_10 e
example : tests check_c7341430f932_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《徐州市城市重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efa160e0ef1
原文节选
第八条（节选）　经人大常委会审议决定占用或者改变重点绿地规划用途的，由绿地主管部门办理相关手续，
明示承办与办理环节
-/
def check_5cc5a206a9e2_8 : Rule :=
  ⟨"经人大常委会审议决定占用或者改变重点绿地规划用途的，", false, .department, "绿地主管部门", .operation, "办理相关手续"⟩
theorem rule_5cc5a206a9e2_8 (e : Evidence) :
    review check_5cc5a206a9e2_8 e = .matched ↔ confirmed check_5cc5a206a9e2_8 e :=
  matched_iff check_5cc5a206a9e2_8 e
example : tests check_5cc5a206a9e2_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十一条（节选）　未取得行政执法人员资格从事行政执法工作的，由有关政府法制工作机构责令纠正，
明示承办与办理环节
-/
def check_e3947e19bafc_21 : Rule :=
  ⟨"未取得行政执法人员资格从事行政执法工作的，", false, .agency, "有关政府法制工作机构", .order, "责令纠正"⟩
theorem rule_e3947e19bafc_21 (e : Evidence) :
    review check_e3947e19bafc_21 e = .matched ↔ confirmed check_e3947e19bafc_21 e :=
  matched_iff check_e3947e19bafc_21 e
example : tests check_e3947e19bafc_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
