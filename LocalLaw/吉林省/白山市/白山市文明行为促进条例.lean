import Std

/- 《白山市文明行为促进条例》
白山市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
-/

namespace LocalLaw.«吉林省».«白山市».«白山市文明行为促进条例»

/- 原文
第十二条　公民应当遵守下列乡村文明行为规范：
（一）遵守村规民约，树立文明乡风，养成文明健康生活方式；
（二）保持庭院以及房前屋后卫生、整洁，按照规定投放生活垃圾，不得随意堆放柴草、杂物等；
（三）不得随意丢弃农药瓶、化肥包装物及废弃农用塑料薄膜等农业废弃物；
（四）饲养家禽家畜，应当保持卫生清洁，不得影响周边生活环境；
（五）禁止违反有关规定，露天焚烧秸秆、落叶等物质；
（六）应当遵守的其他乡村文明行为规范。
-/

/- 第二项规定的乡村庭院和房前屋后文明规范。保持庭院和房前屋后整洁，按规定投放生活垃圾，且不得随意堆放柴草、杂物。 -/
def meetsVillageYardStandard (clean followsDisposalRules pilesAtWill : Bool) : Bool :=
  clean && followsDisposalRules && !pilesAtWill

theorem arbitraryPilingFailsVillageStandard
    (clean followsDisposalRules pilesAtWill : Bool) (h : pilesAtWill = true) :
    meetsVillageYardStandard clean followsDisposalRules pilesAtWill = false := by
  simp [meetsVillageYardStandard, h]

example : meetsVillageYardStandard true true false = true := by decide
example : meetsVillageYardStandard true true true = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市文明行为促进条例»


/- 《白山市文明行为促进条例》
白山市人民代表大会常务委员会 · 索引公布日 2023-04-13，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
-/

namespace LocalLaw.«吉林省».«白山市».«白山市文明行为促进条例».Extra20

/- 原文
第二十条　鼓励无偿献血和自愿捐献造血干细胞、遗体、人体器官（组织），尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。
-/

/- 第二十条节选：捐献人的意愿、行为和人格尊严。分别对捐献意愿、捐献行为和人格尊严建模，三者均须受到尊重和保护 -/
structure Treatment where
  respected : Bool
  safeguarded : Bool

def donorTreatmentCompliant (intention conduct dignity : Treatment) : Bool :=
  intention.respected && intention.safeguarded &&
    conduct.respected && conduct.safeguarded &&
    dignity.respected && dignity.safeguarded

theorem dignityMustAlsoBeRespected (intention conduct : Treatment) :
    donorTreatmentCompliant intention conduct ⟨false, true⟩ = false := by
  simp [donorTreatmentCompliant]

example : donorTreatmentCompliant ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ = true := by decide
example : donorTreatmentCompliant ⟨true, false⟩ ⟨true, true⟩ ⟨true, true⟩ = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市文明行为促进条例».Extra20
