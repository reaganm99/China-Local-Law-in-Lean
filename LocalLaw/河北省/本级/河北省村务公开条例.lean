import Std

/- 《河北省村务公开条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f4a6fd34c4
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
-/

namespace LocalLaw.«河北省».«本级».«河北省村务公开条例»

/- 原文
第八条　村民委员会应当在方便村民观看的地方，设立固定的公开栏，用于公开村务；同时利用有线广播，印发明白纸等多种辅助形式公开。
-/

/- 公开栏和辅助公开形式。村民委员会应在方便村民观看的地方设立固定公开栏，同时采取辅助形式公开村务 -/
def disclosureChannels (fixedBoard convenientSite supplementalDisclosure : Bool) : Bool :=
  fixedBoard && convenientSite && supplementalDisclosure

theorem fixedBoard_needsSupplement (fixedBoard convenientSite : Bool) :
    disclosureChannels fixedBoard convenientSite false = false := by
  simp [disclosureChannels]

example : disclosureChannels true true true = true := rfl
example : disclosureChannels true true false = false := rfl
example : disclosureChannels true false true = false := rfl

/- 原文
第十四条　村务公开监督小组成员不认真履行职责的，给予批评教育；严重失职、引起群众不满的，根据多数村民的要求，村民会议或者村民代表会议可以撤换村务公开监督小组的有关成员。
-/

/- 撤换村务公开监督小组成员。严重失职引起群众不满且有多数村民要求时，村民会议或者村民代表会议可以撤换有关成员 -/
inductive ReplacementForum where
  | villagers | representatives | other

def replacementAllowed (seriousNeglect dissatisfaction majorityRequest : Bool)
    (forum : ReplacementForum) : Bool :=
  seriousNeglect && dissatisfaction && majorityRequest &&
    (match forum with
     | .villagers | .representatives => true
     | .other => false)

theorem replacement_requiresDissatisfaction (neglect request : Bool)
    (forum : ReplacementForum) :
    replacementAllowed neglect false request forum = false := by
  simp [replacementAllowed]

example : replacementAllowed true true true .representatives = true := rfl
example : replacementAllowed true true false .villagers = false := rfl
example : replacementAllowed true true true .other = false := rfl

end LocalLaw.«河北省».«本级».«河北省村务公开条例»
