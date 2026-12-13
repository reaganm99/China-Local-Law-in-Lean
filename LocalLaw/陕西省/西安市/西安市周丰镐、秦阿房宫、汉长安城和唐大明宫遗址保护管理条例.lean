import Std

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2021-01-18，施行日 2021-01-18
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
-/

namespace LocalLaw.«陕西省».«西安市».«西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例»

/- 原文
第三条　遗址保护范围和建设控制地带，按照省人民政府划定并公布的区域执行。
-/

/- 遗址保护范围、建设控制地带。依省人民政府划定并公布的区域执行。 -/
def art3EffectiveBoundary (provincialDesignation provincialPublication : Bool) : Bool :=
  provincialDesignation && provincialPublication

theorem art3_requires_designation_and_publication (p d : Bool) :
    art3EffectiveBoundary p d = true ↔ p = true ∧ d = true := by
  cases p <;> cases d <;> decide

example : art3EffectiveBoundary true true = true := rfl
example : art3EffectiveBoundary true false = false := rfl

/- 原文
第十三条　在遗址保护范围内，不得进行挖沙、取土、挖建池塘和法律、法规禁止的其他行为。
-/

/- 遗址保护范围内的禁止行为。范围内禁止挖沙、取土、挖建池塘及其他法定禁止行为。 -/
def art13Prohibited (inProtectedArea sand soil pond otherwiseProhibited : Bool) : Bool :=
  inProtectedArea && (sand || soil || pond || otherwiseProhibited)

theorem art13_pond_prohibition_requires_protected_area (inside : Bool) :
    art13Prohibited inside false false true false = inside := by
  cases inside <;> rfl

example : art13Prohibited true false false false true = true := rfl
example : art13Prohibited false true false false false = false := rfl

/- 原文
第二十七条　依照本条例所处的罚款，全额上缴同级财政，用于遗址保护。
-/

/- 依本条例所处罚款。全额上缴同级财政，用于遗址保护。 -/
def art27Compliant (fine remitted : Nat) (sameLevel forSiteProtection : Bool) : Bool :=
  decide (remitted = fine) && sameLevel && forSiteProtection

theorem art27_partial_remittance_fails (fine remitted : Nat) (a b : Bool)
    (h : remitted < fine) : art27Compliant fine remitted a b = false := by
  simp [art27Compliant, Nat.ne_of_lt h]

example : art27Compliant 100 100 true true = true := rfl
example : art27Compliant 100 100 true false = false := rfl

end LocalLaw.«陕西省».«西安市».«西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例»
