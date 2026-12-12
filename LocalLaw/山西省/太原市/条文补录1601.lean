import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第五条（节选）　市、县（市、区）人民政府应当把中小学校的规划和建设纳入国民经济和社会发展计划以及城市总体规划。
纳入或列入事项
-/
def check_22dbd4157278_5 : Rule := ⟨.includeIn "国民经济和社会发展计划以及城市总体规划", "市、县（市、区）人民政府", "中小学校的规划和建设"⟩
theorem rule_22dbd4157278_5 (e : Evidence) :
    review check_22dbd4157278_5 e = .missing ↔ gap check_22dbd4157278_5 e :=
  gap_iff check_22dbd4157278_5 e
example : tests check_22dbd4157278_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第七条（节选）　市住房公积金管理中心应当建立健全内部管理和控制机制、风险防范机制和激励机制。
建立与健全事项
-/
def check_9910a0d76cfa_7 : Rule := ⟨.both, "市住房公积金管理中心", "内部管理和控制机制、风险防范机制和激励机制"⟩
theorem rule_9910a0d76cfa_7 (e : Evidence) :
    review check_9910a0d76cfa_7 e = .missing ↔ gap check_9910a0d76cfa_7 e :=
  gap_iff check_9910a0d76cfa_7 e
example : tests check_9910a0d76cfa_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第十五条（节选）　市住房公积金管理中心应当建立住房公积金信息化管理运作系统，
建立或设立事项
-/
def check_9910a0d76cfa_15 : Rule := ⟨.establish, "市住房公积金管理中心", "住房公积金信息化管理运作系统"⟩
theorem rule_9910a0d76cfa_15 (e : Evidence) :
    review check_9910a0d76cfa_15 e = .missing ↔ gap check_9910a0d76cfa_15 e :=
  gap_iff check_9910a0d76cfa_15 e
example : tests check_9910a0d76cfa_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四条（节选）　市、县（市、区）人民政府应当将体育事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c7284fbcbe79_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "体育事业"⟩
theorem rule_c7284fbcbe79_4 (e : Evidence) :
    review check_c7284fbcbe79_4 e = .missing ↔ gap check_c7284fbcbe79_4 e :=
  gap_iff check_c7284fbcbe79_4 e
example : tests check_c7284fbcbe79_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十一条（节选）　市、县（市、区）人民政府应当制定全民健身实施计划，
制定文件
-/
def check_c7284fbcbe79_11 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "全民健身实施计划"⟩
theorem rule_c7284fbcbe79_11 (e : Evidence) :
    review check_c7284fbcbe79_11 e = .missing ↔ gap check_c7284fbcbe79_11 e :=
  gap_iff check_c7284fbcbe79_11 e
example : tests check_c7284fbcbe79_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第三十九条（节选）　市人民政府体育、人力资源和社会保障部门应当建立健全体育训练单位教练员、运动员、科研和医务人员专业人才引进制度。
建立与健全事项
-/
def check_c7284fbcbe79_39 : Rule := ⟨.both, "市人民政府体育、人力资源和社会保障部门", "体育训练单位教练员、运动员、科研和医务人员专业人才引进制度"⟩
theorem rule_c7284fbcbe79_39 (e : Evidence) :
    review check_c7284fbcbe79_39 e = .missing ↔ gap check_c7284fbcbe79_39 e :=
  gap_iff check_c7284fbcbe79_39 e
example : tests check_c7284fbcbe79_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当建立健全运动员伤残保险、体育意外伤害保险和场所责任保险制度。
建立与健全事项
-/
def check_c7284fbcbe79_43 : Rule := ⟨.both, "市、县（市、区）人民政府", "运动员伤残保险、体育意外伤害保险和场所责任保险制度"⟩
theorem rule_c7284fbcbe79_43 (e : Evidence) :
    review check_c7284fbcbe79_43 e = .missing ↔ gap check_c7284fbcbe79_43 e :=
  gap_iff check_c7284fbcbe79_43 e
example : tests check_c7284fbcbe79_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立和完善专利信息平台，
建立与健全事项
-/
def check_1a7ec86dc159_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "专利信息平台"⟩
theorem rule_1a7ec86dc159_7 (e : Evidence) :
    review check_1a7ec86dc159_7 e = .missing ↔ gap check_1a7ec86dc159_7 e :=
  gap_iff check_1a7ec86dc159_7 e
