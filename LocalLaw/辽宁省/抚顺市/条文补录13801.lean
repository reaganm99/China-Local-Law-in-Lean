import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十条（节选）　在家庭场所使用电器、乐器或者进行其他娱乐、体育锻炼等活动，应当控制音量或者采取其他有效措施，防止造成噪声污染。
适用语境与履行义务
-/
def check_eddb072bf372_20 : Rule :=
  ⟨"在家庭场所使用电器、乐器或者进行其他娱乐、体育锻炼等活动", "在家庭场所使用电器、乐器或者进行其他娱乐、体育锻炼等活动", "", "控制音量或者采取其他有效措施，防止造成噪声污染", .duty⟩
theorem rule_eddb072bf372_20 (e : Evidence) :
    review check_eddb072bf372_20 e = outcome check_eddb072bf372_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_eddb072bf372_20.context = .yes ∧ e.party check_eddb072bf372_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eddb072bf372_20.action = .yes ∧ qualification check_eddb072bf372_20 e = .yes :=
  review_iff check_eddb072bf372_20 e
example : tests check_eddb072bf372_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第六条（节选）　不符合法定条件和未经法定程序，任何组织、单位和个人不得擅自改变城乡规划。
限定方式与禁止行为
-/
def check_65f26fa73389_6 : Rule :=
  ⟨"不符合法定条件和未经法定程序", "任何组织、单位和个人", "擅自", "改变城乡规划", .ban⟩
theorem rule_65f26fa73389_6 (e : Evidence) :
    review check_65f26fa73389_6 e = outcome check_65f26fa73389_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f26fa73389_6.context = .yes ∧ e.party check_65f26fa73389_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f26fa73389_6.action = .yes ∧ qualification check_65f26fa73389_6 e = .yes :=
  review_iff check_65f26fa73389_6 e
example : tests check_65f26fa73389_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第三十一条（节选）　未经批准，履带车或者超重、超高等特殊车辆不得在城市道路上行驶。
适用语境与禁止行为
-/
def check_2a502540e6cd_31 : Rule :=
  ⟨"未经批准", "履带车或者超重、超高等特殊车辆", "", "在城市道路上行驶", .ban⟩
theorem rule_2a502540e6cd_31 (e : Evidence) :
    review check_2a502540e6cd_31 e = outcome check_2a502540e6cd_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a502540e6cd_31.context = .yes ∧ e.party check_2a502540e6cd_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a502540e6cd_31.action = .yes ∧ qualification check_2a502540e6cd_31 e = .yes :=
  review_iff check_2a502540e6cd_31 e
example : tests check_2a502540e6cd_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第二十条（节选）　政务部门之间的数据共享和业务协同应当通过共享平台进行。
适用语境与履行义务
-/
def check_8ba5de0378f8_20 : Rule :=
  ⟨"政务部门之间的数据共享和业务协同", "政务部门之间的数据共享和业务协同", "", "通过共享平台进行", .duty⟩
theorem rule_8ba5de0378f8_20 (e : Evidence) :
    review check_8ba5de0378f8_20 e = outcome check_8ba5de0378f8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ba5de0378f8_20.context = .yes ∧ e.party check_8ba5de0378f8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ba5de0378f8_20.action = .yes ∧ qualification check_8ba5de0378f8_20 e = .yes :=
  review_iff check_8ba5de0378f8_20 e
example : tests check_8ba5de0378f8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第十五条（节选）　停车场专项规划及用地一经批准不得擅自变更。
限定方式与禁止行为
-/
def check_6ed75a1ca7b4_15 : Rule :=
  ⟨"停车场专项规划及用地一经批准", "停车场专项规划及用地一经批准", "擅自", "变更", .ban⟩
theorem rule_6ed75a1ca7b4_15 (e : Evidence) :
    review check_6ed75a1ca7b4_15 e = outcome check_6ed75a1ca7b4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed75a1ca7b4_15.context = .yes ∧ e.party check_6ed75a1ca7b4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed75a1ca7b4_15.action = .yes ∧ qualification check_6ed75a1ca7b4_15 e = .yes :=
  review_iff check_6ed75a1ca7b4_15 e
example : tests check_6ed75a1ca7b4_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二十二条（节选）　已实行智能化、信息化管理的机动车停车场（位），其泊位使用信息应当接入停车综合管理信息服务系统，方便系统发布停车信息。
适用语境与履行义务
-/
def check_6ed75a1ca7b4_22 : Rule :=
  ⟨"已实行智能化、信息化管理的机动车停车场（位）", "其泊位使用信息", "", "接入停车综合管理信息服务系统，方便系统发布停车信息", .duty⟩
