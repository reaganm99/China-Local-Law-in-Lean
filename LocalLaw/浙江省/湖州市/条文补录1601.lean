import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十条（节选）　市、区县人民政府应当将乡村旅游用地纳入乡村产业发展用地保障范围，
纳入或列入事项
-/
def check_3e788260db51_20 : Rule := ⟨.includeIn "乡村产业发展用地保障范围", "市、区县人民政府", "乡村旅游用地"⟩
theorem rule_3e788260db51_20 (e : Evidence) :
    review check_3e788260db51_20 e = .missing ↔ gap check_3e788260db51_20 e :=
  gap_iff check_3e788260db51_20 e
example : tests check_3e788260db51_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第二十五条（节选）　市、区县人民政府应当将乡村旅游安全纳入安全生产监管责任体系，
纳入或列入事项
-/
def check_3e788260db51_25 : Rule := ⟨.includeIn "安全生产监管责任体系", "市、区县人民政府", "乡村旅游安全"⟩
theorem rule_3e788260db51_25 (e : Evidence) :
    review check_3e788260db51_25 e = .missing ↔ gap check_3e788260db51_25 e :=
  gap_iff check_3e788260db51_25 e
example : tests check_3e788260db51_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第九条（节选）　市、区县人民政府应当将农贸市场纳入保障民生、应急保供体系。
纳入或列入事项
-/
def check_c6dcdc1f69a7_9 : Rule := ⟨.includeIn "保障民生、应急保供体系", "市、区县人民政府", "农贸市场"⟩
theorem rule_c6dcdc1f69a7_9 (e : Evidence) :
    review check_c6dcdc1f69a7_9 e = .missing ↔ gap check_c6dcdc1f69a7_9 e :=
  gap_iff check_c6dcdc1f69a7_9 e
example : tests check_c6dcdc1f69a7_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第四条（节选）　市、区县人民政府应当将客运出租汽车行业发展纳入综合交通运输发展规划，
纳入或列入事项
-/
def check_7a0e1e066337_4 : Rule := ⟨.includeIn "综合交通运输发展规划", "市、区县人民政府", "客运出租汽车行业发展"⟩
theorem rule_7a0e1e066337_4 (e : Evidence) :
    review check_7a0e1e066337_4 e = .missing ↔ gap check_7a0e1e066337_4 e :=
  gap_iff check_7a0e1e066337_4 e
example : tests check_7a0e1e066337_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第二十五条（节选）　市、区县人民政府应当将充电站（桩）、加气站等配套服务设施纳入城市基础设施建设规划，
纳入或列入事项
-/
def check_7a0e1e066337_25 : Rule := ⟨.includeIn "城市基础设施建设规划", "市、区县人民政府", "充电站（桩）、加气站等配套服务设施"⟩
theorem rule_7a0e1e066337_25 (e : Evidence) :
    review check_7a0e1e066337_25 e = .missing ↔ gap check_7a0e1e066337_25 e :=
  gap_iff check_7a0e1e066337_25 e
example : tests check_7a0e1e066337_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三十一条（节选）　市、区县人民政府应当将居家养老服务所需经费列入财政预算。
纳入或列入事项
-/
def check_0f1d40b64078_31 : Rule := ⟨.includeIn "财政预算", "市、区县人民政府", "居家养老服务所需经费"⟩
theorem rule_0f1d40b64078_31 (e : Evidence) :
    review check_0f1d40b64078_31 e = .missing ↔ gap check_0f1d40b64078_31 e :=
  gap_iff check_0f1d40b64078_31 e
example : tests check_0f1d40b64078_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第十四条（节选）　市、县人民政府应当完善政府定价的停车场所收费管理办法，
健全或完善事项
-/
def check_772446791586_14 : Rule := ⟨.improve, "市、县人民政府", "政府定价的停车场所收费管理办法"⟩
theorem rule_772446791586_14 (e : Evidence) :
    review check_772446791586_14 e = .missing ↔ gap check_772446791586_14 e :=
  gap_iff check_772446791586_14 e