example : tests check_1a7ec86dc159_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十二条（节选）　市、县（市、区）人民政府应当制定区域文化产业发展规划。
制定文件
-/
def check_d51a232df57c_12 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "区域文化产业发展规划"⟩
theorem rule_d51a232df57c_12 (e : Evidence) :
    review check_d51a232df57c_12 e = .missing ↔ gap check_d51a232df57c_12 e :=
  gap_iff check_d51a232df57c_12 e
example : tests check_d51a232df57c_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第十七条（节选）　市、县（市、区）人民政府应当设立促进文化产业发展专项资金，
建立或设立事项
-/
def check_d51a232df57c_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "促进文化产业发展专项资金"⟩
theorem rule_d51a232df57c_17 (e : Evidence) :
    review check_d51a232df57c_17 e = .missing ↔ gap check_d51a232df57c_17 e :=
  gap_iff check_d51a232df57c_17 e
example : tests check_d51a232df57c_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第四条（节选）　市、县（市、区）人民政府应当制定科技服务业发展规划，
制定文件
-/
def check_c37173d4ef99_4 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "科技服务业发展规划"⟩
theorem rule_c37173d4ef99_4 (e : Evidence) :
    review check_c37173d4ef99_4 e = .missing ↔ gap check_c37173d4ef99_4 e :=
  gap_iff check_c37173d4ef99_4 e
example : tests check_c37173d4ef99_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三条（节选）　市、县（市、区）人民政府应当将公园事业纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_22daefde6d10_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "公园事业"⟩
theorem rule_22daefde6d10_3 (e : Evidence) :
    review check_22daefde6d10_3 e = .missing ↔ gap check_22daefde6d10_3 e :=
  gap_iff check_22daefde6d10_3 e
example : tests check_22daefde6d10_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第五条（节选）　市、县（市、区）人民政府应当将养老机构发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b05487710c02_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "养老机构发展"⟩
theorem rule_b05487710c02_5 (e : Evidence) :
    review check_b05487710c02_5 e = .missing ↔ gap check_b05487710c02_5 e :=
  gap_iff check_b05487710c02_5 e
example : tests check_b05487710c02_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立养老机构人才引入、培养、使用、评价、激励机制；
建立或设立事项
-/
def check_b05487710c02_33 : Rule := ⟨.establish, "市、县（市、区）人民政府", "养老机构人才引入、培养、使用、评价、激励机制"⟩
theorem rule_b05487710c02_33 (e : Evidence) :
    review check_b05487710c02_33 e = .missing ↔ gap check_b05487710c02_33 e :=
  gap_iff check_b05487710c02_33 e
example : tests check_b05487710c02_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第四条（节选）　市、县（市、区）人民政府应当将农业资源开发利用与保护纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_6b77e4da44fc_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "农业资源开发利用与保护"⟩
theorem rule_6b77e4da44fc_4 (e : Evidence) :
    review check_6b77e4da44fc_4 e = .missing ↔ gap check_6b77e4da44fc_4 e :=
  gap_iff check_6b77e4da44fc_4 e
example : tests check_6b77e4da44fc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立农业资源可持续发展评估制度。
建立或设立事项
-/
def check_6b77e4da44fc_16 : Rule := ⟨.establish, "市、县（市、区）人民政府", "农业资源可持续发展评估制度"⟩
theorem rule_6b77e4da44fc_16 (e : Evidence) :
    review check_6b77e4da44fc_16 e = .missing ↔ gap check_6b77e4da44fc_16 e :=
  gap_iff check_6b77e4da44fc_16 e
example : tests check_6b77e4da44fc_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第四条（节选）　市、县（市、区）人民政府应当将促进农民专业合作社发展纳入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_e843eefbe43f_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "市、县（市、区）人民政府", "促进农民专业合作社发展"⟩
theorem rule_e843eefbe43f_4 (e : Evidence) :
    review check_e843eefbe43f_4 e = .missing ↔ gap check_e843eefbe43f_4 e :=
  gap_iff check_e843eefbe43f_4 e
example : tests check_e843eefbe43f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第十六条（节选）　农民专业合作社应当建立财会人员岗位责任制，
建立或设立事项
-/
def check_e843eefbe43f_16 : Rule := ⟨.establish, "农民专业合作社", "财会人员岗位责任制"⟩
theorem rule_e843eefbe43f_16 (e : Evidence) :
    review check_e843eefbe43f_16 e = .missing ↔ gap check_e843eefbe43f_16 e :=
  gap_iff check_e843eefbe43f_16 e
