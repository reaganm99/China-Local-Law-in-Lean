import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第七条（节选）　市、县人民政府应当加强视频监控、无人机、在线监测等科技手段的运用，提高科技监管能力，促进卫河管理精细化、智能化。
并列三项任务
-/
def check_47cf90c40795_7 : Rule := ⟨"市、县人民政府", "加强视频监控、无人机、在线监测等科技手段的运用", "提高科技监管能力", ["促进卫河管理精细化、智能化"]⟩
theorem rule_47cf90c40795_7 (x : Record) :
    review check_47cf90c40795_7 x = .missing ↔ gap check_47cf90c40795_7 x :=
  missing_iff check_47cf90c40795_7 x
example : tests check_47cf90c40795_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十八条（节选）　市、县人民政府应当加强蓄滞洪区规划与安全建设，加强蓄滞洪区内进水、退水、蓄洪堤防、庄台、围村堤等工程的建设、管理和维护，完善通讯、报警、安全撤退道路、桥梁等设施，鼓励群众因地制宜采取修建避水楼、平顶房等多种形式的就地避洪措施。
并列四项任务
-/
def check_47cf90c40795_48 : Rule := ⟨"市、县人民政府", "加强蓄滞洪区规划与安全建设", "加强蓄滞洪区内进水、退水、蓄洪堤防、庄台、围村堤等工程的建设、管理和维护", ["完善通讯、报警、安全撤退道路、桥梁等设施", "鼓励群众因地制宜采取修建避水楼、平顶房等多种形式的就地避洪措施"]⟩
theorem rule_47cf90c40795_48 (x : Record) :
    review check_47cf90c40795_48 x = .missing ↔ gap check_47cf90c40795_48 x :=
  missing_iff check_47cf90c40795_48 x
example : tests check_47cf90c40795_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第十五条（节选）　市、县（市）、区人民政府应当统筹设置早（夜）市、便民服务销售点、集贸市场，引导商贩归行就市，规范管理。
并列三项任务
-/
def check_9c84fe52b9f0_15 : Rule := ⟨"市、县（市）、区人民政府", "统筹设置早（夜）市、便民服务销售点、集贸市场", "引导商贩归行就市", ["规范管理"]⟩
theorem rule_9c84fe52b9f0_15 (x : Record) :
    review check_9c84fe52b9f0_15 x = .missing ↔ gap check_9c84fe52b9f0_15 x :=
  missing_iff check_9c84fe52b9f0_15 x
example : tests check_9c84fe52b9f0_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第十一条（节选）　市、县（市）人民政府应当建立城市更新项目库，实行项目常态申报和动态管理，并制定具体管理办法。
并列三项任务
-/
def check_5c2b80da91fe_11 : Rule := ⟨"市、县（市）人民政府", "建立城市更新项目库", "实行项目常态申报和动态管理", ["并制定具体管理办法"]⟩
theorem rule_5c2b80da91fe_11 (x : Record) :
    review check_5c2b80da91fe_11 x = .missing ↔ gap check_5c2b80da91fe_11 x :=
  missing_iff check_5c2b80da91fe_11 x
example : tests check_5c2b80da91fe_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当建立健全城市管理综合执法协调机制，协调解决城市管理执法工作中的重大事项。
并列两项任务
-/
def check_075d1a84ec31_33 : Rule := ⟨"市、县（市、区）人民政府", "建立健全城市管理综合执法协调机制", "协调解决城市管理执法工作中的重大事项", []⟩
theorem rule_075d1a84ec31_33 (x : Record) :
    review check_075d1a84ec31_33 x = .missing ↔ gap check_075d1a84ec31_33 x :=
  missing_iff check_075d1a84ec31_33 x
example : tests check_075d1a84ec31_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第三十一条（节选）　园林绿化行政主管部门应当建立古树名木档案，设置标牌，制定保护措施，划定保护范围，加强养护管理和社会宣传。
并列五项任务
-/
def check_8fc54c951ed8_31 : Rule := ⟨"园林绿化行政主管部门", "建立古树名木档案", "设置标牌", ["制定保护措施", "划定保护范围", "加强养护管理和社会宣传"]⟩
theorem rule_8fc54c951ed8_31 (x : Record) :
    review check_8fc54c951ed8_31 x = .missing ↔ gap check_8fc54c951ed8_31 x :=
  missing_iff check_8fc54c951ed8_31 x