example : tests check_772446791586_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第八条（节选）　学校等各类教育机构应当将文明行为纳入教育、教学内容，
纳入或列入事项
-/
def check_e82a6e792077_8 : Rule := ⟨.includeIn "教育、教学内容", "学校等各类教育机构", "文明行为"⟩
theorem rule_e82a6e792077_8 (e : Evidence) :
    review check_e82a6e792077_8 e = .missing ↔ gap check_e82a6e792077_8 e :=
  gap_iff check_e82a6e792077_8 e
example : tests check_e82a6e792077_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第十九条（节选）　市、县（区）精神文明建设委员会应当健全文明建设目标责任制，
健全或完善事项
-/
def check_e82a6e792077_19 : Rule := ⟨.improve, "市、县（区）精神文明建设委员会", "文明建设目标责任制"⟩
theorem rule_e82a6e792077_19 (e : Evidence) :
    review check_e82a6e792077_19 e = .missing ↔ gap check_e82a6e792077_19 e :=
  gap_iff check_e82a6e792077_19 e
example : tests check_e82a6e792077_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十三条（节选）　国家机关、企事业单位、社会团体、其他组织应当制定文明行为规范引导措施和行业文明行为标准，
制定文件
-/
def check_e82a6e792077_23 : Rule := ⟨.formulate, "国家机关、企事业单位、社会团体、其他组织", "文明行为规范引导措施和行业文明行为标准"⟩
theorem rule_e82a6e792077_23 (e : Evidence) :
    review check_e82a6e792077_23 e = .missing ↔ gap check_e82a6e792077_23 e :=
  gap_iff check_e82a6e792077_23 e
example : tests check_e82a6e792077_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第五条（节选）　桑基鱼塘系统所在地的乡镇人民政府、街道办事处应当建立桑基鱼塘系统日常巡查等制度，
建立或设立事项
-/
def check_84f01610e703_5 : Rule := ⟨.establish, "桑基鱼塘系统所在地的乡镇人民政府、街道办事处", "桑基鱼塘系统日常巡查等制度"⟩
theorem rule_84f01610e703_5 (e : Evidence) :
    review check_84f01610e703_5 e = .missing ↔ gap check_84f01610e703_5 e :=
  gap_iff check_84f01610e703_5 e
example : tests check_84f01610e703_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第十条（节选）　市、相关区县人民政府应当将桑基鱼塘系统保护资金列入本级财政预算，
纳入或列入事项
-/
def check_84f01610e703_10 : Rule := ⟨.includeIn "本级财政预算", "市、相关区县人民政府", "桑基鱼塘系统保护资金"⟩
theorem rule_84f01610e703_10 (e : Evidence) :
    review check_84f01610e703_10 e = .missing ↔ gap check_84f01610e703_10 e :=
  gap_iff check_84f01610e703_10 e
example : tests check_84f01610e703_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第四条（节选）　市、区县人民政府应当将物业管理纳入基层治理体系，
纳入或列入事项
-/
def check_4b20664d0edc_4 : Rule := ⟨.includeIn "基层治理体系", "市、区县人民政府", "物业管理"⟩
theorem rule_4b20664d0edc_4 (e : Evidence) :
    review check_4b20664d0edc_4 e = .missing ↔ gap check_4b20664d0edc_4 e :=
  gap_iff check_4b20664d0edc_4 e
example : tests check_4b20664d0edc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十六条（节选）　市、区县人民政府应当制定老旧住宅小区整治改造计划，
制定文件
-/
def check_4b20664d0edc_36 : Rule := ⟨.formulate, "市、区县人民政府", "老旧住宅小区整治改造计划"⟩
theorem rule_4b20664d0edc_36 (e : Evidence) :
    review check_4b20664d0edc_36 e = .missing ↔ gap check_4b20664d0edc_36 e :=
  gap_iff check_4b20664d0edc_36 e
