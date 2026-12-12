import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十条（节选）　经济技术开发区、高新技术开发区以及工业园区等各类园区应当安排一定比例的民营小微企业发展用地，
同一记录办理事项核对
-/
def check_80aaaaa7d9dc_10 : Rule :=
  ⟨"经济技术开发区、高新技术开发区以及工业园区等各类园区应当", false, .actArrange, "一定比例的民营小微企业发展用地"⟩
theorem rule_80aaaaa7d9dc_10 (e : Evidence) :
    review check_80aaaaa7d9dc_10 e = .matched ↔ backed check_80aaaaa7d9dc_10 e :=
  matched_iff check_80aaaaa7d9dc_10 e
example : tests check_80aaaaa7d9dc_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十二条（节选）　市、县(区)人民政府和相关企业应当完善经营性用地的供水、供电、供气、交通、通信、排污、垃圾分类处理等配套基础设施建设。
同一记录办理事项核对
-/
def check_80aaaaa7d9dc_12 : Rule :=
  ⟨"市、县(区)人民政府和相关企业应当", false, .actImprove, "经营性用地的供水、供电、供气、交通、通信、排污、垃圾分类处理等配套基础设施建设"⟩
theorem rule_80aaaaa7d9dc_12 (e : Evidence) :
    review check_80aaaaa7d9dc_12 e = .matched ↔ backed check_80aaaaa7d9dc_12 e :=
  matched_iff check_80aaaaa7d9dc_12 e
example : tests check_80aaaaa7d9dc_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十五条（节选）　市、县(区)人民政府应当完善人才培养、引进、评价、激励、服务等方面的政策，
同一记录办理事项核对
-/
def check_80aaaaa7d9dc_15 : Rule :=
  ⟨"市、县(区)人民政府应当", false, .actImprove, "人才培养、引进、评价、激励、服务等方面的政策"⟩
theorem rule_80aaaaa7d9dc_15 (e : Evidence) :
    review check_80aaaaa7d9dc_15 e = .matched ↔ backed check_80aaaaa7d9dc_15 e :=
  matched_iff check_80aaaaa7d9dc_15 e
example : tests check_80aaaaa7d9dc_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第三十条（节选）　分期建设的工程项目，建设单位应当提供分期建设计划，
同一记录办理事项核对
-/
def check_65f26fa73389_30 : Rule :=
  ⟨"分期建设的工程项目，建设单位应当", false, .actSupply, "分期建设计划"⟩
theorem rule_65f26fa73389_30 (e : Evidence) :
    review check_65f26fa73389_30 e = .matched ↔ backed check_65f26fa73389_30 e :=
  matched_iff check_65f26fa73389_30 e
example : tests check_65f26fa73389_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第三十七条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业以及农村村民住宅建设应当办理乡村建设规划许可证；
同一记录办理事项核对
-/
def check_65f26fa73389_37 : Rule :=
  ⟨"在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业以及农村村民住宅建设应当", false, .actProcess, "乡村建设规划许可证"⟩
theorem rule_65f26fa73389_37 (e : Evidence) :
    review check_65f26fa73389_37 e = .matched ↔ backed check_65f26fa73389_37 e :=
  matched_iff check_65f26fa73389_37 e
example : tests check_65f26fa73389_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十九条（节选）　城市供水管道及其附属设施发生故障需要抢修时，供水设施管理单位可先行施工，在二十四小时内按规定补办手续，有关部门应当配合抢修工作，
同一记录办理事项核对
-/
def check_80292d0d0b18_19 : Rule :=
  ⟨"城市供水管道及其附属设施发生故障需要抢修时，供水设施管理单位可先行施工，在二十四小时内按规定补办手续，有关部门应当", false, .actAssist, "抢修工作"⟩
theorem rule_80292d0d0b18_19 (e : Evidence) :
    review check_80292d0d0b18_19 e = .matched ↔ backed check_80292d0d0b18_19 e :=
  matched_iff check_80292d0d0b18_19 e
example : tests check_80292d0d0b18_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市城市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3
原文节选
第三十三条（节选）　供热单位应当设立退费窗口，
同一记录办理事项核对
-/
def check_8169b94bbb00_33 : Rule :=
  ⟨"供热单位应当", false, .actCreate, "退费窗口"⟩
theorem rule_8169b94bbb00_33 (e : Evidence) :
    review check_8169b94bbb00_33 e = .matched ↔ backed check_8169b94bbb00_33 e :=
  matched_iff check_8169b94bbb00_33 e