example : tests check_e843eefbe43f_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第四条（节选）　市、县（市、区）人民政府应当将促进博物馆发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d61fdf7a08d0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "促进博物馆发展"⟩
theorem rule_d61fdf7a08d0_4 (e : Evidence) :
    review check_d61fdf7a08d0_4 e = .missing ↔ gap check_d61fdf7a08d0_4 e :=
  gap_iff check_d61fdf7a08d0_4 e
example : tests check_d61fdf7a08d0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第六条（节选）　市、县（市、区）人民政府应当将国有博物馆的运行经费和非国有博物馆的补助经费列入本级财政预算。
纳入或列入事项
-/
def check_d61fdf7a08d0_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "国有博物馆的运行经费和非国有博物馆的补助经费"⟩
theorem rule_d61fdf7a08d0_6 (e : Evidence) :
    review check_d61fdf7a08d0_6 e = .missing ↔ gap check_d61fdf7a08d0_6 e :=
  gap_iff check_d61fdf7a08d0_6 e
example : tests check_d61fdf7a08d0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十七条（节选）　博物馆之间应当建立健全资源共享机制，
建立与健全事项
-/
def check_d61fdf7a08d0_17 : Rule := ⟨.both, "博物馆之间", "资源共享机制"⟩
theorem rule_d61fdf7a08d0_17 (e : Evidence) :
    review check_d61fdf7a08d0_17 e = .missing ↔ gap check_d61fdf7a08d0_17 e :=
  gap_iff check_d61fdf7a08d0_17 e
example : tests check_d61fdf7a08d0_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十二条（节选）　市、县（市、区）人民政府文物、公安、交通运输、住房和城乡建设、民政等部门应当将博物馆标识纳入路标、路牌、公共交通、地图等城市标识系统，
纳入或列入事项
-/
def check_d61fdf7a08d0_22 : Rule := ⟨.includeIn "路标、路牌、公共交通、地图等城市标识系统", "市、县（市、区）人民政府文物、公安、交通运输、住房和城乡建设、民政等部门", "博物馆标识"⟩
theorem rule_d61fdf7a08d0_22 (e : Evidence) :
    review check_d61fdf7a08d0_22 e = .missing ↔ gap check_d61fdf7a08d0_22 e :=
  gap_iff check_d61fdf7a08d0_22 e
example : tests check_d61fdf7a08d0_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十六条（节选）　市人民政府文物主管部门应当制定藏品征集管理办法，
制定文件
-/
def check_d61fdf7a08d0_26 : Rule := ⟨.formulate, "市人民政府文物主管部门", "藏品征集管理办法"⟩
theorem rule_d61fdf7a08d0_26 (e : Evidence) :
    review check_d61fdf7a08d0_26 e = .missing ↔ gap check_d61fdf7a08d0_26 e :=
  gap_iff check_d61fdf7a08d0_26 e
example : tests check_d61fdf7a08d0_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十五条（节选）　市新型墙体材料行政主管部门应当建立信息平台，
建立或设立事项
-/
def check_fa05841297a5_15 : Rule := ⟨.establish, "市新型墙体材料行政主管部门", "信息平台"⟩
theorem rule_fa05841297a5_15 (e : Evidence) :
    review check_fa05841297a5_15 e = .missing ↔ gap check_fa05841297a5_15 e :=
  gap_iff check_fa05841297a5_15 e
example : tests check_fa05841297a5_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第二十五条（节选）　城乡建设档案形成单位，应当建立健全档案管理制度，
建立与健全事项
-/
def check_3241ce50f9c9_25 : Rule := ⟨.both, "城乡建设档案形成单位，", "档案管理制度"⟩
theorem rule_3241ce50f9c9_25 (e : Evidence) :
    review check_3241ce50f9c9_25 e = .missing ↔ gap check_3241ce50f9c9_25 e :=
  gap_iff check_3241ce50f9c9_25 e
example : tests check_3241ce50f9c9_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十一条（节选）　城市公共供水企业和自建设施对外供水的企业，应当建立健全水质检测制度，
建立与健全事项
-/
def check_ab59f7882512_21 : Rule := ⟨.both, "城市公共供水企业和自建设施对外供水的企业，", "水质检测制度"⟩
theorem rule_ab59f7882512_21 (e : Evidence) :
    review check_ab59f7882512_21 e = .missing ↔ gap check_ab59f7882512_21 e :=
  gap_iff check_ab59f7882512_21 e
