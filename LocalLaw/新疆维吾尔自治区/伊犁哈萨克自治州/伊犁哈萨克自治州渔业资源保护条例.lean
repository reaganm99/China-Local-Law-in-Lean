import Std

/- 《伊犁哈萨克自治州渔业资源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2019-03-18，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州渔业资源保护条例»

/- 原文
第八条　自治州人民政府、塔城地区、阿勒泰地区行署与沿大中型河流、河道型水库两岸的县市人民政府，有关县市人民政府与沿岸乡镇人民政府应当建立层级渔业资源保护责任制，实施责任管理。
有关乡镇人民政府应当与沿岸村民委员会、街道社区、住户居民建立渔业资源保护网格化管理机制，推动全民参与共同保护。
县级以上渔业行政部门应当设立举报电话，建立举报制度，接到群众举报及时调查处理。
-/

/- 县级以上渔业行政部门的举报处理。应当设立举报电话、建立举报制度，并在接到群众举报时及时调查处理。 -/
def reportHandlingComplies (hotline system received handledPromptly : Bool) : Bool :=
  hotline && system && (!received || handledPromptly)

theorem reportHandlingComplies_iff (hotline system received handledPromptly : Bool) :
    reportHandlingComplies hotline system received handledPromptly = true ↔
      hotline = true ∧ system = true ∧ (received = true → handledPromptly = true) := by
  cases hotline <;> cases system <;> cases received <;> cases handledPromptly <;> decide

example : reportHandlingComplies true true false false = true := by decide
example : reportHandlingComplies true true true false = false := by decide

/- 原文
第二十五条　征用、征收渔业养殖基地、水池（塘），应当依法办理征用、征收和补偿手续。
-/

/- 征用或征收养殖场所的手续。征用或征收渔业养殖基地、水池（塘）时，应当依法办理相应征用或征收手续及补偿手续。 -/
inductive TakingKind
  | requisition
  | expropriation

def takingProcedureComplies (kind : TakingKind)
    (requisitionHandled expropriationHandled compensationHandled : Bool) : Bool :=
  compensationHandled && (match kind with
    | .requisition => requisitionHandled
    | .expropriation => expropriationHandled)

theorem takingProcedureComplies_iff (kind : TakingKind)
    (requisitionHandled expropriationHandled compensationHandled : Bool) :
    takingProcedureComplies kind requisitionHandled expropriationHandled compensationHandled = true ↔
      compensationHandled = true ∧ (match kind with
        | .requisition => requisitionHandled = true
        | .expropriation => expropriationHandled = true) := by
  cases kind <;> cases requisitionHandled <;> cases expropriationHandled <;>
    cases compensationHandled <;> decide

example : takingProcedureComplies .requisition true false true = true := by decide
example : takingProcedureComplies .expropriation true false true = false := by decide
example : takingProcedureComplies .expropriation false true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州渔业资源保护条例»
