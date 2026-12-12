import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第二十七条（节选）　禁止下列盗用城市公共供水的行为：（一）在城市公共供水管道上直接装泵抽水、接管抽水的；（二）擅自开启消火栓和消防控制阀门取水的；（三）绕越结算水表取水的；（四）拆除、伪造、开启结算水表防盗装置取水的；（五）致使结算水表停滞、失灵、逆行的；（六）隐瞒或者改变用水类别的；（七）其他盗用城市公共供水行为的。
清单禁止适用
-/
def check_331ac3496683_27 : Rule := ⟨.prohibition, "禁止下列盗用城市公共供水的行为：", ["在城市公共供水管道上直接装泵抽水、接管抽水的", "擅自开启消火栓和消防控制阀门取水的", "绕越结算水表取水的", "拆除、伪造、开启结算水表防盗装置取水的", "致使结算水表停滞、失灵、逆行的", "隐瞒或者改变用水类别的", "其他盗用城市公共供水行为的"]⟩
theorem rule_331ac3496683_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_331ac3496683_27.items[k]? = some s) (a : eligible e s) :
    review check_331ac3496683_27 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_331ac3496683_27 e k s h a
example : tests check_331ac3496683_27 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第十二条（节选）　生产经营单位的技术管理机构以及相关技术人员应当履行下列安全生产职责：（一）组织或者参与制定安全技术规程、作业规范、技术标准；（二）制定重大危险源的技术管理方案；（三）排查生产经营过程中存在的安全技术问题并及时处理；（四）定期评估生产工艺、设施设备等生产要素的技术安全现状，提出改进建议。
清单义务适用
-/
def check_a3518b1c0700_12 : Rule := ⟨.duty, "生产经营单位的技术管理机构以及相关技术人员应当履行下列安全生产职责：", ["组织或者参与制定安全技术规程、作业规范、技术标准", "制定重大危险源的技术管理方案", "排查生产经营过程中存在的安全技术问题并及时处理", "定期评估生产工艺、设施设备等生产要素的技术安全现状，提出改进建议"]⟩
theorem rule_a3518b1c0700_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3518b1c0700_12.items[k]? = some s) (a : eligible e s) :
    review check_a3518b1c0700_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3518b1c0700_12 e k s h a
example : tests check_a3518b1c0700_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第九条（节选）　房屋使用安全责任人应当承担下列房屋使用安全责任：（一）按照设计用途、建筑物使用性质以及房屋权属证明记载的房屋用途合理使用房屋；（二）检查、保养、维修房屋，及时消除安全隐患；（三）按照规定实施房屋装修，不得危及房屋使用安全和毗邻房屋使用安全；（四）治理危险房屋；（五）委托房屋安全鉴定，并根据鉴定报告对危险房屋解危；（六）配合政府以及有关单位组织实施房屋安全调查、隐患排查、危险房屋治理和应急处置；（七）法律、法规规定的其他责任。
清单义务适用
-/
def check_07aa9b60418a_9 : Rule := ⟨.duty, "房屋使用安全责任人应当承担下列房屋使用安全责任：", ["按照设计用途、建筑物使用性质以及房屋权属证明记载的房屋用途合理使用房屋", "检查、保养、维修房屋，及时消除安全隐患", "按照规定实施房屋装修，不得危及房屋使用安全和毗邻房屋使用安全", "治理危险房屋", "委托房屋安全鉴定，并根据鉴定报告对危险房屋解危", "配合政府以及有关单位组织实施房屋安全调查、隐患排查、危险房屋治理和应急处置", "法律、法规规定的其他责任"]⟩
theorem rule_07aa9b60418a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_07aa9b60418a_9.items[k]? = some s) (a : eligible e s) :
    review check_07aa9b60418a_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_07aa9b60418a_9 e k s h a
example : tests check_07aa9b60418a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十六条（节选）　海上休闲船舶经营人是海上休闲活动交通安全责任主体，应当遵守下列安全规定：（一）制定安全生产责任制度，编制突发事件应急预案；（二）制定乘客安全须知，并张贴于船舶显著位置；（三）为船舶配备自动识别装置和定位、消防、救生、通信等设备；（四）建立船舶安全营运档案，做好船舶检修、从业人员培训和船舶营运情况记录；（五）法律、法规规定的其他要求。
清单义务适用
-/
def check_f8f28f0c95a6_36 : Rule := ⟨.duty, "海上休闲船舶经营人是海上休闲活动交通安全责任主体，应当遵守下列安全规定：", ["制定安全生产责任制度，编制突发事件应急预案", "制定乘客安全须知，并张贴于船舶显著位置", "为船舶配备自动识别装置和定位、消防、救生、通信等设备", "建立船舶安全营运档案，做好船舶检修、从业人员培训和船舶营运情况记录", "法律、法规规定的其他要求"]⟩
theorem rule_f8f28f0c95a6_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8f28f0c95a6_36.items[k]? = some s) (a : eligible e s) :
    review check_f8f28f0c95a6_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f8f28f0c95a6_36 e k s h a
example : tests check_f8f28f0c95a6_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