example : tests check_ab59f7882512_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十四条（节选）　从事直接制水的工作人员，应当建立健康档案，
建立或设立事项
-/
def check_ab59f7882512_24 : Rule := ⟨.establish, "从事直接制水的工作人员，", "健康档案"⟩
theorem rule_ab59f7882512_24 (e : Evidence) :
    review check_ab59f7882512_24 e = .missing ↔ gap check_ab59f7882512_24 e :=
  gap_iff check_ab59f7882512_24 e
example : tests check_ab59f7882512_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第三十五条（节选）　城市公共供水企业和自建设施对外供水的企业，应当建立健全用户用水档案。
建立与健全事项
-/
def check_ab59f7882512_35 : Rule := ⟨.both, "城市公共供水企业和自建设施对外供水的企业，", "用户用水档案"⟩
theorem rule_ab59f7882512_35 (e : Evidence) :
    review check_ab59f7882512_35 e = .missing ↔ gap check_ab59f7882512_35 e :=
  gap_iff check_ab59f7882512_35 e
example : tests check_ab59f7882512_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十三条（节选）　建设工程应当编制建设工程规划设计方案，
编制文件
-/
def check_177735afc76c_33 : Rule := ⟨.compile, "建设工程", "建设工程规划设计方案"⟩
theorem rule_177735afc76c_33 (e : Evidence) :
    review check_177735afc76c_33 e = .missing ↔ gap check_177735afc76c_33 e :=
  gap_iff check_177735afc76c_33 e
example : tests check_177735afc76c_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大数据发展促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6f42d9794473_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大数据发展促进工作"⟩
theorem rule_6f42d9794473_4 (e : Evidence) :
    review check_6f42d9794473_4 e = .missing ↔ gap check_6f42d9794473_4 e :=
  gap_iff check_6f42d9794473_4 e
example : tests check_6f42d9794473_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a835eea91058_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_a835eea91058_4 (e : Evidence) :
    review check_a835eea91058_4 e = .missing ↔ gap check_a835eea91058_4 e :=
  gap_iff check_a835eea91058_4 e
example : tests check_a835eea91058_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第四条（节选）　市、县（市、区）人民政府应当把天然林保护工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_66330a78c297_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "天然林保护工作"⟩
theorem rule_66330a78c297_4 (e : Evidence) :
    review check_66330a78c297_4 e = .missing ↔ gap check_66330a78c297_4 e :=
  gap_iff check_66330a78c297_4 e
example : tests check_66330a78c297_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第八条（节选）　市、县（市、区）人民政府应当制定本行政区域内的天然林保护规划。
制定文件
-/
def check_66330a78c297_8 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "本行政区域内的天然林保护规划"⟩
theorem rule_66330a78c297_8 (e : Evidence) :
    review check_66330a78c297_8 e = .missing ↔ gap check_66330a78c297_8 e :=
  gap_iff check_66330a78c297_8 e
example : tests check_66330a78c297_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第二十六条（节选）　市、县（市、区）人民政府教育行政部门、学前教育机构应当制定幼儿教师培训计划，
制定文件
-/
def check_b700a3725558_26 : Rule := ⟨.formulate, "市、县（市、区）人民政府教育行政部门、学前教育机构", "幼儿教师培训计划"⟩
theorem rule_b700a3725558_26 (e : Evidence) :
    review check_b700a3725558_26 e = .missing ↔ gap check_b700a3725558_26 e :=
  gap_iff check_b700a3725558_26 e
example : tests check_b700a3725558_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三十条（节选）　为学生提供住宿的学校应当建立健全宿舍管理制度，
建立与健全事项
-/
def check_be0e44880a10_30 : Rule := ⟨.both, "为学生提供住宿的学校", "宿舍管理制度"⟩
theorem rule_be0e44880a10_30 (e : Evidence) :
    review check_be0e44880a10_30 e = .missing ↔ gap check_be0e44880a10_30 e :=
  gap_iff check_be0e44880a10_30 e
example : tests check_be0e44880a10_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三十七条（节选）　学校组织学生参加校外活动应当制定安全风险防控方案，
制定文件
-/
def check_be0e44880a10_37 : Rule := ⟨.formulate, "学校组织学生参加校外活动", "安全风险防控方案"⟩
theorem rule_be0e44880a10_37 (e : Evidence) :
    review check_be0e44880a10_37 e = .missing ↔ gap check_be0e44880a10_37 e :=
  gap_iff check_be0e44880a10_37 e
