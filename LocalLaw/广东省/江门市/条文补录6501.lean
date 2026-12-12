import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第六条（节选）　保护资金使用和管理的具体办法由县级以上人民政府另行制定。
明示承办与办理环节
-/
def check_0e2108622560_6 : Rule :=
  ⟨"保护资金使用和管理的具体办法", false, .government, "县级以上人民政府", .drafting, "另行制定"⟩
theorem rule_0e2108622560_6 (e : Evidence) :
    review check_0e2108622560_6 e = .matched ↔ confirmed check_0e2108622560_6 e :=
  matched_iff check_0e2108622560_6 e
example : tests check_0e2108622560_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第二条（节选）　建成区以外实行城市化管理的区域范围，由县级人民政府划定并公布。
明示承办与办理环节
-/
def check_d5a316941c3b_2 : Rule :=
  ⟨"建成区以外实行城市化管理的区域范围，", false, .government, "县级人民政府", .decision, "划定并公布"⟩
theorem rule_d5a316941c3b_2 (e : Evidence) :
    review check_d5a316941c3b_2 e = .matched ↔ confirmed check_d5a316941c3b_2 e :=
  matched_iff check_d5a316941c3b_2 e
example : tests check_d5a316941c3b_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第六条（节选）　本条例规定的行政处罚，实施相对集中行政处罚的，依法由有关综合行政执法部门实施。
明示承办与办理环节
-/
def check_d5a316941c3b_6 : Rule :=
  ⟨"本条例规定的行政处罚，实施相对集中行政处罚的，依法", false, .department, "有关综合行政执法部门", .operation, "实施"⟩
theorem rule_d5a316941c3b_6 (e : Evidence) :
    review check_d5a316941c3b_6 e = .matched ↔ confirmed check_d5a316941c3b_6 e :=
  matched_iff check_d5a316941c3b_6 e
example : tests check_d5a316941c3b_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第二条（节选）　建成区以外实行城市化管理的区域范围，由县级人民政府划定并公布。
明示承办与办理环节
-/
def check_46c3ea00d35f_2 : Rule :=
  ⟨"建成区以外实行城市化管理的区域范围，", false, .government, "县级人民政府", .decision, "划定并公布"⟩
theorem rule_46c3ea00d35f_2 (e : Evidence) :
    review check_46c3ea00d35f_2 e = .matched ↔ confirmed check_46c3ea00d35f_2 e :=
  matched_iff check_46c3ea00d35f_2 e
example : tests check_46c3ea00d35f_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第三十条（节选）　本条例规定的行政处罚，实施相对集中行政处罚的，依法由有关综合行政执法部门实施。
明示承办与办理环节
-/
def check_46c3ea00d35f_30 : Rule :=
  ⟨"本条例规定的行政处罚，实施相对集中行政处罚的，依法", false, .department, "有关综合行政执法部门", .operation, "实施"⟩
theorem rule_46c3ea00d35f_30 (e : Evidence) :
    review check_46c3ea00d35f_30 e = .matched ↔ confirmed check_46c3ea00d35f_30 e :=
  matched_iff check_46c3ea00d35f_30 e
example : tests check_46c3ea00d35f_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第二十五条（节选）　本条例规定的行政处罚，实施相对集中行政处罚的，依法由有关综合行政执法部门实施。
明示承办与办理环节
-/
def check_9579775e6cac_25 : Rule :=
  ⟨"本条例规定的行政处罚，实施相对集中行政处罚的，依法", false, .department, "有关综合行政执法部门", .operation, "实施"⟩
theorem rule_9579775e6cac_25 (e : Evidence) :
    review check_9579775e6cac_25 e = .matched ↔ confirmed check_9579775e6cac_25 e :=
  matched_iff check_9579775e6cac_25 e
example : tests check_9579775e6cac_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二条（节选）　建成区以外实行城市化管理的区域范围，由县级人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_4b2525276af1_2 : Rule :=
  ⟨"建成区以外实行城市化管理的区域范围，", false, .government, "县级人民政府", .decision, "划定并向社会公布"⟩
theorem rule_4b2525276af1_2 (e : Evidence) :
    review check_4b2525276af1_2 e = .matched ↔ confirmed check_4b2525276af1_2 e :=
  matched_iff check_4b2525276af1_2 e
example : tests check_4b2525276af1_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第四十条（节选）　本条例规定的行政处罚，实施相对集中行政处罚的，依法由有关综合行政执法部门实施。
明示承办与办理环节
-/
def check_03891d383d89_40 : Rule :=
  ⟨"本条例规定的行政处罚，实施相对集中行政处罚的，依法", false, .department, "有关综合行政执法部门", .operation, "实施"⟩
theorem rule_03891d383d89_40 (e : Evidence) :
    review check_03891d383d89_40 e = .matched ↔ confirmed check_03891d383d89_40 e :=
  matched_iff check_03891d383d89_40 e
example : tests check_03891d383d89_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
