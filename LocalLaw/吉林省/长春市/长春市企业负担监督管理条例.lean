import Std

/- 《长春市企业负担监督管理条例》
长春市人民代表大会常务委员会 · 索引公布日 2017-04-14，施行日 2017-04-14
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
-/

namespace LocalLaw.«吉林省».«长春市».«长春市企业负担监督管理条例»

/- 原文
第三条　本条例所称企业，包括在本市行政区域内依法登记注册的各类企业和个体工商户。
-/

/- 企业定义。在本市行政区域依法登记注册的企业和个体工商户均纳入定义。 -/
inductive BusinessKind where
  | enterprise | soleTrader | other

def coveredEnterprise (kind : BusinessKind) (withinMunicipality lawfulRegistration : Bool) : Bool :=
  match kind with
  | .enterprise | .soleTrader => withinMunicipality && lawfulRegistration
  | .other => false

theorem registeredLocalSoleTraderIncluded :
    coveredEnterprise .soleTrader true true = true := by decide

example : coveredEnterprise .enterprise true true = true := by decide
example : coveredEnterprise .enterprise true false = false := by decide
example : coveredEnterprise .soleTrader false true = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市企业负担监督管理条例»
