import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第十条（节选）　在维护公共交通安全与秩序方面，自觉遵守下列行为规范：（一）按照交通标志、标线、信号灯指示和交通警察指挥通行；（二）主动让行执行紧急任务的警车、消防车、救护车、工程救险车，非紧急情况不得占用应急车道；（三）驾驶车辆规范使用灯光、喇叭，经过积水路段时低速行驶；（四）行人横过道路时应当走行人过街设施或者快速安全通过人行横道；（五）在规定地点有序停放车辆，在道路上临时停车的，不得妨碍其他车辆和行人通行；（六）乘坐公共交通工具时，文明等候、有序排队，按照有效客票记载的座位号乘坐，规范使用公共交通工具内的各类设施，并主动为有需要帮助的乘客让座；（七）公交车、出租车和网约车等公共交通工具驾驶员用语文明、服务规范；（八）其他行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_ba56def81081_10 : Rule :=
  ⟨"在维护公共交通安全与秩序方面，自觉遵守下列行为规范：", .candidate, ["按照交通标志、标线、信号灯指示和交通警察指挥通行", "主动让行执行紧急任务的警车、消防车、救护车、工程救险车，非紧急情况不得占用应急车道", "驾驶车辆规范使用灯光、喇叭，经过积水路段时低速行驶", "行人横过道路时应当走行人过街设施或者快速安全通过人行横道", "在规定地点有序停放车辆，在道路上临时停车的，不得妨碍其他车辆和行人通行", "乘坐公共交通工具时，文明等候、有序排队，按照有效客票记载的座位号乘坐，规范使用公共交通工具内的各类设施，并主动为有需要帮助的乘客让座", "公交车、出租车和网约车等公共交通工具驾驶员用语文明、服务规范", "其他行为规范"]⟩
theorem rule_ba56def81081_10 (e : Evidence) :
    confirmed check_ba56def81081_10 e = true ↔ e.sameCase = true ∧ e.common check_ba56def81081_10.head = .yes ∧
      (∃ s ∈ check_ba56def81081_10.items, matched check_ba56def81081_10 e s = true) ∧
      (requiresAll check_ba56def81081_10.mode = true → ∀ s ∈ check_ba56def81081_10.items, accounted check_ba56def81081_10 e s = true) :=
  confirmed_iff check_ba56def81081_10 e
set_option maxRecDepth 4096 in
example : tests check_ba56def81081_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第十三条（节选）　在维护家庭文明方面，自觉遵守下列行为规范：（一）勤俭持家，树立和传承优良家风家训；（二）互敬互爱、和睦相处、平等相待；（三）孝亲敬老，给予老年人陪伴和精神慰藉；（四）教育和引导未成年人遵纪守法、勤俭节约，养成良好的思想品德和行为习惯；引导未成年人进行有益身心健康的活动；（五）其他行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_ba56def81081_13 : Rule :=
  ⟨"在维护家庭文明方面，自觉遵守下列行为规范：", .candidate, ["勤俭持家，树立和传承优良家风家训", "互敬互爱、和睦相处、平等相待", "孝亲敬老，给予老年人陪伴和精神慰藉", "教育和引导未成年人遵纪守法、勤俭节约，养成良好的思想品德和行为习惯；引导未成年人进行有益身心健康的活动", "其他行为规范"]⟩
theorem rule_ba56def81081_13 (e : Evidence) :
    confirmed check_ba56def81081_13 e = true ↔ e.sameCase = true ∧ e.common check_ba56def81081_13.head = .yes ∧
      (∃ s ∈ check_ba56def81081_13.items, matched check_ba56def81081_13 e s = true) ∧
      (requiresAll check_ba56def81081_13.mode = true → ∀ s ∈ check_ba56def81081_13.items, accounted check_ba56def81081_13 e s = true) :=
  confirmed_iff check_ba56def81081_13 e
set_option maxRecDepth 4096 in
example : tests check_ba56def81081_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十四条（节选）　市、县（市、区）有关部门和单位应当采取以下措施，促进文明行为工作的开展：（一）市场监督管理部门应当加强对市场经营秩序的监管，依法查处违法经营行为，推进市场主体信用体系建设，通过企业信用信息公示、文明诚信市场和文明诚信经营户创建等工作，引导市场主体文明诚信经营；（二）教育主管部门和各类教育机构应当将文明行为纳入教育、教学内容，鼓励和表彰文明行为，组织开展学校与家庭、社会的文明共建活动，预防校园欺凌事件，营造安全、文明、健康的育人环境；（三）城市管理部门应当依法制止破坏环境卫生、公共设施、园林绿化的行为，整治市容市貌，监督落实市容环境卫生责任制，提升城市文明水平；（四）卫生健康、公安、民政、生态环境、交通运输、文化和旅游、市场监督管理、城市管理等部门，应当建立信息共享和执法合作机制，建立健全日常检查制度，及时发现、制止、查处相关领域的不文明行为；（五）融媒体中心、网络平台等大众传播媒介应当积极传播文明行为，宣传文明行为公益广告，加强对不文明行为的舆论监督，曝光、批评、谴责不文明行为。
连续编号分项核对·逐项要求的履行记录
-/
def check_ba56def81081_34 : Rule :=
  ⟨"市、县（市、区）有关部门和单位应当采取以下措施，促进文明行为工作的开展：", .duty, ["市场监督管理部门应当加强对市场经营秩序的监管，依法查处违法经营行为，推进市场主体信用体系建设，通过企业信用信息公示、文明诚信市场和文明诚信经营户创建等工作，引导市场主体文明诚信经营", "教育主管部门和各类教育机构应当将文明行为纳入教育、教学内容，鼓励和表彰文明行为，组织开展学校与家庭、社会的文明共建活动，预防校园欺凌事件，营造安全、文明、健康的育人环境", "城市管理部门应当依法制止破坏环境卫生、公共设施、园林绿化的行为，整治市容市貌，监督落实市容环境卫生责任制，提升城市文明水平", "卫生健康、公安、民政、生态环境、交通运输、文化和旅游、市场监督管理、城市管理等部门，应当建立信息共享和执法合作机制，建立健全日常检查制度，及时发现、制止、查处相关领域的不文明行为", "融媒体中心、网络平台等大众传播媒介应当积极传播文明行为，宣传文明行为公益广告，加强对不文明行为的舆论监督，曝光、批评、谴责不文明行为"]⟩
theorem rule_ba56def81081_34 (e : Evidence) :
    confirmed check_ba56def81081_34 e = true ↔ e.sameCase = true ∧ e.common check_ba56def81081_34.head = .yes ∧
      (∃ s ∈ check_ba56def81081_34.items, matched check_ba56def81081_34 e s = true) ∧
      (requiresAll check_ba56def81081_34.mode = true → ∀ s ∈ check_ba56def81081_34.items, accounted check_ba56def81081_34 e s = true) :=
  confirmed_iff check_ba56def81081_34 e
set_option maxRecDepth 4096 in
example : tests check_ba56def81081_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
