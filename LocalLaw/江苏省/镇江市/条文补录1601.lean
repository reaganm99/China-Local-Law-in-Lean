import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第八条（节选）　物业管理主管部门、街道办镇政府、居（村）民委员会、行业协会等应当建立和完善物业管理纠纷处理机制，
建立与健全事项
-/
def check_d7f796a17a9e_8 : Rule := ⟨.both, "物业管理主管部门、街道办镇政府、居（村）民委员会、行业协会等", "物业管理纠纷处理机制"⟩
theorem rule_d7f796a17a9e_8 (e : Evidence) :
    review check_d7f796a17a9e_8 e = .missing ↔ gap check_d7f796a17a9e_8 e :=
  gap_iff check_d7f796a17a9e_8 e
example : tests check_d7f796a17a9e_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三十三条（节选）　辖市（区）交通运输主管部门、镇人民政府和街道办事处应当建立养护维修信息档案，
建立或设立事项
-/
def check_55469f52a95f_33 : Rule := ⟨.establish, "辖市（区）交通运输主管部门、镇人民政府和街道办事处", "养护维修信息档案"⟩
theorem rule_55469f52a95f_33 (e : Evidence) :
    review check_55469f52a95f_33 e = .missing ↔ gap check_55469f52a95f_33 e :=
  gap_iff check_55469f52a95f_33 e
example : tests check_55469f52a95f_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第七条（节选）　市、县级市（区）人民政府应当将农贸市场规划纳入详细规划，
纳入或列入事项
-/
def check_2b7ce37ec522_7 : Rule := ⟨.includeIn "详细规划", "市、县级市（区）人民政府", "农贸市场规划"⟩
theorem rule_2b7ce37ec522_7 (e : Evidence) :
    review check_2b7ce37ec522_7 e = .missing ↔ gap check_2b7ce37ec522_7 e :=
  gap_iff check_2b7ce37ec522_7 e
example : tests check_2b7ce37ec522_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第十二条（节选）　新建、改建、扩建农贸市场，应当建立电子化交易、追溯和管理系统，
建立或设立事项
-/
def check_2b7ce37ec522_12 : Rule := ⟨.establish, "新建、改建、扩建农贸市场，", "电子化交易、追溯和管理系统"⟩
theorem rule_2b7ce37ec522_12 (e : Evidence) :
    review check_2b7ce37ec522_12 e = .missing ↔ gap check_2b7ce37ec522_12 e :=
  gap_iff check_2b7ce37ec522_12 e
example : tests check_2b7ce37ec522_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第五条（节选）　市、县级市（区）人民政府应当将历史文化名城保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cb9e1d1b3a21_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市（区）人民政府", "历史文化名城保护工作"⟩
theorem rule_cb9e1d1b3a21_5 (e : Evidence) :
    review check_cb9e1d1b3a21_5 e = .missing ↔ gap check_cb9e1d1b3a21_5 e :=
  gap_iff check_cb9e1d1b3a21_5 e
example : tests check_cb9e1d1b3a21_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第十三条（节选）　市、县级市人民政府应当建立历史文化名城保护名录制度，
建立或设立事项
-/
def check_cb9e1d1b3a21_13 : Rule := ⟨.establish, "市、县级市人民政府", "历史文化名城保护名录制度"⟩
theorem rule_cb9e1d1b3a21_13 (e : Evidence) :
    review check_cb9e1d1b3a21_13 e = .missing ↔ gap check_cb9e1d1b3a21_13 e :=
  gap_iff check_cb9e1d1b3a21_13 e
example : tests check_cb9e1d1b3a21_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第十九条（节选）　市、县级市（区）人民政府应当健全社会心理服务体系和危机干预机制，
健全或完善事项
-/
def check_93acef6c4369_19 : Rule := ⟨.improve, "市、县级市（区）人民政府", "社会心理服务体系和危机干预机制"⟩
theorem rule_93acef6c4369_19 (e : Evidence) :
    review check_93acef6c4369_19 e = .missing ↔ gap check_93acef6c4369_19 e :=
  gap_iff check_93acef6c4369_19 e
example : tests check_93acef6c4369_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第二十三条（节选）　市、县级市（区）人民政府应当建立健全网格员职业技能培训机制。
建立与健全事项
-/
def check_93acef6c4369_23 : Rule := ⟨.both, "市、县级市（区）人民政府", "网格员职业技能培训机制"⟩
theorem rule_93acef6c4369_23 (e : Evidence) :
    review check_93acef6c4369_23 e = .missing ↔ gap check_93acef6c4369_23 e :=
  gap_iff check_93acef6c4369_23 e
example : tests check_93acef6c4369_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三条（节选）　市、县级市（区）人民政府应当建立统筹管理、分级负责、综合协调、社会参与的房屋安全管理制度，
建立或设立事项
-/
def check_c5fafa6f8ab2_3 : Rule := ⟨.establish, "市、县级市（区）人民政府", "统筹管理、分级负责、综合协调、社会参与的房屋安全管理制度"⟩
theorem rule_c5fafa6f8ab2_3 (e : Evidence) :
    review check_c5fafa6f8ab2_3 e = .missing ↔ gap check_c5fafa6f8ab2_3 e :=
  gap_iff check_c5fafa6f8ab2_3 e
