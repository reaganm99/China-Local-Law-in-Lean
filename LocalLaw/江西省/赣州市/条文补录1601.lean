import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十五条（节选）　县级人民政府对纳入保护名录的赣南客家围屋应当建立记录档案，
建立或设立事项
-/
def check_c6344acd3aa4_15 : Rule := ⟨.establish, "县级人民政府对纳入保护名录的赣南客家围屋", "记录档案"⟩
theorem rule_c6344acd3aa4_15 (e : Evidence) :
    review check_c6344acd3aa4_15 e = .missing ↔ gap check_c6344acd3aa4_15 e :=
  gap_iff check_c6344acd3aa4_15 e
example : tests check_c6344acd3aa4_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十一条（节选）　市、县级人民政府应当将赣南客家围屋的保护与利用纳入本级旅游规划。
纳入或列入事项
-/
def check_c6344acd3aa4_31 : Rule := ⟨.includeIn "本级旅游规划", "市、县级人民政府", "赣南客家围屋的保护与利用"⟩
theorem rule_c6344acd3aa4_31 (e : Evidence) :
    review check_c6344acd3aa4_31 e = .missing ↔ gap check_c6344acd3aa4_31 e :=
  gap_iff check_c6344acd3aa4_31 e
example : tests check_c6344acd3aa4_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第七条（节选）　市、县（市、区）人民政府相关部门应当建立赣南脐橙相关违法行为的举报、投诉机制，
建立或设立事项
-/
def check_b5b0f644db03_7 : Rule := ⟨.establish, "市、县（市、区）人民政府相关部门", "赣南脐橙相关违法行为的举报、投诉机制"⟩
theorem rule_b5b0f644db03_7 (e : Evidence) :
    review check_b5b0f644db03_7 e = .missing ↔ gap check_b5b0f644db03_7 e :=
  gap_iff check_b5b0f644db03_7 e
example : tests check_b5b0f644db03_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将农村住房建设管理工作纳入考核评价体系，
纳入或列入事项
-/
def check_714b3f54f059_29 : Rule := ⟨.includeIn "考核评价体系", "市、县（市、区）人民政府", "农村住房建设管理工作"⟩
theorem rule_714b3f54f059_29 (e : Evidence) :
    review check_714b3f54f059_29 e = .missing ↔ gap check_714b3f54f059_29 e :=
  gap_iff check_714b3f54f059_29 e
example : tests check_714b3f54f059_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十一条（节选）　县（市、区）人民政府自然资源、农业农村、住房和城乡建设等主管部门和乡（镇）人民政府应当建立健全农村住房建设违法违规举报机制，
建立与健全事项
-/
def check_714b3f54f059_31 : Rule := ⟨.both, "县（市、区）人民政府自然资源、农业农村、住房和城乡建设等主管部门和乡（镇）人民政府", "农村住房建设违法违规举报机制"⟩
theorem rule_714b3f54f059_31 (e : Evidence) :
    review check_714b3f54f059_31 e = .missing ↔ gap check_714b3f54f059_31 e :=
  gap_iff check_714b3f54f059_31 e
example : tests check_714b3f54f059_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十二条（节选）　县（市、区）人民政府农业农村主管部门应当建立宅基地统计调查制度，
建立或设立事项
-/
def check_714b3f54f059_32 : Rule := ⟨.establish, "县（市、区）人民政府农业农村主管部门", "宅基地统计调查制度"⟩
theorem rule_714b3f54f059_32 (e : Evidence) :
    review check_714b3f54f059_32 e = .missing ↔ gap check_714b3f54f059_32 e :=
  gap_iff check_714b3f54f059_32 e
example : tests check_714b3f54f059_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第五十二条（节选）　城市管理部门之间应当建立健全信息互联共享机制。
建立与健全事项
-/
def check_cbe634df6daf_52 : Rule := ⟨.both, "城市管理部门之间", "信息互联共享机制"⟩
theorem rule_cbe634df6daf_52 (e : Evidence) :
    review check_cbe634df6daf_52 e = .missing ↔ gap check_cbe634df6daf_52 e :=
  gap_iff check_cbe634df6daf_52 e
example : tests check_cbe634df6daf_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第二十四条（节选）　市、县（市、区）人民政府自然资源主管部门应当将扬尘污染防治要求纳入国土空间详细规划，
纳入或列入事项
-/
def check_7c48223a669e_24 : Rule := ⟨.includeIn "国土空间详细规划", "市、县（市、区）人民政府自然资源主管部门", "扬尘污染防治要求"⟩
theorem rule_7c48223a669e_24 (e : Evidence) :
    review check_7c48223a669e_24 e = .missing ↔ gap check_7c48223a669e_24 e :=
  gap_iff check_7c48223a669e_24 e
example : tests check_7c48223a669e_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立扬尘污染防治联合执法机制，
建立或设立事项
-/
def check_7c48223a669e_27 : Rule := ⟨.establish, "市、县（市、区）人民政府", "扬尘污染防治联合执法机制"⟩
theorem rule_7c48223a669e_27 (e : Evidence) :
    review check_7c48223a669e_27 e = .missing ↔ gap check_7c48223a669e_27 e :=
  gap_iff check_7c48223a669e_27 e
