import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第十二条（节选）　城管行政执法部门履行下列职责:（一）查处影响市容环境卫生的养犬行为；（二）负责管理犬只留检所；（三）负责流浪犬的及时捕捉和将其投送留检所的工作；（四）收留弃养犬只，对犬只尸体实施无害化处理；（五）查处违法占道售犬行为;（六）其他依法应当履行的职责。
逐项分工核对
-/
def check_f2baaa8d7e87_12 : Rule := ⟨.responsibility, "城管行政执法部门履行下列职责:", ["查处影响市容环境卫生的养犬行为", "负责管理犬只留检所", "负责流浪犬的及时捕捉和将其投送留检所的工作", "收留弃养犬只，对犬只尸体实施无害化处理", "查处违法占道售犬行为", "其他依法应当履行的职责"]⟩
theorem rule_f2baaa8d7e87_12 (e : Evidence) (k : Nat) (s : String) (h : check_f2baaa8d7e87_12.items[k]? = some s) :
    (review check_f2baaa8d7e87_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f2baaa8d7e87_12 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f2baaa8d7e87_12 e k s h, applicable check_f2baaa8d7e87_12 e k s h⟩
example : probes check_f2baaa8d7e87_12 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三十五条（节选）　驾驶员在从事巡游车服务过程中不得有下列拒绝载客的行为：（一）空车待租状态下，停车问询、得知乘客去向后，拒绝载客的；（二）空车待租状态下，在乘客集散地或者路边拒绝载客的；（三）在经营区域内以自定营运目的地等方式挑选乘客的；（四）接受电召服务预约后，拒绝提供服务的；（五）其他无正当理由拒绝载客的。
逐项禁令核对
-/
def check_b5f79c8eeb78_35 : Rule := ⟨.prohibition, "驾驶员在从事巡游车服务过程中不得有下列拒绝载客的行为：", ["空车待租状态下，停车问询、得知乘客去向后，拒绝载客的", "空车待租状态下，在乘客集散地或者路边拒绝载客的", "在经营区域内以自定营运目的地等方式挑选乘客的", "接受电召服务预约后，拒绝提供服务的", "其他无正当理由拒绝载客的"]⟩
theorem rule_b5f79c8eeb78_35 (e : Evidence) (k : Nat) (s : String) (h : check_b5f79c8eeb78_35.items[k]? = some s) :
    (review check_b5f79c8eeb78_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b5f79c8eeb78_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b5f79c8eeb78_35 e k s h, applicable check_b5f79c8eeb78_35 e k s h⟩
example : probes check_b5f79c8eeb78_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第十八条（节选）　气象灾害防御重点单位应当履行气象灾害防御主体责任，落实下列气象灾害防御措施：（一）确定气象灾害防御管理人员，负责本单位的气象灾害防御管理工作；（二）组织开展气象灾害风险评估，确定气象灾害防御重点部位，制定本单位气象灾害防御工作责任制度；（三）设置气象灾害预警信息接收终端，健全相应的气象灾害防御设施；（四）制定本单位气象灾害应急预案，并定期组织应急演练；（五）开展气象灾害风险隐患排查整治和定期巡查，并建立有关工作台账；（六）对本单位人员进行气象灾害防御知识培训；（七）法律、法规规定的其他职责。
逐项履行核对
-/
def check_dd3e8bf2a08b_18 : Rule := ⟨.duty, "气象灾害防御重点单位应当履行气象灾害防御主体责任，落实下列气象灾害防御措施：", ["确定气象灾害防御管理人员，负责本单位的气象灾害防御管理工作", "组织开展气象灾害风险评估，确定气象灾害防御重点部位，制定本单位气象灾害防御工作责任制度", "设置气象灾害预警信息接收终端，健全相应的气象灾害防御设施", "制定本单位气象灾害应急预案，并定期组织应急演练", "开展气象灾害风险隐患排查整治和定期巡查，并建立有关工作台账", "对本单位人员进行气象灾害防御知识培训", "法律、法规规定的其他职责"]⟩
theorem rule_dd3e8bf2a08b_18 (e : Evidence) (k : Nat) (s : String) (h : check_dd3e8bf2a08b_18.items[k]? = some s) :
    (review check_dd3e8bf2a08b_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dd3e8bf2a08b_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_dd3e8bf2a08b_18 e k s h, applicable check_dd3e8bf2a08b_18 e k s h⟩
example : probes check_dd3e8bf2a08b_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十八条（节选）　物业服务人未经业主大会或者业主委员会同意不得擅自在物业管理区域内进行下列活动：（一）改变物业共用部位、共用设施设备规划用途；（二）设置营业摊点；（三）许可或者默许他人利用共用部位、共用设施设备从事广告宣传、经营活动；（四）向业主、物业使用人指定装饰装修企业或者强行推销装饰装修材料；（五）提高利用业主共有的道路、场地设置的车位停车费标准；（六）其他与物业服务无关的活动。
逐项禁令核对
-/
def check_1688784fbd3c_48 : Rule := ⟨.prohibition, "物业服务人未经业主大会或者业主委员会同意不得擅自在物业管理区域内进行下列活动：", ["改变物业共用部位、共用设施设备规划用途", "设置营业摊点", "许可或者默许他人利用共用部位、共用设施设备从事广告宣传、经营活动", "向业主、物业使用人指定装饰装修企业或者强行推销装饰装修材料", "提高利用业主共有的道路、场地设置的车位停车费标准", "其他与物业服务无关的活动"]⟩
theorem rule_1688784fbd3c_48 (e : Evidence) (k : Nat) (s : String) (h : check_1688784fbd3c_48.items[k]? = some s) :
    (review check_1688784fbd3c_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1688784fbd3c_48 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_1688784fbd3c_48 e k s h, applicable check_1688784fbd3c_48 e k s h⟩
example : probes check_1688784fbd3c_48 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
