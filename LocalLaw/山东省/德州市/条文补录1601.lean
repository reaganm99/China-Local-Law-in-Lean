import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_8c5dca763ec2_20 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "畅通有效的政企沟通机制"⟩
theorem rule_8c5dca763ec2_20 (e : Evidence) :
    review check_8c5dca763ec2_20 e = .missing ↔ gap check_8c5dca763ec2_20 e :=
  gap_iff check_8c5dca763ec2_20 e
example : tests check_8c5dca763ec2_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当建立优化营商环境工作激励机制，
建立或设立事项
-/
def check_8c5dca763ec2_41 : Rule := ⟨.establish, "市、县（市、区）人民政府", "优化营商环境工作激励机制"⟩
theorem rule_8c5dca763ec2_41 (e : Evidence) :
    review check_8c5dca763ec2_41 e = .missing ↔ gap check_8c5dca763ec2_41 e :=
  gap_iff check_8c5dca763ec2_41 e
example : tests check_8c5dca763ec2_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_43aa2e61ea56_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "供热事业"⟩
theorem rule_43aa2e61ea56_4 (e : Evidence) :
    review check_43aa2e61ea56_4 e = .missing ↔ gap check_43aa2e61ea56_4 e :=
  gap_iff check_43aa2e61ea56_4 e
example : tests check_43aa2e61ea56_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四条（节选）　市、县（市、区）人民政府应当将养老服务工作纳入本地区国民经济和社会发展规划，
纳入或列入事项
-/
def check_ea2533851d58_4 : Rule := ⟨.includeIn "本地区国民经济和社会发展规划", "市、县（市、区）人民政府", "养老服务工作"⟩
theorem rule_ea2533851d58_4 (e : Evidence) :
    review check_ea2533851d58_4 e = .missing ↔ gap check_ea2533851d58_4 e :=
  gap_iff check_ea2533851d58_4 e
example : tests check_ea2533851d58_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立健全老年人能力评估和老年人养老服务需求评估制度，
建立与健全事项
-/
def check_ea2533851d58_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "老年人能力评估和老年人养老服务需求评估制度"⟩
theorem rule_ea2533851d58_7 (e : Evidence) :
    review check_ea2533851d58_7 e = .missing ↔ gap check_ea2533851d58_7 e :=
  gap_iff check_ea2533851d58_7 e
example : tests check_ea2533851d58_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立养老服务信息共享机制，
建立或设立事项
-/
def check_ea2533851d58_8 : Rule := ⟨.establish, "市、县（市、区）人民政府", "养老服务信息共享机制"⟩
theorem rule_ea2533851d58_8 (e : Evidence) :
    review check_ea2533851d58_8 e = .missing ↔ gap check_ea2533851d58_8 e :=
  gap_iff check_ea2533851d58_8 e
example : tests check_ea2533851d58_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第十条（节选）　市、县（市、区）人民政府应当将养老服务设施建设用地纳入国土空间规划，
纳入或列入事项
-/
def check_ea2533851d58_10 : Rule := ⟨.includeIn "国土空间规划", "市、县（市、区）人民政府", "养老服务设施建设用地"⟩
theorem rule_ea2533851d58_10 (e : Evidence) :
    review check_ea2533851d58_10 e = .missing ↔ gap check_ea2533851d58_10 e :=
  gap_iff check_ea2533851d58_10 e
example : tests check_ea2533851d58_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立独居、空巢、失能、重残、计划生育特殊家庭等老年人探访关爱制度，
建立或设立事项
-/
def check_ea2533851d58_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "独居、空巢、失能、重残、计划生育特殊家庭等老年人探访关爱制度"⟩
theorem rule_ea2533851d58_25 (e : Evidence) :
    review check_ea2533851d58_25 e = .missing ↔ gap check_ea2533851d58_25 e :=
  gap_iff check_ea2533851d58_25 e
example : tests check_ea2533851d58_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当将失能老年人家庭成员照护培训纳入政府购买服务范围。
纳入或列入事项
-/
def check_ea2533851d58_26 : Rule := ⟨.includeIn "政府购买服务范围", "市、县（市、区）人民政府", "失能老年人家庭成员照护培训"⟩
theorem rule_ea2533851d58_26 (e : Evidence) :
    review check_ea2533851d58_26 e = .missing ↔ gap check_ea2533851d58_26 e :=
  gap_iff check_ea2533851d58_26 e
example : tests check_ea2533851d58_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当健全农村留守老年人关爱服务体系，
健全或完善事项
-/
def check_ea2533851d58_41 : Rule := ⟨.improve, "市、县（市、区）人民政府", "农村留守老年人关爱服务体系"⟩
theorem rule_ea2533851d58_41 (e : Evidence) :
    review check_ea2533851d58_41 e = .missing ↔ gap check_ea2533851d58_41 e :=
  gap_iff check_ea2533851d58_41 e
example : tests check_ea2533851d58_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十五条（节选）　市、县（市、区）人民政府应当建立健全政府购买养老服务制度，
建立与健全事项
-/
def check_ea2533851d58_55 : Rule := ⟨.both, "市、县（市、区）人民政府", "政府购买养老服务制度"⟩
theorem rule_ea2533851d58_55 (e : Evidence) :
    review check_ea2533851d58_55 e = .missing ↔ gap check_ea2533851d58_55 e :=
  gap_iff check_ea2533851d58_55 e
