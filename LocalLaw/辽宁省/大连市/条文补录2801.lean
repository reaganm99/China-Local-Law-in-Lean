import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十四条（节选）　保税区应当推进纳税管理数字化、智慧化建设，
推进职责核对
-/
def check_4b01f9299330_14 : Rule := ⟨"保税区", .promotion, "推进", "纳税管理数字化、智慧化建设"⟩
theorem rule_4b01f9299330_14 (e : Evidence) :
    review check_4b01f9299330_14 e = .met ↔ fulfilled check_4b01f9299330_14 e :=
  met_iff check_4b01f9299330_14 e
example : tests check_4b01f9299330_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十九条（节选）　保税区应当加强涉外商事争议解决平台建设，
加强工作力度核对
-/
def check_4b01f9299330_19 : Rule := ⟨"保税区", .strengthen, "加强", "涉外商事争议解决平台建设"⟩
theorem rule_4b01f9299330_19 (e : Evidence) :
    review check_4b01f9299330_19 e = .met ↔ fulfilled check_4b01f9299330_19 e :=
  met_iff check_4b01f9299330_19 e
example : tests check_4b01f9299330_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第七条（节选）　管委会应当统筹合作创新区的产业布局、人口分布、资源利用和基础设施建设，
统筹职责核对
-/
def check_45c98f39f27d_7 : Rule := ⟨"管委会", .coordination, "统筹", "合作创新区的产业布局、人口分布、资源利用和基础设施建设"⟩
theorem rule_45c98f39f27d_7 (e : Evidence) :
    review check_45c98f39f27d_7 e = .met ↔ fulfilled check_45c98f39f27d_7 e :=
  met_iff check_45c98f39f27d_7 e
example : tests check_45c98f39f27d_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十五条（节选）　合作创新区应当推进现代教育体系建设，
推进职责核对
-/
def check_45c98f39f27d_15 : Rule := ⟨"合作创新区", .promotion, "推进", "现代教育体系建设"⟩
theorem rule_45c98f39f27d_15 (e : Evidence) :
    review check_45c98f39f27d_15 e = .met ↔ fulfilled check_45c98f39f27d_15 e :=
  met_iff check_45c98f39f27d_15 e
example : tests check_45c98f39f27d_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第十六条（节选）　合作创新区应当加强社会保障服务和劳动就业服务，
加强工作力度核对
-/
def check_45c98f39f27d_16 : Rule := ⟨"合作创新区", .strengthen, "加强", "社会保障服务和劳动就业服务"⟩
theorem rule_45c98f39f27d_16 (e : Evidence) :
    review check_45c98f39f27d_16 e = .met ↔ fulfilled check_45c98f39f27d_16 e :=
  met_iff check_45c98f39f27d_16 e
example : tests check_45c98f39f27d_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十一条（节选）　管委会应当推进政务服务标准化规范化便利化建设，
推进职责核对
-/
def check_45c98f39f27d_21 : Rule := ⟨"管委会", .promotion, "推进", "政务服务标准化规范化便利化建设"⟩
theorem rule_45c98f39f27d_21 (e : Evidence) :
    review check_45c98f39f27d_21 e = .met ↔ fulfilled check_45c98f39f27d_21 e :=
  met_iff check_45c98f39f27d_21 e
example : tests check_45c98f39f27d_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连太平湾合作创新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894468b6d83722
原文节选
第二十四条（节选）　合作创新区应当加强同瓦房店市及相关地区的交流合作，
加强工作力度核对
-/
def check_45c98f39f27d_24 : Rule := ⟨"合作创新区", .strengthen, "加强", "同瓦房店市及相关地区的交流合作"⟩
theorem rule_45c98f39f27d_24 (e : Evidence) :
    review check_45c98f39f27d_24 e = .met ↔ fulfilled check_45c98f39f27d_24 e :=
  met_iff check_45c98f39f27d_24 e
example : tests check_45c98f39f27d_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五条（节选）　市人民代表大会常务委员会（以下简称常务委员会）应当加强基层立法联系点、地方立法专家顾问、地方立法研究机构制度建设，
加强工作力度核对
-/
def check_36c6976a8d08_5 : Rule := ⟨"市人民代表大会常务委员会（以下简称常务委员会）", .strengthen, "加强", "基层立法联系点、地方立法专家顾问、地方立法研究机构制度建设"⟩
theorem rule_36c6976a8d08_5 (e : Evidence) :
    review check_36c6976a8d08_5 e = .met ↔ fulfilled check_36c6976a8d08_5 e :=
  met_iff check_36c6976a8d08_5 e
