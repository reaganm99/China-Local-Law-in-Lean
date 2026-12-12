import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第七条（节选）　市、县（市）区人民政府应当加强人才工作者队伍建设，
加强工作
-/
def check_cb17a89e187d_7 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "人才工作者队伍建设"⟩
theorem rule_cb17a89e187d_7 (e : Evidence) :
    review check_cb17a89e187d_7 e = .missing ↔ gap check_cb17a89e187d_7 e :=
  gap_iff check_cb17a89e187d_7 e
example : tests check_cb17a89e187d_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对促进民营经济发展工作的领导，
加强工作
-/
def check_f29c50d73e8b_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对促进民营经济发展工作的领导"⟩
theorem rule_f29c50d73e8b_4 (e : Evidence) :
    review check_f29c50d73e8b_4 e = .missing ↔ gap check_f29c50d73e8b_4 e :=
  gap_iff check_f29c50d73e8b_4 e
example : tests check_f29c50d73e8b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十四条（节选）　各级人民政府及其有关部门应当加强对民营经济组织及其经营者创新创造等先进事迹的宣传报道，
加强工作
-/
def check_f29c50d73e8b_34 : Rule := ⟨"各级人民政府及其有关部门", .strengthen, "对民营经济组织及其经营者创新创造等先进事迹的宣传报道"⟩
theorem rule_f29c50d73e8b_34 (e : Evidence) :
    review check_f29c50d73e8b_34 e = .missing ↔ gap check_f29c50d73e8b_34 e :=
  gap_iff check_f29c50d73e8b_34 e
example : tests check_f29c50d73e8b_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对养老服务工作的领导，
加强工作
-/
def check_55da72512b7b_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对养老服务工作的领导"⟩
theorem rule_55da72512b7b_4 (e : Evidence) :
    review check_55da72512b7b_4 e = .missing ↔ gap check_55da72512b7b_4 e :=
  gap_iff check_55da72512b7b_4 e
example : tests check_55da72512b7b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第九条（节选）　市、县（市）区人民政府及其有关部门应当开展人口老龄化国情教育和生命教育，
开展活动
-/
def check_55da72512b7b_9 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .conduct, "人口老龄化国情教育和生命教育"⟩
theorem rule_55da72512b7b_9 (e : Evidence) :
    review check_55da72512b7b_9 e = .missing ↔ gap check_55da72512b7b_9 e :=
  gap_iff check_55da72512b7b_9 e
example : tests check_55da72512b7b_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十八条（节选）　供热单位应当加强供热设施运行情况的日常管理，
加强工作
-/
def check_1c75d3640d9e_28 : Rule := ⟨"供热单位", .strengthen, "供热设施运行情况的日常管理"⟩
theorem rule_1c75d3640d9e_28 (e : Evidence) :
    review check_1c75d3640d9e_28 e = .missing ↔ gap check_1c75d3640d9e_28 e :=
  gap_iff check_1c75d3640d9e_28 e
example : tests check_1c75d3640d9e_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_b26aa68bdaf5_3 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_b26aa68bdaf5_3 (e : Evidence) :
    review check_b26aa68bdaf5_3 e = .missing ↔ gap check_b26aa68bdaf5_3 e :=
  gap_iff check_b26aa68bdaf5_3 e
example : tests check_b26aa68bdaf5_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第七条（节选）　市、县（市）区人民政府应当组织气象主管机构和有关部门开展气象灾害普查，
组织活动
-/
def check_ecbdbed0905e_7 : Rule := ⟨"市、县（市）区人民政府", .organize, "气象主管机构和有关部门开展气象灾害普查"⟩
theorem rule_ecbdbed0905e_7 (e : Evidence) :
    review check_ecbdbed0905e_7 e = .missing ↔ gap check_ecbdbed0905e_7 e :=
  gap_iff check_ecbdbed0905e_7 e
example : tests check_ecbdbed0905e_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第八条（节选）　气象主管机构应当组织对城市规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证。
组织活动
-/
def check_ecbdbed0905e_8 : Rule := ⟨"气象主管机构", .organize, "对城市规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目进行气候可行性论证"⟩
theorem rule_ecbdbed0905e_8 (e : Evidence) :
    review check_ecbdbed0905e_8 e = .missing ↔ gap check_ecbdbed0905e_8 e :=
  gap_iff check_ecbdbed0905e_8 e
example : tests check_ecbdbed0905e_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对本行政区域内物业管理工作的领导，
加强工作
-/
def check_c3e7ee6c0924_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对本行政区域内物业管理工作的领导"⟩
theorem rule_c3e7ee6c0924_4 (e : Evidence) :
    review check_c3e7ee6c0924_4 e = .missing ↔ gap check_c3e7ee6c0924_4 e :=
  gap_iff check_c3e7ee6c0924_4 e
example : tests check_c3e7ee6c0924_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
