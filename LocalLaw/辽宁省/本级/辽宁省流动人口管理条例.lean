import Std

/- 《辽宁省流动人口管理条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285d80e41cb9
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省流动人口管理条例»

/- 原文
第十九条　本条例没有规定处罚的行为，法律法规已有处罚规定的，由有处罚权的部门依法处罚。
-/

/- 仅核对处罚转引与权限，外部规定内容和有效性另核。本条例没有规定处罚且法律法规已有处罚规定时，由有处罚权的部门依法处罚。 -/
def referralChecked (localPenalty externalPenalty competent : Bool) : Bool :=
  !localPenalty && externalPenalty && competent

theorem sourceDoesNotGrantCompetence (x : Bool) : referralChecked x true false = false := by
  simp [referralChecked]
example : referralChecked false true true = true := rfl
example : referralChecked true true true = false := rfl
example : referralChecked false false true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省流动人口管理条例»
