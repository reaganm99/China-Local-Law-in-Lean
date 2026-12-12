import Std

/- 《浙江省反走私综合治理规定》
浙江省人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
-/

namespace LocalLaw.«浙江省».«本级».«浙江省反走私综合治理规定»

/- 原文
第十条　任何单位和个人不得为无合法来源证明进口货物经营行为提供下列便利：
（一）提供资金账号、发票、虚假证明材料；
（二）提供商品标识、包装、说明书、合格证；
（三）提供装卸、运输、仓储、保管服务；
（四）提供码头靠泊服务；
（五）提供其他便利。
-/

/- 为无合法来源证明进口货物经营提供便利。对该类经营提供条文列举的便利属于禁止行为，便利类型包括兜底的其他便利。 -/
inductive Assistance where
  | none | financeOrDocuments | labelsOrPackaging | logisticsOrStorage | berthing | other

def provisionProhibited (unprovenImportBusiness : Bool) (assistance : Assistance) : Bool :=
  match assistance with
  | .none => false
  | _ => unprovenImportBusiness

theorem logisticsForUnprovenImportsProhibited :
    provisionProhibited true .logisticsOrStorage = true := rfl

example : provisionProhibited true .berthing = true := by decide
example : provisionProhibited false .berthing = false := by decide
example : provisionProhibited true .none = false := by decide

/- 原文
第十八条　任何单位和个人不得非法建造船舶，不得使用无船名船号、无船舶证书、无船籍港的船舶（以下简称"三无"船舶）。
违反前款规定非法建造船舶或者使用"三无"船舶的，由海警、海事、公安、渔业等部门依照相关法律、法规规定予以查处。
"三无"船舶由海事、渔业部门按照各自职责予以认定或者由反走私综合治理协调机构组织海事、渔业和船舶检验部门联合认定。
-/

/- 第一款和第二款的两类船舶违法行为。非法建造船舶与使用三无船舶均属于条文列举的查处对象。 -/
def enforcementTriggered (builtIllegally usesVessel identifiedAsThreeNo : Bool) : Bool :=
  builtIllegally || (usesVessel && identifiedAsThreeNo)

theorem useOfIdentifiedVesselIndependentlyTriggersEnforcement (built : Bool) :
    enforcementTriggered built true true = true := by
  simp [enforcementTriggered]

example : enforcementTriggered true false false = true := by decide
example : enforcementTriggered false true false = false := by decide
example : enforcementTriggered false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省反走私综合治理规定»
