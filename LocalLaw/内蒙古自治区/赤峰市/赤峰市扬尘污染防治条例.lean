import Std

/- 《赤峰市扬尘污染防治条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市扬尘污染防治条例»

/- 原文
第十二条　市政基础设施工程施工，除采取本条例第十一条规定的措施外，还应当采取下列扬尘污染防治措施：
（一）采取分段开挖、分段回填方式施工；
（二）路面切割、破碎和挖掘等作业，采取洒水、喷淋等措施；
（三）已回填的沟槽，采取夯实、洒水、覆盖等措施；清扫施工现场，采取洒水措施；
（四）道路或者绿地内管线敷设工程完工后，在三日内恢复原貌；绿地暂不能恢复原貌的，采取覆盖措施；
（五）法律、法规规定的其他污染防治措施。
-/

/- 第十二条第四项的管线敷设工程。道路内工程完工后三日内恢复原貌，绿地暂不能恢复原貌时采取覆盖措施。 -/
inductive PipelineLocation where
  | road
  | greenSpace (temporarilyUnableToRestore : Bool)

def pipelineSiteMeasures (location : PipelineLocation) (restorationDay : Option Nat)
    (covered : Bool) : Prop :=
  match location with
  | .greenSpace true => covered = true
  | _ =>
    match restorationDay with
    | some days => days ≤ 3
    | none => False

theorem lateRoadRestorationFails {days : Nat} {covered : Bool} (h : 3 < days) :
    ¬ pipelineSiteMeasures .road (some days) covered :=
  Nat.not_le_of_lt h

example : pipelineSiteMeasures .road (some 3) false := by
  unfold pipelineSiteMeasures
  decide

example : pipelineSiteMeasures (.greenSpace true) none true := by
  unfold pipelineSiteMeasures
  decide

example : ¬ pipelineSiteMeasures (.greenSpace true) none false := by
  unfold pipelineSiteMeasures
  decide

/- 原文
第十八条　工业企业除采取本条例第十五条、第十六条规定的措施外，还应当采取下列扬尘污染防治措施：
（一）厂区内运输道路应当硬化。钢铁、煤炭、水泥、焦化、有色金属冶炼、火电等厂区内运输装卸量较大且易产生扬尘污染的企业，应当使用机械化吸尘式清扫设施，定时对厂区进行清扫、保洁；
（二）用地范围内裸露土地应当采取覆盖或者绿化措施；
（三）法律、法规规定的其他污染防治措施。
-/

/- 第十八条第一项、第二项的工业企业厂区措施。厂区运输道路须硬化。运输装卸量较大且易产生扬尘污染时须采用机械化吸尘式设施定时清扫保洁。裸露土地须覆盖或绿化。 -/
def industrialSiteMeasures
    (hardened heavyVolume dusty vacuum regularlyCleaned exposed covered greened : Bool) : Prop :=
  hardened = true ∧
  ((heavyVolume = true ∧ dusty = true) → vacuum = true ∧ regularlyCleaned = true) ∧
  (exposed = true → covered = true ∨ greened = true)

theorem highVolumeDustyRequiresCleaning
    {hardened vacuum regularlyCleaned exposed covered greened : Bool}
    (h : industrialSiteMeasures hardened true true vacuum regularlyCleaned exposed covered greened) :
    vacuum = true ∧ regularlyCleaned = true :=
  h.2.1 ⟨rfl, rfl⟩

example : industrialSiteMeasures true true true true true true false true := by
  unfold industrialSiteMeasures
  decide

example : ¬ industrialSiteMeasures true true true true false false false false := by
  unfold industrialSiteMeasures
  decide

example : ¬ industrialSiteMeasures true false true false false true false false := by
  unfold industrialSiteMeasures
  decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市扬尘污染防治条例»
