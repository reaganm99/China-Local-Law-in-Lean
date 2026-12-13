import Std

/- 《唐山市截瘫疗养院保护利用条例》
唐山市人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市截瘫疗养院保护利用条例»

/- 原文
第十二条　任何公民、法人、其他组织都有依法保护截瘫疗养院的义务，有权对破坏截瘫疗养院的各类违法行为进行劝阻、举报。
-/

/- 对破坏截瘫疗养院的违法行为的劝阻、举报权。公民、法人、其他组织均可劝阻和举报符合该条的行为 -/
inductive ProtectionParty where
  | citizen
  | legalPerson
  | otherOrganization
  | outsideListedGroups

inductive ProtectionResponse where
  | discourage
  | report

def protectionResponseAllowed (party : ProtectionParty) (_response : ProtectionResponse)
    (damagesSite unlawful : Bool) : Bool :=
  match party with
  | .citizen | .legalPerson | .otherOrganization => damagesSite && unlawful
  | .outsideListedGroups => false

theorem all_listed_parties_may_discourage_and_report (party : ProtectionParty)
    (listed : party ≠ .outsideListedGroups) :
    protectionResponseAllowed party .discourage true true = true ∧
    protectionResponseAllowed party .report true true = true := by
  cases party <;> simp_all [protectionResponseAllowed]

example : protectionResponseAllowed .otherOrganization .report true true = true := by decide
example : protectionResponseAllowed .citizen .discourage true false = false := by decide

/- 原文
第十八条　对擅自损坏、迁移或者拆除截瘫疗养院建筑物的，或者擅自改变其内部主要结构、布局和装饰，以及外部主要造型、饰面材料和色彩等特有风貌的，或者在其建筑上刻划、涂污的，由市自然资源和规划部门依照《历史文化名城名镇名村保护条例》的规定进行处罚。
-/

/- 市自然资源和规划部门处罚的列举行为。擅自损坏、迁移、拆除、改变特有风貌，以及在建筑上刻划、涂污，适用该条规定的处罚机关 -/
inductive BuildingConduct where
  | damage
  | relocate
  | demolish
  | alterDistinctiveFeatures
  | carveOrDeface

inductive HeritagePenaltyAuthority where
  | municipalNaturalResourcesAndPlanning
  deriving DecidableEq

def heritagePenaltyAuthority (conduct : BuildingConduct) (unauthorized : Bool) :
    Option HeritagePenaltyAuthority :=
  match conduct with
  | .carveOrDeface => some .municipalNaturalResourcesAndPlanning
  | .damage | .relocate | .demolish | .alterDistinctiveFeatures =>
      if unauthorized then some .municipalNaturalResourcesAndPlanning else none

theorem graffiti_triggers_without_unauthorized_flag (unauthorized : Bool) :
    heritagePenaltyAuthority .carveOrDeface unauthorized =
      some .municipalNaturalResourcesAndPlanning := rfl

example : heritagePenaltyAuthority .relocate true =
    some .municipalNaturalResourcesAndPlanning := by decide
example : heritagePenaltyAuthority .alterDistinctiveFeatures false = none := by decide

end LocalLaw.«河北省».«唐山市».«唐山市截瘫疗养院保护利用条例»