example : tests check_be0e44880a10_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十八条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d817394c7037_18 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_d817394c7037_18 (e : Evidence) :
    review check_d817394c7037_18 e = .missing ↔ gap check_d817394c7037_18 e :=
  gap_iff check_d817394c7037_18 e
example : tests check_d817394c7037_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十一条（节选）　市、县(市、区)人民政府有关部门应当健全普法责任制，
健全或完善事项
-/
def check_d817394c7037_21 : Rule := ⟨.improve, "市、县(市、区)人民政府有关部门", "普法责任制"⟩
theorem rule_d817394c7037_21 (e : Evidence) :
    review check_d817394c7037_21 e = .missing ↔ gap check_d817394c7037_21 e :=
  gap_iff check_d817394c7037_21 e
example : tests check_d817394c7037_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十二条（节选）　市、县(市、区)应当建立文明行为促进工作考核评价制度。
建立或设立事项
-/
def check_d817394c7037_22 : Rule := ⟨.establish, "市、县(市、区)", "文明行为促进工作考核评价制度"⟩
theorem rule_d817394c7037_22 (e : Evidence) :
    review check_d817394c7037_22 e = .missing ↔ gap check_d817394c7037_22 e :=
  gap_iff check_d817394c7037_22 e
example : tests check_d817394c7037_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第三十条（节选）　村民委员会、居民委员会和其他组织应当制定文明行为公约，
制定文件
-/
def check_d817394c7037_30 : Rule := ⟨.formulate, "村民委员会、居民委员会和其他组织", "文明行为公约"⟩
theorem rule_d817394c7037_30 (e : Evidence) :
    review check_d817394c7037_30 e = .missing ↔ gap check_d817394c7037_30 e :=
  gap_iff check_d817394c7037_30 e
example : tests check_d817394c7037_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文物保护事业纳入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_b305528cc6c1_4 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "市、县（市、区）人民政府", "文物保护事业"⟩
theorem rule_b305528cc6c1_4 (e : Evidence) :
    review check_b305528cc6c1_4 e = .missing ↔ gap check_b305528cc6c1_4 e :=
  gap_iff check_b305528cc6c1_4 e
example : tests check_b305528cc6c1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第三十二条（节选）　市、区人民政府应当建立健全联合执法机制。
建立与健全事项
-/
def check_d7d3b02e592c_32 : Rule := ⟨.both, "市、区人民政府", "联合执法机制"⟩
theorem rule_d7d3b02e592c_32 (e : Evidence) :
    review check_d7d3b02e592c_32 e = .missing ↔ gap check_d7d3b02e592c_32 e :=
  gap_iff check_d7d3b02e592c_32 e
example : tests check_d7d3b02e592c_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当编制森林火灾应急预案，
编制文件
-/
def check_79e935a19015_21 : Rule := ⟨.compile, "市、县（市、区）人民政府", "森林火灾应急预案"⟩
theorem rule_79e935a19015_21 (e : Evidence) :
    review check_79e935a19015_21 e = .missing ↔ gap check_79e935a19015_21 e :=
  gap_iff check_79e935a19015_21 e
example : tests check_79e935a19015_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第八条（节选）　市、县（市、区）人民政府应当将残疾预防纳入基本公共卫生服务范围，
纳入或列入事项
-/
def check_5adcd3d18e69_8 : Rule := ⟨.includeIn "基本公共卫生服务范围", "市、县（市、区）人民政府", "残疾预防"⟩
theorem rule_5adcd3d18e69_8 (e : Evidence) :
    review check_5adcd3d18e69_8 e = .missing ↔ gap check_5adcd3d18e69_8 e :=
  gap_iff check_5adcd3d18e69_8 e
example : tests check_5adcd3d18e69_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当将无障碍环境建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5adcd3d18e69_45 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "无障碍环境建设"⟩
theorem rule_5adcd3d18e69_45 (e : Evidence) :
    review check_5adcd3d18e69_45 e = .missing ↔ gap check_5adcd3d18e69_45 e :=
  gap_iff check_5adcd3d18e69_45 e
