import Std

/- 《威海市危险废物管理办法》
威海市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
-/

namespace LocalLaw.«山东省».«威海市».«威海市危险废物管理办法»

/- 原文
第一条　为了加强危险废物管理，防治环境污染，保障公众健康，维护生态安全，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本办法。
-/

/- 立法目的。办法以防治环境污染和保障公众健康为目的。 -/
def identifiesEnvironmentalPurposesRule (pollution health : Bool) : Bool :=
  pollution && health

theorem identifiesEnvironmentalPurposes (pollution health : Bool) : identifiesEnvironmentalPurposesRule pollution health = (pollution && health) := rfl

example : identifiesEnvironmentalPurposesRule true true = true := by decide
example : identifiesEnvironmentalPurposesRule true false = false := by decide

/- 原文
第二条　本市行政区域内危险废物的产生、收集、贮存、运输、利用、处置以及监督管理，适用本办法。
法律、法规对危险废物管理另有规定的，从其规定。
-/

/- 地域适用及特别规定。本市行政区域内的危险废物管理活动原则上适用本办法，另有规定时从其规定。 -/
def localWasteManagementAppliesRule (withinCity otherRule : Bool) : Bool :=
  withinCity && !otherRule

theorem localWasteManagementApplies (withinCity otherRule : Bool) : localWasteManagementAppliesRule withinCity otherRule = (withinCity && !otherRule) := rfl

example : localWasteManagementAppliesRule true false = true := by decide
example : localWasteManagementAppliesRule true true = false := by decide

/- 原文
第三条　本办法所称危险废物，是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的固体废物。
-/

/- 危险废物定义。对具有危险特性的固体废物，名录或者国家规定的鉴别认定均可成立。 -/
def recognizesHazardousSolidWasteRule (hazardous solid listed identified : Bool) : Bool :=
  hazardous && solid && (listed || identified)

theorem recognizesHazardousSolidWaste (hazardous solid listed identified : Bool) : recognizesHazardousSolidWasteRule hazardous solid listed identified = (hazardous && solid && (listed || identified)) := rfl

example : recognizesHazardousSolidWasteRule true true false true = true := by decide
example : recognizesHazardousSolidWasteRule true true false false = false := by decide

/- 原文
第四条　危险废物的管理坚持源头减量、分类收集、科学利用、集中处置、全程监管的原则。
-/

/- 管理原则。管理坚持源头减量、分类收集、科学利用、集中处置和全程监管。 -/
def coversWasteManagementPrinciplesRule (reduction sorting utilization disposal oversight : Bool) : Bool :=
  reduction && sorting && utilization && disposal && oversight

theorem coversWasteManagementPrinciples (reduction sorting utilization disposal oversight : Bool) : coversWasteManagementPrinciplesRule reduction sorting utilization disposal oversight = (reduction && sorting && utilization && disposal && oversight) := rfl

example : coversWasteManagementPrinciplesRule true true true true true = true := by decide
example : coversWasteManagementPrinciplesRule true true true true false = false := by decide

/- 原文
第六条　生态环境主管部门对危险废物污染防治工作实施统一监督管理。
发展改革、教育、科技、工业和信息化、公安、财政、自然资源、城乡规划、住房城乡建设、交通运输、农业农村、海洋、卫生健康、应急、市场监督管理等主管部门，按照各自职责做好危险废物监督管理的相关工作。
-/

/- 监督管理职责分配。生态环境主管部门统一监督管理，其他主管部门依各自职责开展相关工作。 -/
def assignsWasteOversightRule (unified oversightByDuty : Bool) : Bool :=
  unified && oversightByDuty

theorem assignsWasteOversight (unified oversightByDuty : Bool) : assignsWasteOversightRule unified oversightByDuty = (unified && oversightByDuty) := rfl

example : assignsWasteOversightRule true true = true := by decide
example : assignsWasteOversightRule false true = false := by decide

/- 原文
第七条　生态环境主管部门和其他负有危险废物监督管理职责的部门，应当依法公开危险废物管理相关信息，完善公众参与程序，为公众参与和监督危险废物管理提供便利。
-/

/- 信息公开与公众参与。有监管职责的部门依法公开相关信息，并完善参与程序、提供便利。 -/
def supportsPublicParticipationRule (discloses improves facilitates : Bool) : Bool :=
  discloses && improves && facilitates

theorem supportsPublicParticipation (discloses improves facilitates : Bool) : supportsPublicParticipationRule discloses improves facilitates = (discloses && improves && facilitates) := rfl

example : supportsPublicParticipationRule true true true = true := by decide
example : supportsPublicParticipationRule true false true = false := by decide

