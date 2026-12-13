import Std

/- 《合肥市消防条例》
合肥市人民代表大会常务委员会 · 索引公布日 2022-12-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市消防条例»

/- 原文
第十二条　市、县（市）区人民政府交通运输、应急管理、市场监管、公安等部门，应当按照职责分工，加强对客运车站、港口、轨道列车、危险化学品和烟花爆竹、压力容器、消防产品质量的安全监督管理，对涉及消防安全的事项依法严格审查，及时查处违法生产、储存、运输、经营、使用危险化学品、烟花爆竹、消防产品的行为。
-/

/- 客运车站、港口和轨道列车的职责分工。有关部门按职责分工加强安全监督管理。 -/
inductive TransitObject where
  | passengerStation | port | railTrain | other
  deriving DecidableEq

def transitOversightRequired (subject : TransitObject) (assigned : Bool) : Bool :=
  assigned && (subject == .passengerStation || subject == .port || subject == .railTrain)

theorem assignedTransitOversight (subject : TransitObject)
    (listed : subject ≠ .other) : transitOversightRequired subject true = true := by
  cases subject <;> simp_all [transitOversightRequired]

example : transitOversightRequired .passengerStation true = true := rfl
example : transitOversightRequired .port false = false := rfl
example : transitOversightRequired .other true = false := rfl

/- 原文
第三十二条　禁止在生产、经营、储存易燃易爆危险品的场所和存放可燃、易燃物资的仓库、露天堆场等具有火灾、爆炸危险的场所吸烟、使用明火。
在可能引起火灾、爆炸危险的场所，因施工等原因需要明火作业的，应当按照规定办理审批手续，并落实现场消防安全措施。
-/

/- 火灾、爆炸危险场所的吸烟禁令和明火作业手续。危险场所禁止吸烟。需要明火作业时，条文明列审批手续及现场消防安全措施两项要求。 -/
def smokingProhibited (fireHazard explosionHazard : Bool) : Bool :=
  fireHazard || explosionHazard

def fireWorkRequirementsMet (approvalCompleted siteSafetyMeasures : Bool) : Bool :=
  approvalCompleted && siteSafetyMeasures

theorem approvalAloneInsufficient : fireWorkRequirementsMet true false = false :=
  rfl

example : fireWorkRequirementsMet true true = true := rfl
example : fireWorkRequirementsMet false true = false := rfl
example : smokingProhibited true false = true := rfl
example : smokingProhibited false false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市消防条例»