example : tests check_5adcd3d18e69_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第四条（节选）　市、县（市、区）人民政府应当将法律援助工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7b021c09fea8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "法律援助工作"⟩
theorem rule_7b021c09fea8_4 (e : Evidence) :
    review check_7b021c09fea8_4 e = .missing ↔ gap check_7b021c09fea8_4 e :=
  gap_iff check_7b021c09fea8_4 e
example : tests check_7b021c09fea8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当设立法律援助专项资金，
建立或设立事项
-/
def check_7b021c09fea8_36 : Rule := ⟨.establish, "市、县（市、区）人民政府", "法律援助专项资金"⟩
theorem rule_7b021c09fea8_36 (e : Evidence) :
    review check_7b021c09fea8_36 e = .missing ↔ gap check_7b021c09fea8_36 e :=
  gap_iff check_7b021c09fea8_36 e
example : tests check_7b021c09fea8_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立流动人口服务管理信息系统，
建立或设立事项
-/
def check_66864027d765_8 : Rule := ⟨.establish, "市、县（市、区）人民政府", "流动人口服务管理信息系统"⟩
theorem rule_66864027d765_8 (e : Evidence) :
    review check_66864027d765_8 e = .missing ↔ gap check_66864027d765_8 e :=
  gap_iff check_66864027d765_8 e
example : tests check_66864027d765_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立和完善流动人口权益保障机制、社会保障体系和公共服务网络。
建立与健全事项
-/
def check_66864027d765_26 : Rule := ⟨.both, "市、县（市、区）人民政府", "流动人口权益保障机制、社会保障体系和公共服务网络"⟩
theorem rule_66864027d765_26 (e : Evidence) :
    review check_66864027d765_26 e = .missing ↔ gap check_66864027d765_26 e :=
  gap_iff check_66864027d765_26 e
example : tests check_66864027d765_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三十三条（节选）　住房和城乡建设、城乡管理、园林、水务等部门应当将海绵城市建设内容纳入建设工程质量监督范围，
纳入或列入事项
-/
def check_1364724a2e98_33 : Rule := ⟨.includeIn "建设工程质量监督范围", "住房和城乡建设、城乡管理、园林、水务等部门", "海绵城市建设内容"⟩
theorem rule_1364724a2e98_33 (e : Evidence) :
    review check_1364724a2e98_33 e = .missing ↔ gap check_1364724a2e98_33 e :=
  gap_iff check_1364724a2e98_33 e
example : tests check_1364724a2e98_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第十条（节选）　县（市、区）房产主管部门应当建立物业管理区域档案。
建立或设立事项
-/
def check_a9475638fdb3_10 : Rule := ⟨.establish, "县（市、区）房产主管部门", "物业管理区域档案"⟩
theorem rule_a9475638fdb3_10 (e : Evidence) :
    review check_a9475638fdb3_10 e = .missing ↔ gap check_a9475638fdb3_10 e :=
  gap_iff check_a9475638fdb3_10 e
example : tests check_a9475638fdb3_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当将物业管理工作纳入城市治理工作体系，
纳入或列入事项
-/
def check_a9475638fdb3_49 : Rule := ⟨.includeIn "城市治理工作体系", "市、县（市、区）人民政府", "物业管理工作"⟩
theorem rule_a9475638fdb3_49 (e : Evidence) :
    review check_a9475638fdb3_49 e = .missing ↔ gap check_a9475638fdb3_49 e :=
  gap_iff check_a9475638fdb3_49 e
example : tests check_a9475638fdb3_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十五条（节选）　街道办事处、乡（镇）人民政府应当建立联席会议制度。
建立或设立事项
-/
def check_a9475638fdb3_55 : Rule := ⟨.establish, "街道办事处、乡（镇）人民政府", "联席会议制度"⟩
theorem rule_a9475638fdb3_55 (e : Evidence) :
    review check_a9475638fdb3_55 e = .missing ↔ gap check_a9475638fdb3_55 e :=
  gap_iff check_a9475638fdb3_55 e
example : tests check_a9475638fdb3_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第二十四条（节选）　医疗机构用血应当制定用血计划，
制定文件
-/
def check_0d1e46b165a9_24 : Rule := ⟨.formulate, "医疗机构用血", "用血计划"⟩
theorem rule_0d1e46b165a9_24 (e : Evidence) :
    review check_0d1e46b165a9_24 e = .missing ↔ gap check_0d1e46b165a9_24 e :=
  gap_iff check_0d1e46b165a9_24 e