example : tests check_c5fafa6f8ab2_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第十五条（节选）　市、县级市（区）人民政府应当制定重污染天气应对预案，
制定文件
-/
def check_1e7b3b9168d1_15 : Rule := ⟨.formulate, "市、县级市（区）人民政府", "重污染天气应对预案"⟩
theorem rule_1e7b3b9168d1_15 (e : Evidence) :
    review check_1e7b3b9168d1_15 e = .missing ↔ gap check_1e7b3b9168d1_15 e :=
  gap_iff check_1e7b3b9168d1_15 e
example : tests check_1e7b3b9168d1_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第三条（节选）　文明行为促进工作应当完善党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作机制。
健全或完善事项
-/
def check_a13ccf2e9f5c_3 : Rule := ⟨.improve, "文明行为促进工作", "党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作机制"⟩
theorem rule_a13ccf2e9f5c_3 (e : Evidence) :
    review check_a13ccf2e9f5c_3 e = .missing ↔ gap check_a13ccf2e9f5c_3 e :=
  gap_iff check_a13ccf2e9f5c_3 e
example : tests check_a13ccf2e9f5c_3 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十三条（节选）　市、县级市（区）人民政府应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_a13ccf2e9f5c_23 : Rule := ⟨.both, "市、县级市（区）人民政府", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_a13ccf2e9f5c_23 (e : Evidence) :
    review check_a13ccf2e9f5c_23 e = .missing ↔ gap check_a13ccf2e9f5c_23 e :=
  gap_iff check_a13ccf2e9f5c_23 e
example : tests check_a13ccf2e9f5c_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十六条（节选）　国家机关、企业事业单位、社会团体应当将文明行为规范纳入本单位入职培训、岗位培训内容。
纳入或列入事项
-/
def check_a13ccf2e9f5c_26 : Rule := ⟨.includeIn "本单位入职培训、岗位培训内容", "国家机关、企业事业单位、社会团体", "文明行为规范"⟩
theorem rule_a13ccf2e9f5c_26 (e : Evidence) :
    review check_a13ccf2e9f5c_26 e = .missing ↔ gap check_a13ccf2e9f5c_26 e :=
  gap_iff check_a13ccf2e9f5c_26 e
example : tests check_a13ccf2e9f5c_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第十二条（节选）　水行政主管部门应当制定监管方案，
制定文件
-/
def check_1fdde00d4b74_12 : Rule := ⟨.formulate, "水行政主管部门", "监管方案"⟩
theorem rule_1fdde00d4b74_12 (e : Evidence) :
    review check_1fdde00d4b74_12 e = .missing ↔ gap check_1fdde00d4b74_12 e :=
  gap_iff check_1fdde00d4b74_12 e
example : tests check_1fdde00d4b74_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第十四条（节选）　市人民政府应当建立跨县重要河道断面水质交接责任制，
建立或设立事项
-/
def check_1fdde00d4b74_14 : Rule := ⟨.establish, "市人民政府", "跨县重要河道断面水质交接责任制"⟩
theorem rule_1fdde00d4b74_14 (e : Evidence) :
    review check_1fdde00d4b74_14 e = .missing ↔ gap check_1fdde00d4b74_14 e :=
  gap_iff check_1fdde00d4b74_14 e
example : tests check_1fdde00d4b74_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第十八条（节选）　市、县级市（区）人民政府应当建立健全水文化公共服务体系，
建立与健全事项
-/
def check_1fdde00d4b74_18 : Rule := ⟨.both, "市、县级市（区）人民政府", "水文化公共服务体系"⟩
theorem rule_1fdde00d4b74_18 (e : Evidence) :
    review check_1fdde00d4b74_18 e = .missing ↔ gap check_1fdde00d4b74_18 e :=
  gap_iff check_1fdde00d4b74_18 e
example : tests check_1fdde00d4b74_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第十一条（节选）　商业集中区、化工园区、商贸物流园区等区域应当建立消防安全区域联防组织。
建立或设立事项
-/
def check_5f98bc38da1f_11 : Rule := ⟨.establish, "商业集中区、化工园区、商贸物流园区等区域", "消防安全区域联防组织"⟩
theorem rule_5f98bc38da1f_11 (e : Evidence) :
    review check_5f98bc38da1f_11 e = .missing ↔ gap check_5f98bc38da1f_11 e :=
  gap_iff check_5f98bc38da1f_11 e
