import Std

/- 《龙岩市文明行为促进条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市文明行为促进条例»

/- 原文
第十九条　城市建成区以及实行城市化管理区域内临街、临巷的单位和个人，应当对责任区范围内的市容市貌、环境卫生、绿化亮化履行“门前三包”的责任要求。
-/

/- 门前三包责任的适用范围。两类区域内临街或临巷的单位和个人承担该责任 -/
def frontageCareRequired (builtUp urbanManaged streetFacing alleyFacing : Bool) : Bool :=
  (builtUp || urbanManaged) && (streetFacing || alleyFacing)

theorem urbanManagedAlleyRequiresFrontageCare (builtUp streetFacing : Bool) :
    frontageCareRequired builtUp true streetFacing true = true := by
  cases builtUp <;> cases streetFacing <;> decide

example : frontageCareRequired true false true false = true := by decide
example : frontageCareRequired true true false false = false := by decide
example : frontageCareRequired false false true true = false := by decide

/- 原文
第三十一条　违反本条例规定，一年内被依照本条例行政处罚五次以上且情节严重，或者拒不履行处罚决定的，有关行政执法部门应当告知行为人所在单位或者社区，作为对行为人年度绩效考评和取消评先评优资格的依据，并依法纳入本市社会信用信息共享平台和综治诚信信息系统。
-/

/- 执法部门告知义务的触发条件。违反本条例且在一年内依本条例受罚至少五次、情节严重，或拒不履行相应处罚决定时触发 -/
def enforcementNoticeRequired (violated : Bool) (penaltiesWithinYear : Nat)
    (serious refused : Bool) : Bool :=
  violated && ((decide (5 ≤ penaltiesWithinYear) && serious) || refused)

theorem refusalTriggersNotice (penaltiesWithinYear : Nat) (serious : Bool) :
    enforcementNoticeRequired true penaltiesWithinYear serious true = true := by
  simp [enforcementNoticeRequired]

example : enforcementNoticeRequired true 5 true false = true := by decide
example : enforcementNoticeRequired true 4 true false = false := by decide
example : enforcementNoticeRequired true 5 false false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市文明行为促进条例»


/- 《龙岩市文明行为促进条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市文明行为促进条例».Extra20

/- 原文
第二十条　鼓励公民无偿献血和自愿捐献造血干细胞、人体器官、骨髓、遗体，依法保护其合法权益。
-/

/- 合法权益保护分句。本条所指参与活动的公民，其合法权益依法受到保护。以是否为本条所指参与活动的公民和是否为该公民的合法权益来界定分句范围。 -/
def article20ProtectionApplies (participatingCitizen lawfulInterest : Bool) : Bool :=
  participatingCitizen && lawfulInterest

theorem article20_protection_scope (participatingCitizen lawfulInterest : Bool) :
    article20ProtectionApplies participatingCitizen lawfulInterest = true ↔
    participatingCitizen = true ∧ lawfulInterest = true := by
  simp [article20ProtectionApplies]

example : article20ProtectionApplies true true = true := by decide
example : article20ProtectionApplies false true = false := by decide
example : article20ProtectionApplies true false = false := by decide

/- 原文
第四十七条　单位或者个人在人民政府划定的禁止燃放烟花爆竹的区域和时限内，有燃放烟花爆竹等禁止性行为的，依照《龙岩市烟花爆竹燃放管理条例》处罚。
-/

/- 全条。单位或者个人在人民政府划定的禁放区域和时限内实施燃放烟花爆竹等禁止性行为的，处罚依据是《龙岩市烟花爆竹燃放管理条例》。 -/
inductive Article47Actor where
  | organization | individual

inductive Article47Conduct where
  | dischargedFireworks | otherProhibitedConduct | outsideProhibitedConduct

inductive Article47PenaltyBasis where
  | fireworksDischargeRegulation
  deriving DecidableEq

def article47ProhibitedConduct : Article47Conduct → Bool
  | .dischargedFireworks | .otherProhibitedConduct => true
  | .outsideProhibitedConduct => false

def article47PenaltyBasis (_actor : Article47Actor) (conduct : Article47Conduct)
    (inGovernmentDesignatedArea inGovernmentDesignatedPeriod : Bool) :
    Option Article47PenaltyBasis :=
  if article47ProhibitedConduct conduct && inGovernmentDesignatedArea &&
      inGovernmentDesignatedPeriod then
    some .fireworksDischargeRegulation
  else
    none

theorem article47_cited_penalty_requires_place_and_time
    (actor : Article47Actor) (conduct : Article47Conduct) (area period : Bool)
    (prohibited : article47ProhibitedConduct conduct = true) :
    article47PenaltyBasis actor conduct area period = some .fireworksDischargeRegulation ↔
    area = true ∧ period = true := by
  cases area <;> cases period <;> simp [article47PenaltyBasis, prohibited]

example : article47PenaltyBasis .organization .dischargedFireworks true true =
    some .fireworksDischargeRegulation := by decide
example : article47PenaltyBasis .individual .otherProhibitedConduct true false = none := by decide
example : article47PenaltyBasis .individual .outsideProhibitedConduct true true = none := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市文明行为促进条例».Extra20
