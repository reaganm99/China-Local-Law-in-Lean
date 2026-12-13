import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十二条（节选）　供热单位应当具备下列条件：（一）有稳定、安全的热源；（二）有相应从业资格的供热技术人员和安全管理人员；（三）有与其经营规模相适应的资金、固定的经营场所、健全的服务和安全管理制度；（四）有与供热规模相适应且符合国家节能环保标准的供热设施、设备；（五）法律法规规定的其他条件。
逐项要求的履行记录
-/
def check_81004d15fdac_12 : Rule :=
  ⟨"供热单位应当具备下列条件：", .duty, ["有稳定、安全的热源", "有相应从业资格的供热技术人员和安全管理人员", "有与其经营规模相适应的资金、固定的经营场所、健全的服务和安全管理制度", "有与供热规模相适应且符合国家节能环保标准的供热设施、设备", "法律法规规定的其他条件"]⟩
theorem rule_81004d15fdac_12 (e : Evidence) :
    confirmed check_81004d15fdac_12 e = true ↔ e.sameCase = true ∧ e.common check_81004d15fdac_12.head = .yes ∧
      (∃ s ∈ check_81004d15fdac_12.items, matched check_81004d15fdac_12 e s = true) ∧
      (requiresAll check_81004d15fdac_12.mode = true → ∀ s ∈ check_81004d15fdac_12.items, accounted check_81004d15fdac_12 e s = true) :=
  confirmed_iff check_81004d15fdac_12 e
set_option maxRecDepth 4096 in
example : tests check_81004d15fdac_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十三条（节选）　任何单位或者个人不得实施下列行为：（一）擅自改变原设计，损坏或者拆除、移动、增设供热设施；（二）在室内供热设施上安装排水阀、换热装置，排放供热管网水；（三）擅自改变用热性质及居室原有保温结构；（四）擅自在供热管道上安装管道泵；（五）破坏供热计量器具准确度；（六）室内装修或者其他设施严重遮挡供热设施；（七）阻碍供热单位对供热设施进行维护、管理；（八）擅自增加供热面积；（九）利用供热管沟排放雨水、污水；（十）其他妨碍供热设施正常运行和影响供热的行为。
列举禁令的行为命中
-/
def check_81004d15fdac_23 : Rule :=
  ⟨"任何单位或者个人不得实施下列行为：", .prohibited, ["擅自改变原设计，损坏或者拆除、移动、增设供热设施", "在室内供热设施上安装排水阀、换热装置，排放供热管网水", "擅自改变用热性质及居室原有保温结构", "擅自在供热管道上安装管道泵", "破坏供热计量器具准确度", "室内装修或者其他设施严重遮挡供热设施", "阻碍供热单位对供热设施进行维护、管理", "擅自增加供热面积", "利用供热管沟排放雨水、污水", "其他妨碍供热设施正常运行和影响供热的行为"]⟩
theorem rule_81004d15fdac_23 (e : Evidence) :
    confirmed check_81004d15fdac_23 e = true ↔ e.sameCase = true ∧ e.common check_81004d15fdac_23.head = .yes ∧
      (∃ s ∈ check_81004d15fdac_23.items, matched check_81004d15fdac_23 e s = true) ∧
      (requiresAll check_81004d15fdac_23.mode = true → ∀ s ∈ check_81004d15fdac_23.items, accounted check_81004d15fdac_23 e s = true) :=
  confirmed_iff check_81004d15fdac_23 e
set_option maxRecDepth 4096 in
example : tests check_81004d15fdac_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第二十八条（节选）　供热单位不得实施下列行为：（一）擅自转让、出租供热经营项目；（二）擅自转让、移交、接管供热设施、供热区域；（三）擅自停业、歇业、弃管；（四）供热期间未安全、稳定、连续、保质保量供热；（五）违反法律法规的其他行为。
列举禁令的行为命中
-/
def check_81004d15fdac_28 : Rule :=
  ⟨"供热单位不得实施下列行为：", .prohibited, ["擅自转让、出租供热经营项目", "擅自转让、移交、接管供热设施、供热区域", "擅自停业、歇业、弃管", "供热期间未安全、稳定、连续、保质保量供热", "违反法律法规的其他行为"]⟩
theorem rule_81004d15fdac_28 (e : Evidence) :
    confirmed check_81004d15fdac_28 e = true ↔ e.sameCase = true ∧ e.common check_81004d15fdac_28.head = .yes ∧
      (∃ s ∈ check_81004d15fdac_28.items, matched check_81004d15fdac_28 e s = true) ∧
      (requiresAll check_81004d15fdac_28.mode = true → ∀ s ∈ check_81004d15fdac_28.items, accounted check_81004d15fdac_28 e s = true) :=
  confirmed_iff check_81004d15fdac_28 e
set_option maxRecDepth 4096 in
example : tests check_81004d15fdac_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第七条（节选）　城市管理行政执法部门应当履行下列职责:（一）查处敞放犬只、违法携带犬只进入限制场所、影响市容环境卫生等养犬行为；（二）查处占道售犬、流动售犬等违法经营犬只行为；（三）负责流浪犬和弃养犬的捕捉、投送；（四）其他依法应当履行的职责。
职责清单中适用项目的记录
-/
def check_3ff74e0b5e16_7 : Rule :=
  ⟨"城市管理行政执法部门应当履行下列职责:", .role, ["查处敞放犬只、违法携带犬只进入限制场所、影响市容环境卫生等养犬行为", "查处占道售犬、流动售犬等违法经营犬只行为", "负责流浪犬和弃养犬的捕捉、投送", "其他依法应当履行的职责"]⟩
theorem rule_3ff74e0b5e16_7 (e : Evidence) :
    confirmed check_3ff74e0b5e16_7 e = true ↔ e.sameCase = true ∧ e.common check_3ff74e0b5e16_7.head = .yes ∧
      (∃ s ∈ check_3ff74e0b5e16_7.items, matched check_3ff74e0b5e16_7 e s = true) ∧
      (requiresAll check_3ff74e0b5e16_7.mode = true → ∀ s ∈ check_3ff74e0b5e16_7.items, accounted check_3ff74e0b5e16_7 e s = true) :=
  confirmed_iff check_3ff74e0b5e16_7 e
set_option maxRecDepth 4096 in
example : tests check_3ff74e0b5e16_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