example : tests check_8169b94bbb00_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十七条（节选）　施工作业人员应当配备安全服饰。
同一记录办理事项核对
-/
def check_2a502540e6cd_17 : Rule :=
  ⟨"施工作业人员应当", false, .actEquip, "安全服饰"⟩
theorem rule_2a502540e6cd_17 (e : Evidence) :
    review check_2a502540e6cd_17 e = .matched ↔ backed check_2a502540e6cd_17 e :=
  matched_iff check_2a502540e6cd_17 e
example : tests check_2a502540e6cd_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第七条（节选）　技术交易活动和技术交易服务活动应当遵守自愿平等、互利有偿、诚实信用和协商一致的原则。
同一记录办理事项核对
-/
def check_c890c1d4b3fe_7 : Rule :=
  ⟨"技术交易活动和技术交易服务活动应当", false, .actObserve, "自愿平等、互利有偿、诚实信用和协商一致的原则"⟩
theorem rule_c890c1d4b3fe_7 (e : Evidence) :
    review check_c890c1d4b3fe_7 e = .matched ↔ backed check_c890c1d4b3fe_7 e :=
  matched_iff check_c890c1d4b3fe_7 e
example : tests check_c890c1d4b3fe_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57
原文节选
第二十条（节选）　污水排放量超过区域排水管网的排放能力时，排水主管部门应当采取控制排放量，
同一记录办理事项核对
-/
def check_dab99ad0a425_20 : Rule :=
  ⟨"污水排放量超过区域排水管网的排放能力时，排水主管部门应当", false, .actTake, "控制排放量"⟩
theorem rule_dab99ad0a425_20 (e : Evidence) :
    review check_dab99ad0a425_20 e = .matched ↔ backed check_dab99ad0a425_20 e :=
  matched_iff check_dab99ad0a425_20 e
example : tests check_dab99ad0a425_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十九条（节选）　需要更新或者间伐的，应当提出计划，
同一记录办理事项核对
-/
def check_7bc2d5dfc859_19 : Rule :=
  ⟨"需要更新或者间伐的，应当", false, .actPropose, "计划"⟩
theorem rule_7bc2d5dfc859_19 (e : Evidence) :
    review check_7bc2d5dfc859_19 e = .matched ↔ backed check_7bc2d5dfc859_19 e :=
  matched_iff check_7bc2d5dfc859_19 e
example : tests check_7bc2d5dfc859_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十条（节选）　每年12月4日国家宪法日和全国法制宣传日，国家机关、社会团体、企业事业单位和其他组织应当开展宪法和法治宣传教育活动。
同一记录办理事项核对
-/
def check_f7b888c6c7c2_10 : Rule :=
  ⟨"每年12月4日国家宪法日和全国法制宣传日，国家机关、社会团体、企业事业单位和其他组织应当", false, .actCarryOut, "宪法和法治宣传教育活动"⟩
theorem rule_f7b888c6c7c2_10 (e : Evidence) :
    review check_f7b888c6c7c2_10 e = .matched ↔ backed check_f7b888c6c7c2_10 e :=
  matched_iff check_f7b888c6c7c2_10 e
example : tests check_f7b888c6c7c2_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第五条（节选）　生活垃圾分类管理工作应当遵循政府主导、属地负责、全民参与、城乡统筹、因地制宜的原则，
同一记录办理事项核对
-/
def check_5bd3e7a2b4f3_5 : Rule :=
  ⟨"生活垃圾分类管理工作应当", false, .actFollow, "政府主导、属地负责、全民参与、城乡统筹、因地制宜的原则"⟩
theorem rule_5bd3e7a2b4f3_5 (e : Evidence) :
    review check_5bd3e7a2b4f3_5 e = .matched ↔ backed check_5bd3e7a2b4f3_5 e :=
  matched_iff check_5bd3e7a2b4f3_5 e
example : tests check_5bd3e7a2b4f3_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二十条（节选）　具有节能检验测试资格的单位，应当遵守职业道德，
同一记录办理事项核对
-/
def check_8cf206011961_20 : Rule :=
  ⟨"具有节能检验测试资格的单位，应当", false, .actObserve, "职业道德"⟩
theorem rule_8cf206011961_20 (e : Evidence) :
    review check_8cf206011961_20 e = .matched ↔ backed check_8cf206011961_20 e :=
  matched_iff check_8cf206011961_20 e
example : tests check_8cf206011961_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