/- 原文
第八条　任何单位和个人均有权对违反危险废物管理的行为进行投诉和举报。接受投诉和举报的部门应当依法处理或者移交有权部门处理，并及时反馈处理结果。
市、区（县级市）人民政府应当加强危险废物污染防治的宣传引导，按照国家和省有关规定对在危险废物管理工作中做出显著成绩的单位和个人按照有关规定给予奖励。
-/

/- 投诉举报办理。受理部门依法处理或移交有权部门，并及时反馈结果。 -/
def handlesWasteComplaintRule (processes refers timely : Bool) : Bool :=
  (processes || refers) && timely

theorem handlesWasteComplaint (processes refers timely : Bool) : handlesWasteComplaintRule processes refers timely = ((processes || refers) && timely) := rfl

example : handlesWasteComplaintRule false true true = true := by decide
example : handlesWasteComplaintRule true false false = false := by decide

/- 原文
第十五条　建立危险废物经营许可证审批与生态环境影响评价文件审批的有效衔接机制。
从事危险废物经营活动的单位，应当按照生态环境主管部门批复的生态环境影响报告文件、危险废物经营许可证核准的经营方式、废物类别、经营规模、经营范围和有效期限等要求从事经营活动。
-/

/- 经营审批要求。危险废物经营活动应当符合批复的环评文件和许可证核准要求。 -/
def followsWasteOperationApprovalsRule (assessment permit : Bool) : Bool :=
  assessment && permit

theorem followsWasteOperationApprovals (assessment permit : Bool) : followsWasteOperationApprovalsRule assessment permit = (assessment && permit) := rfl

example : followsWasteOperationApprovalsRule true true = true := by decide
example : followsWasteOperationApprovalsRule true false = false := by decide

/- 原文
第十六条　产生危险废物和从事危险废物经营活动的企业事业单位，应当按照国家环境保护标准建设贮存设施或者场所。
-/

/- 贮存设施建设行政标准。相关企事业单位建设贮存设施或者场所应符合国家环境保护标准。 -/
def meetsWasteFacilityStandardRule (covered nationallyCompliant : Bool) : Bool :=
  !covered || nationallyCompliant

theorem meetsWasteFacilityStandard (covered nationallyCompliant : Bool) : meetsWasteFacilityStandardRule covered nationallyCompliant = (!covered || nationallyCompliant) := rfl

example : meetsWasteFacilityStandardRule true true = true := by decide
example : meetsWasteFacilityStandardRule true false = false := by decide

/- 原文
第十七条　收集、贮存危险废物，应当根据危险废物的特性，选择安全的包装材料和包装方式分类包装，包装物和容器的外表层应当标明危险废物的形态、性质和安全保护要求。
-/

/- 外层标识行政要求。包装物和容器外表层标明废物形态、性质及安全保护要求。 -/
def hasWastePackageLabelsRule (form nature protection : Bool) : Bool :=
  form && nature && protection

theorem hasWastePackageLabels (form nature protection : Bool) : hasWastePackageLabelsRule form nature protection = (form && nature && protection) := rfl

example : hasWastePackageLabelsRule true true true = true := by decide
example : hasWastePackageLabelsRule true true false = false := by decide

/- 原文
第十九条　运输危险废物，应当使用危险货物专用运输车辆。运输危险废物的车辆，应当安装视频监控设备，全程记录危险废物运输过程，监控数据至少保存三个月。
交通运输主管部门应当公开具有危险废物运输资质的单位和车辆信息。
-/

/- 运输资质信息公开。交通运输主管部门公开有资质的单位和车辆信息。 -/
def publishesQualifiedTransportInformationRule (organizations vehicles : Bool) : Bool :=
  organizations && vehicles

theorem publishesQualifiedTransportInformation (organizations vehicles : Bool) : publishesQualifiedTransportInformationRule organizations vehicles = (organizations && vehicles) := rfl

example : publishesQualifiedTransportInformationRule true true = true := by decide
example : publishesQualifiedTransportInformationRule true false = false := by decide

/- 原文
第二十二条　产生危险废物和从事危险废物经营活动的企业事业单位在搬迁、转产、关闭之前，应当安全处置已经产生或者贮存的危险废物，并按照有关规定开展土壤污染风险管控和修复。
停止使用或者运行期满的危险废物填埋场地，管理单位应当采取植被覆盖等封闭措施，对土壤污染实施修复。
违反第二款规定，由生态环境主管部门依照《中华人民共和国生态环境法典》等有关规定追究法律责任。
-/

