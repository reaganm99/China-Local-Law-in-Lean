import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第九条（节选）　市、区（县）人民政府应当组织水行政、自然资源、生态环境等主管部门每五年开展一次地下水状况调查评价。
组织活动
-/
def check_ae5f29ab3957_9 : Rule := ⟨"市、区（县）人民政府", .organize, "水行政、自然资源、生态环境等主管部门每五年开展一次地下水状况调查评价"⟩
theorem rule_ae5f29ab3957_9 (e : Evidence) :
    review check_ae5f29ab3957_9 e = .missing ↔ gap check_ae5f29ab3957_9 e :=
  gap_iff check_ae5f29ab3957_9 e
example : tests check_ae5f29ab3957_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十条（节选）　市、区（县）人民政府有关部门应当开展地下水水量、水位、水质、水温等动态监测，
开展活动
-/
def check_ae5f29ab3957_10 : Rule := ⟨"市、区（县）人民政府有关部门", .conduct, "地下水水量、水位、水质、水温等动态监测"⟩
theorem rule_ae5f29ab3957_10 (e : Evidence) :
    review check_ae5f29ab3957_10 e = .missing ↔ gap check_ae5f29ab3957_10 e :=
  gap_iff check_ae5f29ab3957_10 e
example : tests check_ae5f29ab3957_10 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第四条（节选）　市、区（县）人民政府应当加强对城乡卫生管理工作的领导，
加强工作
-/
def check_e4f296a0cd49_4 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对城乡卫生管理工作的领导"⟩
theorem rule_e4f296a0cd49_4 (e : Evidence) :
    review check_e4f296a0cd49_4 e = .missing ↔ gap check_e4f296a0cd49_4 e :=
  gap_iff check_e4f296a0cd49_4 e
example : tests check_e4f296a0cd49_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第六条（节选）　市、区（县）人民政府住房和城乡建设和其他有关部门应当组织开展城乡环境卫生法律、法规和科学知识的宣传教育，
组织开展活动
-/
def check_e4f296a0cd49_6 : Rule := ⟨"市、区（县）人民政府住房和城乡建设和其他有关部门", .organizeConduct, "城乡环境卫生法律、法规和科学知识的宣传教育"⟩
theorem rule_e4f296a0cd49_6 (e : Evidence) :
    review check_e4f296a0cd49_6 e = .missing ↔ gap check_e4f296a0cd49_6 e :=
  gap_iff check_e4f296a0cd49_6 e
example : tests check_e4f296a0cd49_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第八条（节选）　市、区（县）人民政府、有关部门应当加强防风林建设与维护，
加强工作
-/
def check_afc1b4cfc2f7_8 : Rule := ⟨"市、区（县）人民政府、有关部门", .strengthen, "防风林建设与维护"⟩
theorem rule_afc1b4cfc2f7_8 (e : Evidence) :
    review check_afc1b4cfc2f7_8 e = .missing ↔ gap check_afc1b4cfc2f7_8 e :=
  gap_iff check_afc1b4cfc2f7_8 e
example : tests check_afc1b4cfc2f7_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第六条（节选）　市、高昌区人民政府及有关部门应当加强艾丁湖湿地保护和绿色发展的宣传教育。
加强工作
-/
def check_32a54ee923d0_6 : Rule := ⟨"市、高昌区人民政府及有关部门", .strengthen, "艾丁湖湿地保护和绿色发展的宣传教育"⟩
theorem rule_32a54ee923d0_6 (e : Evidence) :
    review check_32a54ee923d0_6 e = .missing ↔ gap check_32a54ee923d0_6 e :=
  gap_iff check_32a54ee923d0_6 e
example : tests check_32a54ee923d0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十三条（节选）　市、区（县）人民政府应当加强吐鲁番葡萄干品牌建设，
加强工作
-/
def check_c22d4a6dd07b_23 : Rule := ⟨"市、区（县）人民政府", .strengthen, "吐鲁番葡萄干品牌建设"⟩
theorem rule_c22d4a6dd07b_23 (e : Evidence) :
    review check_c22d4a6dd07b_23 e = .missing ↔ gap check_c22d4a6dd07b_23 e :=
  gap_iff check_c22d4a6dd07b_23 e
example : tests check_c22d4a6dd07b_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
