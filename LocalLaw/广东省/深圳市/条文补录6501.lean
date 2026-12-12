import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十二条（节选）　预安排方案经常务委员会审查同意后，由市人民政府组织实施。
明示承办与办理环节
-/
def check_4900fe93bf39_22 : Rule :=
  ⟨"预安排方案经常务委员会审查同意后，", false, .government, "市人民政府", .operation, "组织实施"⟩
theorem rule_4900fe93bf39_22 (e : Evidence) :
    review check_4900fe93bf39_22 e = .matched ↔ confirmed check_4900fe93bf39_22 e :=
  matched_iff check_4900fe93bf39_22 e
example : tests check_4900fe93bf39_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三十五条（节选）　本条例规定的公示、调查、宪法和法律考试、拟任职前发言、宪法宣誓、颁发任命书等工作,由主任会议制定具体实施办法。
明示承办与办理环节
-/
def check_35651e14deb9_35 : Rule :=
  ⟨"本条例规定的公示、调查、宪法和法律考试、拟任职前发言、宪法宣誓、颁发任命书等工作,", false, .meeting, "主任会议", .drafting, "制定具体实施办法"⟩
theorem rule_35651e14deb9_35 (e : Evidence) :
    review check_35651e14deb9_35 e = .matched ↔ confirmed check_35651e14deb9_35 e :=
  matched_iff check_35651e14deb9_35 e
example : tests check_35651e14deb9_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第九条（节选）　烈性犬的具体品种，由畜牧兽医行政管理部门确定，
明示承办与办理环节
-/
def check_34e6d804f432_9 : Rule :=
  ⟨"烈性犬的具体品种，", false, .department, "畜牧兽医行政管理部门", .decision, "确定"⟩
theorem rule_34e6d804f432_9 (e : Evidence) :
    review check_34e6d804f432_9 e = .matched ↔ confirmed check_34e6d804f432_9 e :=
  matched_iff check_34e6d804f432_9 e
example : tests check_34e6d804f432_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十四条（节选）　法规案经常务委员会会议三次审议后，主任会议决定暂不交付表决，需要继续审议的，法制委员会再次审议后提出法规草案修改稿和修改说明，由主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_eed50226ea34_44 : Rule :=
  ⟨"法规案经常务委员会会议三次审议后，主任会议决定暂不交付表决，需要继续审议的，法制委员会再次审议后提出法规草案修改稿和修改说明，", false, .meeting, "主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_eed50226ea34_44 (e : Evidence) :
    review check_eed50226ea34_44 e = .matched ↔ confirmed check_eed50226ea34_44 e :=
  matched_iff check_eed50226ea34_44 e
example : tests check_eed50226ea34_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第七十九条（节选）　本条例规定的有关责令停业整顿、降低资质等级、吊销资质证书的处罚，由颁发证书的部门依法决定；
明示承办与办理环节
-/
def check_0fff5969e256_79 : Rule :=
  ⟨"本条例规定的有关责令停业整顿、降低资质等级、吊销资质证书的处罚，", false, .department, "颁发证书的部门", .decision, "依法决定"⟩
theorem rule_0fff5969e256_79 (e : Evidence) :
    review check_0fff5969e256_79 e = .matched ↔ confirmed check_0fff5969e256_79 e :=
  matched_iff check_0fff5969e256_79 e
example : tests check_0fff5969e256_79 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第二十条（节选）　法律援助机构之间对案件受理发生争议的，由共同的上一级司法行政部门指定受理。
明示承办与办理环节
-/
def check_f5ff2b8418a7_20 : Rule :=
  ⟨"法律援助机构之间对案件受理发生争议的，", false, .department, "共同的上一级司法行政部门", .decision, "指定受理"⟩
theorem rule_f5ff2b8418a7_20 (e : Evidence) :
    review check_f5ff2b8418a7_20 e = .matched ↔ confirmed check_f5ff2b8418a7_20 e :=
  matched_iff check_f5ff2b8418a7_20 e
example : tests check_f5ff2b8418a7_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十三条（节选）　职业训练机构违反本条例第十五条规定，超过价格主管部门核定的项目和标准收费的，由劳动部门责令退还所超收的费用，
明示承办与办理环节
-/
def check_7dfff63d680e_33 : Rule :=
  ⟨"职业训练机构违反本条例第十五条规定，超过价格主管部门核定的项目和标准收费的，", false, .department, "劳动部门", .order, "责令退还所超收的费用"⟩
theorem rule_7dfff63d680e_33 (e : Evidence) :
    review check_7dfff63d680e_33 e = .matched ↔ confirmed check_7dfff63d680e_33 e :=
  matched_iff check_7dfff63d680e_33 e
example : tests check_7dfff63d680e_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十六条（节选）　违反本条例第二十一条规定，从事收费性职业训练活动的，由劳动部门责令退还，
明示承办与办理环节
-/
def check_7dfff63d680e_36 : Rule :=
  ⟨"违反本条例第二十一条规定，从事收费性职业训练活动的，", false, .department, "劳动部门", .order, "责令退还"⟩
theorem rule_7dfff63d680e_36 (e : Evidence) :
    review check_7dfff63d680e_36 e = .matched ↔ confirmed check_7dfff63d680e_36 e :=
  matched_iff check_7dfff63d680e_36 e
example : tests check_7dfff63d680e_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第四十九条（节选）　违反本条例第十条规定，废物排放可能对环境造成污染和破坏的企业，不执行资源综合利用工程与主体工程同时设计、同时施工、同时投产的，由主管部门责令建设单位限期改正，
明示承办与办理环节
-/
def check_b8df6aa54308_49 : Rule :=
  ⟨"违反本条例第十条规定，废物排放可能对环境造成污染和破坏的企业，不执行资源综合利用工程与主体工程同时设计、同时施工、同时投产的，", false, .department, "主管部门", .order, "责令建设单位限期改正"⟩
theorem rule_b8df6aa54308_49 (e : Evidence) :
    review check_b8df6aa54308_49 e = .matched ↔ confirmed check_b8df6aa54308_49 e :=
  matched_iff check_b8df6aa54308_49 e
example : tests check_b8df6aa54308_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
