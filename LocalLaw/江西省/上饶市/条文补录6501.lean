import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第六十三条（节选）　建设单位已经将验收合格的供水、供电、供气、通信、有线电视等公用事业经营设施设备移交给专业经营单位的，以及老旧住宅小区已经完成对公用事业经营设施设备分户改造的，由专业经营单位负责分户终端计量装置或者入户端口及其之前的设施设备的维修、养护和管理，
明示承办与办理环节
-/
def check_59faf37ad97a_63 : Rule :=
  ⟨"建设单位已经将验收合格的供水、供电、供气、通信、有线电视等公用事业经营设施设备移交给专业经营单位的，以及老旧住宅小区已经完成对公用事业经营设施设备分户改造的，", false, .unit, "专业经营单位", .operation, "负责分户终端计量装置或者入户端口及其之前的设施设备的维修、养护和管理"⟩
theorem rule_59faf37ad97a_63 (e : Evidence) :
    review check_59faf37ad97a_63 e = .matched ↔ confirmed check_59faf37ad97a_63 e :=
  matched_iff check_59faf37ad97a_63 e
example : tests check_59faf37ad97a_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八十五条（节选）　本条例规定的临时管理规约、业主（代表）大会议事规则、前期物业服务合同、物业服务合同和装饰装修管理服务协议的示范文本，由市人民政府住房和城乡建设主管部门制定。
明示承办与办理环节
-/
def check_59faf37ad97a_85 : Rule :=
  ⟨"本条例规定的临时管理规约、业主（代表）大会议事规则、前期物业服务合同、物业服务合同和装饰装修管理服务协议的示范文本，", false, .department, "市人民政府住房和城乡建设主管部门", .drafting, "制定"⟩
theorem rule_59faf37ad97a_85 (e : Evidence) :
    review check_59faf37ad97a_85 e = .matched ↔ confirmed check_59faf37ad97a_85 e :=
  matched_iff check_59faf37ad97a_85 e
example : tests check_59faf37ad97a_85 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第二条（节选）　实行城市化管理区域的具体范围，由县级以上人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_b173d151d448_2 : Rule :=
  ⟨"实行城市化管理区域的具体范围，", false, .government, "县级以上人民政府", .decision, "划定并向社会公布"⟩
theorem rule_b173d151d448_2 (e : Evidence) :
    review check_b173d151d448_2 e = .matched ↔ confirmed check_b173d151d448_2 e :=
  matched_iff check_b173d151d448_2 e
example : tests check_b173d151d448_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第五十八条（节选）　对管辖权有争议的，由市城市管理主管部门指定管辖。
明示承办与办理环节
-/
def check_b173d151d448_58 : Rule :=
  ⟨"对管辖权有争议的，", false, .department, "市城市管理主管部门", .decision, "指定管辖"⟩
theorem rule_b173d151d448_58 (e : Evidence) :
    review check_b173d151d448_58 e = .matched ↔ confirmed check_b173d151d448_58 e :=
  matched_iff check_b173d151d448_58 e
example : tests check_b173d151d448_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第七十四条（节选）　违反本条例第四十条第二款第一项至第五项规定，由县级以上人民政府城市管理主管部门责令限期改正；
明示承办与办理环节
-/
def check_b173d151d448_74 : Rule :=
  ⟨"违反本条例第四十条第二款第一项至第五项规定，", false, .department, "县级以上人民政府城市管理主管部门", .order, "责令限期改正"⟩
theorem rule_b173d151d448_74 (e : Evidence) :
    review check_b173d151d448_74 e = .matched ↔ confirmed check_b173d151d448_74 e :=
  matched_iff check_b173d151d448_74 e
example : tests check_b173d151d448_74 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十八条（节选）　暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，由主任会议决定提请市人民代表大会常务委员会会议再次审议。
明示承办与办理环节
-/
def check_fd807b6b9127_38 : Rule :=
  ⟨"暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，", false, .meeting, "主任会议", .decision, "决定提请市人民代表大会常务委员会会议再次审议"⟩
theorem rule_fd807b6b9127_38 (e : Evidence) :
    review check_fd807b6b9127_38 e = .matched ↔ confirmed check_fd807b6b9127_38 e :=
  matched_iff check_fd807b6b9127_38 e
example : tests check_fd807b6b9127_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十八条（节选）　市人民代表大会法制委员会根据市人民代表大会常务委员会会议的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再由主任会议决定提请市人民代表大会常务委员会全体会议表决。
明示承办与办理环节
-/
def check_fd807b6b9127_48 : Rule :=
  ⟨"市人民代表大会法制委员会根据市人民代表大会常务委员会会议的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再", false, .meeting, "主任会议", .decision, "决定提请市人民代表大会常务委员会全体会议表决"⟩
theorem rule_fd807b6b9127_48 (e : Evidence) :
    review check_fd807b6b9127_48 e = .matched ↔ confirmed check_fd807b6b9127_48 e :=
  matched_iff check_fd807b6b9127_48 e
example : tests check_fd807b6b9127_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第五十二条（节选）　本市法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_fd807b6b9127_52 : Rule :=
  ⟨"本市法规经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_fd807b6b9127_52 (e : Evidence) :
    review check_fd807b6b9127_52 e = .matched ↔ confirmed check_fd807b6b9127_52 e :=
  matched_iff check_fd807b6b9127_52 e
example : tests check_fd807b6b9127_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

end LocalLaw.Supplement
