import Std

/- 《南通市生态环境损害赔偿程序规定》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
-/

namespace LocalLaw.«江苏省».«南通市».«南通市生态环境损害赔偿程序规定»

/- 原文
第十条　存在下列情形之一的，赔偿权利人指定的部门或者机构可以不启动生态环境损害赔偿程序；已经启动的，可以终止程序：
（一）赔偿权利人指定的部门或者机构认为损害后果显著轻微，不需要赔偿；
（二）承担赔偿义务的法人终止、非法人组织解散或者自然人死亡，且无财产可供执行；
（三）赔偿义务人已经履行赔偿义务，或者赔偿权利人的索赔请求被生效裁判文书涵盖；
（四）其他依法可以不启动或者终止的情形。
-/

/- 赔偿程序启动与终止的裁量。四类例外择一成立，按程序是否已启动区分可不启动与可终止。 -/
def groundsForDiscretion (manifestlyMinor compensationUnneeded obligorCeased
    noExecutableAssets alreadyPerformed coveredByFinalJudgment otherLegalGround : Bool) : Bool :=
  (manifestlyMinor && compensationUnneeded) || (obligorCeased && noExecutableAssets) ||
    alreadyPerformed || coveredByFinalJudgment || otherLegalGround

def mayDeclineToStart (started grounds : Bool) : Bool := !started && grounds

def mayTerminate (started grounds : Bool) : Bool := started && grounds

theorem termination_of_no_executable_assets (minor unneeded performed covered other : Bool) :
    mayTerminate true (groundsForDiscretion minor unneeded true true performed covered other) = true := by
  cases minor <;> cases unneeded <;> rfl

example : mayTerminate true (groundsForDiscretion false false true false false false false) = false := rfl
example : mayDeclineToStart false (groundsForDiscretion false false false false false true false) = true := rfl
example : mayTerminate false (groundsForDiscretion false false false false false true false) = false := rfl

/- 原文
第十五条　在签订生态环境损害赔偿协议前，赔偿义务人要求先行开展生态环境修复，赔偿权利人指定的部门或者机构经审查认为损害事实清楚、修复方案合理的，可以同意其开展修复，并进行修复过程监督和效果评估。
-/

/- 协议签订前的先行修复。义务人提出请求，指定部门或机构经审查认为事实清楚、方案合理的，可以同意。开展修复时进行过程监督和效果评估。 -/
def mayApproveEarlyRestoration (beforeAgreement requested factsClear planReasonable : Bool) : Bool :=
  beforeAgreement && requested && factsClear && planReasonable

def restorationFollowUp (restorationUnderApproval processSupervised effectAssessed : Bool) : Bool :=
  !restorationUnderApproval || (processSupervised && effectAssessed)

theorem early_restoration_conditions {beforeAgreement requested factsClear planReasonable : Bool}
    (h : mayApproveEarlyRestoration beforeAgreement requested factsClear planReasonable = true) :
    beforeAgreement = true ∧ requested = true ∧ factsClear = true ∧ planReasonable = true := by
  cases beforeAgreement <;> cases requested <;> cases factsClear <;> cases planReasonable <;>
    simp_all [mayApproveEarlyRestoration]

example : mayApproveEarlyRestoration true true true true = true := rfl
example : mayApproveEarlyRestoration true true true false = false := rfl
example : restorationFollowUp true true false = false := rfl

end LocalLaw.«江苏省».«南通市».«南通市生态环境损害赔偿程序规定»


/- 《南通市生态环境损害赔偿程序规定》
南通市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
-/

namespace LocalLaw.«江苏省».«南通市».«南通市生态环境损害赔偿程序规定».Extra2

/- 原文
第二条　本规定所称生态环境损害，是指因污染环境、破坏生态造成大气、地表水、地下水、土壤、森林等环境要素和植物、动物、微生物等生物要素的不利改变，以及上述要素构成的生态系统功能退化。
-/

/- 生态环境损害的定义。污染环境或者破坏生态造成环境要素或生物要素的不利改变，或者造成生态系统功能退化，构成本条所称损害。 -/
def ecologicalDamage (pollution destruction environmentalChange biologicalChange degradation : Bool) : Bool :=
  (pollution || destruction) && (environmentalChange || biologicalChange || degradation)

theorem damage_requires_cause_and_effect (p d e b g : Bool) :
    ecologicalDamage p d e b g = true ↔ (p = true ∨ d = true) ∧ (e = true ∨ b = true ∨ g = true) := by
  cases p <;> cases d <;> cases e <;> cases b <;> cases g <;> decide

example : ecologicalDamage false true false false true = true := by decide
example : ecologicalDamage false false true true true = false := by decide

end LocalLaw.«江苏省».«南通市».«南通市生态环境损害赔偿程序规定».Extra2
