import Std

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州城市市容和环境卫生管理条例»

/- 原文
第二十二条　经县（市）人民政府批准，街道办事处、镇人民政府可以在相关主管部门指导下设置早市、夜市、摊区、临时农副产品市场和便民服务点等。
临时摊点经营者应当在规定的地点、时间内经营，保持摊点场地整洁、有序，收市时应当将垃圾、污渍清理干净。
临时饮食摊点应当配置垃圾收集容器，采取铺设防渗漏垫等有效措施，防止油污、污水和垃圾污染地面。
-/

/- 临时摊点与临时饮食摊点。临时摊点须按指定地点和时间经营、保持整洁有序，收市时清理垃圾污渍；饮食摊点另须设置垃圾容器并采取有效防污染措施。 -/
def stallComplies (place time orderly closing cleaned food container protection : Bool) : Bool :=
  place && time && orderly && (!closing || cleaned) && (!food || (container && protection))

theorem foodStallRequiresBothSafeguards (container protection : Bool) :
    stallComplies true true true true true true container protection =
      (container && protection) := by
  rfl

example : stallComplies true true true false false false false false = true := by decide
example : stallComplies true true true true true true true false = false := by decide
example : stallComplies true true true true false false false false = false := by decide

/- 原文
第四十五条　从事城市生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向所在地县（市）住房城乡建设或者其他城市市容和环境卫生主管部门报告，经同意后方可停业或者歇业。
-/

/- 城市生活垃圾经营性服务企业停业或歇业。按向所在地主管部门报告的提前月数核查半年门槛，并核查主管部门是否同意。 -/
def suspensionConditions (monthsInAdvance : Nat) (localReport approved : Bool) : Prop :=
  6 ≤ monthsInAdvance ∧ localReport = true ∧ approved = true

theorem approvalRequiredAfterTimelyReport {months : Nat} (timely : 6 ≤ months) (approved : Bool) :
    suspensionConditions months true approved ↔ approved = true := by
  constructor
  · intro conditions
    exact conditions.2.2
  · intro consent
    exact ⟨timely, rfl, consent⟩

example : suspensionConditions 6 true true := by unfold suspensionConditions; decide
example : ¬ suspensionConditions 5 true true := by unfold suspensionConditions; decide
example : ¬ suspensionConditions 8 true false := by unfold suspensionConditions; decide

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州城市市容和环境卫生管理条例»