example : tests check_0d1e46b165a9_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当将电梯应急救援纳入应急救援体系，
纳入或列入事项
-/
def check_efcbc5125ba5_37 : Rule := ⟨.includeIn "应急救援体系", "市、县（市、区）人民政府", "电梯应急救援"⟩
theorem rule_efcbc5125ba5_37 (e : Evidence) :
    review check_efcbc5125ba5_37 e = .missing ↔ gap check_efcbc5125ba5_37 e :=
  gap_iff check_efcbc5125ba5_37 e
example : tests check_efcbc5125ba5_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第七条（节选）　市、县（市、区）人民政府应当把科学事业费、科技三项费纳入同级财政预算。
纳入或列入事项
-/
def check_7aa0757f96b2_7 : Rule := ⟨.includeIn "同级财政预算", "市、县（市、区）人民政府", "科学事业费、科技三项费"⟩
theorem rule_7aa0757f96b2_7 (e : Evidence) :
    review check_7aa0757f96b2_7 e = .missing ↔ gap check_7aa0757f96b2_7 e :=
  gap_iff check_7aa0757f96b2_7 e
example : tests check_7aa0757f96b2_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当建立科技经费投入和管理的奖励制度。
建立或设立事项
-/
def check_7aa0757f96b2_38 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科技经费投入和管理的奖励制度"⟩
theorem rule_7aa0757f96b2_38 (e : Evidence) :
    review check_7aa0757f96b2_38 e = .missing ↔ gap check_7aa0757f96b2_38 e :=
  gap_iff check_7aa0757f96b2_38 e
example : tests check_7aa0757f96b2_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第七条（节选）　科技基础条件平台应当建立信息管理系统，
建立或设立事项
-/
def check_1e83094b3ac4_7 : Rule := ⟨.establish, "科技基础条件平台", "信息管理系统"⟩
theorem rule_1e83094b3ac4_7 (e : Evidence) :
    review check_1e83094b3ac4_7 e = .missing ↔ gap check_1e83094b3ac4_7 e :=
  gap_iff check_1e83094b3ac4_7 e
example : tests check_1e83094b3ac4_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第五条（节选）　市、县（市、区）人民政府应当将促进科技风险投资工作纳入本地区科技发展规划和计划，
纳入或列入事项
-/
def check_4bca7d91571b_5 : Rule := ⟨.includeIn "本地区科技发展规划和计划", "市、县（市、区）人民政府", "促进科技风险投资工作"⟩
theorem rule_4bca7d91571b_5 (e : Evidence) :
    review check_4bca7d91571b_5 e = .missing ↔ gap check_4bca7d91571b_5 e :=
  gap_iff check_4bca7d91571b_5 e
example : tests check_4bca7d91571b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第八条（节选）　市、县（市、区）人民政府应当设立终身教育与学习型社会建设促进委员会，
建立或设立事项
-/
def check_13ee6d05dd8e_8 : Rule := ⟨.establish, "市、县（市、区）人民政府", "终身教育与学习型社会建设促进委员会"⟩
theorem rule_13ee6d05dd8e_8 (e : Evidence) :
    review check_13ee6d05dd8e_8 e = .missing ↔ gap check_13ee6d05dd8e_8 e :=
  gap_iff check_13ee6d05dd8e_8 e
example : tests check_13ee6d05dd8e_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当将终身教育经费列入本级政府教育经费预算，
纳入或列入事项
-/
def check_13ee6d05dd8e_21 : Rule := ⟨.includeIn "本级政府教育经费预算", "市、县（市、区）人民政府", "终身教育经费"⟩
theorem rule_13ee6d05dd8e_21 (e : Evidence) :
    review check_13ee6d05dd8e_21 e = .missing ↔ gap check_13ee6d05dd8e_21 e :=
  gap_iff check_13ee6d05dd8e_21 e
example : tests check_13ee6d05dd8e_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第六条（节选）　市、县（市、区）人民政府应当将绿色转型列入国民经济和社会发展规划。
纳入或列入事项
-/
def check_85861e3d6f3a_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "绿色转型"⟩
theorem rule_85861e3d6f3a_6 (e : Evidence) :
    review check_85861e3d6f3a_6 e = .missing ↔ gap check_85861e3d6f3a_6 e :=
  gap_iff check_85861e3d6f3a_6 e
