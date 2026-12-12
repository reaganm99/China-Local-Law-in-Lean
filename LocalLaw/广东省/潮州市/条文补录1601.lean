import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第六条（节选）　市、县（区）人民政府应当将历史文化名城保护和监督管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c36883064121_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "历史文化名城保护和监督管理工作"⟩
theorem rule_c36883064121_6 (e : Evidence) :
    review check_c36883064121_6 e = .missing ↔ gap check_c36883064121_6 e :=
  gap_iff check_c36883064121_6 e
example : tests check_c36883064121_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第九条（节选）　教育主管部门应当将本地历史文化知识列入中、小学在校学生课外教育内容，
纳入或列入事项
-/
def check_c36883064121_9 : Rule := ⟨.includeIn "中、小学在校学生课外教育内容", "教育主管部门", "本地历史文化知识"⟩
theorem rule_c36883064121_9 (e : Evidence) :
    review check_c36883064121_9 e = .missing ↔ gap check_c36883064121_9 e :=
  gap_iff check_c36883064121_9 e
example : tests check_c36883064121_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第十条（节选）　市、县（区）人民政府应当建立符合世界文化遗产要求的监测体系，
建立或设立事项
-/
def check_c36883064121_10 : Rule := ⟨.establish, "市、县（区）人民政府", "符合世界文化遗产要求的监测体系"⟩
theorem rule_c36883064121_10 (e : Evidence) :
    review check_c36883064121_10 e = .missing ↔ gap check_c36883064121_10 e :=
  gap_iff check_c36883064121_10 e
example : tests check_c36883064121_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第五条（节选）　市、县（区）人民政府应当将古茶树保护经费列入本级财政预算，
纳入或列入事项
-/
def check_c1244ccf90f3_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "古茶树保护经费"⟩
theorem rule_c1244ccf90f3_5 (e : Evidence) :
    review check_c1244ccf90f3_5 e = .missing ↔ gap check_c1244ccf90f3_5 e :=
  gap_iff check_c1244ccf90f3_5 e
example : tests check_c1244ccf90f3_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第十二条（节选）　各级工艺美术主管部门应当制定工艺美术技艺保密管理办法，
制定文件
-/
def check_bf899bf67042_12 : Rule := ⟨.formulate, "各级工艺美术主管部门", "工艺美术技艺保密管理办法"⟩
theorem rule_bf899bf67042_12 (e : Evidence) :
    review check_bf899bf67042_12 e = .missing ↔ gap check_bf899bf67042_12 e :=
  gap_iff check_bf899bf67042_12 e
example : tests check_bf899bf67042_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第七条（节选）　市、县（区）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5a4520f509c9_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "志愿服务事业"⟩
theorem rule_5a4520f509c9_7 (e : Evidence) :
    review check_5a4520f509c9_7 e = .missing ↔ gap check_5a4520f509c9_7 e :=
  gap_iff check_5a4520f509c9_7 e
example : tests check_5a4520f509c9_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第九条（节选）　建设项目监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_d550d5eb17b2_9 : Rule := ⟨.includeIn "工程监理范围", "建设项目监理单位", "扬尘污染防治"⟩
theorem rule_d550d5eb17b2_9 (e : Evidence) :
    review check_d550d5eb17b2_9 e = .missing ↔ gap check_d550d5eb17b2_9 e :=
  gap_iff check_d550d5eb17b2_9 e
example : tests check_d550d5eb17b2_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第二十二条（节选）　市、县（区）生态环境主管部门应当将扬尘污染纳入环境信息管理系统，
纳入或列入事项
-/
def check_d550d5eb17b2_22 : Rule := ⟨.includeIn "环境信息管理系统", "市、县（区）生态环境主管部门", "扬尘污染"⟩
theorem rule_d550d5eb17b2_22 (e : Evidence) :
    review check_d550d5eb17b2_22 e = .missing ↔ gap check_d550d5eb17b2_22 e :=
  gap_iff check_d550d5eb17b2_22 e
