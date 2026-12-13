import Std

/- 《遂宁市集中式饮用水水源保护条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市集中式饮用水水源保护条例»

/- 原文
第二十二条　禁止任何单位和个人擅自改变、破坏集中式饮用水水源保护标识标牌、隔离防护、监控、应急防护等设施。
-/

/- 集中式饮用水水源保护标识标牌。根据行为类别和是否擅自实施，判断本条关于标识标牌的禁止规则是否适用。 -/
inductive SignAction where
  | alter
  | damage
  | other
  deriving DecidableEq

def signProhibited (action : SignAction) (unauthorized : Bool) : Bool :=
  match action with
  | .alter | .damage => unauthorized
  | .other => false

theorem signProhibitionCriteria (action : SignAction) (unauthorized : Bool) :
    signProhibited action unauthorized = true ↔
      unauthorized = true ∧ (action = .alter ∨ action = .damage) := by
  cases action <;> cases unauthorized <;> decide

example : signProhibited .alter true = true := rfl
example : signProhibited .damage true = true := rfl
example : signProhibited .alter false = false := rfl
example : signProhibited .other true = false := rfl

end LocalLaw.«四川省».«遂宁市».«遂宁市集中式饮用水水源保护条例»
