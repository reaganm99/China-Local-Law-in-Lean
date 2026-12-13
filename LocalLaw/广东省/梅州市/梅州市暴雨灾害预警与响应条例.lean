import Std

/- 《梅州市暴雨灾害预警与响应条例》
梅州市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市暴雨灾害预警与响应条例»

/- 原文
第六条　镇人民政府、街道办事处组织实施本辖区内暴雨灾害的预警传播和响应工作，负责预警与响应知识宣传、应急演练组织、风险隐患排查、人员转移安置、抢险救灾、灾情险情报告等具体工作，以村（社区）为单元，划分责任网格区，明确并公布转移责任人，对独居老人、伤残人士、留守儿童、孕妇等特殊群体摸清底数、优先转移安置。
-/

/- 责任网格转移责任人。镇政府、街道办以村或社区为单元划分责任网格并明确、公布转移责任人。 -/
def transferGrid (villageOrCommunityUnit gridDefined personIdentified personPublished : Bool) : Bool :=
  villageOrCommunityUnit && gridDefined && personIdentified && personPublished

theorem transferGridRule (unit grid person : Bool) : transferGrid unit grid person false = false := by
  simp [transferGrid]

example : transferGrid true true true true = true := by decide
example : transferGrid true true true false = false := by decide

/- 原文
第十五条　重点区域所在的镇人民政府、街道办事处、村（居）民委员会在接收到暴雨灾害预警信息前，对出现暴雨灾害前兆、可能发生威胁人身安全的洪水、山洪、地质灾害等灾害的区域，或者发生突发性暴雨灾害灾情、险情的区域，应当采取必要的应急处置措施，及时组织人员转移避险，妥善安排被转移人员的基本生活。
对经劝导或者警告后仍拒绝转移的人员，或者在紧急情况解除前，擅自返回原居住地点或者其他危险区域的人员，镇人民政府、街道办事处、村（居）民委员会可以采取必要的措施保障人员安全。
-/

/- 第一款预警前转移。重点区域在收到预警前出现可能危及人身的灾害前兆或突发灾情险情，应及时组织转移。 -/
def earlyEvacuation (keyArea warningReceived threateningSigns suddenDisasterOrDanger : Bool) : Bool :=
  keyArea && !warningReceived && (threateningSigns || suddenDisasterOrDanger)

theorem earlyEvacuationRule (key signs sudden : Bool) : earlyEvacuation key true signs sudden = false := by
  simp [earlyEvacuation]

example : earlyEvacuation true false false true = true := by decide
example : earlyEvacuation true true true true = false := by decide

/- 原文
第二十条　出现暴雨预警、洪水预警、山洪灾害预警、地质灾害气象风险预警中的任一预警时，预警范围内的各级人民政府以及有关部门和单位、村（居）民委员会等主体应当按照预警级别、应急预案和工作职责，立即采取下列一项或者多项应急措施：
（一）落实值班值守和领导带班工作制度，及时发布避险意见和风险提示；
（二）启用应急避难场所，组织人员撤离、疏散，开展自救互救；
（三）有关部门、单位和各类应急救援队伍进入应急待命状态；
（四）调集应急救援所需物资、设备，保障生活必需品和药品的供应；
（五）停工（业）、停产、停课、停运、休市或者调整工作时间；
（六）法律、法规、应急预案规定的其他防护性、保护性措施。
-/

/- 预警响应触发条件。预警范围内的适格主体在四种预警任一出现时须立即按规定采取措施。 -/
def warningResponse (covered eligible rain riverFlood flashFlood geological : Bool) : Bool :=
  covered && eligible && (rain || riverFlood || flashFlood || geological)

theorem warningResponseRule (covered eligible : Bool) : warningResponse covered eligible false false false false = false := by
  simp [warningResponse]

example : warningResponse true true false false true false = true := by decide
example : warningResponse false true true false false false = false := by decide

/- 原文
第四十条　各级人民政府、有关部门及其工作人员在暴雨灾害预警与响应工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，依法从轻、减轻处分。
-/

/- 第一款免予或不予追责问责分支。已依法履职并因不可抗力等原因造成损失时依法免予或者不予追责问责。 -/
def unavoidableLossExemption (performedDuties incurredLoss qualifyingCause : Bool) : Bool :=
  performedDuties && incurredLoss && qualifyingCause

theorem unavoidableLossExemptionRule (loss cause : Bool) : unavoidableLossExemption false loss cause = false := by
  simp [unavoidableLossExemption]

example : unavoidableLossExemption true true true = true := by decide
example : unavoidableLossExemption false true true = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市暴雨灾害预警与响应条例»


/- 《梅州市暴雨灾害预警与响应条例》
梅州市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市暴雨灾害预警与响应条例».Extra3

/- 原文
第三条　暴雨灾害预警与响应工作坚持人民至上、生命至上，遵循党委领导、政府负责，预防为主、科学防御，部门联动、社会参与的原则。
-/