example : tests check_8fc54c951ed8_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第三十三条（节选）　市、区人民政府应当加强城市园林绿化规划、建设、保护和管理的监督检查，建立健全监督考核机制和激励机制。
并列两项任务
-/
def check_8fc54c951ed8_33 : Rule := ⟨"市、区人民政府", "加强城市园林绿化规划、建设、保护和管理的监督检查", "建立健全监督考核机制和激励机制", []⟩
theorem rule_8fc54c951ed8_33 (x : Record) :
    review check_8fc54c951ed8_33 x = .missing ↔ gap check_8fc54c951ed8_33 x :=
  missing_iff check_8fc54c951ed8_33 x
example : tests check_8fc54c951ed8_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十七条（节选）　市、县（市、区）人民政府应当加强城乡天然气配套管网、输配电线路工程建设，保障清洁能源供应。
并列两项任务
-/
def check_69e1f0ff1adc_17 : Rule := ⟨"市、县（市、区）人民政府", "加强城乡天然气配套管网、输配电线路工程建设", "保障清洁能源供应", []⟩
theorem rule_69e1f0ff1adc_17 (x : Record) :
    review check_69e1f0ff1adc_17 x = .missing ↔ gap check_69e1f0ff1adc_17 x :=
  missing_iff check_69e1f0ff1adc_17 x
example : tests check_69e1f0ff1adc_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第十二条（节选）　县（市）、区人民政府应当推进与老年人日常生活密切相关的公共场所设施以及老旧小区公共通道、坡道、楼梯、门厅、电梯轿厢、公共卫生间等设施和部位的无障碍设施改造，支持老旧小区加装电梯。
并列两项任务
-/
def check_0f3e22b9d0dd_12 : Rule := ⟨"县（市）、区人民政府", "推进与老年人日常生活密切相关的公共场所设施以及老旧小区公共通道、坡道、楼梯、门厅、电梯轿厢、公共卫生间等设施和部位的无障碍设施改造", "支持老旧小区加装电梯", []⟩
theorem rule_0f3e22b9d0dd_12 (x : Record) :
    review check_0f3e22b9d0dd_12 x = .missing ↔ gap check_0f3e22b9d0dd_12 x :=
  missing_iff check_0f3e22b9d0dd_12 x
example : tests check_0f3e22b9d0dd_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第三十条（节选）　市、县（市）、区人民政府应当健全居家社区养老服务综合监督管理制度，完善联合执法机制，制定居家社区养老服务监督管理责任清单，加强对社区养老服务机构运营和服务的监督管理。
并列四项任务
-/
def check_0f3e22b9d0dd_30 : Rule := ⟨"市、县（市）、区人民政府", "健全居家社区养老服务综合监督管理制度", "完善联合执法机制", ["制定居家社区养老服务监督管理责任清单", "加强对社区养老服务机构运营和服务的监督管理"]⟩
theorem rule_0f3e22b9d0dd_30 (x : Record) :
    review check_0f3e22b9d0dd_30 x = .missing ↔ gap check_0f3e22b9d0dd_30 x :=
  missing_iff check_0f3e22b9d0dd_30 x
example : tests check_0f3e22b9d0dd_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当建立健全养老服务应急管理机制，加强居家社区养老的安全和应急保障。
并列两项任务
-/
def check_0f3e22b9d0dd_31 : Rule := ⟨"市、县（市）、区人民政府", "建立健全养老服务应急管理机制", "加强居家社区养老的安全和应急保障", []⟩
theorem rule_0f3e22b9d0dd_31 (x : Record) :
    review check_0f3e22b9d0dd_31 x = .missing ↔ gap check_0f3e22b9d0dd_31 x :=
  missing_iff check_0f3e22b9d0dd_31 x
example : tests check_0f3e22b9d0dd_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第六条（节选）　市、县（市）、区人民政府及其有关部门应当开展海绵城市科普宣传，引导鼓励单位和个人参与海绵城市建设活动；
并列两项任务
-/
def check_91f45789c93e_6 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", "开展海绵城市科普宣传", "引导鼓励单位和个人参与海绵城市建设活动", []⟩
theorem rule_91f45789c93e_6 (x : Record) :
    review check_91f45789c93e_6 x = .missing ↔ gap check_91f45789c93e_6 x :=
  missing_iff check_91f45789c93e_6 x
example : tests check_91f45789c93e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十二条（节选）　市、县（市）、区人民政府应当制定激励措施，推动雨水、再生水等非常规水资源利用设施的建设管理相关工作；
并列两项任务
-/
def check_91f45789c93e_12 : Rule := ⟨"市、县（市）、区人民政府", "制定激励措施", "推动雨水、再生水等非常规水资源利用设施的建设管理相关工作", []⟩
theorem rule_91f45789c93e_12 (x : Record) :
    review check_91f45789c93e_12 x = .missing ↔ gap check_91f45789c93e_12 x :=
  missing_iff check_91f45789c93e_12 x
