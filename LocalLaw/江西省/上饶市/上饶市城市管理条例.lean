import Std

/- 《上饶市城市管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市城市管理条例»

/- 原文
第二十一条　任何单位和个人未经批准，不得实施下列行为：
1.  改变建筑物使用性质、主体结构、层数和面积；
（二）改变建筑物外观、原有门窗位置大小或者在外墙面开门、开窗；
（三）下挖建筑物内底层地面、封堵建筑物公共区域。
-/

/- 建筑变更审批。列举行为在未经批准时受本条禁止 -/
def prohibitedBuildingChange (changesUseOrStructure changesExterior excavatesOrBlocks approved : Bool) : Bool :=
  (changesUseOrStructure || changesExterior || excavatesOrBlocks) && !approved

theorem approvedChangeNotProhibitedByArticle21 (interior exterior ground : Bool) :
    prohibitedBuildingChange interior exterior ground true = false := by
  simp [prohibitedBuildingChange]

example : prohibitedBuildingChange false true false false = true := by decide
example : prohibitedBuildingChange false true false true = false := by decide

/- 原文
第五十九条　县级以上人民政府城市管理主管部门在执法过程中发现违法行为无权处理的，应当在五个工作日内移送有权处理的部门。县级以上人民政府有关部门在执法过程中发现应当由城市管理主管部门处理的违法行为，应当在五个工作日内移送。涉及违法行为的材料和查封、扣押的财物等应当一并移送。
-/

/- 执法移送。城管发现无权处理的违法行为，或有关部门发现应由城管处理的违法行为时，五个工作日内移送，并一并移送相关材料和已采取措施涉及的财物等 -/
def transferComplies
    (cityAgencyLacksAuthority otherAgencyFindsCityCase attachmentsComplete : Bool)
    (workdays : Nat) : Prop :=
  (cityAgencyLacksAuthority = true ∨ otherAgencyFindsCityCase = true) →
    workdays ≤ 5 ∧ attachmentsComplete = true

theorem lateRequiredTransferFails (cityCase otherCase attachments : Bool) (workdays : Nat)
    (required : cityCase = true ∨ otherCase = true) (late : 5 < workdays) :
    ¬ transferComplies cityCase otherCase attachments workdays :=
  fun compliant => Nat.not_le_of_gt late (compliant required).1

example : transferComplies false true true 5 := fun _ => ⟨by decide, rfl⟩
example : ¬ transferComplies true false true 6 :=
  lateRequiredTransferFails true false true 6 (Or.inl rfl) (by decide)

end LocalLaw.«江西省».«上饶市».«上饶市城市管理条例»


/- 《上饶市城市管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2017-12-15，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市城市管理条例».Extra27

/- 原文
第二十七条　禁止下列破坏公共排水设施的行为：
1.  堵塞、占压、拆卸、移动、挖掘公共排水设施；
2.  向公共排水设施倾倒垃圾、渣水、施工泥浆等废弃物；
（三）在雨水、污水分流地区将污水排入雨水管网；
（四）其他破坏公共排水设施的行为。
-/

/- 公共排水设施及雨污分流地区的雨水管网。列举破坏排水设施的行为，另包含向公共排水设施倾倒废弃物、雨污分流地区将污水排入雨水管网及其他破坏行为 -/
inductive PublicDrainageConduct where
  | block | occupyOrPress | dismantle | move | excavate | dumpWaste
  | sewageIntoStormSewer (separatedArea : Bool)
  | otherDamage | other

def drainageConductProhibited : PublicDrainageConduct → Bool
  | .sewageIntoStormSewer separatedArea => separatedArea
  | .other => false
  | _ => true

theorem separatedStormSewerDischargeProhibited :
    drainageConductProhibited (.sewageIntoStormSewer true) = true := by decide

example : drainageConductProhibited (.sewageIntoStormSewer false) = false := by decide
example : drainageConductProhibited .dumpWaste = true := by decide

/- 原文
第四十九条　禁止下列造成环境污染的行为：
1.  对树木、花草喷洒剧毒、高毒农药；
（二）露天焚烧秸秆、落叶等产生烟尘污染的物质；
（三）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
（四）在县级以上人民政府禁止的时段和区域内燃放烟花爆竹。
-/

/- 污染行为，第一项农药毒性按既定类别输入。禁止对树木花草喷洒剧毒、高毒农药，露天焚烧产生烟尘污染的物质，焚烧列举物质或其他产生有毒有害烟尘和恶臭气体的物质，以及在县级以上政府禁止的时段和区域内燃放烟花爆竹 -/
inductive PollutingConduct where
  | sprayPlants (extremeOrHighToxicity : Bool)
  | openBurning (causesSmokePollution : Bool)
  | burning (listedMaterial toxicHarmfulSmokeAndOdor : Bool)
  | fireworks (countyLevelOrAbove prohibitedTime prohibitedArea : Bool)

def pollutionProhibited : PollutingConduct → Bool
  | .sprayPlants toxic => toxic
  | .openBurning smoke => smoke
  | .burning listed smokeAndOdor => listed || smokeAndOdor
  | .fireworks government time area => government && time && area

theorem fireworksInRestrictedTimeAndAreaProhibited :
    pollutionProhibited (.fireworks true true true) = true := by decide

example : pollutionProhibited (.fireworks true true false) = false := by decide
example : pollutionProhibited (.openBurning true) = true := by decide
example : pollutionProhibited (.sprayPlants false) = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市城市管理条例».Extra27