example : tests check_36c6976a8d08_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_36c6976a8d08_51 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_36c6976a8d08_51 (e : Evidence) :
    review check_36c6976a8d08_51 e = .met ↔ fulfilled check_36c6976a8d08_51 e :=
  met_iff check_36c6976a8d08_51 e
example : tests check_36c6976a8d08_51 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第六条（节选）　高等院校、非企业性质科研机构应当鼓励教职人员和科技人员，
鼓励职责核对
-/
def check_48f4f5e7cbf3_6 : Rule := ⟨"高等院校、非企业性质科研机构", .promotion, "鼓励", "教职人员和科技人员"⟩
theorem rule_48f4f5e7cbf3_6 (e : Evidence) :
    review check_48f4f5e7cbf3_6 e = .met ↔ fulfilled check_48f4f5e7cbf3_6 e :=
  met_iff check_48f4f5e7cbf3_6 e
example : tests check_48f4f5e7cbf3_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第六条（节选）　市及区（市）县人民政府及其城市市容主管部门，应当加强宣传教育，
加强工作力度核对
-/
def check_9298c057eda6_6 : Rule := ⟨"市及区（市）县人民政府及其城市市容主管部门，", .strengthen, "加强", "宣传教育"⟩
theorem rule_9298c057eda6_6 (e : Evidence) :
    review check_9298c057eda6_6 e = .met ↔ fulfilled check_9298c057eda6_6 e :=
  met_iff check_9298c057eda6_6 e
example : tests check_9298c057eda6_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十三条（节选）　市、区（市）县人民政府及其有关部门在编制国土空间规划时，应当统筹养老、托幼、助残、教育、医疗、文体、商业、出行等公共服务设施的配置，
统筹职责核对
-/
def check_39094a5725f9_13 : Rule := ⟨"市、区（市）县人民政府及其有关部门在编制国土空间规划时，", .coordination, "统筹", "养老、托幼、助残、教育、医疗、文体、商业、出行等公共服务设施的配置"⟩
theorem rule_39094a5725f9_13 (e : Evidence) :
    review check_39094a5725f9_13 e = .met ↔ fulfilled check_39094a5725f9_13 e :=
  met_iff check_39094a5725f9_13 e
example : tests check_39094a5725f9_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第八条（节选）　市人民政府商务主管部门及区（市）县人民政府主管外商投资促进工作的部门，应当会同有关部门定期编制本行政区域外商投资指南、投资环境白皮书等外商投资指引，
会同职责核对
-/
def check_f976b1814a85_8 : Rule := ⟨"市人民政府商务主管部门及区（市）县人民政府主管外商投资促进工作的部门，", .coordination, "会同有关部门", "定期编制本行政区域外商投资指南、投资环境白皮书等外商投资指引"⟩
theorem rule_f976b1814a85_8 (e : Evidence) :
    review check_f976b1814a85_8 e = .met ↔ fulfilled check_f976b1814a85_8 e :=
  met_iff check_f976b1814a85_8 e
example : tests check_f976b1814a85_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第十九条（节选）　市及区（市）县志愿服务活动协调机构，应当加强本行政区域内志愿服务活动的统筹规划、协调指导。
加强工作力度核对
-/
def check_674908747713_19 : Rule := ⟨"市及区（市）县志愿服务活动协调机构，", .strengthen, "加强", "本行政区域内志愿服务活动的统筹规划、协调指导"⟩
theorem rule_674908747713_19 (e : Evidence) :
    review check_674908747713_19 e = .met ↔ fulfilled check_674908747713_19 e :=
  met_iff check_674908747713_19 e
example : tests check_674908747713_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第十一条（节选）　本市应当加强机场基础设施建设，
加强工作力度核对
-/
def check_701ef0267459_11 : Rule := ⟨"本市", .strengthen, "加强", "机场基础设施建设"⟩
theorem rule_701ef0267459_11 (e : Evidence) :
    review check_701ef0267459_11 e = .met ↔ fulfilled check_701ef0267459_11 e :=
  met_iff check_701ef0267459_11 e
example : tests check_701ef0267459_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第三十八条（节选）　本市应当加强航运文化建设，
加强工作力度核对
-/
def check_701ef0267459_38 : Rule := ⟨"本市", .strengthen, "加强", "航运文化建设"⟩
theorem rule_701ef0267459_38 (e : Evidence) :
    review check_701ef0267459_38 e = .met ↔ fulfilled check_701ef0267459_38 e :=
  met_iff check_701ef0267459_38 e
