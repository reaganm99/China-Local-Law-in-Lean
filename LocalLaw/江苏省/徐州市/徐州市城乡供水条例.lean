import Std

/- 《徐州市城乡供水条例》
徐州市人民代表大会常务委员会 · 索引公布日 2015-10-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城乡供水条例»

/- 原文
第十六条　市、县人民政府应当提出饮用水水源保护区（包括一级保护区、二级保护区）和准保护区划定方案，经批准后向社会公布。
市、县人民政府应当建立健全保护饮用水水源的部门联动、协作和重大事项会商机制。
-/

/- 市、县政府的饮用水水源保护区划定和协作义务。市、县政府应提出包括一级、二级和准保护区的划定方案，批准后向社会公布，并建立健全部门联动、协作和重大事项会商机制 -/
def waterSourceProtectionPlan
    (proposedPrimary proposedSecondary proposedBuffer approved publiclyAnnounced
      interagencyLinkage cooperation majorMatterConsultation : Prop) : Prop :=
  (proposedPrimary ∧ proposedSecondary ∧ proposedBuffer) ∧
  (approved → publiclyAnnounced) ∧
  (interagencyLinkage ∧ cooperation ∧ majorMatterConsultation)

theorem approved_protection_plan_obligations
    {proposedPrimary proposedSecondary proposedBuffer approved publiclyAnnounced
      interagencyLinkage cooperation majorMatterConsultation : Prop}
    (rule : waterSourceProtectionPlan proposedPrimary proposedSecondary proposedBuffer
      approved publiclyAnnounced interagencyLinkage cooperation majorMatterConsultation)
    (hApproved : approved) :
    publiclyAnnounced ∧ (proposedPrimary ∧ proposedSecondary ∧ proposedBuffer) ∧
      (interagencyLinkage ∧ cooperation ∧ majorMatterConsultation) :=
  ⟨rule.2.1 hApproved, rule.1, rule.2.2⟩

example : waterSourceProtectionPlan True True True True True True True True :=
  ⟨⟨trivial, trivial, trivial⟩, fun _ => trivial, ⟨trivial, trivial, trivial⟩⟩

example : ¬ waterSourceProtectionPlan True True True True False True True True := by
  intro rule
  exact (approved_protection_plan_obligations rule trivial).1

/- 原文
第三十条　城乡供水设施的保护范围为：
（一）直径1000毫米以上的供水管（含原水管）中心线两侧各5米；
（二）直径500毫米以上不足1000毫米的供水管中心线两侧各2米；
（三）直径100毫米以上不足500毫米的供水管中心线两侧各1米；
（四）直径100毫米以下的供水管中心线两侧各0.5米；
（五）窨井、闸阀、消火栓、伸缩器、流量计、压力表、压力自动记录仪外1米；
（六）立户水表、排水阀、排气阀等其他管线附属设施四周0.5米。
-/

/- 供水管中心线两侧的设施保护距离。按管径1000、500和100毫米分档，中心线每侧的距离依次为5000、2000、1000和500毫米 -/
def pipeProtectionDistanceMm (diameterMm : Nat) : Nat :=
  if 1000 ≤ diameterMm then 5000
  else if 500 ≤ diameterMm then 2000
  else if 100 ≤ diameterMm then 1000
  else 500

theorem midrange_pipe_protection_distance {diameterMm : Nat}
    (hLower : 500 ≤ diameterMm) (hUpper : diameterMm < 1000) :
    pipeProtectionDistanceMm diameterMm = 2000 := by
  simp [pipeProtectionDistanceMm, Nat.not_le_of_gt hUpper, hLower]

example : pipeProtectionDistanceMm 500 = 2000 := by decide
example : pipeProtectionDistanceMm 999 = 2000 := by decide
example : pipeProtectionDistanceMm 1000 ≠ 2000 := by decide
example : pipeProtectionDistanceMm 100 = 1000 := by decide
example : pipeProtectionDistanceMm 99 = 500 := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市城乡供水条例»


/- 《徐州市城乡供水条例》
徐州市人民代表大会常务委员会 · 索引公布日 2015-10-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城乡供水条例».Extra24

/- 原文
第二十四条　新建、改造的城乡供水设备、管网应当进行清洗、消毒，经具备法定资质的水质检测机构检验水质合格后，方可投入使用。
-/

/- 全文。新建改造城乡供水设备管网须清洗消毒并经法定资质机构检测合格。 -/
def waterEquipmentApproval24 (newEquipment alteredNetwork cleaned disinfected qualifiedTester passed : Bool) : Bool := (newEquipment || alteredNetwork) && cleaned && disinfected && qualifiedTester && passed
theorem waterEquipmentApproval24Positive : waterEquipmentApproval24 false true true true true true = true := rfl
example : waterEquipmentApproval24 false true true true true true = true := rfl
example : waterEquipmentApproval24 false true true true false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市城乡供水条例».Extra24
