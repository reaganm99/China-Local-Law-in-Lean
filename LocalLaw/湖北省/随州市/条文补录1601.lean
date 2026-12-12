import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第四条（节选）　市、县（市、区）人民政府应当将住宅小区物业服务和管理纳入基层治理体系，
纳入或列入事项
-/
def check_9f9e3262f5df_4 : Rule := ⟨.includeIn "基层治理体系", "市、县（市、区）人民政府", "住宅小区物业服务和管理"⟩
theorem rule_9f9e3262f5df_4 (e : Evidence) :
    review check_9f9e3262f5df_4 e = .missing ↔ gap check_9f9e3262f5df_4 e :=
  gap_iff check_9f9e3262f5df_4 e
example : tests check_9f9e3262f5df_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十六条（节选）　市、县（市、区）物业主管部门应当建立物业服务人信用信息档案，
建立或设立事项
-/
def check_9f9e3262f5df_36 : Rule := ⟨.establish, "市、县（市、区）物业主管部门", "物业服务人信用信息档案"⟩
theorem rule_9f9e3262f5df_36 (e : Evidence) :
    review check_9f9e3262f5df_36 e = .missing ↔ gap check_9f9e3262f5df_36 e :=
  gap_iff check_9f9e3262f5df_36 e
example : tests check_9f9e3262f5df_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第四条（节选）　市、县（市、区）人民政府应当将府澴河流域保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_df40b98d88bb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "府澴河流域保护工作"⟩
theorem rule_df40b98d88bb_4 (e : Evidence) :
    review check_df40b98d88bb_4 e = .missing ↔ gap check_df40b98d88bb_4 e :=
  gap_iff check_df40b98d88bb_4 e
example : tests check_df40b98d88bb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二十二条（节选）　府澴河流域新建、扩建、改建建设项目需要取用水的，应当制定节水措施方案，
制定文件
-/
def check_df40b98d88bb_22 : Rule := ⟨.formulate, "府澴河流域新建、扩建、改建建设项目需要取用水的，", "节水措施方案"⟩
theorem rule_df40b98d88bb_22 (e : Evidence) :
    review check_df40b98d88bb_22 e = .missing ↔ gap check_df40b98d88bb_22 e :=
  gap_iff check_df40b98d88bb_22 e
example : tests check_df40b98d88bb_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第二十五条（节选）　行政执法部门之间应当建立信息共享和执法合作机制。
建立或设立事项
-/
def check_33408a3b4faf_25 : Rule := ⟨.establish, "行政执法部门之间", "信息共享和执法合作机制"⟩
theorem rule_33408a3b4faf_25 (e : Evidence) :
    review check_33408a3b4faf_25 e = .missing ↔ gap check_33408a3b4faf_25 e :=
  gap_iff check_33408a3b4faf_25 e
example : tests check_33408a3b4faf_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第二十七条（节选）　行政审批、公共资源交易、金融、邮政、通信、医院、公共交通等窗口服务单位应当制定优质服务标准和管理规范，
制定文件
-/
def check_33408a3b4faf_27 : Rule := ⟨.formulate, "行政审批、公共资源交易、金融、邮政、通信、医院、公共交通等窗口服务单位", "优质服务标准和管理规范"⟩
theorem rule_33408a3b4faf_27 (e : Evidence) :
    review check_33408a3b4faf_27 e = .missing ↔ gap check_33408a3b4faf_27 e :=
  gap_iff check_33408a3b4faf_27 e
example : tests check_33408a3b4faf_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第三十一条（节选）　县级以上人民政府及相关部门、精神文明建设指导委员会及其办事机构应当建立健全文明行为表彰奖励、先进人物困难帮扶制度。
建立与健全事项
-/
def check_33408a3b4faf_31 : Rule := ⟨.both, "县级以上人民政府及相关部门、精神文明建设指导委员会及其办事机构", "文明行为表彰奖励、先进人物困难帮扶制度"⟩
theorem rule_33408a3b4faf_31 (e : Evidence) :
    review check_33408a3b4faf_31 e = .missing ↔ gap check_33408a3b4faf_31 e :=
  gap_iff check_33408a3b4faf_31 e
example : tests check_33408a3b4faf_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第三十条（节选）　举办大型群众性公益活动，公安机关交通管理部门应当制定活动举办场所及其周边区域的机动车疏导方案，
制定文件
-/
def check_daadd49ada24_30 : Rule := ⟨.formulate, "举办大型群众性公益活动，公安机关交通管理部门", "活动举办场所及其周边区域的机动车疏导方案"⟩
theorem rule_daadd49ada24_30 (e : Evidence) :
    review check_daadd49ada24_30 e = .missing ↔ gap check_daadd49ada24_30 e :=
  gap_iff check_daadd49ada24_30 e
example : tests check_daadd49ada24_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体以及其他组织应当健全内部管理制度，
健全或完善事项
-/
def check_fb02ac69ccf7_6 : Rule := ⟨.improve, "国家机关、企业事业单位、社会团体以及其他组织", "内部管理制度"⟩
theorem rule_fb02ac69ccf7_6 (e : Evidence) :
    review check_fb02ac69ccf7_6 e = .missing ↔ gap check_fb02ac69ccf7_6 e :=
  gap_iff check_fb02ac69ccf7_6 e
example : tests check_fb02ac69ccf7_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第十一条（节选）　市、县（市、区）市场监督管理部门应当将电动自行车和相关零部件纳入重点工业产品质量安全监管目录，
纳入或列入事项
-/
def check_fb02ac69ccf7_11 : Rule := ⟨.includeIn "重点工业产品质量安全监管目录", "市、县（市、区）市场监督管理部门", "电动自行车和相关零部件"⟩
theorem rule_fb02ac69ccf7_11 (e : Evidence) :
    review check_fb02ac69ccf7_11 e = .missing ↔ gap check_fb02ac69ccf7_11 e :=
  gap_iff check_fb02ac69ccf7_11 e
example : tests check_fb02ac69ccf7_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十二条（节选）　市、县（市、区）人民政府有关部门应当将电动自行车停放场所纳入城市道路相关建设规划，
纳入或列入事项
-/
def check_fb02ac69ccf7_22 : Rule := ⟨.includeIn "城市道路相关建设规划", "市、县（市、区）人民政府有关部门", "电动自行车停放场所"⟩
theorem rule_fb02ac69ccf7_22 (e : Evidence) :
    review check_fb02ac69ccf7_22 e = .missing ↔ gap check_fb02ac69ccf7_22 e :=
  gap_iff check_fb02ac69ccf7_22 e
example : tests check_fb02ac69ccf7_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
