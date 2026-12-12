import Std

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2024-08-13，施行日 2024-08-13
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例»

/- 原文
第十三条　社会投资建设的公共停车场、专用停车场，其所有权人可以自行经营管理，也可以委托专业停车场管理单位进行经营管理。
政府投资建设的公共停车场、路内停车泊位应当纳入公共资源交易目录，通过招投标等方式确定经营主体。
-/

/- 政府投资停车设施的经营主体确定。政府投资建设的公共停车场、路内停车泊位应纳入公共资源交易目录并通过招投标等方式确定经营主体 -/
inductive ParkingKind where
  | publicLot | dedicatedLot | onStreet
  deriving DecidableEq

def publicResourceProcedureApplies (governmentFunded : Bool) (kind : ParkingKind) : Prop :=
  governmentFunded = true ∧ (kind = .publicLot ∨ kind = .onStreet)

def publicResourceProcedureMet (governmentFunded : Bool) (kind : ParkingKind)
    (listed operatorSelectedByTransaction : Bool) : Prop :=
  publicResourceProcedureApplies governmentFunded kind →
    listed = true ∧ operatorSelectedByTransaction = true

theorem publicParkingNeedsDirectory :
    ¬ publicResourceProcedureMet true .publicLot false true := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide

example : publicResourceProcedureMet true .onStreet true true := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide
example : ¬ publicResourceProcedureMet true .onStreet true false := by
  unfold publicResourceProcedureMet publicResourceProcedureApplies
  decide

/- 原文
第十四条　机动车停放服务费根据不同停车场的性质和特点，分别实行政府指导价和市场调节价。
实行政府指导价的，由县（市）人民政府发展和改革部门根据定价权限，会同相关部门制定差别化的停车服务收费标准，报本级人民政府批准后公布实施。
实行市场调节价的，由停车场经营者依照价格相关法律、法规，根据市场规律和合理盈利原则确定收费标准，并在醒目位置公示。市场监管部门应当加强监督管理。
-/

/- 政府指导价的收费标准公布实施。政府指导价由县（市）发展和改革部门依定价权限会同相关部门制定差别化标准，经本级政府批准后公布实施 -/
def guidedRateReady (withinAuthority jointlySetDifferentiatedRate approved : Bool) : Bool :=
  withinAuthority && jointlySetDifferentiatedRate && approved

theorem guidedRateRequiresApproval (withinAuthority jointlySetDifferentiatedRate : Bool) :
    guidedRateReady withinAuthority jointlySetDifferentiatedRate false = false := by
  cases withinAuthority <;> cases jointlySetDifferentiatedRate <;> decide

example : guidedRateReady true true true = true := by decide
example : guidedRateReady true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例»