example : tests check_701ef0267459_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第三十四条（节选）　气象灾害应急预案启动后，气象主管机构应当组织所属气象台站对灾害性天气进行跟踪监测，
组织职责核对
-/
def check_d349e684a890_34 : Rule := ⟨"气象灾害应急预案启动后，气象主管机构", .coordination, "组织", "所属气象台站对灾害性天气进行跟踪监测"⟩
theorem rule_d349e684a890_34 (e : Evidence) :
    review check_d349e684a890_34 e = .met ↔ fulfilled check_d349e684a890_34 e :=
  met_iff check_d349e684a890_34 e
example : tests check_d349e684a890_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第十二条（节选）　市及区（市）县人民政府及其有关部门组织编制国土空间规划，应当统筹考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处置。
统筹职责核对
-/
def check_4f9a76a581cd_12 : Rule := ⟨"市及区（市）县人民政府及其有关部门组织编制国土空间规划，", .coordination, "统筹", "考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处置"⟩
theorem rule_4f9a76a581cd_12 (e : Evidence) :
    review check_4f9a76a581cd_12 e = .met ↔ fulfilled check_4f9a76a581cd_12 e :=
  met_iff check_4f9a76a581cd_12 e
example : tests check_4f9a76a581cd_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第三条（节选）　畜禽养殖污染防治，应当统筹考虑促进畜牧业发展与保护生态环境的需要，
统筹职责核对
-/
def check_2ee7efad73e6_3 : Rule := ⟨"畜禽养殖污染防治，", .coordination, "统筹", "考虑促进畜牧业发展与保护生态环境的需要"⟩
theorem rule_2ee7efad73e6_3 (e : Evidence) :
    review check_2ee7efad73e6_3 e = .met ↔ fulfilled check_2ee7efad73e6_3 e :=
  met_iff check_2ee7efad73e6_3 e
example : tests check_2ee7efad73e6_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第三十五条（节选）　市、区（市）县人民政府及其有关部门、司法机关、调解组织、仲裁机构等应当加强协调配合，
加强工作力度核对
-/
def check_7ac28435bc4a_35 : Rule := ⟨"市、区（市）县人民政府及其有关部门、司法机关、调解组织、仲裁机构等", .strengthen, "加强", "协调配合"⟩
theorem rule_7ac28435bc4a_35 (e : Evidence) :
    review check_7ac28435bc4a_35 e = .met ↔ fulfilled check_7ac28435bc4a_35 e :=
  met_iff check_7ac28435bc4a_35 e
example : tests check_7ac28435bc4a_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第九条（节选）　轨道交通规划的编制应当听取沿线区（市）县人民政府、有关单位、专家以及社会公众的意见，
听取职责核对
-/
def check_146540e08c10_9 : Rule := ⟨"轨道交通规划的编制", .procedure, "听取", "沿线区（市）县人民政府、有关单位、专家以及社会公众的意见"⟩
theorem rule_146540e08c10_9 (e : Evidence) :
    review check_146540e08c10_9 e = .met ↔ fulfilled check_146540e08c10_9 e :=
  met_iff check_146540e08c10_9 e
example : tests check_146540e08c10_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第五十条（节选）　停运后，轨道交通运营单位应当组织乘客疏散，
组织职责核对
-/
def check_146540e08c10_50 : Rule := ⟨"停运后，轨道交通运营单位", .coordination, "组织", "乘客疏散"⟩
theorem rule_146540e08c10_50 (e : Evidence) :
    review check_146540e08c10_50 e = .met ↔ fulfilled check_146540e08c10_50 e :=
  met_iff check_146540e08c10_50 e
example : tests check_146540e08c10_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第五十一条（节选）　轨道交通运营管理机构、轨道交通运营单位应当配合有关部门对现场进行勘查、检验，
配合职责核对
-/
def check_146540e08c10_51 : Rule := ⟨"轨道交通运营管理机构、轨道交通运营单位", .assistance, "配合", "有关部门对现场进行勘查、检验"⟩
theorem rule_146540e08c10_51 (e : Evidence) :
    review check_146540e08c10_51 e = .met ↔ fulfilled check_146540e08c10_51 e :=
  met_iff check_146540e08c10_51 e
example : tests check_146540e08c10_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
