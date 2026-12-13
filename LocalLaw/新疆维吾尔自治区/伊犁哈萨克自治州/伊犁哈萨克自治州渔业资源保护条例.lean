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


/- 《伊犁哈萨克自治州渔业资源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2019-03-18，施行日 2019-04-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州渔业资源保护条例».Extra3

/- 原文
第三条　自治州渔业资源保护遵循统筹规划、生态环境保护与经济持续发展相统一、自然繁殖与人工养殖兼顾的原则。
-/

/- 全文。渔业资源保护统筹规划，统一生态与持续经济发展，兼顾自然繁殖和人工养殖。 -/
def fisheryPlanningPrinciples3 (coordinatedPlanning economyAndEnvironment naturalAndAquaculture : Bool) : Bool := coordinatedPlanning && economyAndEnvironment && naturalAndAquaculture
theorem fisheryPlanningPrinciples3Positive : fisheryPlanningPrinciples3 true true true = true := rfl
example : fisheryPlanningPrinciples3 true true true = true := rfl
example : fisheryPlanningPrinciples3 true true false = false := rfl

/- 原文
第二十条　渔业行政主管部门应当在养殖生产相对集中的地区配备专业技术人员，开展科技培训，指导养殖生产者按照操作规程从事养殖生产。
-/

/- 行政服务。主管部门在养殖集中地配置人员、开展培训并指导依法依规生产。 -/
def fisheryAgencyDuty20 (fisheryAdministrativeAuthority intensiveAquacultureArea technicalStaff training guidanceUnderRules : Bool) : Bool := fisheryAdministrativeAuthority && intensiveAquacultureArea && technicalStaff && training && guidanceUnderRules
theorem fisheryAgencyDuty20Positive : fisheryAgencyDuty20 true true true true true = true := rfl
example : fisheryAgencyDuty20 true true true true true = true := rfl
example : fisheryAgencyDuty20 true true false true true = false := rfl

/- 原文
第二十四条　国家和自治区水产种质资源保护区、自治州重点天然渔业水域的环境和功能受法律保护。
禁止在前款规定的水域新建排污口，已经建成的应当达标排放。
-/

/- 范围和排污口规则。列举水域禁止新建排污口，既有排污口须达标排放。 -/
def fisheryOutfallBan24 (nationalOrProvincialGermplasmReserve prefectureKeyNaturalFishery newOutfall : Bool) : Bool := (nationalOrProvincialGermplasmReserve || prefectureKeyNaturalFishery) && newOutfall
theorem fisheryOutfallBan24Positive : fisheryOutfallBan24 false true true = true := rfl
example : fisheryOutfallBan24 false true true = true := rfl
example : fisheryOutfallBan24 false true false = false := rfl
def existingOutfallDuty24 (protectedWater existingOutfall : Bool) : Bool :=
  protectedWater && existingOutfall
example : existingOutfallDuty24 true true = true := rfl
example : existingOutfallDuty24 false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州渔业资源保护条例».Extra3
