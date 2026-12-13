import Std

/- 《来宾市农贸市场管理条例》
来宾市人民代表大会常务委员会 · 索引公布日 2024-04-15，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市农贸市场管理条例»

/- 原文
第三条　本条例下列用语的含义：
（一）农贸市场，是指依法设立，有市场名称、固定场所和配套设施，有经营者进场经营，由农贸市场开办者从事经营服务管理，以集中公开进行农产品、农副产品现货交易为主的场所，在农贸市场外利用铺面或者占用道路等公共区域形成的除外。
（二）农贸市场开办者，是指投资开办农贸市场或者从事市场经营服务管理的法人、非法人组织和自然人。
（三）场内经营者，是指在农贸市场内从事商品经营活动的自然人、法人和非法人组织。
-/

/- 农贸市场的构成及除外情形。场所须依法设立，有市场名称、固定场所和配套设施，有经营者进场且由开办者提供经营服务管理，以集中公开进行列明现货交易为主；市场外利用铺面或占用公共区域形成的除外。 -/
def isAgriculturalMarket (establishedLawfully : Bool) (named : Bool) (fixedVenue : Bool) (equipped : Bool) (vendors : Bool) (operatorManagement : Bool) (primaryPublicSpotTrade : Bool) (excludedFormation : Bool) : Bool :=
  establishedLawfully && named && fixedVenue && equipped && vendors && operatorManagement && primaryPublicSpotTrade && !excludedFormation

theorem isAgriculturalMarketRule (l n v e s m p : Bool) : isAgriculturalMarket l n v e s m p true = false := by simp [isAgriculturalMarket]

example : isAgriculturalMarket true true true true true true true false = true := by decide
example : isAgriculturalMarket true true true true true true true true = false := by decide

/- 原文
第五条　市、县（市、区）人民政府商务主管部门是农贸市场的行业主管部门，负责农贸市场管理的综合协调工作，组织编制农贸市场专项规划，制定实施农贸市场建设规范，指导督促农贸市场建设和升级改造等。
市、县（市、区）人民政府市场监督管理部门负责农贸市场开办者和场内经营者的登记注册，受理消费投诉和举报，监督管理市场内食品安全、经营秩序、环境卫生等工作。
市、县（市、区）人民政府农业农村主管部门负责农贸市场动物防疫条件的监督检查，指导农贸市场重大动物疫病防控工作。
市、县（市、区）人民政府卫生健康主管部门负责农贸市场病媒生物预防控制、公共卫生事件处置和爱国卫生等的监督指导工作。
市、县（市、区）人民政府城市管理主管部门负责农贸市场周边环境卫生的日常监督管理和市容环境整治工作。
市、县（市、区）人民政府公安、自然资源、生态环境、住房和城乡建设、应急管理、林业等部门和消防救援机构，按照各自职责做好农贸市场监督管理工作。
-/

/- 市场开办者及场内经营者的登记职责。市、县（市、区）人民政府市场监督管理部门负责市场开办者和场内经营者的登记注册。 -/
def marketRegulatorRegisters (isMarketOpener : Bool) (isInMarketVendor : Bool) : Bool :=
  isMarketOpener || isInMarketVendor

theorem marketRegulatorRegistersRule : marketRegulatorRegisters true false = true ∧ marketRegulatorRegisters false true = true := by decide

example : marketRegulatorRegisters false true = true := by decide
example : marketRegulatorRegisters false false = false := by decide

/- 原文
第七条　场内经营者是贯彻执行农贸市场管理制度的直接责任主体，应当按照法律、法规规定履行食品安全、环境卫生、防疫管理、公共安全、诚信经营等商品经营活动的义务。
-/

/- 场内商品经营的一般管理义务。场内经营者依法履行环境卫生和诚信经营义务；这里仅核对这两项。 -/
def marketVendorGeneralDutyCompliance (environmentalHygiene : Bool) (honestTrade : Bool) : Bool :=
  environmentalHygiene && honestTrade

theorem marketVendorGeneralDutyComplianceRule (h : Bool) : marketVendorGeneralDutyCompliance h false = false := by simp [marketVendorGeneralDutyCompliance]

example : marketVendorGeneralDutyCompliance true true = true := by decide
example : marketVendorGeneralDutyCompliance true false = false := by decide

/- 原文
第十八条　农贸市场开办者应当履行下列经营管理义务：
（一）建立健全农贸市场经营服务、食品安全、环境卫生、防疫管理、公共安全、诚信经营、投诉处理等制度，接受有关部门的指导和监督；
（二）在显著位置设置公示栏，公布开办者基本信息、服务项目、收费标准、管理制度、投诉举报电话等信息；
（三）规范设置商品分类经营区域和市场摊位，实行生熟分开、干湿分离；
（四）查验并留存场内经营者的证照信息，督促其亮证亮照经营；
（五）督促场内经营者使用合格计量器具，设置符合要求的复检计量器具供消费者免费使用；
（六）做好农贸市场基础设施的维护维修，保持基础设施完好，符合市场建设规范；
（七）规范农贸市场管理范围内车辆停放秩序，对违反规定停放车辆的行为予以劝阻、制止；
（八）发现制售假冒伪劣商品等违法行为，应当及时制止并向有关部门报告；
（九）与场内经营者签订书面合同，对经营内容、食品安全、公共卫生、公共安全、场内秩序等经营管理事项作出约定，并明确双方权利义务；
（十）法律、法规规定的其他义务。
-/

