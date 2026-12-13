import Std

/- 《平遥推光漆器髹饰技艺保护条例》
晋中市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
-/

namespace LocalLaw.«山西省».«晋中市».«平遥推光漆器髹饰技艺保护条例»

/- 原文
第十三条　“平遥推光漆器”地理标志证明商标注册人应当向社会公开证明商标使用管理规则，并依法对证明商标的使用进行管理。
-/

/- 证明商标注册人。公开使用管理规则，并依法管理商标使用。 -/
def trademarkDutiesMet (rulesPublic useManagedLawfully : Bool) : Bool :=
  rulesPublic && useManagedLawfully

theorem disclosureAloneInsufficient :
    trademarkDutiesMet true false = false := rfl

example : trademarkDutiesMet true true = true := rfl
example : trademarkDutiesMet false true = false := rfl

end LocalLaw.«山西省».«晋中市».«平遥推光漆器髹饰技艺保护条例»
