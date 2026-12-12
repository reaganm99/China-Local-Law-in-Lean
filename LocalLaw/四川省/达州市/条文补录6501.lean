import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十六条（节选）　立法规划草案和年度立法计划草案由主任会议通过，
明示承办与办理环节
-/
def check_3ff67212623f_16 : Rule :=
  ⟨"立法规划草案和年度立法计划草案", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_3ff67212623f_16 (e : Evidence) :
    review check_3ff67212623f_16 e = .matched ↔ confirmed check_3ff67212623f_16 e :=
  matched_iff check_3ff67212623f_16 e
example : tests check_3ff67212623f_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三十四条（节选）　市人民代表大会通过的地方性法规，经市人民代表大会常务委员会报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_3ff67212623f_34 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，经市人民代表大会常务委员会报请省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_3ff67212623f_34 (e : Evidence) :
    review check_3ff67212623f_34 e = .matched ↔ confirmed check_3ff67212623f_34 e :=
  matched_iff check_3ff67212623f_34 e
example : tests check_3ff67212623f_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十三条（节选）　法规案经一次常务委员会会议审议即交付表决的，由法制委员会提请主任会议决定。
明示承办与办理环节
-/
def check_3ff67212623f_43 : Rule :=
  ⟨"法规案经一次常务委员会会议审议即交付表决的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_3ff67212623f_43 (e : Evidence) :
    review check_3ff67212623f_43 e = .matched ↔ confirmed check_3ff67212623f_43 e :=
  matched_iff check_3ff67212623f_43 e
example : tests check_3ff67212623f_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五十七条（节选）　常务委员会通过的地方性法规，经市人民代表大会常务委员会报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_3ff67212623f_57 : Rule :=
  ⟨"常务委员会通过的地方性法规，经市人民代表大会常务委员会报请省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_3ff67212623f_57 (e : Evidence) :
    review check_3ff67212623f_57 e = .matched ↔ confirmed check_3ff67212623f_57 e :=
  matched_iff check_3ff67212623f_57 e
example : tests check_3ff67212623f_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十三条（节选）　市、县级人民政府应当统一企业登记档案管理机构，由承担市场主体登记管理权限的部门统一管理企业登记档案，
明示承办与办理环节
-/
def check_3940ffaaecd4_23 : Rule :=
  ⟨"市、县级人民政府应当统一企业登记档案管理机构，", false, .department, "承担市场主体登记管理权限的部门", .operation, "统一管理企业登记档案"⟩
theorem rule_3940ffaaecd4_23 (e : Evidence) :
    review check_3940ffaaecd4_23 e = .matched ↔ confirmed check_3940ffaaecd4_23 e :=
  matched_iff check_3940ffaaecd4_23 e
example : tests check_3940ffaaecd4_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十二条（节选）　列入巴遗址遗迹保护名录的遗址遗迹，其保护范围由市级人民政府划定并公布。
明示承办与办理环节
-/
def check_0938bb995836_12 : Rule :=
  ⟨"列入巴遗址遗迹保护名录的遗址遗迹，其保护范围", false, .government, "市级人民政府", .decision, "划定并公布"⟩
theorem rule_0938bb995836_12 (e : Evidence) :
    review check_0938bb995836_12 e = .matched ↔ confirmed check_0938bb995836_12 e :=
  matched_iff check_0938bb995836_12 e
example : tests check_0938bb995836_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十一条（节选）　对乡、村规划区内的违法建设，由查处机关责令停止建设、限期改正；
明示承办与办理环节
-/
def check_6ac9d1651f08_21 : Rule :=
  ⟨"对乡、村规划区内的违法建设，", false, .body, "查处机关", .order, "责令停止建设、限期改正"⟩
theorem rule_6ac9d1651f08_21 (e : Evidence) :
    review check_6ac9d1651f08_21 e = .matched ↔ confirmed check_6ac9d1651f08_21 e :=
  matched_iff check_6ac9d1651f08_21 e
example : tests check_6ac9d1651f08_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
