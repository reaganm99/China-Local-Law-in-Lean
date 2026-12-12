import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强对乡村生态旅游资源和特色历史风貌、文化民俗的保护，
加强工作
-/
def check_35e5170346a1_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对乡村生态旅游资源和特色历史风貌、文化民俗的保护"⟩
theorem rule_35e5170346a1_22 (e : Evidence) :
    review check_35e5170346a1_22 e = .missing ↔ gap check_35e5170346a1_22 e :=
  gap_iff check_35e5170346a1_22 e
example : tests check_35e5170346a1_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十条（节选）　市、县（市、区）人民政府及其有关部门应当加强对农村区域无号牌、无行驶证、无检验合格标志、无保险车辆的全面排查，
加强工作
-/
def check_909a72c6ec99_10 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对农村区域无号牌、无行驶证、无检验合格标志、无保险车辆的全面排查"⟩
theorem rule_909a72c6ec99_10 (e : Evidence) :
    review check_909a72c6ec99_10 e = .missing ↔ gap check_909a72c6ec99_10 e :=
  gap_iff check_909a72c6ec99_10 e
example : tests check_909a72c6ec99_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第八条（节选）　市、区人民政府有关部门应当加强城市管理工作的宣传，
加强工作
-/
def check_3bc1c66bd82d_8 : Rule := ⟨"市、区人民政府有关部门", .strengthen, "城市管理工作的宣传"⟩
theorem rule_3bc1c66bd82d_8 (e : Evidence) :
    review check_3bc1c66bd82d_8 e = .missing ↔ gap check_3bc1c66bd82d_8 e :=
  gap_iff check_3bc1c66bd82d_8 e
example : tests check_3bc1c66bd82d_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织城市规划行政主管部门和城市绿化行政主管部门共同编制城市绿地系统专项规划，
组织活动
-/
def check_4759872cec30_9 : Rule := ⟨"市、县（市、区）人民政府", .organize, "城市规划行政主管部门和城市绿化行政主管部门共同编制城市绿地系统专项规划"⟩
theorem rule_4759872cec30_9 (e : Evidence) :
    review check_4759872cec30_9 e = .missing ↔ gap check_4759872cec30_9 e :=
  gap_iff check_4759872cec30_9 e
example : tests check_4759872cec30_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第五条（节选）　白城市人民政府、大安市人民政府应当加强对旅游区管理工作的领导和统筹协调，
加强工作
-/
def check_84e558ed9ea2_5 : Rule := ⟨"白城市人民政府、大安市人民政府", .strengthen, "对旅游区管理工作的领导和统筹协调"⟩
theorem rule_84e558ed9ea2_5 (e : Evidence) :
    review check_84e558ed9ea2_5 e = .missing ↔ gap check_84e558ed9ea2_5 e :=
  gap_iff check_84e558ed9ea2_5 e
example : tests check_84e558ed9ea2_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强草原保护建设。
加强工作
-/
def check_d2b66277f2e8_13 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "草原保护建设"⟩
theorem rule_d2b66277f2e8_13 (e : Evidence) :
    review check_d2b66277f2e8_13 e = .missing ↔ gap check_d2b66277f2e8_13 e :=
  gap_iff check_d2b66277f2e8_13 e
example : tests check_d2b66277f2e8_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强草原水利、电力等基础设施建设，
加强工作
-/
def check_d2b66277f2e8_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "草原水利、电力等基础设施建设"⟩
theorem rule_d2b66277f2e8_14 (e : Evidence) :
    review check_d2b66277f2e8_14 e = .missing ↔ gap check_d2b66277f2e8_14 e :=
  gap_iff check_d2b66277f2e8_14 e
example : tests check_d2b66277f2e8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
