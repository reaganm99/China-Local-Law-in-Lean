import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第二十五条（节选）　在确保信息安全的前提下，有关部门和机构应当为市场主体提供下列便利措施：（一）推动税费合并申报和缴纳，减少市场主体缴纳次数和办理时间；（二）推进税费事项网上办、掌上办，拓展非接触式办税缴费服务；（三）优化税收优惠政策申报流程，提高办税效率；（四）运用信息化手段，及时对市场主体进行纳税提醒和风险提示；（五）探索涉税服务事项异地通办。
逐项履行核对
-/
def check_d487ee24f5d7_25 : Rule := ⟨.duty, "在确保信息安全的前提下，有关部门和机构应当为市场主体提供下列便利措施：", ["推动税费合并申报和缴纳，减少市场主体缴纳次数和办理时间", "推进税费事项网上办、掌上办，拓展非接触式办税缴费服务", "优化税收优惠政策申报流程，提高办税效率", "运用信息化手段，及时对市场主体进行纳税提醒和风险提示", "探索涉税服务事项异地通办"]⟩
theorem rule_d487ee24f5d7_25 (e : Evidence) (k : Nat) (s : String) (h : check_d487ee24f5d7_25.items[k]? = some s) :
    (review check_d487ee24f5d7_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d487ee24f5d7_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d487ee24f5d7_25 e k s h, applicable check_d487ee24f5d7_25 e k s h⟩
example : probes check_d487ee24f5d7_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第十二条（节选）　在维护交通出行安全秩序方面，应当遵守下列文明行为规范：（一）按照道路标志、标线、交通信号灯指示通行;（二）车辆行经斑马线时减速慢行，礼让行人，主动让行正在执行任务的警车、消防车、救护车、工程抢险车等，非紧急情况不占用应急车道；（三）驾驶或者乘坐车辆时，不得向车外抛物；（四）车辆应当规范有序停放，不得占用非机动车道、盲道、人行道、无障碍车位和消防通道等；（五）爱护共享交通工具，不得随意丢弃和毁损；（六）出租车、网约车不得拒载、甩客，不绕道行驶，车辆在行使过程中不得接打电话；（七）公共交通工具内禁止吸烟；（八）其他维护交通出行秩序的行为规范。
逐项履行核对
-/
def check_4f8c9b50beff_12 : Rule := ⟨.duty, "在维护交通出行安全秩序方面，应当遵守下列文明行为规范：", ["按照道路标志、标线、交通信号灯指示通行", "车辆行经斑马线时减速慢行，礼让行人，主动让行正在执行任务的警车、消防车、救护车、工程抢险车等，非紧急情况不占用应急车道", "驾驶或者乘坐车辆时，不得向车外抛物", "车辆应当规范有序停放，不得占用非机动车道、盲道、人行道、无障碍车位和消防通道等", "爱护共享交通工具，不得随意丢弃和毁损", "出租车、网约车不得拒载、甩客，不绕道行驶，车辆在行使过程中不得接打电话", "公共交通工具内禁止吸烟", "其他维护交通出行秩序的行为规范"]⟩
theorem rule_4f8c9b50beff_12 (e : Evidence) (k : Nat) (s : String) (h : check_4f8c9b50beff_12.items[k]? = some s) :
    (review check_4f8c9b50beff_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4f8c9b50beff_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4f8c9b50beff_12 e k s h, applicable check_4f8c9b50beff_12 e k s h⟩
example : probes check_4f8c9b50beff_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第十三条（节选）　在维护网络秩序方面，应当遵守下列文明行为规范：（一）文明互动，理性表达;（二）尊重他人权利，拒绝网络暴力;（三）抵制网络谣言和不良信息，不造谣、不信谣、不传谣;（四）其他维护网络文明的行为规范。
逐项履行核对
-/
def check_4f8c9b50beff_13 : Rule := ⟨.duty, "在维护网络秩序方面，应当遵守下列文明行为规范：", ["文明互动，理性表达", "尊重他人权利，拒绝网络暴力", "抵制网络谣言和不良信息，不造谣、不信谣、不传谣", "其他维护网络文明的行为规范"]⟩
theorem rule_4f8c9b50beff_13 (e : Evidence) (k : Nat) (s : String) (h : check_4f8c9b50beff_13.items[k]? = some s) :
    (review check_4f8c9b50beff_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4f8c9b50beff_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4f8c9b50beff_13 e k s h, applicable check_4f8c9b50beff_13 e k s h⟩
example : probes check_4f8c9b50beff_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第十四条（节选）　在维护社区和谐方面，应当遵守下列文明行为规范：（一）不占用公用设施、公共区域，不在楼道内堆放物品；（二）按照规定停放车辆，不占用、堵塞、封闭消防通道，在指定位置充电；（三）控制室内活动噪声，避免干扰他人正常生活;（四）不从建筑物内向外抛物；（五）其他维护社区和谐的行为规范。
逐项履行核对
-/
def check_4f8c9b50beff_14 : Rule := ⟨.duty, "在维护社区和谐方面，应当遵守下列文明行为规范：", ["不占用公用设施、公共区域，不在楼道内堆放物品", "按照规定停放车辆，不占用、堵塞、封闭消防通道，在指定位置充电", "控制室内活动噪声，避免干扰他人正常生活", "不从建筑物内向外抛物", "其他维护社区和谐的行为规范"]⟩
theorem rule_4f8c9b50beff_14 (e : Evidence) (k : Nat) (s : String) (h : check_4f8c9b50beff_14.items[k]? = some s) :
    (review check_4f8c9b50beff_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4f8c9b50beff_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4f8c9b50beff_14 e k s h, applicable check_4f8c9b50beff_14 e k s h⟩
example : probes check_4f8c9b50beff_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第十五条（节选）　在维护文明旅游方面，应当遵守下列文明行为规范:（一）旅游经营者和从业人员规范文明用语、热情服务，不欺客、宰客；（二）尊重当地风俗习惯和文化传统；（三）爱护公共设施、文物古迹和景区花草树木，保护风景名胜等旅游资源；（四）服从景区、景点的引导和管理；（五）其他维护文明旅游的行为规范。
逐项履行核对
-/
def check_4f8c9b50beff_15 : Rule := ⟨.duty, "在维护文明旅游方面，应当遵守下列文明行为规范:", ["旅游经营者和从业人员规范文明用语、热情服务，不欺客、宰客", "尊重当地风俗习惯和文化传统", "爱护公共设施、文物古迹和景区花草树木，保护风景名胜等旅游资源", "服从景区、景点的引导和管理", "其他维护文明旅游的行为规范"]⟩
theorem rule_4f8c9b50beff_15 (e : Evidence) (k : Nat) (s : String) (h : check_4f8c9b50beff_15.items[k]? = some s) :
    (review check_4f8c9b50beff_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4f8c9b50beff_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4f8c9b50beff_15 e k s h, applicable check_4f8c9b50beff_15 e k s h⟩
example : probes check_4f8c9b50beff_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第十二条（节选）　市、县（区）人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：（一）给予适当的资金支持；（二）在不改变用地性质、不减少停车位的前提下，可以按照不超过公共停车场总建筑面积百分之二十的比例配套建设附属商业设施；（三）建设项目同步配套建设地下停车场的，地下停车场面积不计入容积率。
逐项权限核对
-/
def check_a19eb95e29a2_12 : Rule := ⟨.option, "市、县（区）人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：", ["给予适当的资金支持", "在不改变用地性质、不减少停车位的前提下，可以按照不超过公共停车场总建筑面积百分之二十的比例配套建设附属商业设施", "建设项目同步配套建设地下停车场的，地下停车场面积不计入容积率"]⟩
theorem rule_a19eb95e29a2_12 (e : Evidence) (k : Nat) (s : String) (h : check_a19eb95e29a2_12.items[k]? = some s) :
    (review check_a19eb95e29a2_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a19eb95e29a2_12 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_a19eb95e29a2_12 e k s h, applicable check_a19eb95e29a2_12 e k s h⟩
example : probes check_a19eb95e29a2_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第七条（节选）　村庄规划的编制，应当遵循下列原则:（一）根据国民经济和社会发展计划，结合经济发展的现状和要求，以及自然环境、资源条件和历史情况等，统筹兼顾，综合部署村庄的各项建设;（二）处理好近期建设与远景发展、改造与新建的关系，使村庄的性质和建设的规模、速度和标准，同经济发展和农牧民生活水平相适应;（三）合理用地，节约用地，各项建设应当相对集中，充分利用原有建设用地，新建、扩建工程及住宅尽量不占用耕地和林地;（四）有利生产，方便生活，合理安排住宅、村企业、村公共设施和公益事业等的建设布局，促进农村各项事业协调发展;（五）保护和改善生态环境，防治污染和其他公害，加强绿化和村容村貌、环境卫生建设。
逐项履行核对
-/
def check_b75d8a82e50c_7 : Rule := ⟨.duty, "村庄规划的编制，应当遵循下列原则:", ["根据国民经济和社会发展计划，结合经济发展的现状和要求，以及自然环境、资源条件和历史情况等，统筹兼顾，综合部署村庄的各项建设", "处理好近期建设与远景发展、改造与新建的关系，使村庄的性质和建设的规模、速度和标准，同经济发展和农牧民生活水平相适应", "合理用地，节约用地，各项建设应当相对集中，充分利用原有建设用地，新建、扩建工程及住宅尽量不占用耕地和林地", "有利生产，方便生活，合理安排住宅、村企业、村公共设施和公益事业等的建设布局，促进农村各项事业协调发展", "保护和改善生态环境，防治污染和其他公害，加强绿化和村容村貌、环境卫生建设"]⟩
theorem rule_b75d8a82e50c_7 (e : Evidence) (k : Nat) (s : String) (h : check_b75d8a82e50c_7.items[k]? = some s) :
    (review check_b75d8a82e50c_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b75d8a82e50c_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b75d8a82e50c_7 e k s h, applicable check_b75d8a82e50c_7 e k s h⟩
example : probes check_b75d8a82e50c_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