/- 暴雨灾害预警与响应工作的基本原则。将人民至上、生命至上和三组工作原则分别作为要求。 -/
def followsRainPrinciples (peopleFirst lifeFirst partyLeadership governmentResponsibility
    prevention scientificDefense agencyCoordination socialParticipation : Bool) : Bool :=
  peopleFirst && lifeFirst && partyLeadership && governmentResponsibility &&
    prevention && scientificDefense && agencyCoordination && socialParticipation

theorem allPrinciplesSatisfied :
    followsRainPrinciples true true true true true true true true = true := by decide

example : followsRainPrinciples true true true true true true true true = true := by decide
example : followsRainPrinciples true true true true true true false true = false := by decide

/- 原文
第三十六条　与龙岩市相邻的镇人民政府、村民委员会主动与相邻乡镇、行政村加强暴雨灾害预警与响应合作，共享暴雨灾害前兆、雨情、水情等信息，推动开展联合应急演练以及应急物资、救援队伍、应急避难场所等资源共享。
-/

/- 龙岩市边界镇政府及村委会的合作职责。相邻的镇政府、村委会面向相邻乡镇、行政村加强合作，共享信息并推动演练和资源共享。 -/
inductive BorderBody where
  | townGovernment | villageCommittee | other

inductive BorderDuty where
  | strengthenCooperationWithAdjacentTownshipsAndVillages
  | sharePrecursorsRainAndWaterInformation
  | promoteJointDrillsAndSharingSuppliesTeamsAndShelters
  deriving DecidableEq

def borderDuties (body : BorderBody) (adjacentToLongyan : Bool) : List BorderDuty :=
  match body, adjacentToLongyan with
  | .townGovernment, true | .villageCommittee, true =>
    [.strengthenCooperationWithAdjacentTownshipsAndVillages,
      .sharePrecursorsRainAndWaterInformation,
      .promoteJointDrillsAndSharingSuppliesTeamsAndShelters]
  | _, _ => []

theorem borderVillageDuties : borderDuties .villageCommittee true =
    [.strengthenCooperationWithAdjacentTownshipsAndVillages,
      .sharePrecursorsRainAndWaterInformation,
      .promoteJointDrillsAndSharingSuppliesTeamsAndShelters] := rfl

example : (borderDuties .townGovernment true).length = 3 := rfl
example : borderDuties .villageCommittee false = [] := rfl

/- 原文
第三十七条　市、县（市、区）人民政府根据地形特征、水系分布特点，加强与龙岩市以外的周边市、县在暴雨灾害预警与响应工作上的区域协作，提高暴雨灾害防御能力，共同做好区域、流域联防联控。
-/

/- 市、县级政府的区域协作职责。以地形特征、水系分布为依据，与龙岩市以外的周边市、县加强预警响应协作，提高防御能力，并共同开展区域、流域联防联控。 -/
inductive RainGovernment where
  | city | countyLevel | other

inductive RainNeighbor where
  | city | county | other

inductive RegionalRainDuty where
  | strengthenWarningAndResponseCoordinationBasedOnTerrainAndWaterSystems
  | improveDefenseCapacity
  | jointlyPreventAndControlAcrossRegionsAndWatersheds

def regionalRainDuties (government : RainGovernment) (neighbor : RainNeighbor)
    (isSurrounding inLongyan : Bool) : List RegionalRainDuty :=
  match government, neighbor, isSurrounding, inLongyan with
  | .city, .city, true, false | .city, .county, true, false
  | .countyLevel, .city, true, false | .countyLevel, .county, true, false =>
    [.strengthenWarningAndResponseCoordinationBasedOnTerrainAndWaterSystems,
      .improveDefenseCapacity, .jointlyPreventAndControlAcrossRegionsAndWatersheds]
  | _, _, _, _ => []

theorem countyCoordinationDuty : regionalRainDuties .countyLevel .county true false =
    [.strengthenWarningAndResponseCoordinationBasedOnTerrainAndWaterSystems,
      .improveDefenseCapacity, .jointlyPreventAndControlAcrossRegionsAndWatersheds] := rfl

example : (regionalRainDuties .city .city true false).length = 3 := rfl
example : regionalRainDuties .city .city true true = [] := rfl

/- 原文
第四十二条　本条例自2025年12月1日起施行。
-/

/- 施行日。以年、月、日为顺序比较自二〇二五年十二月一日起的日期边界，输入为有效日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def rainStarted (year month day : Nat) : Bool :=
  decide (year > 2025 || (year == 2025 && (month > 12 || (month == 12 && day >= 1))))

theorem rainStartDate : rainStarted 2025 12 1 = true := by decide

example : rainStarted 2025 12 2 = true := by decide
example : rainStarted 2025 11 30 = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市暴雨灾害预警与响应条例».Extra3
