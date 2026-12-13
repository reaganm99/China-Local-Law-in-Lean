import Std

/- 《莆田市历史文化名城保护条例》
莆田市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市历史文化名城保护条例»

/- 原文
第三十二条　市人民政府派出机构根据授权，依照本条例做好历史文化名城保护的相关工作。
-/

/- 市政府派出机构开展保护工作。派出机构根据授权依照条例开展历史文化名城保护相关工作 -/
def meetsDelegatedWorkConditions (authorized compliesWithOrdinance : Bool) : Bool :=
  authorized && compliesWithOrdinance

theorem authorizedAndCompliantWork :
    meetsDelegatedWorkConditions true true = true ∧
    meetsDelegatedWorkConditions false true = false := ⟨rfl, rfl⟩

example : meetsDelegatedWorkConditions true true = true := rfl
example : meetsDelegatedWorkConditions true false = false := rfl

end LocalLaw.«福建省».«莆田市».«莆田市历史文化名城保护条例»