example : tests check_d550d5eb17b2_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第十五条（节选）　市、县（区）人民政府应当建立旅游资源保护机制，
建立或设立事项
-/
def check_2b4f352f131a_15 : Rule := ⟨.establish, "市、县（区）人民政府", "旅游资源保护机制"⟩
theorem rule_2b4f352f131a_15 (e : Evidence) :
    review check_2b4f352f131a_15 e = .missing ↔ gap check_2b4f352f131a_15 e :=
  gap_iff check_2b4f352f131a_15 e
example : tests check_2b4f352f131a_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十七条（节选）　市、县（区）人民政府应当完善文化旅游信息共享和发布机制，
健全或完善事项
-/
def check_2b4f352f131a_37 : Rule := ⟨.improve, "市、县（区）人民政府", "文化旅游信息共享和发布机制"⟩
theorem rule_2b4f352f131a_37 (e : Evidence) :
    review check_2b4f352f131a_37 e = .missing ↔ gap check_2b4f352f131a_37 e :=
  gap_iff check_2b4f352f131a_37 e
example : tests check_2b4f352f131a_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四十五条（节选）　市、县（区）文化和旅游主管部门应当建立日常检查、定期检查以及与相关部门联合检查的监督管理制度，
建立或设立事项
-/
def check_2b4f352f131a_45 : Rule := ⟨.establish, "市、县（区）文化和旅游主管部门", "日常检查、定期检查以及与相关部门联合检查的监督管理制度"⟩
theorem rule_2b4f352f131a_45 (e : Evidence) :
    review check_2b4f352f131a_45 e = .missing ↔ gap check_2b4f352f131a_45 e :=
  gap_iff check_2b4f352f131a_45 e
example : tests check_2b4f352f131a_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_16a035487d98_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_16a035487d98_4 (e : Evidence) :
    review check_16a035487d98_4 e = .missing ↔ gap check_16a035487d98_4 e :=
  gap_iff check_16a035487d98_4 e
example : tests check_16a035487d98_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第三十三条（节选）　物流配送、邮政、快递业务经营者应当建立内部交通安全、文明出行管理制度，
建立或设立事项
-/
def check_16a035487d98_33 : Rule := ⟨.establish, "物流配送、邮政、快递业务经营者", "内部交通安全、文明出行管理制度"⟩
theorem rule_16a035487d98_33 (e : Evidence) :
    review check_16a035487d98_33 e = .missing ↔ gap check_16a035487d98_33 e :=
  gap_iff check_16a035487d98_33 e
example : tests check_16a035487d98_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第十五条（节选）　市、县（区）人民政府应当将潮剧演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_6261a15caed8_15 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（区）人民政府", "潮剧演出"⟩
theorem rule_6261a15caed8_15 (e : Evidence) :
    review check_6261a15caed8_15 e = .missing ↔ gap check_6261a15caed8_15 e :=
  gap_iff check_6261a15caed8_15 e
example : tests check_6261a15caed8_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第三条（节选）　市、县（区）人民政府应当将潮州菜产业发展纳入本级国民经济和社会发展相关规划，
纳入或列入事项
-/
def check_1958b54b07d0_3 : Rule := ⟨.includeIn "本级国民经济和社会发展相关规划", "市、县（区）人民政府", "潮州菜产业发展"⟩
theorem rule_1958b54b07d0_3 (e : Evidence) :
    review check_1958b54b07d0_3 e = .missing ↔ gap check_1958b54b07d0_3 e :=
  gap_iff check_1958b54b07d0_3 e
example : tests check_1958b54b07d0_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文节选
第五条（节选）　市、县（区）人民政府应当将潮州菜传承和产业促进工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_1958b54b07d0_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "潮州菜传承和产业促进工作经费"⟩
theorem rule_1958b54b07d0_5 (e : Evidence) :
    review check_1958b54b07d0_5 e = .missing ↔ gap check_1958b54b07d0_5 e :=
  gap_iff check_1958b54b07d0_5 e
