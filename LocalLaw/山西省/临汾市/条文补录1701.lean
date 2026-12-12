import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强体育设施建设和管理工作的领导；
加强工作
-/
def check_b331c9de7f92_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "体育设施建设和管理工作的领导"⟩
theorem rule_b331c9de7f92_5 (e : Evidence) :
    review check_b331c9de7f92_5 e = .missing ↔ gap check_b331c9de7f92_5 e :=
  gap_iff check_b331c9de7f92_5 e
example : tests check_b331c9de7f92_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对农村环境卫生综合治理工作的组织领导，
加强工作
-/
def check_d2161f2e7789_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对农村环境卫生综合治理工作的组织领导"⟩
theorem rule_d2161f2e7789_4 (e : Evidence) :
    review check_d2161f2e7789_4 e = .missing ↔ gap check_d2161f2e7789_4 e :=
  gap_iff check_d2161f2e7789_4 e
example : tests check_d2161f2e7789_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当开展依法养犬、文明养犬、狂犬病防治等宣传教育。
开展活动
-/
def check_35e55a0b33be_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .conduct, "依法养犬、文明养犬、狂犬病防治等宣传教育"⟩
theorem rule_35e55a0b33be_7 (e : Evidence) :
    review check_35e55a0b33be_7 e = .missing ↔ gap check_35e55a0b33be_7 e :=
  gap_iff check_35e55a0b33be_7 e
example : tests check_35e55a0b33be_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对本行政区域内建筑工程施工扬尘污染防治工作的领导，
加强工作
-/
def check_d3f127b8f70e_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内建筑工程施工扬尘污染防治工作的领导"⟩
theorem rule_d3f127b8f70e_5 (e : Evidence) :
    review check_d3f127b8f70e_5 e = .missing ↔ gap check_d3f127b8f70e_5 e :=
  gap_iff check_d3f127b8f70e_5 e
example : tests check_d3f127b8f70e_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当加强社会信用体系建设，
加强工作
-/
def check_f2d790909ac1_37 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "社会信用体系建设"⟩
theorem rule_f2d790909ac1_37 (e : Evidence) :
    review check_f2d790909ac1_37 e = .missing ↔ gap check_f2d790909ac1_37 e :=
  gap_iff check_f2d790909ac1_37 e
example : tests check_f2d790909ac1_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十九条（节选）　市、县（市、区）精神文明建设工作机构应当组织开展社会主义核心价值观教育和公民道德教育，
组织开展活动
-/
def check_f2d790909ac1_39 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", .organizeConduct, "社会主义核心价值观教育和公民道德教育"⟩
theorem rule_f2d790909ac1_39 (e : Evidence) :
    review check_f2d790909ac1_39 e = .missing ↔ gap check_f2d790909ac1_39 e :=
  gap_iff check_f2d790909ac1_39 e
example : tests check_f2d790909ac1_39 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对旅游资源保护和开发工作的组织领导，
加强工作
-/
def check_02a3183be6c9_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对旅游资源保护和开发工作的组织领导"⟩
theorem rule_02a3183be6c9_4 (e : Evidence) :
    review check_02a3183be6c9_4 e = .missing ↔ gap check_02a3183be6c9_4 e :=
  gap_iff check_02a3183be6c9_4 e
example : tests check_02a3183be6c9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第二十条（节选）　市、区域内县级人民政府应当加强湿地保护，
加强工作
-/
def check_0653bb47e2a6_20 : Rule := ⟨"市、区域内县级人民政府", .strengthen, "湿地保护"⟩
theorem rule_0653bb47e2a6_20 (e : Evidence) :
    review check_0653bb47e2a6_20 e = .missing ↔ gap check_0653bb47e2a6_20 e :=
  gap_iff check_0653bb47e2a6_20 e
example : tests check_0653bb47e2a6_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四十五条（节选）　市、区域内县级人民政府及其有关部门应当加强晋西太德塬生态保护的宣传教育。
加强工作
-/
def check_0653bb47e2a6_45 : Rule := ⟨"市、区域内县级人民政府及其有关部门", .strengthen, "晋西太德塬生态保护的宣传教育"⟩
theorem rule_0653bb47e2a6_45 (e : Evidence) :
    review check_0653bb47e2a6_45 e = .missing ↔ gap check_0653bb47e2a6_45 e :=
  gap_iff check_0653bb47e2a6_45 e
example : tests check_0653bb47e2a6_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强城乡配套输配电线路和燃气管网建设，
加强工作
-/
def check_80641606b31d_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城乡配套输配电线路和燃气管网建设"⟩
theorem rule_80641606b31d_21 (e : Evidence) :
    review check_80641606b31d_21 e = .missing ↔ gap check_80641606b31d_21 e :=
  gap_iff check_80641606b31d_21 e
example : tests check_80641606b31d_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织编制饮用水水源保护总体规划和重点饮用水水源保护详细规划，
组织活动
-/
def check_95c4083e6d74_9 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制饮用水水源保护总体规划和重点饮用水水源保护详细规划"⟩
theorem rule_95c4083e6d74_9 (e : Evidence) :
    review check_95c4083e6d74_9 e = .missing ↔ gap check_95c4083e6d74_9 e :=
  gap_iff check_95c4083e6d74_9 e
example : tests check_95c4083e6d74_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