example : tests check_4b20664d0edc_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十九条（节选）　区县综合行政执法、公安、建设、自然资源和规划、市场监督管理、生态环境、消防救援等部门和机构应当建立住宅小区执法工作责任区制度，
建立或设立事项
-/
def check_4b20664d0edc_39 : Rule := ⟨.establish, "区县综合行政执法、公安、建设、自然资源和规划、市场监督管理、生态环境、消防救援等部门和机构", "住宅小区执法工作责任区制度"⟩
theorem rule_4b20664d0edc_39 (e : Evidence) :
    review check_4b20664d0edc_39 e = .missing ↔ gap check_4b20664d0edc_39 e :=
  gap_iff check_4b20664d0edc_39 e
example : tests check_4b20664d0edc_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十条（节选）　市生态文明典范城市建设议事协调机制应当制定年度计划，
制定文件
-/
def check_8e345b48dcf6_10 : Rule := ⟨.formulate, "市生态文明典范城市建设议事协调机制", "年度计划"⟩
theorem rule_8e345b48dcf6_10 (e : Evidence) :
    review check_8e345b48dcf6_10 e = .missing ↔ gap check_8e345b48dcf6_10 e :=
  gap_iff check_8e345b48dcf6_10 e
example : tests check_8e345b48dcf6_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十一条（节选）　市、区县人民政府应当完善塑料污染全链条治理体系，
健全或完善事项
-/
def check_8e345b48dcf6_41 : Rule := ⟨.improve, "市、区县人民政府", "塑料污染全链条治理体系"⟩
theorem rule_8e345b48dcf6_41 (e : Evidence) :
    review check_8e345b48dcf6_41 e = .missing ↔ gap check_8e345b48dcf6_41 e :=
  gap_iff check_8e345b48dcf6_41 e
example : tests check_8e345b48dcf6_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十六条（节选）　市、区县人民政府应当将生态文明教育纳入国民教育体系和领导干部、公务员、事业单位工作人员培训体系。
纳入或列入事项
-/
def check_8e345b48dcf6_56 : Rule := ⟨.includeIn "国民教育体系和领导干部、公务员、事业单位工作人员培训体系", "市、区县人民政府", "生态文明教育"⟩
theorem rule_8e345b48dcf6_56 (e : Evidence) :
    review check_8e345b48dcf6_56 e = .missing ↔ gap check_8e345b48dcf6_56 e :=
  gap_iff check_8e345b48dcf6_56 e
example : tests check_8e345b48dcf6_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第二十五条（节选）　市、县（区）人民政府应当建立电梯应急救援协调机制，
建立或设立事项
-/
def check_f53673ae11d6_25 : Rule := ⟨.establish, "市、县（区）人民政府", "电梯应急救援协调机制"⟩
theorem rule_f53673ae11d6_25 (e : Evidence) :
    review check_f53673ae11d6_25 e = .missing ↔ gap check_f53673ae11d6_25 e :=
  gap_iff check_f53673ae11d6_25 e
example : tests check_f53673ae11d6_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三十二条（节选）　市、区县人民政府应当将船舶污染事故应急处置工作纳入应急管理体系，
纳入或列入事项
-/
def check_52f1fd04151d_32 : Rule := ⟨.includeIn "应急管理体系", "市、区县人民政府", "船舶污染事故应急处置工作"⟩
theorem rule_52f1fd04151d_32 (e : Evidence) :
    review check_52f1fd04151d_32 e = .missing ↔ gap check_52f1fd04151d_32 e :=
  gap_iff check_52f1fd04151d_32 e
example : tests check_52f1fd04151d_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第三十五条（节选）　市、区县人民政府应当建立和完善新型职业农民教育培训体系，
建立与健全事项
-/
def check_bc287a6484ac_35 : Rule := ⟨.both, "市、区县人民政府", "新型职业农民教育培训体系"⟩
theorem rule_bc287a6484ac_35 (e : Evidence) :
    review check_bc287a6484ac_35 e = .missing ↔ gap check_bc287a6484ac_35 e :=
  gap_iff check_bc287a6484ac_35 e
example : tests check_bc287a6484ac_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
