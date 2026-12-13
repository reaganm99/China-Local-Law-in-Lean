import Std

/- 《枣庄市企业技术改造促进条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市企业技术改造促进条例»

/- 原文
第六条　市、区（市）人民政府应当根据国家和省产业政策，引导、支持企业开展下列技术改造：
（一）淘汰、置换、改造落后、低效产能，推动传统产业转型升级和产业结构调整；
（二）更新改造生产工艺、技术、装备和配套设施，提高技术装备水平和劳动生产率；
（三）实施数字化、网络化、智能化改造，推进制造业与大数据、人工智能等技术深度融合；
（四）开展技术创新和科技成果产业化应用；
（五）实施分散产能优化布局改造，推动产业链延伸和产业集聚发展；
（六）实施增品种、提品质、创品牌提升改造，提高供给质量和水平；
（七）实施节能减排降碳等绿色化改造；
（八）实施产业基础能力提升改造；
（九）实施安全设施改造；
（十）国家和省、市鼓励的其他技术改造活动。
-/

/- 节能绿色化改造引导支持。符合国家和省产业政策的企业节能绿色化改造属于政府引导支持范围。 -/
def supportGreenUpgrade (alignedWithPolicies energySavingUpgrade : Bool) : Bool := alignedWithPolicies && energySavingUpgrade

theorem energySavingUpgradeSupported  : supportGreenUpgrade true true = true := by rfl

example : supportGreenUpgrade true true = true := by decide
example : supportGreenUpgrade true false = false := by decide

/- 原文
第十条　企业申请市级技术改造贷款贴息或者设备奖补的，应当按照市工业和信息化部门的要求提报相关材料，经区（市）工业和信息化部门初审后，由市工业和信息化部门提出拟支持项目名单和资金分配方案，报市财政部门进行合规性审核。对符合条件的技术改造项目，按照程序拨付资金。
-/

/- 市级技术改造贷款贴息或设备奖补的审核流程。申请需提报材料，经区（市）工信部门初审，市工信部门提出名单和资金分配方案后报市财政部门合规审核，项目符合条件方按程序拨付。 -/
def readyForDisbursement (materials districtReview cityProposal financeReview eligible : Bool) : Bool := materials && districtReview && cityProposal && financeReview && eligible

theorem financeReviewRequired  : readyForDisbursement true true true false true = false := by rfl

example : readyForDisbursement true true true true true = true := by decide
example : readyForDisbursement true true true true false = false := by decide

/- 原文
第十三条　支持企业与高等学校、科研机构开展多种形式的产学研合作，建设、改造、提升制造业创新中心、技术创新中心、检验检测中心、重点实验室等研发平台，加快高新技术成果转化应用。
-/

/- 产学研合作主体。支持企业与高等学校或科研机构开展产学研合作。 -/
def supportsCollaboration (enterprise university researchInstitute : Bool) : Bool := enterprise && (university || researchInstitute)

theorem instituteCollaborationSupported  : supportsCollaboration true false true = true := by rfl

example : supportsCollaboration true true false = true := by decide
example : supportsCollaboration false true true = false := by decide

/- 原文
第十八条　鼓励企业实施安全技术改造，推进化工、煤矿、非煤矿山等重点领域应用安全应急先进技术装备，在关键风险位置推广应用工业机器人，增强安全生产感知、监测、预警、处置能力，降低安全风险，消除事故隐患，提高企业本质安全水平。
-/

/- 政策鼓励范围。企业安全技术改造属于本条所列鼓励事项。 -/
def coveredByEncouragement (enterprise safetyUpgrade : Bool) : Bool := enterprise && safetyUpgrade

theorem encouragementForSafetyUpgrades  : coveredByEncouragement true true = true := by rfl

example : coveredByEncouragement true true = true := by decide
example : coveredByEncouragement true false = false := by decide

/- 原文
第二十七条　企业实施技术改造，依法享受国家规定的固定资产加速折旧、研发费用税前加计扣除、专用设备抵免等税收优惠政策。
-/

/- 国家规定的企业技术改造税收优惠。企业实施技术改造并依法符合国家规定时享受相应税收优惠。 -/
def qualifiesForTaxPreference (technicalUpgrade meetsNationalRequirements : Bool) : Bool := technicalUpgrade && meetsNationalRequirements

theorem nationalRequirementsApply  : qualifiesForTaxPreference true false = false := by rfl

example : qualifiesForTaxPreference true true = true := by decide
example : qualifiesForTaxPreference false true = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市企业技术改造促进条例»
