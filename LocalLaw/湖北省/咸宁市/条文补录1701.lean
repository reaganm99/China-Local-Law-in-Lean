import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十三条（节选）　古桂花树主管部门应当加强对古桂花树保护情况的检查，
加强工作
-/
def check_1d395759dc42_13 : Rule := ⟨"古桂花树主管部门", .strengthen, "对古桂花树保护情况的检查"⟩
theorem rule_1d395759dc42_13 (e : Evidence) :
    review check_1d395759dc42_13 e = .missing ↔ gap check_1d395759dc42_13 e :=
  gap_iff check_1d395759dc42_13 e
example : tests check_1d395759dc42_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织对地热资源的自然赋存状况、地质条件和开发利用现状进行普查和综合评价。
组织活动
-/
def check_78057e6cea68_9 : Rule := ⟨"市、县（市、区）人民政府", .organize, "对地热资源的自然赋存状况、地质条件和开发利用现状进行普查和综合评价"⟩
theorem rule_78057e6cea68_9 (e : Evidence) :
    review check_78057e6cea68_9 e = .missing ↔ gap check_78057e6cea68_9 e :=
  gap_iff check_78057e6cea68_9 e
example : tests check_78057e6cea68_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当开展山体保护的宣传教育。
开展活动
-/
def check_a8a6ce332521_8 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他组织", .conduct, "山体保护的宣传教育"⟩
theorem rule_a8a6ce332521_8 (e : Evidence) :
    review check_a8a6ce332521_8 e = .missing ↔ gap check_a8a6ce332521_8 e :=
  gap_iff check_a8a6ce332521_8 e
example : tests check_a8a6ce332521_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市管理工作的统一领导，
加强工作
-/
def check_750efd66a66d_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市管理工作的统一领导"⟩
theorem rule_750efd66a66d_4 (e : Evidence) :
    review check_750efd66a66d_4 e = .missing ↔ gap check_750efd66a66d_4 e :=
  gap_iff check_750efd66a66d_4 e
example : tests check_750efd66a66d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十五条（节选）　管线维护单位应当加强日常巡查和维护，
加强工作
-/
def check_750efd66a66d_25 : Rule := ⟨"管线维护单位", .strengthen, "日常巡查和维护"⟩
theorem rule_750efd66a66d_25 (e : Evidence) :
    review check_750efd66a66d_25 e = .missing ↔ gap check_750efd66a66d_25 e :=
  gap_iff check_750efd66a66d_25 e
example : tests check_750efd66a66d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第四条（节选）　市、流域区（县）人民政府应当加强对淦河保护工作的领导，
加强工作
-/
def check_a89886fb643f_4 : Rule := ⟨"市、流域区（县）人民政府", .strengthen, "对淦河保护工作的领导"⟩
theorem rule_a89886fb643f_4 (e : Evidence) :
    review check_a89886fb643f_4 e = .missing ↔ gap check_a89886fb643f_4 e :=
  gap_iff check_a89886fb643f_4 e
example : tests check_a89886fb643f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十八条（节选）　市、流域区（县）人民政府应当加强淦河流域自然资源和文化遗产的保护，
加强工作
-/
def check_a89886fb643f_28 : Rule := ⟨"市、流域区（县）人民政府", .strengthen, "淦河流域自然资源和文化遗产的保护"⟩
theorem rule_a89886fb643f_28 (e : Evidence) :
    review check_a89886fb643f_28 e = .missing ↔ gap check_a89886fb643f_28 e :=
  gap_iff check_a89886fb643f_28 e
example : tests check_a89886fb643f_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十四条（节选）　市、流域县（市、区）人民政府应当加强西凉湖内源污染治理，
加强工作
-/
def check_d9d13e4a2565_14 : Rule := ⟨"市、流域县（市、区）人民政府", .strengthen, "西凉湖内源污染治理"⟩
theorem rule_d9d13e4a2565_14 (e : Evidence) :
    review check_d9d13e4a2565_14 e = .missing ↔ gap check_d9d13e4a2565_14 e :=
  gap_iff check_d9d13e4a2565_14 e
example : tests check_d9d13e4a2565_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十六条（节选）　市、流域县（市）人民政府应当加强陆水水域岸线资源的保护与利用，
加强工作
-/
def check_4f9ed77475b2_36 : Rule := ⟨"市、流域县（市）人民政府", .strengthen, "陆水水域岸线资源的保护与利用"⟩
theorem rule_4f9ed77475b2_36 (e : Evidence) :
    review check_4f9ed77475b2_36 e = .missing ↔ gap check_4f9ed77475b2_36 e :=
  gap_iff check_4f9ed77475b2_36 e
example : tests check_4f9ed77475b2_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十八条（节选）　市、流域县（市）人民政府及其有关部门应当加强水源涵养林的建设与保护，
加强工作
-/
def check_4f9ed77475b2_38 : Rule := ⟨"市、流域县（市）人民政府及其有关部门", .strengthen, "水源涵养林的建设与保护"⟩
theorem rule_4f9ed77475b2_38 (e : Evidence) :
    review check_4f9ed77475b2_38 e = .missing ↔ gap check_4f9ed77475b2_38 e :=
  gap_iff check_4f9ed77475b2_38 e
example : tests check_4f9ed77475b2_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