example : tests check_7c48223a669e_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第二十八条（节选）　机关、企业事业单位、社会团体和其他组织应当将文明行为培训纳入入职培训、岗位培训内容。
纳入或列入事项
-/
def check_f0eecf66679a_28 : Rule := ⟨.includeIn "入职培训、岗位培训内容", "机关、企业事业单位、社会团体和其他组织", "文明行为培训"⟩
theorem rule_f0eecf66679a_28 (e : Evidence) :
    review check_f0eecf66679a_28 e = .missing ↔ gap check_f0eecf66679a_28 e :=
  gap_iff check_f0eecf66679a_28 e
example : tests check_f0eecf66679a_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十五条（节选）　开发区管理机构在通水、通电、通路、通讯、通气、平整土地之前应当编制水土保持区域评估报告，
编制文件
-/
def check_184970c0b804_15 : Rule := ⟨.compile, "开发区管理机构在通水、通电、通路、通讯、通气、平整土地之前", "水土保持区域评估报告"⟩
theorem rule_184970c0b804_15 (e : Evidence) :
    review check_184970c0b804_15 e = .missing ↔ gap check_184970c0b804_15 e :=
  gap_iff check_184970c0b804_15 e
example : tests check_184970c0b804_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十九条（节选）　市、县级人民政府水行政主管部门应当建立水土保持信用记录工作制度，
建立或设立事项
-/
def check_184970c0b804_29 : Rule := ⟨.establish, "市、县级人民政府水行政主管部门", "水土保持信用记录工作制度"⟩
theorem rule_184970c0b804_29 (e : Evidence) :
    review check_184970c0b804_29 e = .missing ↔ gap check_184970c0b804_29 e :=
  gap_iff check_184970c0b804_29 e
example : tests check_184970c0b804_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将血液应急保障机制纳入应急管理体系。
纳入或列入事项
-/
def check_393ad164f86e_12 : Rule := ⟨.includeIn "应急管理体系", "市、县（市、区）人民政府", "血液应急保障机制"⟩
theorem rule_393ad164f86e_12 (e : Evidence) :
    review check_393ad164f86e_12 e = .missing ↔ gap check_393ad164f86e_12 e :=
  gap_iff check_393ad164f86e_12 e
example : tests check_393ad164f86e_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第七条（节选）　人民法院、人民检察院应当完善参与矛盾纠纷化解工作的机制，
健全或完善事项
-/
def check_12aaa2da370d_7 : Rule := ⟨.improve, "人民法院、人民检察院", "参与矛盾纠纷化解工作的机制"⟩
theorem rule_12aaa2da370d_7 (e : Evidence) :
    review check_12aaa2da370d_7 e = .missing ↔ gap check_12aaa2da370d_7 e :=
  gap_iff check_12aaa2da370d_7 e
example : tests check_12aaa2da370d_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立科技信贷风险补偿机制和知识产权质押融资风险补偿机制，
建立或设立事项
-/
def check_ebc53005dcdc_28 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科技信贷风险补偿机制和知识产权质押融资风险补偿机制"⟩
theorem rule_ebc53005dcdc_28 (e : Evidence) :
    review check_ebc53005dcdc_28 e = .missing ↔ gap check_ebc53005dcdc_28 e :=
  gap_iff check_ebc53005dcdc_28 e
example : tests check_ebc53005dcdc_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第四条（节选）　市、县级人民政府应当制定饮用水水源保护规划，
制定文件
-/
def check_a65a7667c67c_4 : Rule := ⟨.formulate, "市、县级人民政府", "饮用水水源保护规划"⟩
theorem rule_a65a7667c67c_4 (e : Evidence) :
    review check_a65a7667c67c_4 e = .missing ↔ gap check_a65a7667c67c_4 e :=
  gap_iff check_a65a7667c67c_4 e
example : tests check_a65a7667c67c_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第八条（节选）　市、县级人民政府应当建立健全饮用水水源生态保护补偿机制。
建立与健全事项
-/
def check_a65a7667c67c_8 : Rule := ⟨.both, "市、县级人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_a65a7667c67c_8 (e : Evidence) :
    review check_a65a7667c67c_8 e = .missing ↔ gap check_a65a7667c67c_8 e :=
  gap_iff check_a65a7667c67c_8 e
example : tests check_a65a7667c67c_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十六条（节选）　县级以上人民政府生态环境、水行政等主管部门应当建立饮用水水源巡查制度，
建立或设立事项
-/
def check_a65a7667c67c_26 : Rule := ⟨.establish, "县级以上人民政府生态环境、水行政等主管部门", "饮用水水源巡查制度"⟩
theorem rule_a65a7667c67c_26 (e : Evidence) :
    review check_a65a7667c67c_26 e = .missing ↔ gap check_a65a7667c67c_26 e :=
  gap_iff check_a65a7667c67c_26 e
example : tests check_a65a7667c67c_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十八条（节选）　市、县级人民政府应当编制饮用水安全突发事件应急预案。
编制文件
-/
def check_a65a7667c67c_28 : Rule := ⟨.compile, "市、县级人民政府", "饮用水安全突发事件应急预案"⟩
theorem rule_a65a7667c67c_28 (e : Evidence) :
    review check_a65a7667c67c_28 e = .missing ↔ gap check_a65a7667c67c_28 e :=
  gap_iff check_a65a7667c67c_28 e
example : tests check_a65a7667c67c_28 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