example : tests check_85861e3d6f3a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第九条（节选）　市、县（市、区）人民政府、开发区管理委员会应当设立绿色转型专项资金，
建立或设立事项
-/
def check_85861e3d6f3a_9 : Rule := ⟨.establish, "市、县（市、区）人民政府、开发区管理委员会", "绿色转型专项资金"⟩
theorem rule_85861e3d6f3a_9 (e : Evidence) :
    review check_85861e3d6f3a_9 e = .missing ↔ gap check_85861e3d6f3a_9 e :=
  gap_iff check_85861e3d6f3a_9 e
example : tests check_85861e3d6f3a_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立适应绿色转型要求的宜居环境建设、教育、医疗、就业、住房管理体制和机制，
建立或设立事项
-/
def check_85861e3d6f3a_10 : Rule := ⟨.establish, "市、县（市、区）人民政府", "适应绿色转型要求的宜居环境建设、教育、医疗、就业、住房管理体制和机制"⟩
theorem rule_85861e3d6f3a_10 (e : Evidence) :
    review check_85861e3d6f3a_10 e = .missing ↔ gap check_85861e3d6f3a_10 e :=
  gap_iff check_85861e3d6f3a_10 e
example : tests check_85861e3d6f3a_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第十三条（节选）　市、县（市、区）人民政府、开发区管理委员会、市政府有关部门应当建立绿色转型信息平台，
建立或设立事项
-/
def check_85861e3d6f3a_13 : Rule := ⟨.establish, "市、县（市、区）人民政府、开发区管理委员会、市政府有关部门", "绿色转型信息平台"⟩
theorem rule_85861e3d6f3a_13 (e : Evidence) :
    review check_85861e3d6f3a_13 e = .missing ↔ gap check_85861e3d6f3a_13 e :=
  gap_iff check_85861e3d6f3a_13 e
example : tests check_85861e3d6f3a_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当将绿色转型培训纳入公务员培训规划，
纳入或列入事项
-/
def check_85861e3d6f3a_36 : Rule := ⟨.includeIn "公务员培训规划", "市、县（市、区）人民政府", "绿色转型培训"⟩
theorem rule_85861e3d6f3a_36 (e : Evidence) :
    review check_85861e3d6f3a_36 e = .missing ↔ gap check_85861e3d6f3a_36 e :=
  gap_iff check_85861e3d6f3a_36 e
example : tests check_85861e3d6f3a_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第三十九条（节选）　市、县（市、区）人民政府、开发区管理委员会应当将绿色转型纳入年度目标责任考核内容，
纳入或列入事项
-/
def check_85861e3d6f3a_39 : Rule := ⟨.includeIn "年度目标责任考核内容", "市、县（市、区）人民政府、开发区管理委员会", "绿色转型"⟩
theorem rule_85861e3d6f3a_39 (e : Evidence) :
    review check_85861e3d6f3a_39 e = .missing ↔ gap check_85861e3d6f3a_39 e :=
  gap_iff check_85861e3d6f3a_39 e
example : tests check_85861e3d6f3a_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第五条（节选）　市、县(市、区)人民政府应当将老年事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_8a3ff8ccc4bd_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县(市、区)人民政府", "老年事业"⟩
theorem rule_8a3ff8ccc4bd_5 (e : Evidence) :
    review check_8a3ff8ccc4bd_5 e = .missing ↔ gap check_8a3ff8ccc4bd_5 e :=
  gap_iff check_8a3ff8ccc4bd_5 e
example : tests check_8a3ff8ccc4bd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当建立交通事故应急救援体系，
建立或设立事项
-/
def check_58a46af76686_46 : Rule := ⟨.establish, "市、县（市、区）人民政府", "交通事故应急救援体系"⟩
theorem rule_58a46af76686_46 (e : Evidence) :
    review check_58a46af76686_46 e = .missing ↔ gap check_58a46af76686_46 e :=
  gap_iff check_58a46af76686_46 e
example : tests check_58a46af76686_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第五十八条（节选）　公安机关交通管理、城乡管理、交通运输、市场监督、应急管理等有关部门应当建立信息共享制度。
建立或设立事项
-/
def check_58a46af76686_58 : Rule := ⟨.establish, "公安机关交通管理、城乡管理、交通运输、市场监督、应急管理等有关部门", "信息共享制度"⟩
theorem rule_58a46af76686_58 (e : Evidence) :
    review check_58a46af76686_58 e = .missing ↔ gap check_58a46af76686_58 e :=
  gap_iff check_58a46af76686_58 e
example : tests check_58a46af76686_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
