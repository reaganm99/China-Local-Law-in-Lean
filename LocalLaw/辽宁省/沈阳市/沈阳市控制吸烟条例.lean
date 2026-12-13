import Std

/- 《沈阳市控制吸烟条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2021-08-30，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市控制吸烟条例»

/- 原文
第十一条　任何人都有权对违反本条例的吸烟行为进行劝阻，都有权要求本条例第十条规定的管理者、经营者履行劝阻和制止义务，都有权对违反本条例规定的行为向相关主管部门投诉和举报。
-/

/- 公众对违规吸烟的劝阻权及相关监督权。任何人可以劝阻违规吸烟、要求第十条所列管理者或经营者履行义务，也可向相关主管部门投诉举报其他违反条例的行为。 -/
inductive SmokingOversightAction where
  | dissuadeSmoking
  | requestArticleTenDuty
  | complainOrReport
  deriving DecidableEq

def smokingOversightAllowed (action : SmokingOversightAction)
    (unlawfulSmoking otherViolation properRecipient : Bool) : Bool :=
  match action with
  | .dissuadeSmoking => unlawfulSmoking
  | .requestArticleTenDuty => properRecipient
  | .complainOrReport => (unlawfulSmoking || otherViolation) && properRecipient

theorem complaintAvailableForOtherViolation :
    smokingOversightAllowed .complainOrReport false true true = true := rfl

example : smokingOversightAllowed .dissuadeSmoking true false false = true := rfl
example : smokingOversightAllowed .complainOrReport true false false = false := rfl
example : smokingOversightAllowed .requestArticleTenDuty false false true = true := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市控制吸烟条例»