theorem rule_6ed75a1ca7b4_22 (e : Evidence) :
    review check_6ed75a1ca7b4_22 e = outcome check_6ed75a1ca7b4_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ed75a1ca7b4_22.context = .yes ∧ e.party check_6ed75a1ca7b4_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ed75a1ca7b4_22.action = .yes ∧ qualification check_6ed75a1ca7b4_22 e = .yes :=
  review_iff check_6ed75a1ca7b4_22 e
example : tests check_6ed75a1ca7b4_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第七条（节选）　市、县（区）人民政府应当根据本地高火险天气状况，确定森林高火险期并予公布。
适用语境与履行义务
-/
def check_6de4a3562e15_7 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "根据本地高火险天气状况，确定森林高火险期并予公布", .duty⟩
theorem rule_6de4a3562e15_7 (e : Evidence) :
    review check_6de4a3562e15_7 e = outcome check_6de4a3562e15_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de4a3562e15_7.context = .yes ∧ e.party check_6de4a3562e15_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de4a3562e15_7.action = .yes ∧ qualification check_6de4a3562e15_7 e = .yes :=
  review_iff check_6de4a3562e15_7 e
example : tests check_6de4a3562e15_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第十二条（节选）　遗体运送、存放、火化业务，由殡仪服务部门承办，未经民政、工商行政管理部门批准和发放营业执照，其他单位和个人不得经营遗体运送、存放、火化业务。
适用语境与禁止行为
-/
def check_7540a8dd8169_12 : Rule :=
  ⟨"遗体运送、存放、火化业务，由殡仪服务部门承办，未经民政、工商行政管理部门批准和发放营业执照", "其他单位和个人", "", "经营遗体运送、存放、火化业务", .ban⟩
theorem rule_7540a8dd8169_12 (e : Evidence) :
    review check_7540a8dd8169_12 e = outcome check_7540a8dd8169_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7540a8dd8169_12.context = .yes ∧ e.party check_7540a8dd8169_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7540a8dd8169_12.action = .yes ∧ qualification check_7540a8dd8169_12 e = .yes :=
  review_iff check_7540a8dd8169_12 e
example : tests check_7540a8dd8169_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《抚顺市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870
原文节选
第十六条（节选）　居民应当遵守约定事项。
适用语境与履行义务
-/
def check_228142670d22_16 : Rule :=
  ⟨"居民", "居民", "", "遵守约定事项", .duty⟩
theorem rule_228142670d22_16 (e : Evidence) :
    review check_228142670d22_16 e = outcome check_228142670d22_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_228142670d22_16.context = .yes ∧ e.party check_228142670d22_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_228142670d22_16.action = .yes ∧ qualification check_228142670d22_16 e = .yes :=
  review_iff check_228142670d22_16 e
example : tests check_228142670d22_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第四十条（节选）　业主违反物业服务合同或者法律、法规、管理规约，实施妨害物业服务与管理的行为，物业服务人有权要求业主恢复原状、停止侵害、排除妨害。
适用语境与行使权利
-/
def check_59f22f234ef8_40 : Rule :=
  ⟨"业主违反物业服务合同或者法律、法规、管理规约，实施妨害物业服务与管理的行为", "物业服务人", "", "要求业主恢复原状、停止侵害、排除妨害", .right⟩
theorem rule_59f22f234ef8_40 (e : Evidence) :
    review check_59f22f234ef8_40 e = outcome check_59f22f234ef8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_59f22f234ef8_40.context = .yes ∧ e.party check_59f22f234ef8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59f22f234ef8_40.action = .yes ∧ qualification check_59f22f234ef8_40 e = .yes :=
  review_iff check_59f22f234ef8_40 e
example : tests check_59f22f234ef8_40 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第二十四条（节选）　（八）不得在人行道、绿地、休闲区等公共区域堆放、分拣生活垃圾。
适用语境与禁止行为
-/
def check_5bd3e7a2b4f3_24 : Rule :=
  ⟨"（八）", "（八）", "", "在人行道、绿地、休闲区等公共区域堆放、分拣生活垃圾", .ban⟩
theorem rule_5bd3e7a2b4f3_24 (e : Evidence) :
    review check_5bd3e7a2b4f3_24 e = outcome check_5bd3e7a2b4f3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bd3e7a2b4f3_24.context = .yes ∧ e.party check_5bd3e7a2b4f3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bd3e7a2b4f3_24.action = .yes ∧ qualification check_5bd3e7a2b4f3_24 e = .yes :=
  review_iff check_5bd3e7a2b4f3_24 e
example : tests check_5bd3e7a2b4f3_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
