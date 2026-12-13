import Std

/- 《荆州古城保护条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州古城保护条例»

/- 原文
第二十七条　古城消防设施、消防通道，易燃易爆危险品的管理，应当按照消防法律法规的规定执行。古城范围内的单位和个人应当做好消防安全工作，按照要求配备必要的消防设施和器材，确保消防、救护等应急通道畅通。
-/

/- 第二句中保持消防、救护应急通道畅通的义务。古城范围内的单位和个人均须保持所列应急通道畅通。本模型把地点、主体类型及两类通道的畅通状态作为已知事实，仅判定所列通道义务是否存在缺项 -/
inductive AccessDutySubject where
  | organization
  | individual
  | other
  deriving DecidableEq

def meetsEmergencyAccessDuty (inAncientCity : Bool) (subject : AccessDutySubject)
    (fireAccessClear ambulanceAccessClear : Bool) : Bool :=
  !(inAncientCity && (subject == .organization || subject == .individual)) ||
    (fireAccessClear && ambulanceAccessClear)

theorem blockedAccessViolatesDuty (subject : AccessDutySubject)
    (covered : subject = .organization ∨ subject = .individual)
    (fireAccessClear ambulanceAccessClear : Bool)
    (blocked : fireAccessClear = false ∨ ambulanceAccessClear = false) :
    meetsEmergencyAccessDuty true subject fireAccessClear ambulanceAccessClear = false := by
  rcases covered with h | h <;> subst subject <;>
    rcases blocked with h | h <;> simp [meetsEmergencyAccessDuty, h]

example : meetsEmergencyAccessDuty true .organization true true = true := by decide
example : meetsEmergencyAccessDuty true .individual true false = false := by decide
example : meetsEmergencyAccessDuty false .organization false false = true := by decide

end LocalLaw.«湖北省».«荆州市».«荆州古城保护条例»