/- 第二款违法的主管部门。违反第二款规定，由生态环境主管部门依法追究法律责任。 -/
def routesLandfillClosureViolationRule (violation ecologyDepartment : Bool) : Bool :=
  violation && ecologyDepartment

theorem routesLandfillClosureViolation (violation ecologyDepartment : Bool) : routesLandfillClosureViolationRule violation ecologyDepartment = (violation && ecologyDepartment) := rfl

example : routesLandfillClosureViolationRule true true = true := by decide
example : routesLandfillClosureViolationRule true false = false := by decide

/- 原文
第二十四条　医疗卫生机构产生的医疗废物应当交由医疗废物集中处置单位进行处置。
对在医疗临床过程中产生的能够辨认的人体组织、器官等，医疗卫生机构应当按照有关规定单独进行分类包装、冷冻贮存，由医疗废物集中处置单位交由殡葬机构处置。
-/

/- 第一款集中处置交接。医疗卫生机构产生的医疗废物交由医疗废物集中处置单位处置。 -/
def routesHealthcareWasteRule (covered centralized : Bool) : Bool :=
  !covered || centralized

theorem routesHealthcareWaste (covered centralized : Bool) : routesHealthcareWasteRule covered centralized = (!covered || centralized) := rfl

example : routesHealthcareWasteRule true true = true := by decide
example : routesHealthcareWasteRule true false = false := by decide

/- 原文
第二十六条　兽医实验室、动物诊疗机构、乡村兽医和畜禽养殖场、养殖专业户，应当将为防治动物传染病而需要收集和处置的医疗废物交由医疗废物集中处置单位进行处置。
-/

/- 集中处置交接对象。适用该条的主体将属于该条范围的医疗废物交给医疗废物集中处置单位。 -/
def routesCoveredVeterinaryWasteRule (coveredActor coveredWaste centralized : Bool) : Bool :=
  !(coveredActor && coveredWaste) || centralized

theorem routesCoveredVeterinaryWaste (coveredActor coveredWaste centralized : Bool) : routesCoveredVeterinaryWasteRule coveredActor coveredWaste centralized = (!(coveredActor && coveredWaste) || centralized) := rfl

example : routesCoveredVeterinaryWasteRule true true true = true := by decide
example : routesCoveredVeterinaryWasteRule true true false = false := by decide

/- 原文
第二十九条　教育、科研、监（检）测机构应当建立实验室危险废物管理制度，规范建设危险废物贮存设施，明确管理人员，加强对本单位实验室危险废物管理工作。
-/

/- 管理制度及管理人员。教育、科研、监（检）测机构建立实验室危险废物管理制度并明确管理人员。 -/
def assignsLaboratoryWasteManagementRule (policy designatedStaff : Bool) : Bool :=
  policy && designatedStaff

theorem assignsLaboratoryWasteManagement (policy designatedStaff : Bool) : assignsLaboratoryWasteManagementRule policy designatedStaff = (policy && designatedStaff) := rfl

example : assignsLaboratoryWasteManagementRule true true = true := by decide
example : assignsLaboratoryWasteManagementRule true false = false := by decide

/- 原文
第三十条　依法收缴或者接收危险废物的行政管理部门，应当将收缴或者接收的危险废物交由从事危险废物经营活动的单位进行处置，处置费用由同级人民政府先行支付。有明确责任人的，处置费用由收缴或者接收危险废物的行政管理部门向责任人追缴；责任人无法确定的，处置费用由所在地人民政府承担。
-/

/- 责任人不确定时的费用承担。责任人无法确定时，处置费用由所在地人民政府承担。 -/
def allocatesUnattributedDisposalCostRule (covered responsiblePartyKnown : Bool) : Bool :=
  covered && !responsiblePartyKnown

theorem allocatesUnattributedDisposalCost (covered responsiblePartyKnown : Bool) : allocatesUnattributedDisposalCostRule covered responsiblePartyKnown = (covered && !responsiblePartyKnown) := rfl

example : allocatesUnattributedDisposalCostRule true false = true := by decide
example : allocatesUnattributedDisposalCostRule true true = false := by decide

/- 原文
第三十二条　本办法自2020年3月1日起施行。
-/

/- 施行日。第三十二条原文载明自2020年3月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnStatedWasteDateRule (ymd : Nat) : Bool :=
  decide (20200301 ≤ ymd)

theorem startsOnStatedWasteDate (ymd : Nat) : startsOnStatedWasteDateRule ymd = (decide (20200301 ≤ ymd)) := rfl

example : startsOnStatedWasteDateRule 20200301 = true := by decide
example : startsOnStatedWasteDateRule 20200229 = false := by decide

end LocalLaw.«山东省».«威海市».«威海市危险废物管理办法»
