import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第六十条（节选）　市人民代表大会常务委员会、市人民政府应当加强立法队伍专业化建设，
加强工作
-/
def check_b6c931c2d55c_60 : Rule := ⟨"市人民代表大会常务委员会、市人民政府", .strengthen, "立法队伍专业化建设"⟩
theorem rule_b6c931c2d55c_60 (e : Evidence) :
    review check_b6c931c2d55c_60 e = .missing ↔ gap check_b6c931c2d55c_60 e :=
  gap_iff check_b6c931c2d55c_60 e
example : tests check_b6c931c2d55c_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当加强营商环境法律法规、政策措施的宣传，
加强工作
-/
def check_d8e580e6f49d_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "营商环境法律法规、政策措施的宣传"⟩
theorem rule_d8e580e6f49d_7 (e : Evidence) :
    review check_d8e580e6f49d_7 e = .missing ↔ gap check_d8e580e6f49d_7 e :=
  gap_iff check_d8e580e6f49d_7 e
example : tests check_d8e580e6f49d_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强服务型政府建设，
加强工作
-/
def check_d8e580e6f49d_23 : Rule := ⟨"市、县（区）人民政府", .strengthen, "服务型政府建设"⟩
theorem rule_d8e580e6f49d_23 (e : Evidence) :
    review check_d8e580e6f49d_23 e = .missing ↔ gap check_d8e580e6f49d_23 e :=
  gap_iff check_d8e580e6f49d_23 e
example : tests check_d8e580e6f49d_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十七条（节选）　市、县（区）人民政府及其有关部门应当加强社会信用体系建设，
加强工作
-/
def check_d8e580e6f49d_37 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "社会信用体系建设"⟩
theorem rule_d8e580e6f49d_37 (e : Evidence) :
    review check_d8e580e6f49d_37 e = .missing ↔ gap check_d8e580e6f49d_37 e :=
  gap_iff check_d8e580e6f49d_37 e
example : tests check_d8e580e6f49d_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门应当加强对可能危及剑门蜀道安全的自然灾害的风险防控，
加强工作
-/
def check_d683bfa29475_19 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对可能危及剑门蜀道安全的自然灾害的风险防控"⟩
theorem rule_d683bfa29475_19 (e : Evidence) :
    review check_d683bfa29475_19 e = .missing ↔ gap check_d683bfa29475_19 e :=
  gap_iff check_d683bfa29475_19 e
example : tests check_d683bfa29475_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十四条（节选）　市、县（区）人民政府有关部门应当加强剑门蜀道档案资料的收集整理研究工作，
加强工作
-/
def check_d683bfa29475_24 : Rule := ⟨"市、县（区）人民政府有关部门", .strengthen, "剑门蜀道档案资料的收集整理研究工作"⟩
theorem rule_d683bfa29475_24 (e : Evidence) :
    review check_d683bfa29475_24 e = .missing ↔ gap check_d683bfa29475_24 e :=
  gap_iff check_d683bfa29475_24 e
example : tests check_d683bfa29475_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第三十三条（节选）　市、县（区）人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_861956b7227f_33 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_861956b7227f_33 (e : Evidence) :
    review check_861956b7227f_33 e = .missing ↔ gap check_861956b7227f_33 e :=
  gap_iff check_861956b7227f_33 e
example : tests check_861956b7227f_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二十七条（节选）　市、县（区）人民政府住房城乡建设、水利、交通运输等相关主管部门应当加强海绵城市建设工程质量监督，
加强工作
-/
def check_f0810309e45a_27 : Rule := ⟨"市、县（区）人民政府住房城乡建设、水利、交通运输等相关主管部门", .strengthen, "海绵城市建设工程质量监督"⟩
theorem rule_f0810309e45a_27 (e : Evidence) :
    review check_f0810309e45a_27 e = .missing ↔ gap check_f0810309e45a_27 e :=
  gap_iff check_f0810309e45a_27 e
example : tests check_f0810309e45a_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
