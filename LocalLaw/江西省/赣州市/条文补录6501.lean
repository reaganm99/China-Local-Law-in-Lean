import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_4 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_f0f6c9e5c15a_4 (e : Evidence) :
    review check_f0f6c9e5c15a_4 e = .matched ↔ confirmed check_f0f6c9e5c15a_4 e :=
  matched_iff check_f0f6c9e5c15a_4 e
example : tests check_f0f6c9e5c15a_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第九条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_9 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_f0f6c9e5c15a_9 (e : Evidence) :
    review check_f0f6c9e5c15a_9 e = .matched ↔ confirmed check_f0f6c9e5c15a_9 e :=
  matched_iff check_f0f6c9e5c15a_9 e
example : tests check_f0f6c9e5c15a_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十五条（节选）　决议草案经代表团审议后，由主席团决定提交大会全体会议表决。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_35 : Rule :=
  ⟨"决议草案经代表团审议后，", false, .presidium, "主席团", .decision, "决定提交大会全体会议表决"⟩
theorem rule_f0f6c9e5c15a_35 (e : Evidence) :
    review check_f0f6c9e5c15a_35 e = .matched ↔ confirmed check_f0f6c9e5c15a_35 e :=
  matched_iff check_f0f6c9e5c15a_35 e
example : tests check_f0f6c9e5c15a_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十六条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_56 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_f0f6c9e5c15a_56 (e : Evidence) :
    review check_f0f6c9e5c15a_56 e = .matched ↔ confirmed check_f0f6c9e5c15a_56 e :=
  matched_iff check_f0f6c9e5c15a_56 e
example : tests check_f0f6c9e5c15a_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第七十条（节选）　市人民代表大会选举的本市出席省人民代表大会代表名单，通过的市人民代表大会专门委员会组成人员名单，由市人民代表大会予以公布。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_70 : Rule :=
  ⟨"市人民代表大会选举的本市出席省人民代表大会代表名单，通过的市人民代表大会专门委员会组成人员名单，", false, .assembly, "市人民代表大会", .publication, "予以公布"⟩
theorem rule_f0f6c9e5c15a_70 (e : Evidence) :
    review check_f0f6c9e5c15a_70 e = .matched ↔ confirmed check_f0f6c9e5c15a_70 e :=
  matched_iff check_f0f6c9e5c15a_70 e
example : tests check_f0f6c9e5c15a_70 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第七十一条（节选）　国家机关组成人员在市人民代表大会会议期间辞职或者被罢免的，接受辞职的决定、罢免的决定，由市人民代表大会予以公布。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_71 : Rule :=
  ⟨"国家机关组成人员在市人民代表大会会议期间辞职或者被罢免的，接受辞职的决定、罢免的决定，", false, .assembly, "市人民代表大会", .publication, "予以公布"⟩
theorem rule_f0f6c9e5c15a_71 (e : Evidence) :
    review check_f0f6c9e5c15a_71 e = .matched ↔ confirmed check_f0f6c9e5c15a_71 e :=
  matched_iff check_f0f6c9e5c15a_71 e
example : tests check_f0f6c9e5c15a_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第七十二条（节选）　市人民代表大会通过的决议、决定，由市人民代表大会予以公布。
明示承办与办理环节
-/
def check_f0f6c9e5c15a_72 : Rule :=
  ⟨"市人民代表大会通过的决议、决定，", false, .assembly, "市人民代表大会", .publication, "予以公布"⟩
theorem rule_f0f6c9e5c15a_72 (e : Evidence) :
    review check_f0f6c9e5c15a_72 e = .matched ↔ confirmed check_f0f6c9e5c15a_72 e :=
  matched_iff check_f0f6c9e5c15a_72 e
example : tests check_f0f6c9e5c15a_72 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十六条（节选）　违反本条例规定，在乡（镇）、村庄规划区内农村村民未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_714b3f54f059_36 : Rule :=
  ⟨"违反本条例规定，在乡（镇）、村庄规划区内农村村民未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .government, "乡（镇）人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_714b3f54f059_36 (e : Evidence) :
    review check_714b3f54f059_36 e = .matched ↔ confirmed check_714b3f54f059_36 e :=
  matched_iff check_714b3f54f059_36 e
example : tests check_714b3f54f059_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第二十七条（节选）　遇重大庆典或者举办国际性、全国性大型活动，由县级以上人民政府组织对建筑物、构筑物外立面进行清洗或者涂装。
明示承办与办理环节
-/
def check_cbe634df6daf_27 : Rule :=
  ⟨"遇重大庆典或者举办国际性、全国性大型活动，", false, .government, "县级以上人民政府", .operation, "组织对建筑物、构筑物外立面进行清洗或者涂装"⟩
theorem rule_cbe634df6daf_27 (e : Evidence) :
    review check_cbe634df6daf_27 e = .matched ↔ confirmed check_cbe634df6daf_27 e :=
  matched_iff check_cbe634df6daf_27 e
example : tests check_cbe634df6daf_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十条（节选）　暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，由常务委员会主任会议决定提请常务委员会会议再次审议。
明示承办与办理环节
-/
def check_b2672f70f034_40 : Rule :=
  ⟨"暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，", false, .meeting, "常务委员会主任会议", .decision, "决定提请常务委员会会议再次审议"⟩
theorem rule_b2672f70f034_40 (e : Evidence) :
    review check_b2672f70f034_40 e = .matched ↔ confirmed check_b2672f70f034_40 e :=
  matched_iff check_b2672f70f034_40 e
example : tests check_b2672f70f034_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十八条（节选）　法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再由常务委员会主任会议决定提请常务委员会全体会议表决。
明示承办与办理环节
-/
def check_b2672f70f034_48 : Rule :=
  ⟨"法制委员会根据常务委员会的审议意见进行统一审议后，提出审议结果报告和法规草案表决稿，再", false, .meeting, "常务委员会主任会议", .decision, "决定提请常务委员会全体会议表决"⟩
theorem rule_b2672f70f034_48 (e : Evidence) :
    review check_b2672f70f034_48 e = .matched ↔ confirmed check_b2672f70f034_48 e :=
  matched_iff check_b2672f70f034_48 e
example : tests check_b2672f70f034_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
