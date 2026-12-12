import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十四条（节选）　国家机关、社会组织、企业事业单位以及公民可以向常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_a86a5b2b49ea_14 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位以及公民", "向常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_a86a5b2b49ea_14 (x : Request) :
    basis check_a86a5b2b49ea_14 x = .allowed ↔ established check_a86a5b2b49ea_14 x :=
  basis_iff check_a86a5b2b49ea_14 x
example : tests check_a86a5b2b49ea_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第五条（节选）　涉企政策涉嫌违背公平竞争原则的，任何单位和个人可以向市场监督管理部门举报。
条件许可行为
-/
def check_d43d648e1cc1_5 : Rule := ⟨.may, some "涉企政策涉嫌违背公平竞争原则的", some "任何单位和个人", "向市场监督管理部门举报"⟩
theorem rule_d43d648e1cc1_5 (x : Request) :
    basis check_d43d648e1cc1_5 x = .allowed ↔ established check_d43d648e1cc1_5 x :=
  basis_iff check_d43d648e1cc1_5 x
example : tests check_d43d648e1cc1_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第六条（节选）　交通信号灯、交通标志标线、活动式交通隔离栏等交通安全设施建成后，公安机关交通管理部门可以进行调整。
条件许可行为
-/
def check_489506208185_6 : Rule := ⟨.may, some "交通信号灯、交通标志标线、活动式交通隔离栏等交通安全设施建成后", some "公安机关交通管理部门", "进行调整"⟩
theorem rule_489506208185_6 (x : Request) :
    basis check_489506208185_6 x = .allowed ↔ established check_489506208185_6 x :=
  basis_iff check_489506208185_6 x
example : tests check_489506208185_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十八条（节选）　因重大活动、交通事故、应急抢险等造成或者可能造成交通拥堵的，市、县级人民政府公安机关交通管理部门可以对车辆、行人采取均衡交通流量、分隔车辆通行时间、划定限制通行区域等临时性交通管理措施。
条件许可行为
-/
def check_489506208185_38 : Rule := ⟨.may, some "因重大活动、交通事故、应急抢险等造成或者可能造成交通拥堵的", some "市、县级人民政府公安机关交通管理部门", "对车辆、行人采取均衡交通流量、分隔车辆通行时间、划定限制通行区域等临时性交通管理措施"⟩
theorem rule_489506208185_38 (x : Request) :
    basis check_489506208185_38 x = .allowed ↔ established check_489506208185_38 x :=
  basis_iff check_489506208185_38 x
example : tests check_489506208185_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十一条（节选）　公安机关交通管理部门可以公布机动车辆交通违法信息。
主体许可行为
-/
def check_489506208185_41 : Rule := ⟨.may, none, some "公安机关交通管理部门", "公布机动车辆交通违法信息"⟩
theorem rule_489506208185_41 (x : Request) :
    basis check_489506208185_41 x = .allowed ↔ established check_489506208185_41 x :=
  basis_iff check_489506208185_41 x
example : tests check_489506208185_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第四十三条（节选）　市、县级人民政府公安机关可以采取购买社会服务、依法签订劳动合同或者聘用合同等方式招聘使用公安交通管理警务辅助人员。
主体许可行为
-/
def check_489506208185_43 : Rule := ⟨.may, none, some "市、县级人民政府公安机关", "采取购买社会服务、依法签订劳动合同或者聘用合同等方式招聘使用公安交通管理警务辅助人员"⟩
theorem rule_489506208185_43 (x : Request) :
    basis check_489506208185_43 x = .allowed ↔ established check_489506208185_43 x :=
  basis_iff check_489506208185_43 x
example : tests check_489506208185_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第八条（节选）　一切单位和个人有权对污染饮用水水源和破坏饮用水水源保护设施的行为进行举报。
主体权利行使
-/
def check_c5f5dd99b720_8 : Rule := ⟨.right, none, some "一切单位和个人", "对污染饮用水水源和破坏饮用水水源保护设施的行为进行举报"⟩
theorem rule_c5f5dd99b720_8 (x : Request) :
    basis check_c5f5dd99b720_8 x = .entitled ↔ established check_c5f5dd99b720_8 x :=
  basis_iff check_c5f5dd99b720_8 x
example : tests check_c5f5dd99b720_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第十一条（节选）　负有扬尘污染防治监督管理职责的部门可以通过现场检查、自动监测、遥感监测、无人机巡查、远红外摄像等方式对产生扬尘污染的企业事业单位和其他生产经营者进行监督检查。
主体许可行为
-/
def check_8e7a61b3b04c_11 : Rule := ⟨.may, none, some "负有扬尘污染防治监督管理职责的部门", "通过现场检查、自动监测、遥感监测、无人机巡查、远红外摄像等方式对产生扬尘污染的企业事业单位和其他生产经营者进行监督检查"⟩
theorem rule_8e7a61b3b04c_11 (x : Request) :
    basis check_8e7a61b3b04c_11 x = .allowed ↔ established check_8e7a61b3b04c_11 x :=
  basis_iff check_8e7a61b3b04c_11 x
example : tests check_8e7a61b3b04c_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第二十二条（节选）　不听劝阻的，可以要求吸烟行为人离开该场所；
条件许可行为
-/
def check_fcefaa2f431f_22 : Rule := ⟨.may, some "不听劝阻的", none, "要求吸烟行为人离开该场所"⟩
theorem rule_fcefaa2f431f_22 (x : Request) :
    basis check_fcefaa2f431f_22 x = .allowed ↔ established check_fcefaa2f431f_22 x :=
  basis_iff check_fcefaa2f431f_22 x
example : tests check_fcefaa2f431f_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第三十条（节选）　机关事业单位可以根据实际情况提供资金、物资或者服务；
主体许可行为
-/
def check_fcefaa2f431f_30 : Rule := ⟨.may, none, some "机关事业单位", "根据实际情况提供资金、物资或者服务"⟩
theorem rule_fcefaa2f431f_30 (x : Request) :
    basis check_fcefaa2f431f_30 x = .allowed ↔ established check_fcefaa2f431f_30 x :=
  basis_iff check_fcefaa2f431f_30 x
example : tests check_fcefaa2f431f_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
