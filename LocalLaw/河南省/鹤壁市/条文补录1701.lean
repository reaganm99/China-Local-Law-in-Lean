import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十七条（节选）　市、卫河流域县级人民政府应当组织对卫河流域内河流水质不达标的河段进行治理和生态修复。
组织活动
-/
def check_856b8d6d6417_27 : Rule := ⟨"市、卫河流域县级人民政府", .organize, "对卫河流域内河流水质不达标的河段进行治理和生态修复"⟩
theorem rule_856b8d6d6417_27 (e : Evidence) :
    review check_856b8d6d6417_27 e = .missing ↔ gap check_856b8d6d6417_27 e :=
  gap_iff check_856b8d6d6417_27 e
example : tests check_856b8d6d6417_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第三十五条（节选）　市、卫河流域县级人民政府和海河水利委员会及其所属管理机构应当加强卫河干流及其淇河、共产主义渠等支流泥沙治理力度，
加强工作
-/
def check_856b8d6d6417_35 : Rule := ⟨"市、卫河流域县级人民政府和海河水利委员会及其所属管理机构", .strengthen, "卫河干流及其淇河、共产主义渠等支流泥沙治理力度"⟩
theorem rule_856b8d6d6417_35 (e : Evidence) :
    review check_856b8d6d6417_35 e = .missing ↔ gap check_856b8d6d6417_35 e :=
  gap_iff check_856b8d6d6417_35 e
example : tests check_856b8d6d6417_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十三条（节选）　市、县（区）人民政府及其住房和城乡建设、水行政、发展改革、工业和信息化等主管部门应当加强再生水利用推广工作。
加强工作
-/
def check_dbaa281283b3_13 : Rule := ⟨"市、县（区）人民政府及其住房和城乡建设、水行政、发展改革、工业和信息化等主管部门", .strengthen, "再生水利用推广工作"⟩
theorem rule_dbaa281283b3_13 (e : Evidence) :
    review check_dbaa281283b3_13 e = .missing ↔ gap check_dbaa281283b3_13 e :=
  gap_iff check_dbaa281283b3_13 e
example : tests check_dbaa281283b3_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十七条（节选）　市、县（区）人民政府应当加强南水北调中线工程、引黄工程和其他重要地表水水源工程及其设施建设，
加强工作
-/
def check_dbaa281283b3_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "南水北调中线工程、引黄工程和其他重要地表水水源工程及其设施建设"⟩
theorem rule_dbaa281283b3_17 (e : Evidence) :
    review check_dbaa281283b3_17 e = .missing ↔ gap check_dbaa281283b3_17 e :=
  gap_iff check_dbaa281283b3_17 e
example : tests check_dbaa281283b3_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十二条（节选）　市人民代表大会常务委员会工作机构、办事机构应当加强立法宣传工作，
加强工作
-/
def check_5839faa4836e_12 : Rule := ⟨"市人民代表大会常务委员会工作机构、办事机构", .strengthen, "立法宣传工作"⟩
theorem rule_5839faa4836e_12 (e : Evidence) :
    review check_5839faa4836e_12 e = .missing ↔ gap check_5839faa4836e_12 e :=
  gap_iff check_5839faa4836e_12 e
example : tests check_5839faa4836e_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十条（节选）　市、县（区）人民政府应当加强节能服务体系建设，
加强工作
-/
def check_815670e9a2aa_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "节能服务体系建设"⟩
theorem rule_815670e9a2aa_20 (e : Evidence) :
    review check_815670e9a2aa_20 e = .missing ↔ gap check_815670e9a2aa_20 e :=
  gap_iff check_815670e9a2aa_20 e
example : tests check_815670e9a2aa_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第十一条（节选）　浚县人民政府住房城乡建设、文物、旅游等主管部门以及浚县古城保护管理机构应当开展古城保护宣传教育活动，
开展活动
-/
def check_a41118621cb2_11 : Rule := ⟨"浚县人民政府住房城乡建设、文物、旅游等主管部门以及浚县古城保护管理机构", .conduct, "古城保护宣传教育活动"⟩
theorem rule_a41118621cb2_11 (e : Evidence) :
    review check_a41118621cb2_11 e = .missing ↔ gap check_a41118621cb2_11 e :=
  gap_iff check_a41118621cb2_11 e
example : tests check_a41118621cb2_11 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第八条（节选）　市、县（区）人民政府有关部门应当开展淇河保护宣传教育活动。
开展活动
-/
def check_b57c8a14ed80_8 : Rule := ⟨"市、县（区）人民政府有关部门", .conduct, "淇河保护宣传教育活动"⟩
theorem rule_b57c8a14ed80_8 (e : Evidence) :
    review check_b57c8a14ed80_8 e = .missing ↔ gap check_b57c8a14ed80_8 e :=
  gap_iff check_b57c8a14ed80_8 e
example : tests check_b57c8a14ed80_8 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第二十一条（节选）　市、县（区）人民政府文物主管部门应当加强辛村遗址、大赉店遗址、刘庄遗址、赵南长城、双塔寺等文物保护单位的管理。
加强工作
-/
def check_b57c8a14ed80_21 : Rule := ⟨"市、县（区）人民政府文物主管部门", .strengthen, "辛村遗址、大赉店遗址、刘庄遗址、赵南长城、双塔寺等文物保护单位的管理"⟩
theorem rule_b57c8a14ed80_21 (e : Evidence) :
    review check_b57c8a14ed80_21 e = .missing ↔ gap check_b57c8a14ed80_21 e :=
  gap_iff check_b57c8a14ed80_21 e
example : tests check_b57c8a14ed80_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第五条（节选）　市、县、区人民政府应当加强对本行政区域内电动自行车管理工作的领导，
加强工作
-/
def check_9360361b7127_5 : Rule := ⟨"市、县、区人民政府", .strengthen, "对本行政区域内电动自行车管理工作的领导"⟩
theorem rule_9360361b7127_5 (e : Evidence) :
    review check_9360361b7127_5 e = .missing ↔ gap check_9360361b7127_5 e :=
  gap_iff check_9360361b7127_5 e
example : tests check_9360361b7127_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第十七条（节选）　学校应当加强日常安全管理，
加强工作
-/
def check_5b8ddd52f0e3_17 : Rule := ⟨"学校", .strengthen, "日常安全管理"⟩
theorem rule_5b8ddd52f0e3_17 (e : Evidence) :
    review check_5b8ddd52f0e3_17 e = .missing ↔ gap check_5b8ddd52f0e3_17 e :=
  gap_iff check_5b8ddd52f0e3_17 e
example : tests check_5b8ddd52f0e3_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