/- 农贸市场公示栏管理义务。开办者应在显著位置设置公示栏，公布基本信息、服务项目、收费标准、管理制度及投诉举报电话。 -/
def marketNoticeCompliant (prominent : Bool) (openerDetails : Bool) (services : Bool) (charges : Bool) (rules : Bool) (complaintsPhone : Bool) : Bool :=
  prominent && openerDetails && services && charges && rules && complaintsPhone

theorem marketNoticeCompliantRule (p i s c r : Bool) : marketNoticeCompliant p i s c r false = false := by simp [marketNoticeCompliant]

example : marketNoticeCompliant true true true true true true = true := by decide
example : marketNoticeCompliant true true true true true false = false := by decide

/- 原文
第十九条　农贸市场开办者应当履行下列食品安全管理义务：
（一）与场内经营者签订食用农产品质量安全协议，查验食用农产品产地证明、购货凭证或者合格证明文件等；对无法提供相关文件的食用农产品，须经抽样检验或者快速检测合格后方可入场销售，但是农民个人销售自产的少量食用农产品除外；
（二）建立场内经营者档案，如实记录其名称或者姓名、统一社会信用代码或者身份证号码、住所、食用农产品主要品种、进货渠道、产地、联系方式等，信息保存期限不得少于其停止销售后六个月；
（三）配备检验设备和检验人员，或者委托具有相关资质的食品检验机构，开展食用农产品抽样检验或者快速检测；
（四）配备专（兼）职食品安全管理人员、专业技术人员，明确场内经营者的食品安全管理责任，开展食品安全检查和组织食品安全知识培训；
（五）法律、法规规定的其他义务。
-/

/- 场内经营者档案保存期限。经营者停止销售后，开办者保存经营者档案信息至少六个月。 -/
def marketVendorRetentionCompliant (monthsAfterLastSale : Nat) : Bool :=
  decide (6 ≤ monthsAfterLastSale)

theorem marketVendorRetentionCompliantRule : marketVendorRetentionCompliant 6 = true := by decide

example : marketVendorRetentionCompliant 7 = true := by decide
example : marketVendorRetentionCompliant 5 = false := by decide

/- 原文
第二十二条　农贸市场开办者应当履行下列公共安全管理义务：
（一）按照标准配置完好有效的消防设施、器材，设置消防安全标志，确定消防安全管理人员，组织实施消防安全管理工作；
（二）制定安全生产和消防安全预案，定期组织消防检查、安全培训和应急演练；
（三）定期开展安全事故隐患排查治理，及时发现并消除事故隐患；
（四）按照规定安装符合技术标准的视频安防监控设施，并确保正常运行；
（五）法律、法规规定的其他义务。
-/

/- 市场开办者的隐患排查治理义务。开办者应定期开展安全事故隐患排查治理，及时发现并消除事故隐患，仅核对第三项。 -/
def marketInspectionCompliant (regularInspection : Bool) (promptDiscovery : Bool) (promptElimination : Bool) : Bool :=
  regularInspection && promptDiscovery && promptElimination

theorem marketInspectionCompliantRule (r d : Bool) : marketInspectionCompliant r d false = false := by simp [marketInspectionCompliant]

example : marketInspectionCompliant true true true = true := by decide
example : marketInspectionCompliant true true false = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市农贸市场管理条例»


/- 《来宾市农贸市场管理条例》
来宾市人民代表大会常务委员会 · 索引公布日 2024-04-15，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市农贸市场管理条例».Extra21

/- 原文
第二十一条　农贸市场开办者应当履行下列防疫管理义务：
（一）落实传染病疫情、重大动物疫病防控管理工作；
（二）做好防疫消毒和病媒生物防控工作，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
（三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规规定以及应急预案采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
（四）法律、法规规定的其他义务。
-/

/- 第（二）项人员指定与第（三）项调查配合。农贸市场开办者应指定人员负责病媒生物预防控制工作；发生所列疫情时，应配合有关部门开展流行病学调查 -/
def responsibleStaffAssigned (marketOperator assignedStaff : Bool) : Bool :=
  marketOperator && assignedStaff

theorem responsibleStaffAssigned_iff (marketOperator assignedStaff : Bool) :
    responsibleStaffAssigned marketOperator assignedStaff = true ↔
      marketOperator = true ∧ assignedStaff = true := by
  simp [responsibleStaffAssigned]

def outbreakInvestigationCooperationRequired
    (marketOperator majorEmergingSuddenInfectiousDisease animalOutbreak plantOutbreak : Bool) : Bool :=
  marketOperator && (majorEmergingSuddenInfectiousDisease || animalOutbreak || plantOutbreak)

theorem outbreakInvestigationCooperationRequired_iff (a b c d : Bool) :
    outbreakInvestigationCooperationRequired a b c d = true ↔
      a = true ∧ (b = true ∨ c = true ∨ d = true) := by
  simp [outbreakInvestigationCooperationRequired, Bool.or_eq_true, or_assoc]

example : responsibleStaffAssigned true true = true := by decide
example : responsibleStaffAssigned true false = false := by decide
example : outbreakInvestigationCooperationRequired true false false true = true := by decide
example : outbreakInvestigationCooperationRequired true false false false = false := by decide
example : outbreakInvestigationCooperationRequired false true false false = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市农贸市场管理条例».Extra21