example : tests check_1958b54b07d0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第六条（节选）　市、县（区）人民政府应当建立完善资金投入机制，
建立与健全事项
-/
def check_6de722df97af_6 : Rule := ⟨.both, "市、县（区）人民政府", "资金投入机制"⟩
theorem rule_6de722df97af_6 (e : Evidence) :
    review check_6de722df97af_6 e = .missing ↔ gap check_6de722df97af_6 e :=
  gap_iff check_6de722df97af_6 e
example : tests check_6de722df97af_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第七条（节选）　市、县（区）发展和改革部门应当建立对破坏电力设施行为的检举奖励制度并明确具体奖励标准。
建立或设立事项
-/
def check_741c424fed92_7 : Rule := ⟨.establish, "市、县（区）发展和改革部门", "对破坏电力设施行为的检举奖励制度并明确具体奖励标准"⟩
theorem rule_741c424fed92_7 (e : Evidence) :
    review check_741c424fed92_7 e = .missing ↔ gap check_741c424fed92_7 e :=
  gap_iff check_741c424fed92_7 e
example : tests check_741c424fed92_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第九条（节选）　编制城市新区、旧城区改造及工业园区规划，应当将电力设施布局规划纳入其控制性详细规划，
纳入或列入事项
-/
def check_741c424fed92_9 : Rule := ⟨.includeIn "其控制性详细规划", "编制城市新区、旧城区改造及工业园区规划，", "电力设施布局规划"⟩
theorem rule_741c424fed92_9 (e : Evidence) :
    review check_741c424fed92_9 e = .missing ↔ gap check_741c424fed92_9 e :=
  gap_iff check_741c424fed92_9 e
example : tests check_741c424fed92_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第十六条（节选）　市、县（区）人民政府应当将红色文化资源保护利用经费列入本级财政预算，
纳入或列入事项
-/
def check_c27a8ab3f674_16 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "红色文化资源保护利用经费"⟩
theorem rule_c27a8ab3f674_16 (e : Evidence) :
    review check_c27a8ab3f674_16 e = .missing ↔ gap check_c27a8ab3f674_16 e :=
  gap_iff check_c27a8ab3f674_16 e
example : tests check_c27a8ab3f674_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第四条（节选）　市、县（区）人民政府应当将韩江流域水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2c098f55f5e7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "韩江流域水环境保护工作"⟩
theorem rule_2c098f55f5e7_4 (e : Evidence) :
    review check_2c098f55f5e7_4 e = .missing ↔ gap check_2c098f55f5e7_4 e :=
  gap_iff check_2c098f55f5e7_4 e
example : tests check_2c098f55f5e7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第九条（节选）　市、县（区）有关部门应当建立防治韩江流域水体污染的应急处置机制，
建立或设立事项
-/
def check_2c098f55f5e7_9 : Rule := ⟨.establish, "市、县（区）有关部门", "防治韩江流域水体污染的应急处置机制"⟩
theorem rule_2c098f55f5e7_9 (e : Evidence) :
    review check_2c098f55f5e7_9 e = .missing ↔ gap check_2c098f55f5e7_9 e :=
  gap_iff check_2c098f55f5e7_9 e
example : tests check_2c098f55f5e7_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第十一条（节选）　市、县（区）人民政府应当建立韩江流域水环境保护目标责任制和考核评价制度，
建立或设立事项
-/
def check_2c098f55f5e7_11 : Rule := ⟨.establish, "市、县（区）人民政府", "韩江流域水环境保护目标责任制和考核评价制度"⟩
theorem rule_2c098f55f5e7_11 (e : Evidence) :
    review check_2c098f55f5e7_11 e = .missing ↔ gap check_2c098f55f5e7_11 e :=
  gap_iff check_2c098f55f5e7_11 e
example : tests check_2c098f55f5e7_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