example : tests check_ea2533851d58_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当建立城乡供水应急管理制度，
建立或设立事项
-/
def check_85f4f6db0340_6 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "城乡供水应急管理制度"⟩
theorem rule_85f4f6db0340_6 (e : Evidence) :
    review check_85f4f6db0340_6 e = .missing ↔ gap check_85f4f6db0340_6 e :=
  gap_iff check_85f4f6db0340_6 e
example : tests check_85f4f6db0340_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市绿化工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_fc2b1d646032_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市绿化工作"⟩
theorem rule_fc2b1d646032_4 (e : Evidence) :
    review check_fc2b1d646032_4 e = .missing ↔ gap check_fc2b1d646032_4 e :=
  gap_iff check_fc2b1d646032_4 e
example : tests check_fc2b1d646032_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第四条（节选）　市、大运河沿线县（区）人民政府应当将大运河文化遗产保护传承利用工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c277aa3a10cc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、大运河沿线县（区）人民政府", "大运河文化遗产保护传承利用工作"⟩
theorem rule_c277aa3a10cc_4 (e : Evidence) :
    review check_c277aa3a10cc_4 e = .missing ↔ gap check_c277aa3a10cc_4 e :=
  gap_iff check_c277aa3a10cc_4 e
example : tests check_c277aa3a10cc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十一条（节选）　扒鸡生产经营者应当建立健全食品安全追溯体系，
建立与健全事项
-/
def check_5203a01d21d4_11 : Rule := ⟨.both, "扒鸡生产经营者", "食品安全追溯体系"⟩
theorem rule_5203a01d21d4_11 (e : Evidence) :
    review check_5203a01d21d4_11 e = .missing ↔ gap check_5203a01d21d4_11 e :=
  gap_iff check_5203a01d21d4_11 e
example : tests check_5203a01d21d4_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十三条（节选）　市、有关县（市、区）人民政府应当将符合条件的扒鸡制作技艺列入本级非物质文化遗产代表性项目名录，
纳入或列入事项
-/
def check_5203a01d21d4_13 : Rule := ⟨.includeIn "本级非物质文化遗产代表性项目名录", "市、有关县（市、区）人民政府", "符合条件的扒鸡制作技艺"⟩
theorem rule_5203a01d21d4_13 (e : Evidence) :
    review check_5203a01d21d4_13 e = .missing ↔ gap check_5203a01d21d4_13 e :=
  gap_iff check_5203a01d21d4_13 e
example : tests check_5203a01d21d4_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第二十二条（节选）　市、有关县（市、区）人民政府发展改革、市场监管、文化和旅游、工业和信息化、农业农村、商务、公安、审批服务等部门应当建立信息共享机制，
建立或设立事项
-/
def check_5203a01d21d4_22 : Rule := ⟨.establish, "市、有关县（市、区）人民政府发展改革、市场监管、文化和旅游、工业和信息化、农业农村、商务、公安、审批服务等部门", "信息共享机制"⟩
theorem rule_5203a01d21d4_22 (e : Evidence) :
    review check_5203a01d21d4_22 e = .missing ↔ gap check_5203a01d21d4_22 e :=
  gap_iff check_5203a01d21d4_22 e
example : tests check_5203a01d21d4_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第十四条（节选）　监理单位应当将扬尘污染防治纳入监理内容，
纳入或列入事项
-/
def check_0470e0d492b7_14 : Rule := ⟨.includeIn "监理内容", "监理单位", "扬尘污染防治"⟩
theorem rule_0470e0d492b7_14 (e : Evidence) :
    review check_0470e0d492b7_14 e = .missing ↔ gap check_0470e0d492b7_14 e :=
  gap_iff check_0470e0d492b7_14 e
example : tests check_0470e0d492b7_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当设立文物保护委员会，
建立或设立事项
-/
def check_493a620375db_32 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文物保护委员会"⟩
theorem rule_493a620375db_32 (e : Evidence) :
    review check_493a620375db_32 e = .missing ↔ gap check_493a620375db_32 e :=
  gap_iff check_493a620375db_32 e
example : tests check_493a620375db_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立文物保护与利用责任评估机制，
建立或设立事项
-/
def check_493a620375db_33 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文物保护与利用责任评估机制"⟩
theorem rule_493a620375db_33 (e : Evidence) :
    review check_493a620375db_33 e = .missing ↔ gap check_493a620375db_33 e :=
  gap_iff check_493a620375db_33 e
example : tests check_493a620375db_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第四条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5258097beab7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_5258097beab7_4 (e : Evidence) :
    review check_5258097beab7_4 e = .missing ↔ gap check_5258097beab7_4 e :=
  gap_iff check_5258097beab7_4 e
example : tests check_5258097beab7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十三条（节选）　县（市、区）人民政府以及乡镇人民政府、有关街道办事处应当完善土地经营权流转制度，
健全或完善事项
-/
def check_26e356267ebd_33 : Rule := ⟨.improve, "县（市、区）人民政府以及乡镇人民政府、有关街道办事处", "土地经营权流转制度"⟩
theorem rule_26e356267ebd_33 (e : Evidence) :
    review check_26e356267ebd_33 e = .missing ↔ gap check_26e356267ebd_33 e :=
  gap_iff check_26e356267ebd_33 e
example : tests check_26e356267ebd_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