example : tests check_5f98bc38da1f_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十三条（节选）　历史文化街区、名镇、名村和文物建筑的管理、使用单位，应当制定灭火和应急疏散预案，
制定文件
-/
def check_5f98bc38da1f_23 : Rule := ⟨.formulate, "历史文化街区、名镇、名村和文物建筑的管理、使用单位，", "灭火和应急疏散预案"⟩
theorem rule_5f98bc38da1f_23 (e : Evidence) :
    review check_5f98bc38da1f_23 e = .missing ↔ gap check_5f98bc38da1f_23 e :=
  gap_iff check_5f98bc38da1f_23 e
example : tests check_5f98bc38da1f_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十九条（节选）　教育、人社、科技、司法等部门应当将消防法律、法规、规章和消防安全知识列入教学、培训、科普和普法内容。
纳入或列入事项
-/
def check_5f98bc38da1f_39 : Rule := ⟨.includeIn "教学、培训、科普和普法内容", "教育、人社、科技、司法等部门", "消防法律、法规、规章和消防安全知识"⟩
theorem rule_5f98bc38da1f_39 (e : Evidence) :
    review check_5f98bc38da1f_39 e = .missing ↔ gap check_5f98bc38da1f_39 e :=
  gap_iff check_5f98bc38da1f_39 e
example : tests check_5f98bc38da1f_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第二十七条（节选）　电梯检验、检测机构应当建立符合电梯动态监督管理要求的检验、检测数据信息交换系统，
建立或设立事项
-/
def check_e68a25aa4d11_27 : Rule := ⟨.establish, "电梯检验、检测机构", "符合电梯动态监督管理要求的检验、检测数据信息交换系统"⟩
theorem rule_e68a25aa4d11_27 (e : Evidence) :
    review check_e68a25aa4d11_27 e = .missing ↔ gap check_e68a25aa4d11_27 e :=
  gap_iff check_e68a25aa4d11_27 e
example : tests check_e68a25aa4d11_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第四条（节选）　市、辖市（区）人民政府应当将非遗代表性传承人的传承、传播工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_7da007a04c20_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、辖市（区）人民政府", "非遗代表性传承人的传承、传播工作"⟩
theorem rule_7da007a04c20_4 (e : Evidence) :
    review check_7da007a04c20_4 e = .missing ↔ gap check_7da007a04c20_4 e :=
  gap_iff check_7da007a04c20_4 e
example : tests check_7da007a04c20_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十三条（节选）　市、辖市（区）文化主管部门应当建立非遗代表性传承人评审委员会并制定评审规则。
建立或设立事项
-/
def check_7da007a04c20_13 : Rule := ⟨.establish, "市、辖市（区）文化主管部门", "非遗代表性传承人评审委员会并制定评审规则"⟩
theorem rule_7da007a04c20_13 (e : Evidence) :
    review check_7da007a04c20_13 e = .missing ↔ gap check_7da007a04c20_13 e :=
  gap_iff check_7da007a04c20_13 e
example : tests check_7da007a04c20_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第二十四条（节选）　市、辖市（区）文化主管部门应当建立非遗代表性传承人档案，
建立或设立事项
-/
def check_7da007a04c20_24 : Rule := ⟨.establish, "市、辖市（区）文化主管部门", "非遗代表性传承人档案"⟩
theorem rule_7da007a04c20_24 (e : Evidence) :
    review check_7da007a04c20_24 e = .missing ↔ gap check_7da007a04c20_24 e :=
  gap_iff check_7da007a04c20_24 e
example : tests check_7da007a04c20_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十五条（节选）　取得集体商标、地理标志产品专用标志使用权的生产者，应当建立集体商标、地理标志产品专用标志的相关管理制度，
建立或设立事项
-/
def check_f257aa95d353_15 : Rule := ⟨.establish, "取得集体商标、地理标志产品专用标志使用权的生产者，", "集体商标、地理标志产品专用标志的相关管理制度"⟩
theorem rule_f257aa95d353_15 (e : Evidence) :
    review check_f257aa95d353_15 e = .missing ↔ gap check_f257aa95d353_15 e :=
  gap_iff check_f257aa95d353_15 e
example : tests check_f257aa95d353_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第十七条（节选）　市、辖市（区）人民政府应当将镇江香醋产业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f257aa95d353_17 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、辖市（区）人民政府", "镇江香醋产业发展"⟩
theorem rule_f257aa95d353_17 (e : Evidence) :
    review check_f257aa95d353_17 e = .missing ↔ gap check_f257aa95d353_17 e :=
  gap_iff check_f257aa95d353_17 e
example : tests check_f257aa95d353_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第二十一条（节选）　市、辖市（区）人民政府应当将镇江香醋生产经营者的监督管理纳入本行政区域内的食品安全年度监督管理计划，
纳入或列入事项
-/
def check_f257aa95d353_21 : Rule := ⟨.includeIn "本行政区域内的食品安全年度监督管理计划", "市、辖市（区）人民政府", "镇江香醋生产经营者的监督管理"⟩
theorem rule_f257aa95d353_21 (e : Evidence) :
    review check_f257aa95d353_21 e = .missing ↔ gap check_f257aa95d353_21 e :=
  gap_iff check_f257aa95d353_21 e
example : tests check_f257aa95d353_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
