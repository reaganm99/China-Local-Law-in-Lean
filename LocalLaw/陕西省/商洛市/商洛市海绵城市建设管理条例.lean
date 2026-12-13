import Std

/- 《商洛市海绵城市建设管理条例》
商洛市人民代表大会常务委员会 · 索引公布日 2024-01-02，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市海绵城市建设管理条例»

/- 原文
第三条　海绵城市建设管理应遵循政府主导、社会参与，生态优先、自然循环，规划引领、统筹推进的原则。
-/

/- 建设管理原则。建设管理须同时体现政府主导、社会参与、生态优先、自然循环、规划引领和统筹推进。 -/
def followsPrinciples (governmentLed participation ecology naturalCycle planning coordination : Bool) : Bool :=
  governmentLed && participation && ecology && naturalCycle && planning && coordination
theorem principles_require_public_participation (g e n p c : Bool) :
    followsPrinciples g false e n p c = false := by simp [followsPrinciples]
example : followsPrinciples true true true true true true = true := by decide
example : followsPrinciples true true true true false true = false := by decide

/- 原文
第十一条　新建、改建、扩建城市建设工程项目，应按照下列规定配套建设海绵城市设施：
（一）海绵城市建设应当优先使用屋顶绿化、透水铺装、下沉式绿地、生物滞留带等绿色设施。不具备使用绿色设施条件的，可以使用雨水调蓄池等设施，但是应当在设计文件中予以说明；
（二）道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用；
（三）城市公园和绿地建设应当采取雨水花园、下凹式绿地、人工湿地等低影响开发措施，结合公园浇洒用水需求合理开展雨水回用，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间；
（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；
（五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施，改善城市水环境质量。
-/

/- 绿色设施优先及设计说明。新建、改建、扩建工程不能使用绿色设施而使用替代设施的，应在设计文件中说明。 -/
def designExplanationRequired (covered greenFeasible usesAlternative : Bool) : Bool :=
  covered && !greenFeasible && usesAlternative

def satisfiesDesignExplanation (covered greenFeasible usesAlternative explained : Bool) : Bool :=
  !designExplanationRequired covered greenFeasible usesAlternative || explained

theorem alternative_requires_design_explanation (explained : Bool) :
    satisfiesDesignExplanation true false true explained = explained := by rfl
example : satisfiesDesignExplanation true false true true = true := by decide
example : satisfiesDesignExplanation true false true false = false := by decide

/- 原文
第十八条　海绵城市设施运营维护责任主体应当建立海绵城市设施维护管理制度和操作规程，配备专人管理，定期对海绵设施进行巡查、维修和养护，确保设施正常运行。
因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护责任主体应当按照海绵城市建设标准予以恢复。
-/

/- 设施维护及恢复。运营维护责任主体须建立制度和规程、配备专人并定期巡查维修养护。维护不当导致设施损坏或失灵时，须按建设标准恢复。 -/
def maintenanceArranged (system procedures designatedPersonnel recurringInspectionRepairCare : Bool) : Bool :=
  system && procedures && designatedPersonnel && recurringInspectionRepairCare

def restoreToConstructionStandard (improperMaintenance damaged functionLost : Bool) : Bool :=
  improperMaintenance && (damaged || functionLost)

theorem functional_failure_requires_restoration (damaged : Bool) :
    restoreToConstructionStandard true damaged true = true := by cases damaged <;> decide
example : restoreToConstructionStandard true true false = true := by decide
example : restoreToConstructionStandard false true true = false := by decide

/- 原文
第二十九条　任何单位和个人有权对海绵城市建设活动进行监督，发现违反本条例规定的行为，可以向相关行业主管部门、各级纪检监察机关依法进行举报。
-/

/- 监督举报。任何单位和个人均可监督海绵城市建设活动，发现违反本条例行为可向相关行业主管部门或纪检监察机关依法举报。 -/
inductive ReportRecipient where
  | relevantIndustryAuthority | disciplinarySupervisionAuthority | other

def mayReport (observedViolation : Bool) (recipient : ReportRecipient) : Bool :=
  observedViolation && match recipient with
  | .relevantIndustryAuthority | .disciplinarySupervisionAuthority => true
  | .other => false

theorem violation_may_be_reported_to_supervision :
    mayReport true .disciplinarySupervisionAuthority = true := by decide
example : mayReport true .relevantIndustryAuthority = true := by decide
example : mayReport true .other = false := by decide

/- 原文
第三十条　违反本条例第十条第三款规定，施工单位在施工中偷工减料的，使用不合格的建筑材料、建筑构配件和设备的，或者有不按照工程设计图纸或者施工技术标准施工的其他行为的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
-/

/- 施工违规的罚款比例。所列施工违规行为适用工程合同价款百分之二以上百分之四以下罚款。 -/
def fineWithinRange (contractPrice fine : Nat) : Prop :=
  2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice

theorem two_percent_is_within_fine_range (priceInHundreds : Nat) :
    fineWithinRange (100 * priceInHundreds) (2 * priceInHundreds) := by
  unfold fineWithinRange
  omega
example : fineWithinRange 10000 400 := by unfold fineWithinRange; decide
example : ¬ fineWithinRange 10000 401 := by unfold fineWithinRange; decide

/- 原文
第三十三条　本条例相关用语的含义：
（一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式，控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
（二）海绵城市设施，是指通过“渗、滞、蓄、净、用、排”等形式，采用自然或者人工模拟自然生态系统控制城市雨水径流的设施，包括城市水系，包括且不限于建筑与小区、道路与广场、停车场、公园绿地、排水设施中的下列设施：
1.透水铺装、绿色屋顶、下沉式绿地、生物滞留设施（雨水花园、生物滞留池等）、渗透塘、渗井等滞蓄渗透设施；
2.湿塘、蓄水池、雨水罐等集蓄利用设施；
3.调节塘、调节池等调节设施；
4.植草沟、渗管、渗渠等转输设施；
5.植被缓冲带、初期雨水弃流设施、人工土壤渗滤、雨水湿地等净化设施。
-/

/- 雨水年径流总量控制率。以得到控制的年均降雨量为分子、年均降雨总量为分母，分母为零时模型不返回比值。 -/
def annualRunoffControlRatio (controlled total : Nat) : Option (Nat × Nat) :=
  if total = 0 then none else some (controlled, total)

theorem zero_total_has_no_ratio (controlled : Nat) :
    annualRunoffControlRatio controlled 0 = none := by rfl
example : annualRunoffControlRatio 8 10 = some (8, 10) := by decide
example : annualRunoffControlRatio 8 0 ≠ some (8, 0) := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市海绵城市建设管理条例»