example : tests check_91f45789c93e_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第六条（节选）　市、县（市）、区、乡镇人民政府、村（居）民委员会应当加强燃气安全知识宣传教育，提高全民防范燃气安全事故的能力。
并列两项任务
-/
def check_d80167cab51c_6 : Rule := ⟨"市、县（市）、区、乡镇人民政府、村（居）民委员会", "加强燃气安全知识宣传教育", "提高全民防范燃气安全事故的能力", []⟩
theorem rule_d80167cab51c_6 (x : Record) :
    review check_d80167cab51c_6 x = .missing ↔ gap check_d80167cab51c_6 x :=
  missing_iff check_d80167cab51c_6 x
example : tests check_d80167cab51c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第十二条（节选）　燃气经营者应当建立健全本单位燃气供应应急方案，提高燃气应急保障能力。
并列两项任务
-/
def check_d80167cab51c_12 : Rule := ⟨"燃气经营者", "建立健全本单位燃气供应应急方案", "提高燃气应急保障能力", []⟩
theorem rule_d80167cab51c_12 (x : Record) :
    review check_d80167cab51c_12 x = .missing ↔ gap check_d80167cab51c_12 x :=
  missing_iff check_d80167cab51c_12 x
example : tests check_d80167cab51c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第四条（节选）　本辖区内相关国家机关、企业事业单位、人民团体和其他社会组织作为社会治理工作成员单位应当履行社会治理工作职责，督促指导、检查考核本行业、本系统社会治理工作。
并列两项任务
-/
def check_04113739a785_4 : Rule := ⟨"本辖区内相关国家机关、企业事业单位、人民团体和其他社会组织作为社会治理工作成员单位", "履行社会治理工作职责", "督促指导、检查考核本行业、本系统社会治理工作", []⟩
theorem rule_04113739a785_4 (x : Record) :
    review check_04113739a785_4 x = .missing ↔ gap check_04113739a785_4 x :=
  missing_iff check_04113739a785_4 x
example : tests check_04113739a785_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第八条（节选）　市、县（市）、区人民政府应当加强社会治理智能化建设，运用互联网、物联网、大数据、人工智能等现代信息技术，提升社会治理数字化、智能化水平。
并列三项任务
-/
def check_04113739a785_8 : Rule := ⟨"市、县（市）、区人民政府", "加强社会治理智能化建设", "运用互联网、物联网、大数据、人工智能等现代信息技术", ["提升社会治理数字化、智能化水平"]⟩
theorem rule_04113739a785_8 (x : Record) :
    review check_04113739a785_8 x = .missing ↔ gap check_04113739a785_8 x :=
  missing_iff check_04113739a785_8 x
example : tests check_04113739a785_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十二条（节选）　市、县（市）、区人民政府应当依法制定村（居）民委员会承担和协助的工作事项清单，实行动态调整并及时向社会公布。
并列两项任务
-/
def check_04113739a785_12 : Rule := ⟨"市、县（市）、区人民政府", "依法制定村（居）民委员会承担和协助的工作事项清单", "实行动态调整并及时向社会公布", []⟩
theorem rule_04113739a785_12 (x : Record) :
    review check_04113739a785_12 x = .missing ↔ gap check_04113739a785_12 x :=
  missing_iff check_04113739a785_12 x
example : tests check_04113739a785_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十条（节选）　市、县（市）、区人民政府应当建立健全突发事件应急处置机制，建设突发事件应急指挥系统，整合应急管理力量，完善突发事件的应急预案，定期开展应急处置培训和演练。
并列五项任务
-/
def check_04113739a785_20 : Rule := ⟨"市、县（市）、区人民政府", "建立健全突发事件应急处置机制", "建设突发事件应急指挥系统", ["整合应急管理力量", "完善突发事件的应急预案", "定期开展应急处置培训和演练"]⟩
theorem rule_04113739a785_20 (x : Record) :
    review check_04113739a785_20 x = .missing ↔ gap check_04113739a785_20 x :=
  missing_iff check_04113739a785_20 x
example : tests check_04113739a785_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当建立健全打击治理电信网络诈骗协调工作机制，统筹开展打击治理电信网络诈骗工作。
并列两项任务
-/
def check_04113739a785_27 : Rule := ⟨"市、县（市）、区人民政府", "建立健全打击治理电信网络诈骗协调工作机制", "统筹开展打击治理电信网络诈骗工作", []⟩
theorem rule_04113739a785_27 (x : Record) :
    review check_04113739a785_27 x = .missing ↔ gap check_04113739a785_27 x :=
  missing_iff check_04113739a785_27 x
example : tests check_04113739a785_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
