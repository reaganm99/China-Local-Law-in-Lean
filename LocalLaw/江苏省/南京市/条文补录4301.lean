import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第三十七条（节选）　禁止任何单位或者个人从事下列活动：（一）擅自启闭供水设施或者拆改保护标志；（二）损坏供水设施；（三）将避雷装置和接地线连接在供水设施上。
逐项禁令核对
-/
def check_489c86034bc0_37 : Rule := ⟨.prohibition, "禁止任何单位或者个人从事下列活动：", ["擅自启闭供水设施或者拆改保护标志", "损坏供水设施", "将避雷装置和接地线连接在供水设施上"]⟩
theorem rule_489c86034bc0_37 (e : Evidence) (k : Nat) (s : String) (h : check_489c86034bc0_37.items[k]? = some s) :
    (review check_489c86034bc0_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_489c86034bc0_37 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_489c86034bc0_37 e k s h, applicable check_489c86034bc0_37 e k s h⟩
example : probes check_489c86034bc0_37 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十七条（节选）　供节水行政主管部门履行下列供节水监督管理职责：（一）组织编制供水专项规划、节约用水规划和相关计划；（二）建立健全供水水质日常监测制度，依法公布供水水质监测情况；（三）会同市场监管等行政主管部门制定节水型工艺、设备、器具名录，并定期向社会公布；（四）受理有关供节水的投诉举报，及时调解纠纷，依法查处违法行为；（五）法律、法规和市人民政府规定的其他职责。
逐项分工核对
-/
def check_489c86034bc0_47 : Rule := ⟨.responsibility, "供节水行政主管部门履行下列供节水监督管理职责：", ["组织编制供水专项规划、节约用水规划和相关计划", "建立健全供水水质日常监测制度，依法公布供水水质监测情况", "会同市场监管等行政主管部门制定节水型工艺、设备、器具名录，并定期向社会公布", "受理有关供节水的投诉举报，及时调解纠纷，依法查处违法行为", "法律、法规和市人民政府规定的其他职责"]⟩
theorem rule_489c86034bc0_47 (e : Evidence) (k : Nat) (s : String) (h : check_489c86034bc0_47.items[k]? = some s) :
    (review check_489c86034bc0_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_489c86034bc0_47 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_489c86034bc0_47 e k s h, applicable check_489c86034bc0_47 e k s h⟩
example : probes check_489c86034bc0_47 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第十五条（节选）　市场经营者享有下列权利：（一）在经营范围内自主经营；（二）按照合同约定收取市场场地和设施租赁等费用；（三）拒绝不合法的收费和各种形式的摊派；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_6b0c94a089c5_15 : Rule := ⟨.right, "市场经营者享有下列权利：", ["在经营范围内自主经营", "按照合同约定收取市场场地和设施租赁等费用", "拒绝不合法的收费和各种形式的摊派", "法律、法规规定的其他权利"]⟩
theorem rule_6b0c94a089c5_15 (e : Evidence) (k : Nat) (s : String) (h : check_6b0c94a089c5_15.items[k]? = some s) :
    (review check_6b0c94a089c5_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6b0c94a089c5_15 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6b0c94a089c5_15 e k s h, applicable check_6b0c94a089c5_15 e k s h⟩
example : probes check_6b0c94a089c5_15 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第二十三条（节选）　场内经营者享有下列权利：（一）要求市场经营者提供消防、安全、水电、通风、公共卫生等必要的经营条件；（二）向市场经营者提出消除安全隐患和改进市场管理秩序的意见，并可以向有关行政主管部门报告；（三）拒绝不合法的收费和各种形式的摊派；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_6b0c94a089c5_23 : Rule := ⟨.right, "场内经营者享有下列权利：", ["要求市场经营者提供消防、安全、水电、通风、公共卫生等必要的经营条件", "向市场经营者提出消除安全隐患和改进市场管理秩序的意见，并可以向有关行政主管部门报告", "拒绝不合法的收费和各种形式的摊派", "法律、法规规定的其他权利"]⟩
theorem rule_6b0c94a089c5_23 (e : Evidence) (k : Nat) (s : String) (h : check_6b0c94a089c5_23.items[k]? = some s) :
    (review check_6b0c94a089c5_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6b0c94a089c5_23 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6b0c94a089c5_23 e k s h, applicable check_6b0c94a089c5_23 e k s h⟩
example : probes check_6b0c94a089c5_23 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十二条（节选）　申请大修剪、移植或者砍伐树木的，申请人应当提交下列材料:（一）申请书；（二）实施方案及大修剪、移植后续养护方案；（三）移入地有关单位或者个人出具的养护责任承诺书；（四）树木所有权人书面意见或者双方签订的协议书；（五）与实施大修剪、移植的单位签订的委托书；（六）被委托单位具有大修剪、移植能力的情况说明；（七）法律、法规规定的其他材料。
逐项履行核对
-/
def check_6b6011b9f5ed_32 : Rule := ⟨.duty, "申请大修剪、移植或者砍伐树木的，申请人应当提交下列材料:", ["申请书", "实施方案及大修剪、移植后续养护方案", "移入地有关单位或者个人出具的养护责任承诺书", "树木所有权人书面意见或者双方签订的协议书", "与实施大修剪、移植的单位签订的委托书", "被委托单位具有大修剪、移植能力的情况说明", "法律、法规规定的其他材料"]⟩
theorem rule_6b6011b9f5ed_32 (e : Evidence) (k : Nat) (s : String) (h : check_6b6011b9f5ed_32.items[k]? = some s) :
    (review check_6b6011b9f5ed_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6b6011b9f5ed_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6b6011b9f5ed_32 e k s h, applicable check_6b6011b9f5ed_32 e k s h⟩
example : probes check_6b6011b9f5ed_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十九条（节选）　市、区人民政府和江北新区管理机构履行下列安全生产监督管理职责：（一）建立安全生产控制指标，实行目标管理；（二）定期研究部署和统筹协调安全生产中的重大事项；（三）建立健全安全生产考核体系，考核所属部门、派出机关、派出机构和下级人民政府安全生产工作，并根据考核情况实施奖惩；（四）组织调查处理生产安全事故；（五）法律、法规规定的其他职责。
逐项分工核对
-/
def check_6ccc1caf355f_39 : Rule := ⟨.responsibility, "市、区人民政府和江北新区管理机构履行下列安全生产监督管理职责：", ["建立安全生产控制指标，实行目标管理", "定期研究部署和统筹协调安全生产中的重大事项", "建立健全安全生产考核体系，考核所属部门、派出机关、派出机构和下级人民政府安全生产工作，并根据考核情况实施奖惩", "组织调查处理生产安全事故", "法律、法规规定的其他职责"]⟩
theorem rule_6ccc1caf355f_39 (e : Evidence) (k : Nat) (s : String) (h : check_6ccc1caf355f_39.items[k]? = some s) :
    (review check_6ccc1caf355f_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ccc1caf355f_39 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6ccc1caf355f_39 e k s h, applicable check_6ccc1caf355f_39 e k s h⟩
example : probes check_6ccc1caf355f_39 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第八条（节选）　志愿者享有下列权利：（一）参加志愿服务活动；（二）参加与志愿服务有关的培训；（三）对志愿者组织的工作提出建议、批评并进行监督；（四）请求志愿者组织帮助解决在志愿服务中遇到的困难；（五）其他应当享有的权利。
逐项权利核对
-/
def check_da3237635d9a_8 : Rule := ⟨.right, "志愿者享有下列权利：", ["参加志愿服务活动", "参加与志愿服务有关的培训", "对志愿者组织的工作提出建议、批评并进行监督", "请求志愿者组织帮助解决在志愿服务中遇到的困难", "其他应当享有的权利"]⟩
theorem rule_da3237635d9a_8 (e : Evidence) (k : Nat) (s : String) (h : check_da3237635d9a_8.items[k]? = some s) :
    (review check_da3237635d9a_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_da3237635d9a_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_da3237635d9a_8 e k s h, applicable check_da3237635d9a_8 e k s h⟩
example : probes check_da3237635d9a_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第四十二条（节选）　其他行政主管部门履行下列排水监督管理职责：（一）规划行政主管部门负责排水设施工程的规划控制；（二）城乡建设行政主管部门依法负责排水设施工程建设的监督管理；（三）环境保护行政主管部门负责对污水处理设施排放的水质进行监督检查；（四）交通运输行政主管部门负责排水设施施工挖掘道路的监管。
逐项分工核对
-/
def check_6c0d80ebec7c_42 : Rule := ⟨.responsibility, "其他行政主管部门履行下列排水监督管理职责：", ["规划行政主管部门负责排水设施工程的规划控制", "城乡建设行政主管部门依法负责排水设施工程建设的监督管理", "环境保护行政主管部门负责对污水处理设施排放的水质进行监督检查", "交通运输行政主管部门负责排水设施施工挖掘道路的监管"]⟩
theorem rule_6c0d80ebec7c_42 (e : Evidence) (k : Nat) (s : String) (h : check_6c0d80ebec7c_42.items[k]? = some s) :
    (review check_6c0d80ebec7c_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6c0d80ebec7c_42 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6c0d80ebec7c_42 e k s h, applicable check_6c0d80ebec7c_42 e k s h⟩
example : probes check_6c0d80ebec7c_42 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第十六条（节选）　被审计单位应当在审计机关规定期限内提供下列资料：（一）项目立项、用地许可、建设许可、环境影响评价、概（预）算以及综合验收等文件和资料；（二）勘察资料，设计、施工、竣工图纸，施工图审查文件和工程变更资料；（三）招标投标文件、合同资料；（四）隐蔽工程、现场签证、设备材料检验、工程质量检验、施工组织设计等资料；（五）财务管理和会计核算资料；（六）工程质量验收、项目竣工验收、工程（造价）结算、竣工财务决算等资料；（七）审计机关依法要求提供的其他资料。
逐项履行核对
-/
def check_b57331b048d5_16 : Rule := ⟨.duty, "被审计单位应当在审计机关规定期限内提供下列资料：", ["项目立项、用地许可、建设许可、环境影响评价、概（预）算以及综合验收等文件和资料", "勘察资料，设计、施工、竣工图纸，施工图审查文件和工程变更资料", "招标投标文件、合同资料", "隐蔽工程、现场签证、设备材料检验、工程质量检验、施工组织设计等资料", "财务管理和会计核算资料", "工程质量验收、项目竣工验收、工程（造价）结算、竣工财务决算等资料", "审计机关依法要求提供的其他资料"]⟩
theorem rule_b57331b048d5_16 (e : Evidence) (k : Nat) (s : String) (h : check_b57331b048d5_16.items[k]? = some s) :
    (review check_b57331b048d5_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b57331b048d5_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b57331b048d5_16 e k s h, applicable check_b57331b048d5_16 e k s h⟩
example : probes check_b57331b048d5_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十四条（节选）　公民应当维护公共场所秩序，遵守公共礼仪，讲究文明礼貌，自觉遵守下列文明行为规范：（一）着装得体，言行举止文明，不喧哗，不使用低俗语言；（二）等候服务时依次排队，保持社交距离，乘坐公共交通工具和升降电梯时先下后上，不插队、推搡；（三）爱护公共设施，不侵占、损毁或者以其他不当方式使用；（四）进行露天表演、健身和娱乐活动时，合理使用场地、设施设备，不影响他人正常工作、学习和生活；（五）观看电影、演出、展览和比赛时，遵守礼仪规范和场馆秩序，不影响他人观看；（六）维护市容整洁，不违规占道经营、摆摊设点；（七）遇到突发公共事件，服从现场工作人员指挥，配合应急处置，不盲目聚集、围观、起哄。
逐项履行核对
-/
def check_df0d94c62513_14 : Rule := ⟨.duty, "公民应当维护公共场所秩序，遵守公共礼仪，讲究文明礼貌，自觉遵守下列文明行为规范：", ["着装得体，言行举止文明，不喧哗，不使用低俗语言", "等候服务时依次排队，保持社交距离，乘坐公共交通工具和升降电梯时先下后上，不插队、推搡", "爱护公共设施，不侵占、损毁或者以其他不当方式使用", "进行露天表演、健身和娱乐活动时，合理使用场地、设施设备，不影响他人正常工作、学习和生活", "观看电影、演出、展览和比赛时，遵守礼仪规范和场馆秩序，不影响他人观看", "维护市容整洁，不违规占道经营、摆摊设点", "遇到突发公共事件，服从现场工作人员指挥，配合应急处置，不盲目聚集、围观、起哄"]⟩
theorem rule_df0d94c62513_14 (e : Evidence) (k : Nat) (s : String) (h : check_df0d94c62513_14.items[k]? = some s) :
    (review check_df0d94c62513_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df0d94c62513_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df0d94c62513_14 e k s h, applicable check_df0d94c62513_14 e k s h⟩
example : probes check_df0d94c62513_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十六条（节选）　公民应当文明出行，维护交通安全与秩序，自觉遵守下列行为规范：（一）驾驶机动车时有序通行，不随意变道、穿插、加塞、超车，不以手持方式使用移动电子设备，不以瞬间提速、猛踩油门、改装车辆等方式制造噪声，不违规使用远光灯、鸣喇叭，驾驶人员或者乘车人员不向车外抛掷物品；（二）驾驶机动车行经人行横道时减速慢行，礼让行人，遇到正在执行任务的警车、消防车、救护车、工程抢险车等特殊车辆时主动让行，非紧急情况不占用应急车道；（三）在规定地点停放机动车，不占用人行道、盲道、消防通道、残疾人专用车位等，不妨碍其他车辆和行人正常通行；（四）驾驶非机动车按道行驶，遵照交通信号灯指示通行，不违规载人、载物，不随意停放影响通行，不损毁、污染互联网租赁自行车；（五）行人遵照交通信号灯指示通行，通过机动车道、路口应当走人行横道或者过街设施，不跨越道路隔离设施，不在车行道内停留、嬉戏或者兜售、发送物品；（六）乘坐公共交通工具时，主动为老弱病残孕和需要帮助的乘客让座，不妨碍交通工具正常行驶，不违规在公共交通工具内饮食、霸占座位。
逐项履行核对
-/
def check_df0d94c62513_16 : Rule := ⟨.duty, "公民应当文明出行，维护交通安全与秩序，自觉遵守下列行为规范：", ["驾驶机动车时有序通行，不随意变道、穿插、加塞、超车，不以手持方式使用移动电子设备，不以瞬间提速、猛踩油门、改装车辆等方式制造噪声，不违规使用远光灯、鸣喇叭，驾驶人员或者乘车人员不向车外抛掷物品", "驾驶机动车行经人行横道时减速慢行，礼让行人，遇到正在执行任务的警车、消防车、救护车、工程抢险车等特殊车辆时主动让行，非紧急情况不占用应急车道", "在规定地点停放机动车，不占用人行道、盲道、消防通道、残疾人专用车位等，不妨碍其他车辆和行人正常通行", "驾驶非机动车按道行驶，遵照交通信号灯指示通行，不违规载人、载物，不随意停放影响通行，不损毁、污染互联网租赁自行车", "行人遵照交通信号灯指示通行，通过机动车道、路口应当走人行横道或者过街设施，不跨越道路隔离设施，不在车行道内停留、嬉戏或者兜售、发送物品", "乘坐公共交通工具时，主动为老弱病残孕和需要帮助的乘客让座，不妨碍交通工具正常行驶，不违规在公共交通工具内饮食、霸占座位"]⟩
theorem rule_df0d94c62513_16 (e : Evidence) (k : Nat) (s : String) (h : check_df0d94c62513_16.items[k]? = some s) :
    (review check_df0d94c62513_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df0d94c62513_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df0d94c62513_16 e k s h, applicable check_df0d94c62513_16 e k s h⟩
example : probes check_df0d94c62513_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十七条（节选）　公民应当文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，自觉遵守下列行为规范：（一）爱护文物古迹、风景名胜、旅游设施等旅游资源，不刻画、损毁，不违反规定拍照摄像；（二）服从景区（点）工作人员引导和管理，不从事危及人身财产安全的活动；（三）在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范，不亵渎英烈，不宣扬、美化侵略战争和侵略行为，不损害国家和民族尊严；（四）出境旅游应当展现中华美德，维护国家荣誉和利益，不做有损国格、人格的行为。
逐项履行核对
-/
def check_df0d94c62513_17 : Rule := ⟨.duty, "公民应当文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，自觉遵守下列行为规范：", ["爱护文物古迹、风景名胜、旅游设施等旅游资源，不刻画、损毁，不违反规定拍照摄像", "服从景区（点）工作人员引导和管理，不从事危及人身财产安全的活动", "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范，不亵渎英烈，不宣扬、美化侵略战争和侵略行为，不损害国家和民族尊严", "出境旅游应当展现中华美德，维护国家荣誉和利益，不做有损国格、人格的行为"]⟩
theorem rule_df0d94c62513_17 (e : Evidence) (k : Nat) (s : String) (h : check_df0d94c62513_17.items[k]? = some s) :
    (review check_df0d94c62513_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df0d94c62513_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df0d94c62513_17 e k s h, applicable check_df0d94c62513_17 e k s h⟩
example : probes check_df0d94c62513_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十八条（节选）　公民应当共同维护社区公共文明，邻里和睦、友爱互助，自觉遵守下列文明行为规范：（一）文明饲养宠物，做好安全防护及防噪措施，不干扰他人正常生活，携犬出户挂犬牌、束犬链，主动清理犬只排泄物，不在养犬重点管理区饲养烈性犬、大型犬，不虐待、遗弃宠物；（二）合理使用共用区域，不占用公共空间，不损坏共有设施，不违法搭建建（构）筑物；（三）采取有效措施避免建（构）筑物或者其他设施的附属物、悬挂物、搁置物掉落造成损害，不高空抛物，不在室外悬挂、摆放危害公共安全的物品；（四）在室内进行装饰、装修作业或者健身、娱乐活动时，采取有效措施控制音量、保障安全，不影响他人正常生活。
逐项履行核对
-/
def check_df0d94c62513_18 : Rule := ⟨.duty, "公民应当共同维护社区公共文明，邻里和睦、友爱互助，自觉遵守下列文明行为规范：", ["文明饲养宠物，做好安全防护及防噪措施，不干扰他人正常生活，携犬出户挂犬牌、束犬链，主动清理犬只排泄物，不在养犬重点管理区饲养烈性犬、大型犬，不虐待、遗弃宠物", "合理使用共用区域，不占用公共空间，不损坏共有设施，不违法搭建建（构）筑物", "采取有效措施避免建（构）筑物或者其他设施的附属物、悬挂物、搁置物掉落造成损害，不高空抛物，不在室外悬挂、摆放危害公共安全的物品", "在室内进行装饰、装修作业或者健身、娱乐活动时，采取有效措施控制音量、保障安全，不影响他人正常生活"]⟩
theorem rule_df0d94c62513_18 (e : Evidence) (k : Nat) (s : String) (h : check_df0d94c62513_18.items[k]? = some s) :
    (review check_df0d94c62513_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df0d94c62513_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df0d94c62513_18 e k s h, applicable check_df0d94c62513_18 e k s h⟩
example : probes check_df0d94c62513_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十九条（节选）　公民应当践行家庭美德，培育、传承和弘扬良好家风，营造和谐家庭氛围，自觉遵守下列文明行为规范：（一）尊敬长辈，赡养老人；（二）夫妻和睦，平等相待；（三）关爱未成年人健康成长，培养文明行为习惯；（四）家庭成员之间相互关爱，不虐待、遗弃。
逐项履行核对
-/
def check_df0d94c62513_19 : Rule := ⟨.duty, "公民应当践行家庭美德，培育、传承和弘扬良好家风，营造和谐家庭氛围，自觉遵守下列文明行为规范：", ["尊敬长辈，赡养老人", "夫妻和睦，平等相待", "关爱未成年人健康成长，培养文明行为习惯", "家庭成员之间相互关爱，不虐待、遗弃"]⟩
theorem rule_df0d94c62513_19 (e : Evidence) (k : Nat) (s : String) (h : check_df0d94c62513_19.items[k]? = some s) :
    (review check_df0d94c62513_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df0d94c62513_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df0d94c62513_19 e k s h, applicable check_df0d94c62513_19 e k s h⟩
example : probes check_df0d94c62513_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十二条（节选）　经营者应当依法经营、诚实守信、公平竞争，自觉遵守下列文明行为规范：（一）不价格欺诈；（二）不强制交易；（三）不销售假冒伪劣商品；（四）不作虚假或者引人误解的宣传；（五）不恶意竞争；（六）不泄露顾客个人信息。
逐项履行核对
-/
def check_df0d94c62513_22 : Rule := ⟨.duty, "经营者应当依法经营、诚实守信、公平竞争，自觉遵守下列文明行为规范：", ["不价格欺诈", "不强制交易", "不销售假冒伪劣商品", "不作虚假或者引人误解的宣传", "不恶意竞争", "不泄露顾客个人信息"]⟩
theorem rule_df0d94c62513_22 (e : Evidence) (k : Nat) (s : String) (h : check_df0d94c62513_22.items[k]? = some s) :
    (review check_df0d94c62513_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_df0d94c62513_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_df0d94c62513_22 e k s h, applicable check_df0d94c62513_22 e k s h⟩
example : probes check_df0d94c62513_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四十八条（节选）　市旅游行政主管部门履行下列旅游监督管理职责：（一）组织实施市全域旅游发展规划和旅游专项规划，统筹全市旅游资源开发、整合和利用；（二）组织全市旅游公共服务体系建设；（三）负责全市旅游行业旅游安全的综合协调和监督管理；（四）制定旅游经营者和旅游从业人员服务规范；（五）开展旅游服务质量专项检查，负责重大或者跨区域旅游投诉举报受理和行政执法工作，会同有关部门建立旅游综合执法机制；（六）法律、法规规定的其他职责。
逐项分工核对
-/
def check_f4392cc579cb_48 : Rule := ⟨.responsibility, "市旅游行政主管部门履行下列旅游监督管理职责：", ["组织实施市全域旅游发展规划和旅游专项规划，统筹全市旅游资源开发、整合和利用", "组织全市旅游公共服务体系建设", "负责全市旅游行业旅游安全的综合协调和监督管理", "制定旅游经营者和旅游从业人员服务规范", "开展旅游服务质量专项检查，负责重大或者跨区域旅游投诉举报受理和行政执法工作，会同有关部门建立旅游综合执法机制", "法律、法规规定的其他职责"]⟩
theorem rule_f4392cc579cb_48 (e : Evidence) (k : Nat) (s : String) (h : check_f4392cc579cb_48.items[k]? = some s) :
    (review check_f4392cc579cb_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4392cc579cb_48 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f4392cc579cb_48 e k s h, applicable check_f4392cc579cb_48 e k s h⟩
example : probes check_f4392cc579cb_48 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四十九条（节选）　区旅游行政主管部门履行下列旅游监督管理职责：（一）组织实施区旅游专项规划；（二）开展旅游服务质量日常检查，做好相关信息征集、核查和监管工作；（三）督促、指导镇人民政府、街道办事处对乡村旅游经营进行监督管理；（四）受理旅游投诉举报；（五）会同有关部门开展辖区内旅游行政执法工作；（六）法律、法规规定的其他职责。
逐项分工核对
-/
def check_f4392cc579cb_49 : Rule := ⟨.responsibility, "区旅游行政主管部门履行下列旅游监督管理职责：", ["组织实施区旅游专项规划", "开展旅游服务质量日常检查，做好相关信息征集、核查和监管工作", "督促、指导镇人民政府、街道办事处对乡村旅游经营进行监督管理", "受理旅游投诉举报", "会同有关部门开展辖区内旅游行政执法工作", "法律、法规规定的其他职责"]⟩
theorem rule_f4392cc579cb_49 (e : Evidence) (k : Nat) (s : String) (h : check_f4392cc579cb_49.items[k]? = some s) :
    (review check_f4392cc579cb_49 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f4392cc579cb_49 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f4392cc579cb_49 e k s h, applicable check_f4392cc579cb_49 e k s h⟩
example : probes check_f4392cc579cb_49 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十三条（节选）　居住证持有人可以按照法律、法规和国家、省、市有关规定在居住地享受下列权益：（一）义务教育；（二）基本公共就业服务；（三）基本公共卫生服务和计划生育服务；（四）公共文化体育服务；（五）获得表彰和奖励；（六）法律援助和其他法律服务；（七）法律、法规和国家、省、市规定的其他基本公共服务。
逐项权限核对
-/
def check_7554387f4172_23 : Rule := ⟨.option, "居住证持有人可以按照法律、法规和国家、省、市有关规定在居住地享受下列权益：", ["义务教育", "基本公共就业服务", "基本公共卫生服务和计划生育服务", "公共文化体育服务", "获得表彰和奖励", "法律援助和其他法律服务", "法律、法规和国家、省、市规定的其他基本公共服务"]⟩
theorem rule_7554387f4172_23 (e : Evidence) (k : Nat) (s : String) (h : check_7554387f4172_23.items[k]? = some s) :
    (review check_7554387f4172_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7554387f4172_23 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_7554387f4172_23 e k s h, applicable check_7554387f4172_23 e k s h⟩
example : probes check_7554387f4172_23 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十四条（节选）　居住证持有人可以按照规定在居住地享受下列便利：（一）办理出入境证件；（二）换领、补领居民身份证；（三）办理机动车登记；（四）申请办理常住户口登记；（五）申领机动车驾驶证；（六）缴存、提取和使用住房公积金；（七）报名参加职业资格考试，申请授予职（执）业资格、职（执）业资格登记、职（执）业资格鉴定或者评定；（八）行政事业性收费减免、创业贷款扶持、公共交通出行优惠、国有景区和公园门票减免等优惠待遇；（九）国家、省、市规定的其他便利。
逐项权限核对
-/
def check_7554387f4172_24 : Rule := ⟨.option, "居住证持有人可以按照规定在居住地享受下列便利：", ["办理出入境证件", "换领、补领居民身份证", "办理机动车登记", "申请办理常住户口登记", "申领机动车驾驶证", "缴存、提取和使用住房公积金", "报名参加职业资格考试，申请授予职（执）业资格、职（执）业资格登记、职（执）业资格鉴定或者评定", "行政事业性收费减免、创业贷款扶持、公共交通出行优惠、国有景区和公园门票减免等优惠待遇", "国家、省、市规定的其他便利"]⟩
theorem rule_7554387f4172_24 (e : Evidence) (k : Nat) (s : String) (h : check_7554387f4172_24.items[k]? = some s) :
    (review check_7554387f4172_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7554387f4172_24 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_7554387f4172_24 e k s h, applicable check_7554387f4172_24 e k s h⟩
example : probes check_7554387f4172_24 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第三十条（节选）　人力资源和社会保障、城乡建设、市场监管等行政主管部门和工会组织应当在各自职责范围内，按照规定为具有就业意愿的流动人口提供下列就业和劳动保障服务：（一）免费提供政策咨询、就业岗位信息、就业指导、职业介绍和就业登记；（二）开展就业技能培训和创业培训；（三）监督、指导用人单位依法订立劳动合同，完善工资集体协商机制，扩大集体合同覆盖面；（四）建立劳动关系监测预警制度，规范用人单位工资支付行为；（五）加强人力资源市场管理，规范职业中介、劳务派遣行为；（六）受理涉及流动人口的劳动纠纷，建立多元化流动人口劳动纠纷解决渠道。
逐项履行核对
-/
def check_7554387f4172_30 : Rule := ⟨.duty, "人力资源和社会保障、城乡建设、市场监管等行政主管部门和工会组织应当在各自职责范围内，按照规定为具有就业意愿的流动人口提供下列就业和劳动保障服务：", ["免费提供政策咨询、就业岗位信息、就业指导、职业介绍和就业登记", "开展就业技能培训和创业培训", "监督、指导用人单位依法订立劳动合同，完善工资集体协商机制，扩大集体合同覆盖面", "建立劳动关系监测预警制度，规范用人单位工资支付行为", "加强人力资源市场管理，规范职业中介、劳务派遣行为", "受理涉及流动人口的劳动纠纷，建立多元化流动人口劳动纠纷解决渠道"]⟩
theorem rule_7554387f4172_30 (e : Evidence) (k : Nat) (s : String) (h : check_7554387f4172_30.items[k]? = some s) :
    (review check_7554387f4172_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7554387f4172_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7554387f4172_30 e k s h, applicable check_7554387f4172_30 e k s h⟩
example : probes check_7554387f4172_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十一条（节选）　城乡建设行政主管部门应当履行下列消防工作职责：（一）按照职责权限对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；（二）参与建设工程火灾事故调查处理；（三）监督、指导消防审验技术服务活动；（四）依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为；（五）法律、法规规定的其他消防工作职责。
逐项履行核对
-/
def check_46663b52e1c9_11 : Rule := ⟨.duty, "城乡建设行政主管部门应当履行下列消防工作职责：", ["按照职责权限对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查", "参与建设工程火灾事故调查处理", "监督、指导消防审验技术服务活动", "依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_46663b52e1c9_11 (e : Evidence) (k : Nat) (s : String) (h : check_46663b52e1c9_11.items[k]? = some s) :
    (review check_46663b52e1c9_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_46663b52e1c9_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_46663b52e1c9_11 e k s h, applicable check_46663b52e1c9_11 e k s h⟩
example : probes check_46663b52e1c9_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第七条（节选）　台湾同胞投资者可以采取下列投资形式:（一）举办拥有全部资本的企业、合资经营企业、合作经营企业；（二）依法取得土地使用权，开发经营；（三）购买、租赁或者承包企业；（四）购买企业股票、债券；（五）购置房产；（六）国家允许的其他投资形式。
逐项权限核对
-/
def check_d2c817345546_7 : Rule := ⟨.option, "台湾同胞投资者可以采取下列投资形式:", ["举办拥有全部资本的企业、合资经营企业、合作经营企业", "依法取得土地使用权，开发经营", "购买、租赁或者承包企业", "购买企业股票、债券", "购置房产", "国家允许的其他投资形式"]⟩
theorem rule_d2c817345546_7 (e : Evidence) (k : Nat) (s : String) (h : check_d2c817345546_7.items[k]? = some s) :
    (review check_d2c817345546_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d2c817345546_7 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_d2c817345546_7 e k s h, applicable check_d2c817345546_7 e k s h⟩
example : probes check_d2c817345546_7 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
