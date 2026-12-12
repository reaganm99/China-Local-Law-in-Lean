import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十条（节选）　市人民政府应当建立保护名录，
建立或设立事项
-/
def check_6327cbbf263b_10 : Rule := ⟨.establish, "市人民政府", "保护名录"⟩
theorem rule_6327cbbf263b_10 (e : Evidence) :
    review check_6327cbbf263b_10 e = .missing ↔ gap check_6327cbbf263b_10 e :=
  gap_iff check_6327cbbf263b_10 e
example : tests check_6327cbbf263b_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立移民补偿和安置等工作机制，
建立或设立事项
-/
def check_6c24c17b7428_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "移民补偿和安置等工作机制"⟩
theorem rule_6c24c17b7428_17 (e : Evidence) :
    review check_6c24c17b7428_17 e = .missing ↔ gap check_6c24c17b7428_17 e :=
  gap_iff check_6c24c17b7428_17 e
example : tests check_6c24c17b7428_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四十条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_0cdb35d78054_40 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_0cdb35d78054_40 (e : Evidence) :
    review check_0cdb35d78054_40 e = .missing ↔ gap check_0cdb35d78054_40 e :=
  gap_iff check_0cdb35d78054_40 e
example : tests check_0cdb35d78054_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第二十三条（节选）　市、县（市、区）人民政府农业农村部门应当建立农村宅基地统计调查制度，
建立或设立事项
-/
def check_381442d90b91_23 : Rule := ⟨.establish, "市、县（市、区）人民政府农业农村部门", "农村宅基地统计调查制度"⟩
theorem rule_381442d90b91_23 (e : Evidence) :
    review check_381442d90b91_23 e = .missing ↔ gap check_381442d90b91_23 e :=
  gap_iff check_381442d90b91_23 e
example : tests check_381442d90b91_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第二十六条（节选）　市、县（市、区）人民政府农业农村、自然资源和规划、住房和城乡建设部门和乡镇人民政府应当建立村民违法建房举报制度，
建立或设立事项
-/
def check_381442d90b91_26 : Rule := ⟨.establish, "市、县（市、区）人民政府农业农村、自然资源和规划、住房和城乡建设部门和乡镇人民政府", "村民违法建房举报制度"⟩
theorem rule_381442d90b91_26 (e : Evidence) :
    review check_381442d90b91_26 e = .missing ↔ gap check_381442d90b91_26 e :=
  gap_iff check_381442d90b91_26 e
example : tests check_381442d90b91_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立村民住房建设管理考核制度，
建立或设立事项
-/
def check_381442d90b91_27 : Rule := ⟨.establish, "市、县（市、区）人民政府", "村民住房建设管理考核制度"⟩
theorem rule_381442d90b91_27 (e : Evidence) :
    review check_381442d90b91_27 e = .missing ↔ gap check_381442d90b91_27 e :=
  gap_iff check_381442d90b91_27 e
example : tests check_381442d90b91_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第二十二条（节选）　市、区自然资源和规划、林业、水利、城市管理和综合执法、生态环境和其他相关行政主管部门应当建立联合巡查制度，
建立或设立事项
-/
def check_0a46cba3cfdc_22 : Rule := ⟨.establish, "市、区自然资源和规划、林业、水利、城市管理和综合执法、生态环境和其他相关行政主管部门", "联合巡查制度"⟩
theorem rule_0a46cba3cfdc_22 (e : Evidence) :
    review check_0a46cba3cfdc_22 e = .missing ↔ gap check_0a46cba3cfdc_22 e :=
  gap_iff check_0a46cba3cfdc_22 e
example : tests check_0a46cba3cfdc_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第七条（节选）　市人民政府应当制定扬尘污染防治总体方案，
制定文件
-/
def check_0aa6eda68f80_7 : Rule := ⟨.formulate, "市人民政府", "扬尘污染防治总体方案"⟩
theorem rule_0aa6eda68f80_7 (e : Evidence) :
    review check_0aa6eda68f80_7 e = .missing ↔ gap check_0aa6eda68f80_7 e :=
  gap_iff check_0aa6eda68f80_7 e
example : tests check_0aa6eda68f80_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应当完善文明行为促进的相关工作机制和制度，
健全或完善事项
-/
def check_b11a3c6d4e53_18 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "文明行为促进的相关工作机制和制度"⟩
theorem rule_b11a3c6d4e53_18 (e : Evidence) :
    review check_b11a3c6d4e53_18 e = .missing ↔ gap check_b11a3c6d4e53_18 e :=
  gap_iff check_b11a3c6d4e53_18 e
example : tests check_b11a3c6d4e53_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第二十条（节选）　有关行政执法部门应当完善信息共享、案件移送、证据互认机制，
健全或完善事项
-/
def check_b11a3c6d4e53_20 : Rule := ⟨.improve, "有关行政执法部门", "信息共享、案件移送、证据互认机制"⟩
theorem rule_b11a3c6d4e53_20 (e : Evidence) :
    review check_b11a3c6d4e53_20 e = .missing ↔ gap check_b11a3c6d4e53_20 e :=
  gap_iff check_b11a3c6d4e53_20 e
example : tests check_b11a3c6d4e53_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
