"""对首句中有明确主体和规范词的条文，登记义务或禁止的方向。"""
import hashlib
import json
import re

from articles import article, read_law

PREFIX = '行为规范'
CLAUSE = re.compile(r'^([^。，；：！？、]{2,38}?)(应当|不得|必须)([^。；：！？]{2,130})。')
ACTOR = re.compile(
    r'(?:政府|部门|单位|机关|经营者|管理者|所有者|管理人|申请人|当事人|组织|个人|公民|人员|机构|委员会|公司|企业|学校|'
    r'团体|协会|业主|村民|居民|成员|使用人|权人|职工|消费者|代表|经营户|法人|劳动者|服务商|管理局|经营人)$')
BAD_SUBJECT = re.compile(
    r'按照|应当|对于|必须|或者|可以|要求|督促|不得|有权|除外|规定|义务|依据|限制|责令|委托|鼓励|禁止|依照|承担|通知|'
    r'其中|除非|提出|责成|认为|建议|有关法律|由其|转交|告知|发现|报请|负责监督|下列|需要|责令|责成|经由|'
    r'^(?:在|凡|由|从|对|向|因|未经|依|当|如|无|经|为|受|按|根据|属于|取得|以及|违反|支持|建立|包括|保障|涉及|'
    r'有关事项|各类活动|开展|为了|不得|根据|县级以上地方各级)')
BAD_ACTION = re.compile(r'可以|应当|不得|必须|严禁|禁止|除外|另有规定|由其|下列|并非|既有|除法律|不适用|未按照|违反|罚款|但是|其他情形')
SKIP = re.compile(r'另有规定|但[是，]|除外|不适用|前款|可不|除非|武器|弹药|枪支|爆炸物|病原|毒株|菌株|实验室|军火|引爆|开火|安检设备|安防设施')


def extract(text):
    plain = re.sub(r'[\s\u200b\ufeff]', '', text.split('　', 1)[1])
    if SKIP.search(plain) or any(x in plain for x in ('/-', '-/', 'http', '```', '\ufffd')):
        return
    match = CLAUSE.match(plain)
    if not match:
        return
    who, mode, action = match.groups()
    if BAD_SUBJECT.search(who) or not ACTOR.search(who) or BAD_ACTION.search(action):
        return
    if not re.fullmatch(r'[一-龥（）《》]+', who):
        return
    if any(c in action for c in ('"', '\\', '*', '#', '>', '|', '`')) or action.startswith(('不应','为下列','在下列','不，')):
        return
    if mode=='不得' and action.startswith(('不','拒绝或者不','少于','超过','低于','高于')):
        return
    return who, mode, action


def marker(parts):
    return hashlib.sha256('｜'.join(parts).encode()).hexdigest()[:16]


INTRO = '''import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

'''


# 以版本和条号补充已核对的适用分支，沿用原登记和首句测试。
REVIEWED = {
    ('ff808181971b83ab01978c3c8653433b', 34): (
        'farmLand',
        '农业机械存放场库、维修保养车间等农业机械化基础设施用地，应当符合土地利用总体规划和城乡规划；未使用建筑材料硬化地面或者虽使用建筑材料但未破坏土地并易于复垦的，按照设施农业用地进行管理。',
        '仅判断相应用地是否符合按设施农业用地管理的本款条件。硬化指用建筑材料硬化地面。未硬化直接落入该分支，已硬化还须未破坏土地且易于复垦。两项规划合规性另核。',
        'inScope hardened landDamaged easyReclamation',
        'inScope && (!hardened || (!landDamaged && easyReclamation))',
        'inScope = true ∧ (hardened = false ∨ (landDamaged = false ∧ easyReclamation = true))',
        ['10001', '00000', '11000', '11011', '11110']),
    ('4028abcc61277793016127d7fe3416f7', 20): (
        'requiredShares',
        '企业应当设置集体股、职工个人股。社员个人股、社会法人股和其他种类股份的设置由企业章程规定，但不得违反国家法律、法规的有关规定。',
        '在本条例所指企业范围内，集体股和职工个人股须同时设置。其他种类股份不能替代这两类，章程与法律的关系另核。',
        'enterprise collective employeeShares',
        'enterprise && (collective && employeeShares)',
        'enterprise = true ∧ (collective = true ∧ employeeShares = true)',
        ['1111', '0110', '1010', '1100']),
    ('4028abcc612777930161286cc0fb2b22', 30): (
        'schoolExclusion',
        '学生违反管理制度的，学校应当予以批评教育，但不得责令学生转学、退学或者开除学生。',
        '仅核对学生违反管理制度时，学校责令转学、责令退学或开除中的任一禁止行为。批评教育义务另核。',
        'breach forcesTransfer forcesWithdrawal expels',
        'breach && (forcesTransfer || (forcesWithdrawal || expels))',
        'breach = true ∧ (forcesTransfer = true ∨ (forcesWithdrawal = true ∨ expels = true))',
        ['10011', '00010', '11001', '10000', '10101']),
    ('ff8081819c46fcc5019c518eb28e4d7d', 60): (
        'trainingSupportGap',
        '人力资源社会保障、教育部门以及乡镇人民政府、街道办事处公共就业服务机构应当为已经完成义务教育、但未能继续就学的未成年人，提供职业培训的信息，并为其参加培训提供帮助。',
        '主体限本句列举的部门或机构。未成年人完成义务教育但未能继续就学时，未提供培训信息或未提供参训帮助，均属于此处核对的缺项。',
        'coveredBody minor compulsoryComplete continuedStudy info help',
        'coveredBody && (minor && (compulsoryComplete && (!continuedStudy && (!info || !help))))',
        'coveredBody = true ∧ (minor = true ∧ (compulsoryComplete = true ∧ (continuedStudy = false ∧ (info = false ∨ help = false))))',
        ['1110001', '0110000', '1010000', '1100000', '1111000', '1110011', '1110110', '1110101']),
    ('ff8081818e750aac018ee4bd34a45efe', 54): (
        'partTimeGap',
        '生产经营规模较小的，可以不建立应急救援组织，但应当指定兼职的应急救援人员。',
        '对前文所列小规模单位，仅核对未指定兼职应急救援人员的情形。可以不建立应急救援组织不免除这项义务，规模由外部认定。',
        'coveredUnit smallScale assignedPartTime',
        'coveredUnit && (smallScale && !assignedPartTime)',
        'coveredUnit = true ∧ (smallScale = true ∧ assignedPartTime = false)',
        ['1101', '0100', '1000', '1110']),
    ('ff80818199e72aa4019a235994f76b52', 20): (
        'inspectionReportGap',
        '异地使用流动作业的特种设备的，使用单位可以向作业地特种设备检验机构申请定期检验，但应当将检验结果报该特种设备的使用登记机关。',
        '限异地使用流动作业特种设备、已在作业地接受定期检验且已有结果的情形。核对使用单位未将结果报使用登记机关的缺项，不把向作业地申请检验当作强制要求。',
        'mobile offSite locallyInspected resultAvailable reported',
        'mobile && (offSite && (locallyInspected && (resultAvailable && !reported)))',
        'mobile = true ∧ (offSite = true ∧ (locallyInspected = true ∧ (resultAvailable = true ∧ reported = false)))',
        ['111101', '011100', '101100', '110100', '111000', '111110']),
    ('ff8080816eb1afb8016ebb7a92d91215', 9): (
        'unlicensedDisposition',
        '未取得网络元素出租、出售业务许可的基础电信业务经营者为满足自身的传输需要，也可以在本市规划范围内按项目审批程序自建或与其他基础电信业务经营者联合建设电信基础设施，但不得从事网络元素的出租、出售。',
        '在末句规定的自用建设场景中，仅核对未取得相应业务许可的基础电信业务经营者出租或出售网络元素。建设条件另行核对。',
        'basicCarrier licensed leases sells',
        'basicCarrier && (!licensed && (leases || sells))',
        'basicCarrier = true ∧ (licensed = false ∧ (leases = true ∨ sells = true))',
        ['10011', '00010', '11010', '10101', '10000']),
    ('ff80818188c8b06b0188dcd599484874', 28): (
        'letterPrivacy',
        '对用户交寄的信件，必要时邮政企业可以要求用户开拆，进行验视，但不得检查信件内容。',
        '仅判断邮政企业对用户交寄的信件检查内容的禁止分支。信件是否由用户交寄、是否检查内容须分别确认。',
        'postalOperator submittedLetter inspectsContents',
        'postalOperator && (submittedLetter && inspectsContents)',
        'postalOperator = true ∧ (submittedLetter = true ∧ inspectsContents = true)',
        ['1111', '0110', '1010', '1100']),
    ('4028abcc61277793016127c99cb30a7a', 11): (
        'profitPurpose',
        '非基本公共文化服务项目可以按照价格管理相关规定，适当收取费用，但不得以营利为目的。',
        '仅核对非基本公共文化服务项目的营利目的禁令。收费事实本身不作为营利目的的认定依据。',
        'publicCulture basic forProfit',
        'publicCulture && (!basic && forProfit)',
        'publicCulture = true ∧ (basic = false ∧ forProfit = true)',
        ['1011', '0010', '1110', '1000']),
    ('ff808181927f09310194168303c658e2', 44): (
        'groundwaterContract',
        '地下水取水工程的施工单位不得承揽应当取得但未取得取水许可的地下水取水工程。',
        '仅核对施工单位承揽依法需要取水许可但未取得许可的地下水取水工程。无需许可的项目不命中此项禁令。',
        'coveredContractor acceptsWork permitRequired obtained',
        'coveredContractor && (acceptsWork && (permitRequired && !obtained))',
        'coveredContractor = true ∧ (acceptsWork = true ∧ (permitRequired = true ∧ obtained = false))',
        ['11101', '01100', '10100', '11000', '11110']),
    ('ff80818187aa33300187bb03311b48a8', 59): (
        'smallUnitStaffGap',
        '小型、微型企业等规模较小的生产经营单位可以不建立应急救援队伍，但应当指定兼职的应急救援人员，',
        '限第二款所指规模较小的生产经营单位。可以不建立队伍，仍须指定兼职人员，是否签订协议不替代这项要求。',
        'covered smallScale assignedPartTime',
        'covered && (smallScale && !assignedPartTime)',
        'covered = true ∧ (smallScale = true ∧ assignedPartTime = false)',
        ['1101', '0100', '1000', '1110']),
    ('ff8081817a332fe2017a36c0026c0348', 34): (
        'mobileInspectionGap',
        '异地使用流动作业的特种设备的，使用单位可以向作业地检验机构申请定期检验，但应当将检验结果报该特种设备的使用登记部门。',
        '限使用单位异地使用流动作业特种设备、已在作业地接受定期检验且已有结果的情形。核对未向使用登记部门报送检验结果，异地重新安装另核。',
        'mobile offSite locallyInspected resultAvailable reported',
        'mobile && (offSite && (locallyInspected && (resultAvailable && !reported)))',
        'mobile = true ∧ (offSite = true ∧ (locallyInspected = true ∧ (resultAvailable = true ∧ reported = false)))',
        ['111101', '011100', '101100', '110100', '111000', '111110']),
    ('2c90e5bb617a3f0f01618cc9bd0a029e', 16): (
        'drainageUpgrade',
        '新开发建设的区域，应当按照排水专项规划确定的建设时序，统筹安排排水设施与污水处理设施建设；未建或者已建但未达到有关标准的，应当按照年度改造计划进行改造，提高排水与污水处理能力。',
        '只取新开发建设区域内未建或者已建未达标的分支，判断是否触发按年度改造计划改造的义务。没有建成时不依赖达标输入。',
        'newArea built meetsStandards',
        'newArea && (!built || !meetsStandards)',
        'newArea = true ∧ (built = false ∨ meetsStandards = false)',
        ['1001', '0000', '1011', '1110', '1101']),
    ('4028abcc61277793016127d1013e10ac', 21): (
        'lakeWaterResponse',
        '玄武湖管理机构发现玄武湖水质异常的，应当及时告知有关行政主管部门，并配合治理。',
        '限玄武湖管理机构发现水质异常后的两项义务。及时告知有关行政主管部门与配合治理缺一即命中，定期监测职责另核。',
        'discoveredAbnormality notifiedPromptly helpedRemediation',
        'discoveredAbnormality && (!notifiedPromptly || !helpedRemediation)',
        'discoveredAbnormality = true ∧ (notifiedPromptly = false ∨ helpedRemediation = false)',
        ['1001', '0000', '1011', '1110', '1101']),
    ('4028abcc61277793016127f65b5736b2', 13): (
        'patentPay',
        '国有企业事业单位对职务发明创造的发明人、设计人和转化专利做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。',
        '只核对所列国有企业事业单位相应奖励和报酬的计入规则。支出计入当年工资总额、不受当年工资总额限制且不纳入工资总额基数，三项须同时成立。',
        'coveredStateUnit qualifyingExpense inAnnualPayroll subjectToCap inBase',
        'coveredStateUnit && (qualifyingExpense && (inAnnualPayroll && (!subjectToCap && !inBase)))',
        'coveredStateUnit = true ∧ (qualifyingExpense = true ∧ (inAnnualPayroll = true ∧ (subjectToCap = false ∧ inBase = false)))',
        ['111001', '011000', '101000', '110000', '111100', '111010']),
    ('ff8081819b697249019b9134da5a40a3', 34): (
        'publicDataLimit',
        '自然人、法人或者非法人组织利用依法获取的公共数据加工形成的数据产品和服务受法律保护，但不得危害国家安全和公共利益，不得损害他人的合法权益。',
        '仅核对本句所指公共数据产品和服务的限制。国家安全、公共利益、他人合法权益任一受损即命中，主体、来源和影响分别由外部认定。',
        'withinScope nationalHarm publicHarm rightsHarm',
        'withinScope && (nationalHarm || (publicHarm || rightsHarm))',
        'withinScope = true ∧ (nationalHarm = true ∨ (publicHarm = true ∨ rightsHarm = true))',
        ['10011', '00010', '11001', '10000', '10101']),
    ('ff80818199e72aa4019a14e6a3c845a1', 39): (
        'diligenceException',
        '因依法履行职责、义务被投诉，或者发生电信网络诈骗案件但有证据证明其已经尽职尽责的，不予追究责任。',
        '限条文所列单位及工作人员。因依法履职被投诉，或者发生电信网络诈骗案件且有证据证明已尽职尽责，均进入本款不予追责分支。未命中不推出应追责。',
        'coveredPerson lawfulDutyComplaint fraudCase proofOfDiligence',
        'coveredPerson && (lawfulDutyComplaint || (fraudCase && proofOfDiligence))',
        'coveredPerson = true ∧ (lawfulDutyComplaint = true ∨ (fraudCase = true ∧ proofOfDiligence = true))',
        ['10111', '00110', '11001', '10000', '10010', '10100']),
    ('ff80808175265dd401765ecc16536821', 38): (
        'communityParticipation',
        '驻在农村的机关、团体、部队、国有及国有控股企业、事业单位及其人员不参加村民委员会组织，但应当通过多种形式参与农村社区建设。',
        '只核对所列驻在农村的单位和人员未参与农村社区建设的情形，不参加村民委员会组织不能替代对参与社区建设事实的判断。',
        'listedParty basedInVillage tookPart',
        'listedParty && (basedInVillage && !tookPart)',
        'listedParty = true ∧ (basedInVillage = true ∧ tookPart = false)',
        ['1101', '0100', '1000', '1110']),
    ('ff8081818f19d3bc018f2cb95d233f37', 17): (
        'recordAccess',
        '因提供医疗服务和基本公共卫生服务需要，医疗卫生机构在履行保密义务的前提下，可以查阅居民电子健康档案信息，但不得泄露或者违法用于医疗服务和基本公共卫生服务以外的用途。',
        '只译本句允许查阅的条件。服务需要限原文规定的服务范围，履行保密义务须单独核实。查阅许可不推导出可向他人披露或另作使用。',
        'healthInstitution serviceNeed confidentialityMet',
        'healthInstitution && (serviceNeed && confidentialityMet)',
        'healthInstitution = true ∧ (serviceNeed = true ∧ confidentialityMet = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819b697220019b91f19ffe50b8', 50): (
        'healthDataLimit',
        '鼓励、支持自然人、法人和非法人组织利用依法获取的健康促进相关公共数据加工形成数据产品和服务，但不得危害国家安全和公共利益，不得损害他人的合法权益。',
        '限本条所述健康促进相关公共数据的利用场景，任一项禁止的损害即命中。鼓励和支持不能免除保护义务。',
        'withinScope nationalHarm publicHarm rightsHarm',
        'withinScope && (nationalHarm || (publicHarm || rightsHarm))',
        'withinScope = true ∧ (nationalHarm = true ∨ (publicHarm = true ∨ rightsHarm = true))',
        ['10011', '00010', '11001', '10000', '10101']),
    ('4028abcc612777930161281add3b5bea', 34): (
        'farmlandInputs',
        '禁止将未经无害化处理或者虽经处理但不符合国家有关规定要求的污泥以及其他有机废弃物作为肥料直接施入农田，',
        '仅核对所列物质直接作为肥料施入农田的禁令。未按原文处理，或者已经处理但不符合规定，任一即命中。专业判断由外部给定。',
        'coveredWaste directAsFertilizer treated meetsRequirements',
        'coveredWaste && (directAsFertilizer && (!treated || !meetsRequirements))',
        'coveredWaste = true ∧ (directAsFertilizer = true ∧ (treated = false ∨ meetsRequirements = false))',
        ['11001', '01000', '10000', '11011', '11110', '11101']),
    ('ff8081817cbadfae017ccb1d393150b6', 43): (
        'heritageTrade',
        '文物的销售由依法批准设立的文物商店经营；文物的拍卖由依法取得文物拍卖许可证的拍卖企业经营。其他单位或者个人不得从事文物的销售和拍卖活动。',
        '在文物销售、拍卖活动范围内，分别核对依法批准设立的文物商店与依法取得文物拍卖许可证的拍卖企业。具备一种资格不能替代另一种。',
        'sale approvedStore auction licensedAuctioneer',
        '(sale && !approvedStore) || (auction && !licensedAuctioneer)',
        '(sale = true ∧ approvedStore = false) ∨ (auction = true ∧ licensedAuctioneer = false)',
        ['10001', '00000', '11000', '00101', '00110']),
    ('4028abcc612777930161281b06285c18', 15): (
        'archivesApproval',
        '非国家所有，但对国家和社会具有保存价值的档案或者应当保密的档案及其复制件，档案所有者向境内综合档案馆和专门档案馆以外的单位或者个人出卖的，必须经市、县（市、区）档案行政管理部门批准。',
        '限非国家所有档案及复制件，保存价值或保密条件符合其一，所有人向境内综合档案馆和专门档案馆以外的主体出卖，核对是否欠缺指定机关批准。其他禁令另核。',
        'notStateOwned preservationValue confidential ownerSale outsideArchives approved',
        'notStateOwned && ((preservationValue || confidential) && (ownerSale && (outsideArchives && !approved)))',
        'notStateOwned = true ∧ ((preservationValue = true ∨ confidential = true) ∧ (ownerSale = true ∧ (outsideArchives = true ∧ approved = false)))',
        ['1011101', '0011100', '1101101', '1001100', '1010100', '1011000', '1011110']),
    ('ff808181987f0d79019888d4a0f04fd5', 50): (
        'propertyCoordination',
        '已投入使用但未配建物业服务用房的，建设单位或者产权单位应当通过提供其他用房、等值资金等方式提供。建设单位和产权单位已不存在的，由县（市、区）人民政府协调解决。',
        '限已投入使用但未配建物业服务用房的情形。建设单位和产权单位均已不存在时，进入县（市、区）人民政府协调解决分支。',
        'occupied equipped developerExists ownerUnitExists',
        'occupied && (!equipped && (!developerExists && !ownerUnitExists))',
        'occupied = true ∧ (equipped = false ∧ (developerExists = false ∧ ownerUnitExists = false))',
        ['10001', '00000', '11000', '10100', '10010']),
    ('4028abcc612777930161280ca8784d22', 29): (
        'innovationCatalogue',
        '市科技行政管理部门应当将符合条件的示范区创新创业主体的创新产品纳入本市自主创新产品目录，推荐示范区创新创业主体的创新产品纳入国家自主创新产品目录。',
        '对符合条件的示范区主体创新产品，分别核对市科技部门是否列入市目录、是否向国家目录推荐。任一缺项即命中，推荐不要求最终入选。',
        'qualified localListed recommended',
        'qualified && (!localListed || !recommended)',
        'qualified = true ∧ (localListed = false ∨ recommended = false)',
        ['1001', '0000', '1011', '1110', '1101']),
    ('4028abcc612777930161280ca8784d22', 42): (
        'districtRecognition',
        '市人民政府应当对在示范区创新创业、为示范区建设做出突出贡献的人员给予表彰和奖励。',
        '限在示范区创新创业并对建设作出突出贡献的人员，核对市政府表彰和奖励的缺项。',
        'districtInnovator outstanding recognized rewarded',
        'districtInnovator && (outstanding && (!recognized || !rewarded))',
        'districtInnovator = true ∧ (outstanding = true ∧ (recognized = false ∨ rewarded = false))',
        ['11001', '01000', '10000', '11011', '11110', '11101']),
    ('4028abcc612777930161280ca8784d22', 46): (
        'projectFinance',
        '政府有关行政管理部门应当支持商业银行、担保机构、保险机构为示范区内的中小企业投标承担国家和地方人民政府立项的重大建设工程提供优惠、便捷的金融服务，对由此产生的相关费用，给予一定比例的补贴或者其他资金支持。',
        '限示范区中小企业投标所列重大建设工程并产生相关费用的情形，核对是否支持优惠便捷金融服务，并对相关费用给予比例补贴或其他资金支持。任一义务缺失即命中。',
        'coveredBidder coveredProject supportsService subsidizesCosts otherFunding',
        'coveredBidder && (coveredProject && (!supportsService || (!subsidizesCosts && !otherFunding)))',
        'coveredBidder = true ∧ (coveredProject = true ∧ (supportsService = false ∨ (subsidizesCosts = false ∧ otherFunding = false)))',
        ['110001', '010000', '100000', '110011', '111010', '111001', '111100']),
    ('4028abcc612777930161280ca8784d22', 51): (
        'jointLandReview',
        '示范区管理机构应当会同市人民政府有关行政管理部门、有关区县人民政府，建立对企业使用示范区建设用地的联审机制，制定示范区的产业目录和项目入驻标准、程序，统筹企业、项目的进入、调整和迁出。',
        '仅核对示范区管理机构会同市有关部门和有关区县政府建立企业用地联审机制，入驻规范另核。',
        'cityDepartments districtGovernments jointReview',
        'cityDepartments && (districtGovernments && jointReview)',
        'cityDepartments = true ∧ (districtGovernments = true ∧ jointReview = true)',
        ['1111', '0110', '1010', '1100']),
    ('4028abcc612777930161280ca8784d22', 58): (
        'districtIndex',
        '市统计行政管理部门应当设立示范区统计机构，建立并完善符合示范区发展特点的统计指标体系，负责组织实施统计调查，对示范区建设情况进行监测、分析、预警和评价，组织编制并定期发布中关村指数。',
        '仅核对市统计部门组织编制中关村指数并定期发布，两项分别判断。',
        'organizedCompilation regularPublication',
        'organizedCompilation && regularPublication',
        'organizedCompilation = true ∧ regularPublication = true',
        ['111', '010', '100']),
    ('4028abcc612777930161280ca8784d22', 63): (
        'approvalProcess',
        '市人民政府应当通过划分管理权限、简化管理程序、直接委托等方式，推进核心区行政审批改革。核心区所在地的区人民政府应当采取统一办理、联合办理、集中办理等方式，优化审批流程，减化审批环节。',
        '只核对核心区所在地的区政府优化审批流程、减化审批环节两项要求。办理方式的列举不作为必须同时采用的条件。',
        'coreDistrict workflowOptimized stepsReduced',
        'coreDistrict && (workflowOptimized && stepsReduced)',
        'coreDistrict = true ∧ (workflowOptimized = true ∧ stepsReduced = true)',
        ['1111', '0110', '1010', '1100']),
    ('4028abcc612777930161280ca8784d22', 64): (
        'districtIncentives',
        '核心区所在地的区人民政府应当根据示范区发展规划纲要和核心区的实际需要，研究制定和实施有利于组织和个人在核心区创新创业的政策和措施。',
        '对核心区所在区政府，核对兼顾规划纲要和实际需要、研究制定并实施创新创业政策措施。',
        'planningOutline localNeeds formulated implemented',
        'planningOutline && (localNeeds && (formulated && implemented))',
        'planningOutline = true ∧ (localNeeds = true ∧ (formulated = true ∧ implemented = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('4028abcc612777930161280ca8784d22', 65): (
        'resourceAllocation',
        '核心区所在地的区人民政府应当根据示范区发展规划纲要，通过规划实施、环境建设、业态调整等方式，推动核心区的土地、资金、人才、技术等资源的统筹配置，吸引创新要素在核心区聚集，建设高端产业集群。',
        '限核心区资源配置职责，核对区政府依据规划纲要推动土地、资金、人才和技术统筹配置。其他资源未穷举。',
        'usesOutline land funds talent technology',
        'usesOutline && (land && (funds && (talent && technology)))',
        'usesOutline = true ∧ (land = true ∧ (funds = true ∧ (talent = true ∧ technology = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff808181971b83ab01977ccc43836f4b', 13): (
        'axisPlanAmendment',
        '市文物部门应当组织编制北京中轴线保护管理规划，经市人民政府批准后公布实施。经依法批准的北京中轴线保护管理规划，是北京中轴线保护和管理的依据，未经法定程序不得修改；确需修改的，应当按照原审批程序报批。',
        '限已经依法批准的中轴线保护管理规划，核对未履行法定程序即修改的禁令，是否按照原审批程序办理由外部确认。',
        'approvedPlan amended statutoryProcedure',
        'approvedPlan && (amended && !statutoryProcedure)',
        'approvedPlan = true ∧ (amended = true ∧ statutoryProcedure = false)',
        ['1101', '0100', '1000', '1110']),
    ('ff808181971b83ab01977ccc43836f4b', 15): (
        'axisMonitoring',
        '市文物部门应当定期对北京中轴线保护管理规划的执行情况，以及北京中轴线保护、管理、展示、宣传等情况进行全面监测。',
        '核对市文物部门定期全面监测规划执行以及保护、管理、展示、宣传等明列事项，未列事项另核。',
        'periodic implementation protection management exhibition outreach',
        'periodic && (implementation && (protection && (management && (exhibition && outreach))))',
        'periodic = true ∧ (implementation = true ∧ (protection = true ∧ (management = true ∧ (exhibition = true ∧ outreach = true))))',
        ['1111111', '0111110', '1011110', '1101110', '1110110', '1111010', '1111100']),
    ('ff808181971b83ab01977ccc43836f4b', 27): (
        'axisVolunteers',
        '市文物部门应当建立北京中轴线保护志愿者工作制度，开展志愿者的组织、指导和培训工作。',
        '对市文物部门，分别核对建立志愿者制度以及组织、指导、培训三项工作。',
        'system organizing guidance training',
        'system && (organizing && (guidance && training))',
        'system = true ∧ (organizing = true ∧ (guidance = true ∧ training = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181971b83ab01977ccc43836f4b', 29): (
        'axisFacilities',
        '市人民政府和保护对象所在地的区人民政府应当统筹协调北京中轴线保护与城市发展、民生改善的关系，按照相关规划的要求，完善基础设施、公共服务设施，改善人居环境，促进遗产保护共治、成果共享。',
        '只译市政府或保护对象所在地的区政府按规划完善基础设施、公共服务设施两项要求，按单个政府核对。',
        'cityGovernment localDistrict followsPlan infrastructure publicFacilities',
        '(cityGovernment || localDistrict) && (followsPlan && (infrastructure && publicFacilities))',
        '(cityGovernment = true ∨ localDistrict = true) ∧ (followsPlan = true ∧ (infrastructure = true ∧ publicFacilities = true))',
        ['101111', '001110', '011111', '010110', '011010', '011100']),
    ('ff80808177e75f8801786859faa717f1', 20): (
        'heritageSurvey',
        '区人民政府应当按照北京历史文化名城保护委员会的年度工作计划，对历史建筑和革命史迹，历史文化街区、名镇、名村和传统村落，历史河湖水系，传统胡同，历史街巷，历史名园等保护对象组织开展普查工作。',
        '限所列保护对象，核对区政府未按保护委员会年度工作计划组织普查的情形。是否符合该计划单独确认。',
        'listedObject annualSchedule surveyed',
        'listedObject && (!annualSchedule || !surveyed)',
        'listedObject = true ∧ (annualSchedule = false ∨ surveyed = false)',
        ['1001', '0000', '1011', '1110', '1101']),
    ('ff80808177e75f8801786859faa717f1', 31): (
        'implementationPlan',
        '市规划和自然资源主管部门应当会同相关部门根据保护规划编制历史文化街区、名镇、名村、传统村落和成片传统平房区、特色地区内建设项目的规划综合实施方案。规划综合实施方案应当包含建设工程设计要求、土地权属、规划指标、市政以及交通条件、实施时序、功能业态、风貌管控、投资主体和工程定额、保护更新模式、房源保障等内容。',
        '从综合实施方案明列内容中核对设计要求、土地权属、规划指标、实施时序、投资主体和房源保障六项，其他内容另核。',
        'design landTitle indicators sequence financingParty housing',
        'design && (landTitle && (indicators && (sequence && (financingParty && housing))))',
        'design = true ∧ (landTitle = true ∧ (indicators = true ∧ (sequence = true ∧ (financingParty = true ∧ housing = true))))',
        ['1111111', '0111110', '1011110', '1101110', '1110110', '1111010', '1111100']),
    ('ff80808177e75f8801786859faa717f1', 46): (
        'heritageGuide',
        '市规划和自然资源主管部门应当会同市住房和城乡建设、农业农村、文物、经济信息化等主管部门编制历史建筑保护图则。保护图则主要包括基本信息、历史价值、风貌特色、保护范围、保护建议等内容。',
        '仅核对保护图则列明的基本信息、历史价值、风貌特色、保护范围和建议是否齐备。未列其他内容不作排除。',
        'basicInfo history character extent recommendations',
        'basicInfo && (history && (character && (extent && recommendations)))',
        'basicInfo = true ∧ (history = true ∧ (character = true ∧ (extent = true ∧ recommendations = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff80808177e75f8801786859faa717f1', 49): (
        'historicBuildingBan',
        '任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。',
        '限历史建筑，损坏、擅自迁移或擅自拆除任一即命中首句。迁移与拆除的授权状态分别核对。',
        'historic damage unauthorizedMove unauthorizedDemolition',
        'historic && (damage || (unauthorizedMove || unauthorizedDemolition))',
        'historic = true ∧ (damage = true ∨ (unauthorizedMove = true ∨ unauthorizedDemolition = true))',
        ['10011', '00010', '11001', '10000', '10101']),
    ('ff80808177e75f8801786859faa717f1', 52): (
        'heritageSigns',
        '区人民政府应当自市人民政府公布保护名录之日起六个月内，在保护对象主要出入口等具有标志意义的地点设置保护标志。',
        '以市政府公布保护名录之日为起点，核对区政府是否设置标志、是否在六个月内、是否位于具有标志意义的地点。按日历月计算的期限由外部给定。',
        'district installed bySixMonths landmark',
        'district && (!installed || (!bySixMonths || !landmark))',
        'district = true ∧ (installed = false ∨ (bySixMonths = false ∨ landmark = false))',
        ['10001', '00000', '10111', '11110', '11011', '11101']),
    ('ff80808177e75f8801786859faa717f1', 59): (
        'relocationPlans',
        '市人民政府应当组织编制保护对象腾退规划和实施计划，做好与非首都功能疏解计划的衔接。',
        '对市政府组织编制腾退规划和实施计划、衔接非首都功能疏解计划分别核对。',
        'relocationPlan implementationSchedule linkedToDecentralization',
        'relocationPlan && (implementationSchedule && linkedToDecentralization)',
        'relocationPlan = true ∧ (implementationSchedule = true ∧ linkedToDecentralization = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff80808177e75f8801786859faa717f1', 62): (
        'publicHousingRepair',
        '公房管理机构应当按照风貌保护要求，对受托管理、申请腾退的直管公房进行保护性修缮，逐步恢复原有院落格局，完善市政基础设施，合理使用腾退空间。',
        '限受托管理且申请腾退的直管公房，核对管理机构欠缺保护性修缮或修缮不符合风貌要求的分支。',
        'directHousing entrusted application protectiveRepair styleCompliant',
        'directHousing && (entrusted && (application && (!protectiveRepair || !styleCompliant)))',
        'directHousing = true ∧ (entrusted = true ∧ (application = true ∧ (protectiveRepair = false ∨ styleCompliant = false)))',
        ['111001', '011000', '101000', '110000', '111011', '111110', '111101']),
    ('ff8081818d6d7003018d71e96fbb09bb', 14): (
        'innovationPlan',
        '市人民政府应当编制北京国际科技创新中心建设规划，明确北京国际科技创新中心建设的空间布局、阶段目标、重大任务、工作措施。',
        '核对市级科技创新中心建设规划是否明确空间布局、阶段目标、重大任务和工作措施。',
        'layout milestones tasks measures',
        'layout && (milestones && (tasks && measures))',
        'layout = true ∧ (milestones = true ∧ (tasks = true ∧ measures = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 19): (
        'researchPolicy',
        '市人民政府及其有关部门应当规划部署基础研究，发挥基础研究对科技创新的源头供给和引领作用，推动自由探索与目标导向有机结合，系统布局基础研究重点领域，推进战略导向的体系化基础研究、前沿导向的探索性基础研究、市场导向的应用性基础研究。',
        '仅核对市政府及有关部门规划部署基础研究并推动自由探索与目标导向结合，不把研究成效当作履职事实。',
        'planned deployed freeExploration goalOrientation combined',
        'planned && (deployed && (freeExploration && (goalOrientation && combined)))',
        'planned = true ∧ (deployed = true ∧ (freeExploration = true ∧ (goalOrientation = true ∧ combined = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 26): (
        'technologyService',
        '科技服务机构应当遵守行业规范，强化诚信管理，优化服务流程和服务环境，在科技成果筛选、市场化评估、融资服务、成果推介等方面发挥作用。',
        '核对科技服务机构遵守行业规范、强化诚信管理、优化服务流程和服务环境四项职责。',
        'followsStandards integrity process environment',
        'followsStandards && (integrity && (process && environment))',
        'followsStandards = true ∧ (integrity = true ∧ (process = true ∧ environment = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 28): (
        'scienceFunding',
        '市人民政府应当加大对基础研究的财政支持力度，完善基础研究的稳定支持机制，建立稳定性经费与竞争性经费相结合的投入机制，健全基础研究多元化投入机制，逐步提高基础研究经费占全社会研发经费比重。',
        '只核对基础研究经费投入机制中稳定性与竞争性经费相结合、投入多元化的要求，比例变化另核。',
        'stableFunds competitiveFunds combinedFunding diversified',
        'stableFunds && (competitiveFunds && (combinedFunding && diversified))',
        'stableFunds = true ∧ (competitiveFunds = true ∧ (combinedFunding = true ∧ diversified = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 31): (
        'researchEvaluation',
        '市科学技术部门应当会同有关部门完善政府、社会组织、企业、投融资机构等共同参与的科技成果多元评价体系，以科技创新质量、贡献、绩效为导向，对基础研究成果、应用研究成果、技术开发和产业化成果实行分类评价。',
        '四个输入分别表示对基础研究、应用研究、技术开发、产业化成果是否实行分类评价，评价导向另核。',
        'basicResearch appliedResearch development industrialization',
        'basicResearch && (appliedResearch && (development && industrialization))',
        'basicResearch = true ∧ (appliedResearch = true ∧ (development = true ∧ industrialization = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 35): (
        'scenarioCalls',
        '市人民政府应当建立应用场景建设统筹协调机制，加强应用场景布局，定期发布应用场景建设需求清单，向社会征集应用场景解决方案，为技术创新应用提供场景条件。',
        '核对市政府建立应用场景协调机制、定期发布需求清单和向社会征集解决方案三项职责。',
        'coordination regularList openSolicitation',
        'coordination && (regularList && openSolicitation)',
        'coordination = true ∧ (regularList = true ∧ openSolicitation = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 36): (
        'technologyMarket',
        '市科学技术等有关部门应当制定促进技术市场发展的政策措施，完善技术交易服务体系，建立技术交易规范，促进科技成果应用与推广。',
        '核对市科学技术等部门制定政策措施、完善技术交易服务体系、建立交易规范三项职责。',
        'policies services tradingRules',
        'policies && (services && tradingRules)',
        'policies = true ∧ (services = true ∧ tradingRules = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 45): (
        'youngResearchers',
        '市人才工作部门应当会同科学技术、人力资源和社会保障等部门建立青年科技人才长期稳定支持和接力培养机制，提高其参与或者主持科技项目的比例，支持其开展国际科技交流合作。',
        '只核对市人才工作部门会同相关部门建立长期稳定支持、接力培养机制并支持国际交流合作。参与和主持项目的比例另核。',
        'longTermSupport successiveTraining internationalExchange',
        'longTermSupport && (successiveTraining && internationalExchange)',
        'longTermSupport = true ∧ (successiveTraining = true ∧ internationalExchange = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 49): (
        'researchSpending',
        '市人民政府应当加大财政性资金投入，统筹科技创新全过程，保持财政用于科学技术经费的增长幅度高于财政经常性收入的增长幅度。',
        '分别核对加大财政投入、统筹科技创新全过程和科技经费增幅严格高于财政经常性收入增幅。两个增幅均以同期间、同口径、同一精度的有符号整数输入，持平不满足。',
        'increasedInput coordinated higherGrowth',
        'increasedInput && (coordinated && higherGrowth)',
        'increasedInput = true ∧ (coordinated = true ∧ higherGrowth = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081818d6d7003018d71e96fbb09bb', 61): (
        'ethicsCoordination',
        '市科学技术部门应当会同教育、卫生健康、经济和信息化等部门健全科技伦理工作协调机制，完善科技伦理管理制度。',
        '只核对市科学技术部门会同有关部门健全科技伦理协调机制、完善科技伦理管理制度。',
        'jointAction coordination rules',
        'jointAction && (coordination && rules)',
        'jointAction = true ∧ (coordination = true ∧ rules = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff808181971b89730197d4627e80563e', 4): (
        'patentPlanning',
        '市和区人民政府应当按照首都知识产权战略制定专利保护和促进规划，将专利工作纳入国民经济和社会发展规划并组织实施，保障专利事业发展需要的经费和投入，加强体制机制创新和政策环境建设，建立和完善专利发展评价指标，提升社会的专利创造、运用、保护和管理能力。',
        '按单个市或区政府核对依据首都知识产权战略制定专利规划、纳入国民经济和社会发展规划并组织实施三项要求。',
        'city district followsStrategy patentPlan developmentPlan organizedExecution',
        '(city || district) && (followsStrategy && (patentPlan && (developmentPlan && organizedExecution)))',
        '(city = true ∨ district = true) ∧ (followsStrategy = true ∧ (patentPlan = true ∧ (developmentPlan = true ∧ organizedExecution = true)))',
        ['1011111', '0011110', '0111111', '0101110', '0110110', '0111010', '0111100']),
    ('ff808181971b89730197d4627e80563e', 6): (
        'patentManagement',
        '市和区人民政府有关部门应当指导企业、事业单位开展专利工作，引导企业、事业单位建立健全专利管理体系和管理制度。',
        '按单个企业或事业单位核对有关部门指导其开展专利工作并引导建立管理体系和制度。引导不等于已实际建成。',
        'enterprise institution guided encouragedSystem encouragedRules',
        '(enterprise || institution) && (guided && (encouragedSystem && encouragedRules))',
        '(enterprise = true ∨ institution = true) ∧ (guided = true ∧ (encouragedSystem = true ∧ encouragedRules = true))',
        ['101111', '001110', '011111', '010110', '011010', '011100']),
    ('ff808181971b89730197d4627e80563e', 7): (
        'patentEducation',
        '市和区人民政府有关部门及有关单位应当加强专利宣传教育，在法制宣传教育计划和公务员培训体系中纳入专利知识的内容，加强对企业、事业单位人员的培训，鼓励高等院校开设专利课程，提高全社会的专利意识，营造专利保护和促进的良好环境。',
        '只核对法制宣传教育计划和公务员培训体系均纳入专利知识，并加强对企业事业单位人员的培训。',
        'legalEducation civilServiceTraining businessTraining',
        'legalEducation && (civilServiceTraining && businessTraining)',
        'legalEducation = true ∧ (civilServiceTraining = true ∧ businessTraining = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff808181971b89730197d4627e80563e', 8): (
        'patentReporting',
        '市和区人民政府有关部门应当加强对专利信息发布、新闻报道工作的组织、协调，对重大专利事件新闻报道和舆情进行收集、分析、通报。',
        '按重大专利事件的单项报道或舆情，核对收集、分析、通报三项工作。其他宣传职责另核。',
        'majorEvent news publicOpinion collected analysed circulated',
        'majorEvent && ((news || publicOpinion) && (collected && (analysed && circulated)))',
        'majorEvent = true ∧ ((news = true ∨ publicOpinion = true) ∧ (collected = true ∧ (analysed = true ∧ circulated = true)))',
        ['1011111', '0011110', '1101111', '1001110', '1010110', '1011010', '1011100']),
    ('ff808181971b89730197d4627e80563e', 21): (
        'priorityPatentHelp',
        '本市知识产权维权援助机构应当积极开展专利维权援助工作，重点援助、扶持困难人员和中小企业，实现维权援助的公益化、专业化、规范化。',
        '对困难人员或中小企业单独核对专利维权援助机构是否给予重点援助和扶持，不排除其他对象获得援助。',
        'personInDifficulty smallBusiness priorityHelp supported',
        '(personInDifficulty || smallBusiness) && (priorityHelp && supported)',
        '(personInDifficulty = true ∨ smallBusiness = true) ∧ (priorityHelp = true ∧ supported = true)',
        ['10111', '00110', '01111', '01010', '01100']),
    ('ff808181971b89730197d4627e80563e', 22): (
        'overseasPatentHelp',
        '市专利管理及相关部门应当指导企业、行业协会建立专利海外援助机制，鼓励行业协会、服务机构为企业提供应对海外专利纠纷、争端和突发事件的服务。',
        '只核对引导企业和行业协会建立海外援助机制，鼓励协会及服务机构为企业提供应对服务。实际服务结果另核。',
        'guidedEnterprises guidedAssociations encouragedAssociations encouragedProviders',
        'guidedEnterprises && (guidedAssociations && (encouragedAssociations && encouragedProviders))',
        'guidedEnterprises = true ∧ (guidedAssociations = true ∧ (encouragedAssociations = true ∧ encouragedProviders = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181971b89730197d4627e80563e', 39): (
        'patentRewardForms',
        '被授予专利权的单位应当按照规定和约定给予职务发明创造的发明人、设计人以及对专利的实施、转让、许可做出实质贡献的专利管理、技术转移人员奖金和报酬。奖金和报酬可以现金、股权、期权、分红或者当事人约定的其他形式给付。',
        '判断单项奖金报酬给付形式是否属于列明四类之一，或属于当事人已约定的其他形式。数额、时间和给付对象另核。',
        'cash equity options dividends otherForm agreed',
        'cash || (equity || (options || (dividends || (otherForm && agreed))))',
        'cash = true ∨ (equity = true ∨ (options = true ∨ (dividends = true ∨ (otherForm = true ∧ agreed = true))))',
        ['1000001', '0000000', '0100001', '0010001', '0001001', '0000111', '0000010', '0000100']),
    ('ff808181971b89730197d4627e80563e', 46): (
        'patentAssociation',
        '本市有关行业协会应当开展专利知识的宣传和培训，增强会员专利意识，规范会员行为，指导支持会员建立专利联盟和专利池，为会员提供专利信息咨询、预警、维权援助等服务。',
        '只核对行业协会开展专利宣传和培训，并向会员提供咨询、预警、维权援助三类服务。',
        'outreach training advice alert rightsSupport',
        'outreach && (training && (advice && (alert && rightsSupport)))',
        'outreach = true ∧ (training = true ∧ (advice = true ∧ (alert = true ∧ rightsSupport = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff80808176f4df370176fe718eb40c3b', 26): (
        'herbalSupervision',
        '市药品监督管理部门应当会同中医药、农业农村等部门加强中药材质量监督管理，支持和引导药品生产企业、中药材经营者等应用大数据、区块链等新技术开展中药材流通追溯。',
        '仅核对市药品监管部门会同有关部门加强质量监管、支持和引导流通追溯，不判断具体技术。',
        'jointSupervision supportsTraceability guidesTraceability',
        'jointSupervision && (supportsTraceability && guidesTraceability)',
        'jointSupervision = true ∧ (supportsTraceability = true ∧ guidesTraceability = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff80808176f4df370176fe718eb40c3b', 27): (
        'herbalQuality',
        '市药品监督管理部门应当完善中药饮片质量检验制度，推动建立中药饮片生产、流通、使用全链条的质量控制体系。',
        '限监管职责，核对完善检验制度，以及推动建立覆盖生产、流通、使用三个环节的质量控制体系。',
        'inspectionSystem production distribution useStage',
        'inspectionSystem && (production && (distribution && useStage))',
        'inspectionSystem = true ∧ (production = true ∧ (distribution = true ∧ useStage = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff80808176f4df370176fe718eb40c3b', 32): (
        'educationContinuity',
        '市人民政府应当制定中医药人才教育发展规划，建立健全中医药学校教育、毕业后教育、继续教育有机衔接，师承教育贯穿始终的中医药人才培养体系。',
        '核对教育发展规划、学校与毕业后教育衔接、毕业后与继续教育衔接、师承教育贯穿四个方面。',
        'plan schoolToGraduate graduateToContinuing mentorship',
        'plan && (schoolToGraduate && (graduateToContinuing && mentorship))',
        'plan = true ∧ (schoolToGraduate = true ∧ (graduateToContinuing = true ∧ mentorship = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff80808176f4df370176fe718eb40c3b', 37): (
        'clinicalTitle',
        '市人民政府应当完善中西医结合教育的政策措施，鼓励临床类别医师及其他学科人员学习、研究中医药，培养高层次中西医结合人才。临床类别医师按照国家和本市有关规定通过考核的，可以参加中西医结合职称评聘。',
        '限临床类别医师，按国家和本市有关规定通过考核时可参加中西医结合职称评聘，不推断评聘结果。',
        'clinicalPhysician nationalRequirements municipalRequirements passed',
        'clinicalPhysician && (nationalRequirements && (municipalRequirements && passed))',
        'clinicalPhysician = true ∧ (nationalRequirements = true ∧ (municipalRequirements = true ∧ passed = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff80808176f4df370176fe718eb40c3b', 44): (
        'researchAdministration',
        '市科技部门应当会同卫生健康、中医药等部门建立中医药科研规划和管理机制，建立健全符合中医药特点的科学研究组织、验收和评价体系，支持开展中医药理论研究，重大疑难疾病、急危重症和新发突发传染病等临床研究，以及中药新药、现代中医器械和中药制药设备研发。',
        '只核对市科技部门会同相关部门建立科研规划和管理机制，健全组织、验收、评价体系。研究内容另核。',
        'jointPlanning management organization acceptance evaluation',
        'jointPlanning && (management && (organization && (acceptance && evaluation)))',
        'jointPlanning = true ∧ (management = true ∧ (organization = true ∧ (acceptance = true ∧ evaluation = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff80808176f4df370176fe718eb40c3b', 45): (
        'researchResources',
        '市中医药主管部门应当会同相关部门建设和完善中医药科技管理平台，汇集中医药科研课题和成果资源，组织中医药科技成果推介。',
        '限市中医药主管部门的职责，核对会同相关部门建设完善平台、汇集课题和成果资源、组织成果推介。',
        'platform projects results presentation',
        'platform && (projects && (results && presentation))',
        'platform = true ∧ (projects = true ∧ (results = true ∧ presentation = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff80808176f4df370176fe718eb40c3b', 48): (
        'deviceInnovation',
        '市药品监督管理部门应当会同中医药、科技、经济和信息化等部门促进中医医疗器械科技创新，鼓励研发具有中医特色的诊疗设备和康复器械。',
        '核对市药品监管部门会同有关部门促进创新并鼓励两类器械研发。鼓励行为不要求已取得研发成果。',
        'jointPromotion encouragesDiagnosis encouragesRehabilitation',
        'jointPromotion && (encouragesDiagnosis && encouragesRehabilitation)',
        'jointPromotion = true ∧ (encouragesDiagnosis = true ∧ encouragesRehabilitation = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff80808176f4df370176fe718eb40c3b', 51): (
        'industryStatistics',
        '市中医药主管部门应当会同卫生健康、药品监督管理、统计、经济和信息化等部门建立中医药产业统计监测体系，完善中医药产业统计制度，加强对中医药产业发展水平的监测。',
        '仅核对有关部门建立统计监测体系、完善统计制度、加强产业发展水平监测三项职责。',
        'monitoringSystem statisticsRules developmentMonitoring',
        'monitoringSystem && (statisticsRules && developmentMonitoring)',
        'monitoringSystem = true ∧ (statisticsRules = true ∧ developmentMonitoring = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff808181971b83ab0197d45c36740e25', 6): (
        'schoolInsurance',
        '市和区教育部门应当组织学校投保校方责任保险及附加无过失责任保险。保险费用由学校举办者承担。',
        '前两项为教育部门组织学校投保校方责任保险与附加无过失责任保险，第三项为学校举办者承担费用。按不同主体分别给定。',
        'organizedLiability organizedNoFault sponsorPays',
        'organizedLiability && (organizedNoFault && sponsorPays)',
        'organizedLiability = true ∧ (organizedNoFault = true ∧ sponsorPays = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff808181971b83ab0197d45c36740e25', 7): (
        'schoolSafetyRules',
        '教育部门应当制定学校安全工作和事故预防的管理规范，并组织实施和检查。',
        '核对教育部门制定安全工作和事故预防两方面的规范，并组织实施、检查。',
        'managementRules preventionRules implements inspects',
        'managementRules && (preventionRules && (implements && inspects))',
        'managementRules = true ∧ (preventionRules = true ∧ (implements = true ∧ inspects = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181971b83ab0197d45c36740e25', 8): (
        'schoolHygiene',
        '卫生健康部门应当对学校的教育教学设施、教学用具、食品和饮用水的卫生状况依法进行监督和检查，指导学校改进卫生工作。',
        '核对卫生健康部门对设施、用具、食品和饮用水分别依法监督检查，并指导学校改进卫生工作。',
        'facilities teachingTools food water guidance',
        'facilities && (teachingTools && (food && (water && guidance)))',
        'facilities = true ∧ (teachingTools = true ∧ (food = true ∧ (water = true ∧ guidance = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081819ff541ea01a056e039c642af', 8): (
        'townshipAssembly',
        '市和区人民代表大会常务委员会应当建立健全工作机制，加强对乡、民族乡、镇人民代表大会工作指导，支持其依法开展工作。',
        '按市或区常委会分别核对健全机制、指导乡镇层级人大工作和支持依法开展工作的职责。',
        'cityCommittee districtCommittee mechanism guidance support',
        '(cityCommittee || districtCommittee) && (mechanism && (guidance && support))',
        '(cityCommittee = true ∨ districtCommittee = true) ∧ (mechanism = true ∧ (guidance = true ∧ support = true))',
        ['101111', '001110', '011111', '010110', '011010', '011100']),
    ('ff8081819014efb4019048e80f985422', 6): (
        'ruralOutreach',
        '各级人民政府和有关部门应当开展乡村振兴促进相关法律法规、政策措施和典型经验的宣传，营造良好社会氛围。',
        '仅核对各级政府和有关部门是否宣传乡村振兴相关法律法规、政策措施、典型经验，社会效果另核。',
        'laws policies experience',
        'laws && (policies && experience)',
        'laws = true ∧ (policies = true ∧ experience = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819014efb4019048e80f985422', 16): (
        'temporaryVillagePermit',
        '涉农区人民政府应当推动城镇开发边界内现状村庄相关控制性详细规划的编制和实施。规划实施前确需建设的，由规划和自然资源部门根据城市发展进程和规划实施的需要核发临时乡村建设规划许可证。',
        '只核对所列村庄项目进入临时乡村建设规划许可审查的时间和确需建设条件。城市发展进程、规划实施需要和发证结果另核。',
        'withinScope beforePlan necessaryConstruction',
        'withinScope && (beforePlan && necessaryConstruction)',
        'withinScope = true ∧ (beforePlan = true ∧ necessaryConstruction = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819014efb4019048e80f985422', 18): (
        'agriculturalInnovation',
        '市人民政府应当健全市级统筹协调机制，将农业科技创新纳入北京国际科技创新中心建设，加强与国家有关部委合作，建设农业中关村和种业之都。',
        '核对市政府健全统筹机制、将农业科技创新纳入中心建设、加强与国家有关部委合作三项职责。',
        'municipalCoordination integratedIntoPlan nationalCooperation',
        'municipalCoordination && (integratedIntoPlan && nationalCooperation)',
        'municipalCoordination = true ∧ (integratedIntoPlan = true ∧ nationalCooperation = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819014efb4019048e80f985422', 24): (
        'ruralTourism',
        '涉农区人民政府及其有关部门应当完善农文旅融合发展政策措施，支持乡村民宿、田园观光、农耕体验、乡村康养、科普实践等业态发展。',
        '限涉农区政府及有关部门，核对完善融合发展政策并支持五类明列业态。未列业态另核。',
        'policy homestays sightseeing farming wellbeing scienceActivities',
        'policy && (homestays && (sightseeing && (farming && (wellbeing && scienceActivities))))',
        'policy = true ∧ (homestays = true ∧ (sightseeing = true ∧ (farming = true ∧ (wellbeing = true ∧ scienceActivities = true))))',
        ['1111111', '0111110', '1011110', '1101110', '1110110', '1111010', '1111100']),
    ('ff8081819014efb4019048e80f985422', 31): (
        'farmerEducation',
        '农业农村部门应当会同人力资源和社会保障、教育等部门制定高素质农民培育计划，举办农业技能、职业技能、创业就业培训和交流等活动，培养农业生产经营、农村电商、家庭农场主和农民专业合作社带头人等人才。',
        '只核对会同有关部门制定培育计划并举办农业技能、职业技能、创业就业相关培训和交流活动。',
        'jointPlan agricultureSkills vocationalSkills entrepreneurship',
        'jointPlan && (agricultureSkills && (vocationalSkills && entrepreneurship))',
        'jointPlan = true ∧ (agricultureSkills = true ∧ (vocationalSkills = true ∧ entrepreneurship = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081819014efb4019048e80f985422', 44): (
        'ruralMaintenance',
        '涉农区人民政府应当制定农村公共基础设施管护责任清单并向社会公示，明确设施的产权归属、管护主体、管护责任、管护方式和管护经费来源。',
        '核对涉农区政府制定并公示清单，分别明确产权、主体、责任、方式和经费来源。',
        'prepared publicized ownership responsibleBody obligations methods funding',
        'prepared && (publicized && (ownership && (responsibleBody && (obligations && (methods && funding)))))',
        'prepared = true ∧ (publicized = true ∧ (ownership = true ∧ (responsibleBody = true ∧ (obligations = true ∧ (methods = true ∧ funding = true)))))',
        ['11111111', '01111110', '10111110', '11011110', '11101110', '11110110', '11111010', '11111100']),
    ('ff8081819014efb4019048e80f985422', 54): (
        'ruralProjectReserve',
        '涉农区人民政府应当建立乡村振兴项目储备机制，完善项目论证、评审和动态管理措施。使用财政资金的涉农项目，原则上应当从储备项目中选择。',
        '只核对财政资金涉农项目在没有适用例外时未从项目储备中选择的情形。原文为原则性要求，例外必须独立确认。',
        'agricultural publicFunds exceptionApplies fromReserve',
        'agricultural && (publicFunds && (!exceptionApplies && !fromReserve))',
        'agricultural = true ∧ (publicFunds = true ∧ (exceptionApplies = false ∧ fromReserve = false))',
        ['11001', '01000', '10000', '11100', '11010']),
    ('ff8081819014efb4019048e80f985422', 58): (
        'homesteadReform',
        '农业农村部门应当会同规划和自然资源部门推进宅基地制度改革，健全宅基地依法管理相关制度。',
        '核对农业农村部门会同规划和自然资源部门推进改革、健全宅基地依法管理制度两项职责。',
        'jointWork reform legalFramework',
        'jointWork && (reform && legalFramework)',
        'jointWork = true ∧ (reform = true ∧ legalFramework = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819014efb4019048e80f985422', 60): (
        'ruralProperty',
        '农业农村部门应当会同发展改革、财政、规划和自然资源、地方金融监管等部门健全农村产权流转交易服务体系。规划和自然资源部门应当会同农业农村、园林绿化等部门做好各类农村不动产的确权登记工作。',
        '分别核对农业农村部门牵头健全交易服务体系、规划和自然资源部门牵头做好农村不动产确权登记。',
        'jointTradingSystem jointTitleWork',
        'jointTradingSystem && jointTitleWork',
        'jointTradingSystem = true ∧ jointTitleWork = true',
        ['111', '010', '100']),
    ('ff8081817d99878a017db82d98345523', 2): (
        'populationPolicy',
        '本市各级人民政府应当采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展。',
        '仅核对政府采取的措施是否涵盖数量调控、素质提高、推动适度生育、结构优化、促进长期均衡发展。目标实现情况另核。',
        'quantity quality moderateBirths demographicStructure balance',
        'quantity && (quality && (moderateBirths && (demographicStructure && balance)))',
        'quantity = true ∧ (quality = true ∧ (moderateBirths = true ∧ (demographicStructure = true ∧ balance = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081817d99878a017db82d98345523', 5): (
        'earmarkedFunds',
        '本市各级人民政府应当把人口与计划生育经费纳入财政预算，逐步提高人口与计划生育经费投入，保证人口与计划生育工作的开展。任何单位和个人不得截留、克扣、挪用人口与计划生育工作费用。',
        '限人口与计划生育工作费用，任何单位或个人截留、克扣、挪用其中任一即命中禁令。',
        'coveredExpense withholds deducts diverts',
        'coveredExpense && (withholds || (deducts || diverts))',
        'coveredExpense = true ∧ (withholds = true ∨ (deducts = true ∨ diverts = true))',
        ['10011', '00010', '11001', '10000', '10101']),
    ('ff8081817d99878a017db82d98345523', 12): (
        'communityServices',
        '公安部门应当根据人口与计划生育工作的要求，做好户籍人口和流动人口的管理工作。民政部门应当配合卫生健康部门在婚姻登记工作中做好宣传教育工作；将计划生育服务、管理纳入社区服务工作中。',
        '限民政部门，核对配合卫生健康部门开展婚姻登记宣传教育，以及将计划生育服务和管理纳入社区服务。',
        'marriageOutreach servicesIncluded managementIncluded',
        'marriageOutreach && (servicesIncluded && managementIncluded)',
        'marriageOutreach = true ∧ (servicesIncluded = true ∧ managementIncluded = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081817d99878a017db82d98345523', 25): (
        'careLeave',
        '本市各级人民政府和各有关部门应当制定和完善有利于独生子女父母的老年保障制度和措施。独生子女父母需要护理的，独生子女每年获得累计不超过十个工作日的护理假。',
        '只判断独生子女在父母需要护理时的年度累计工作日数是否在上限以内。天数含本次，按同一年度非负整数给定，不推断已经批准休假。',
        'onlyChild parentNeedsCare withinCap',
        'onlyChild && (parentNeedsCare && withinCap)',
        'onlyChild = true ∧ (parentNeedsCare = true ∧ withinCap = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081817d99878a017db82d98345523', 32): (
        'healthEducation',
        '医疗卫生机构应当针对育龄人群开展优生优育知识宣传教育，对育龄妇女开展围孕期、孕产期保健服务，承担计划生育、优生优育、生殖保健的咨询、指导和技术服务，规范开展不孕不育症诊疗。',
        '只译机构面向育龄人群开展宣传教育、对育龄妇女开展围孕期及孕产期保健服务的职责，不评价具体诊疗。',
        'outreach preconceptionSupport maternitySupport',
        'outreach && (preconceptionSupport && maternitySupport)',
        'outreach = true ∧ (preconceptionSupport = true ∧ maternitySupport = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081817d99878a017db82d98345523', 34): (
        'informedChoice',
        '本市各级人民政府应当创造条件，保障公民享有计划生育服务，保障公民知情选择安全、有效、适宜的避孕节育措施。',
        '核对创造服务可及、知情选择的条件。对所涉措施，安全、有效、适宜由外部独立确认。',
        'serviceAccess informedChoice safe effective appropriate',
        'serviceAccess && (informedChoice && (safe && (effective && appropriate)))',
        'serviceAccess = true ∧ (informedChoice = true ∧ (safe = true ∧ (effective = true ∧ appropriate = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8080816ecb2302016ee9db53967cc8', 6): (
        'deliberationComments',
        '常委会组成人员应当积极行使法律赋予的提议案权、询问权、质询权和提出建议、批评、意见等权利。在审议议案时，要积极发表审议意见。',
        '仅核对常委会组成人员审议议案时未发表审议意见的情形，其他权利行使另核。',
        'member consideringBill expressedView',
        'member && (consideringBill && !expressedView)',
        'member = true ∧ (consideringBill = true ∧ expressedView = false)',
        ['1101', '0100', '1000', '1110']),
    ('ff8080816ecb2302016ee9db53967cc8', 7): (
        'deliberationRules',
        '常委会组成人员必须遵守民主集中制的原则和议事规则的规定。',
        '只核对常委会组成人员未遵守民主集中制原则或议事规则的情形，表决过程另核。',
        'member democraticCentralism rulesOfProcedure',
        'member && (!democraticCentralism || !rulesOfProcedure)',
        'member = true ∧ (democraticCentralism = false ∨ rulesOfProcedure = false)',
        ['1001', '0000', '1011', '1110', '1101']),
    ('ff8081819ff541ea01a056ac27793ec1', 7): (
        'proposalServices',
        '市人民代表大会常务委员会应当加强组织协调，服务保障代表提出建议、批评和意见，全面履行对办理工作的监督职责。',
        '对市人大常委会组织协调、保障代表提出建议批评意见、监督办理三项职责分别核对。',
        'coordination serviceSupport supervision',
        'coordination && (serviceSupport && supervision)',
        'coordination = true ∧ (serviceSupport = true ∧ supervision = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819ff541ea01a056ac27793ec1', 8): (
        'representativeSystems',
        '常务委员会应当推进代表工作信息化建设和应用，提高代表建议、批评和意见工作信息化水平。',
        '核对常委会是否同时推进代表工作信息化建设和应用，提升水平为目的。',
        'construction deployment',
        'construction && deployment',
        'construction = true ∧ deployment = true',
        ['111', '010', '100']),
    ('ff8081819ff541ea01a056ac27793ec1', 9): (
        'representativeContact',
        '代表应当与原选举单位和人民群众保持密切联系，了解有关机关、组织的工作情况，使提出的建议、批评和意见反映人民群众的意愿和客观实际情况。',
        '核对代表联系原选举单位和群众、了解有关机关组织工作、反映群众意愿和客观实际的要求。',
        'electorate publicContact understandsBodies publicWishes objectiveFacts',
        'electorate && (publicContact && (understandsBodies && (publicWishes && objectiveFacts)))',
        'electorate = true ∧ (publicContact = true ∧ (understandsBodies = true ∧ (publicWishes = true ∧ objectiveFacts = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081819ff541ea01a056ac27793ec1', 17): (
        'sessionProposals',
        '常务委员会应当对代表在市人民代表大会会议期间提出的建议、批评和意见进行整体研究，加强综合分析和专项分析，确定办理责任，提出办理要求。',
        '限市人代会期间提出的建议批评意见，分别核对整体研究、综合分析、专项分析、明确责任和提出要求。',
        'inSession researched overallAnalysis specialAnalysis assigned requirements',
        'inSession && (researched && (overallAnalysis && (specialAnalysis && (assigned && requirements))))',
        'inSession = true ∧ (researched = true ∧ (overallAnalysis = true ∧ (specialAnalysis = true ∧ (assigned = true ∧ requirements = true))))',
        ['1111111', '0111110', '1011110', '1101110', '1110110', '1111010', '1111100']),
    ('4028abcc612777930161286f008e2d30', 8): (
        'inspectionLeave',
        '代表应当积极参加视察。代表接到视察通知后因故不能参加时，应当请假。',
        '限代表接到视察通知并因故不能参加的情形，仅核对是否欠缺请假，批准结果另核。',
        'notice unableToAttend requestedLeave',
        'notice && (unableToAttend && !requestedLeave)',
        'notice = true ∧ (unableToAttend = true ∧ requestedLeave = false)',
        ['1101', '0100', '1000', '1110']),
    ('ff8081819ff54ab801a056eea2e53688', 8): (
        'fiscalEvaluation',
        '常务委员会应当建立健全符合人大监督特点的财经监督指标体系。常务委员会有关工作机构可以运用有关监督指标，提出评价报告，作为常务委员会、财政经济委员会审议相关议题的参考。',
        '只判断有关工作机构是否采用监督指标并提出供审议参考的评价报告。这里是可选择的途径，不据此认定义务。',
        'competentOffice usesIndicators submitsReport',
        'competentOffice && (usesIndicators && submitsReport)',
        'competentOffice = true ∧ (usesIndicators = true ∧ submitsReport = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819ff54ab801a056eea2e53688', 9): (
        'financeCoordination',
        '常务委员会应当运用现代信息技术开展财经联网监督，建立健全数据信息共享和工作贯通协调机制，加强数智赋能应用，提升财政经济工作监督效能。',
        '核对运用信息技术开展财经联网监督并建立健全信息共享和工作协调机制，效能另核。',
        'onlineOversight dataSharing workCoordination',
        'onlineOversight && (dataSharing && workCoordination)',
        'onlineOversight = true ∧ (dataSharing = true ∧ workCoordination = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819ff54ab801a056eea2e53688', 11): (
        'financeDisclosure',
        '常务委员会应当按照规定将财政经济工作监督的有关情况向社会公开，推动市人民政府及其有关部门依法及时、准确地将相关财政经济工作信息向社会公开。',
        '区分常委会按规定公开监督情况，以及推动市政府及有关部门及时、准确公开相关信息。',
        'ownDisclosure promotesTimely promotesAccuracy',
        'ownDisclosure && (promotesTimely && promotesAccuracy)',
        'ownDisclosure = true ∧ (promotesTimely = true ∧ promotesAccuracy = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819ff54ab801a056eea2e53688', 13): (
        'crossOversight',
        '常务委员会应当促进财政经济工作监督与纪检监察监督、审计监督、财会监督、统计监督等各类监督的贯通协同，加强信息共享，形成监督合力。',
        '核对推动监督工作与纪检监察、审计、财会、统计四类监督协同并加强信息共享。',
        'discipline audit accounting statistics sharing',
        'discipline && (audit && (accounting && (statistics && sharing)))',
        'discipline = true ∧ (audit = true ∧ (accounting = true ∧ (statistics = true ∧ sharing = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081819ff54ab801a056eea2e53688', 31): (
        'midyearReview',
        '市人民政府应当在每年七月底前，将计划、预算上半年执行情况提请常务委员会审议。',
        '仅核对市政府按年度七月底前的时限向常委会提请审议计划和预算两项半年执行情况。时限是否满足由外部按当年日历确认。',
        'byJulyDeadline planReport budgetReport toStandingCommittee',
        'byJulyDeadline && (planReport && (budgetReport && toStandingCommittee))',
        'byJulyDeadline = true ∧ (planReport = true ∧ (budgetReport = true ∧ toStandingCommittee = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081819ff54ab801a056eea2e53688', 32): (
        'quarterlyMeetings',
        '财政经济委员会应当在每年四月、七月和十月召开会议，分别听取市发展改革部门关于计划一季度、上半年和前三季度执行情况的报告，听取市财政部门关于预算一季度、上半年和前三季度执行情况的报告，听取市统计等部门关于季度经济运行情况的报告，听取市税务部门关于季度税收分析的报告。',
        '按同一年度核对财政经济委员会是否分别于四月、七月、十月召开所列会议，其他月份开会不能替代指定月份。',
        'april july october',
        'april && (july && october)',
        'april = true ∧ (july = true ∧ october = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819ff54ab801a056eea2e53688', 42): (
        'budgetAmendment',
        '市人民政府应当在预算调整方案中说明预算调整的理由、项目和数额。',
        '核对市政府的预算调整方案是否同时说明理由、项目和数额。增加举借债务的附加说明另核。',
        'reasons projects amounts',
        'reasons && (projects && amounts)',
        'reasons = true ∧ (projects = true ∧ amounts = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff8081819ff54ab801a056eea2e53688', 49): (
        'annualAccounts',
        '市人民政府应当在每年七月底前，将上年度的市级决算草案提请常务委员会审查和批准。市人民政府应当在常务委员会会议举行十日前，向常务委员会提交市级决算草案、决算报告，以及市级预算执行和其他财政收支的审计工作报告。',
        '只译第二句市政府向常委会提交三份材料的要求。提前日数按最后一份提交之日至会议的统一计日口径给定，十日前按至少提前十日比较。',
        'draft report auditReport timely',
        'draft && (report && (auditReport && timely))',
        'draft = true ∧ (report = true ∧ (auditReport = true ∧ timely = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081819ff54ab801a056eea2e53688', 51): (
        'accountsAudit',
        '市审计部门应当对市级决算草案进行审计。市人民政府应当向常务委员会提出对上年度预算执行和其他财政收支的审计工作报告。',
        '第一项为市审计部门审计决算草案，后三项核对市政府向常委会提交的报告及其是否涵盖上年度预算执行、其他财政收支。',
        'auditOfficeChecked governmentReported budgetExecution otherFinances',
        'auditOfficeChecked && (governmentReported && (budgetExecution && otherFinances))',
        'auditOfficeChecked = true ∧ (governmentReported = true ∧ (budgetExecution = true ∧ otherFinances = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081819ff54ab801a056eea2e53688', 59): (
        'assetPlanning',
        '常务委员会应当制定国有资产监督工作五年规划，对本届常务委员会任期内国有资产监督、听取和审议国有资产管理情况报告工作作出统筹安排。',
        '核对五年规划及本届任期内对国有资产监督、听取和审议管理情况报告的统筹安排。',
        'fiveYearPlan oversight hearing review',
        'fiveYearPlan && (oversight && (hearing && review))',
        'fiveYearPlan = true ∧ (oversight = true ∧ (hearing = true ∧ review = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081819ff54ab801a056eea2e53688', 64): (
        'assetReview',
        '财政经济委员会应当在常务委员会会议举行二十日前，结合专项审计工作报告，对国有资产管理情况报告进行初步审议，提出意见和建议，并向常务委员会报告。',
        '只核对财政经济委员会结合专项审计报告初审、提出意见建议、向常委会报告及初审时点。提前日数按已核日程给定，二十日前按至少提前二十日比较。',
        'specialAudit preliminaryReview recommendations reported timely',
        'specialAudit && (preliminaryReview && (recommendations && (reported && timely)))',
        'specialAudit = true ∧ (preliminaryReview = true ∧ (recommendations = true ∧ (reported = true ∧ timely = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081819ff54ab801a056eea2e53688', 70): (
        'debtReview',
        '财政经济委员会应当在常务委员会会议举行三十日前召开会议，对政府债务管理情况报告进行初步审议，提出意见和建议，并向常务委员会报告。',
        '核对财政经济委员会开会初审政府债务报告、提出意见建议并向常委会报告。提前日数按已核日程给定，三十日前按至少提前三十日比较。',
        'meeting preliminaryReview recommendations reported timely',
        'meeting && (preliminaryReview && (recommendations && (reported && timely)))',
        'meeting = true ∧ (preliminaryReview = true ∧ (recommendations = true ∧ (reported = true ∧ timely = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff8081819ff54ab801a056eea2e53688', 72): (
        'debtReport',
        '市人民政府及其有关部门应当建立健全报告编报机制，依法依规编制政府债务管理情况报告、相关情况说明、报表等附件或者子报告，定期向财政经济工作机构（预算工作委员会）报送有关数据资料，及时提供有关情况。',
        '仅核对健全编报机制、依法编制债务管理报告、定期报送数据和及时提供情况。附件及子报告另核。',
        'mechanism lawfulReport regularData timelyInfo',
        'mechanism && (lawfulReport && (regularData && timelyInfo))',
        'mechanism = true ∧ (lawfulReport = true ∧ (regularData = true ∧ timelyInfo = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081819ff54ab801a056eea2e53688', 73): (
        'debtRisk',
        '常务委员会应当加强对市人民政府债务风险管控的监督。市人民政府应当建立健全债务风险评估和预警、应急处置等机制以及责任追究制度。',
        '只译市政府建立健全债务风险评估、预警、应急处置及责任追究四项机制制度。常委会监督职责另核。',
        'assessment warning response accountability',
        'assessment && (warning && (response && accountability))',
        'assessment = true ∧ (warning = true ∧ (response = true ∧ accountability = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff8081817e768578017e7687758400de', 58): (
        'investigationFiling',
        '调查委员会应当向市人民代表大会提出调查报告。市人民代表大会根据调查委员会的报告，可以作出相应的决议。市人民代表大会可以授权市人民代表大会常务委员会听取调查委员会的调查报告。市人民代表大会常务委员会可以作出相应的决议，报市人民代表大会下次会议备案。',
        '限市人大常委会已就调查报告作出相应决议后，核对未报市人大下次会议备案的情形。是否作出决议为独立选择。',
        'resolution nextSessionFiled',
        'resolution && !nextSessionFiled',
        'resolution = true ∧ nextSessionFiled = false',
        ['101', '000', '110']),
    ('ff808181927f12760193b49e40ac64ed', 16): (
        'rightsReferrals',
        '知识产权等有关政府部门应当健全知识产权保护的举报、投诉、维权和援助平台，完善行政机关之间、行政机关与司法机关之间的案件移送和线索通报制度。',
        '分别核对行政机关之间、行政与司法机关之间两类关系下的案件移送和线索通报制度。',
        'agencyTransfer agencyNotice courtTransfer courtNotice',
        'agencyTransfer && (agencyNotice && (courtTransfer && courtNotice))',
        'agencyTransfer = true ∧ (agencyNotice = true ∧ (courtTransfer = true ∧ courtNotice = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181927f12760193b49e40ac64ed', 23): (
        'taxRelief',
        '政府及有关部门应当严格落实国家各项减税降费政策，及时研究解决政策落实中的具体问题，确保减税降费政策全面、及时惠及经营主体。',
        '限政策落实中确有具体问题时，核对落实减税、降费以及及时研究并解决具体问题。',
        'taxCuts feeReductions studied promptlyResolved',
        'taxCuts && (feeReductions && (studied && promptlyResolved))',
        'taxCuts = true ∧ (feeReductions = true ∧ (studied = true ∧ promptlyResolved = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181927f12760193b49e40ac64ed', 30): (
        'governmentService',
        '政府及有关部门应当统一政务服务标准，创新政务服务方式，推动区块链、人工智能、大数据、物联网等新一代信息技术在政务服务领域的应用，不断提高政务服务质量，为经营主体提供规范、便利、高效的政务服务。',
        '核对统一服务标准、创新服务方式，以及向经营主体提供规范、便利、高效的服务。技术手段另核。',
        'standards innovation regulated convenient efficient',
        'standards && (innovation && (regulated && (convenient && efficient)))',
        'standards = true ∧ (innovation = true ∧ (regulated = true ∧ (convenient = true ∧ efficient = true)))',
        ['111111', '011110', '101110', '110110', '111010', '111100']),
    ('ff808181927f12760193b49e40ac64ed', 35): (
        'serviceCounter',
        '政务服务部门应当在政务服务大厅或者站点设置综合窗口，集中受理政务服务事项。',
        '按单个服务大厅或者站点，核对设置综合窗口和集中受理两项要求，委托审批另核。',
        'hall station integratedCounter centralizedIntake',
        '(hall || station) && (integratedCounter && centralizedIntake)',
        '(hall = true ∨ station = true) ∧ (integratedCounter = true ∧ centralizedIntake = true)',
        ['10111', '00110', '01111', '01010', '01100']),
    ('ff808181927f12760193b49e40ac64ed', 53): (
        'businessCommunication',
        '政府及有关部门应当建立常态化的政企沟通机制，听取意见建议，提供政策信息，协调解决经营主体的困难和问题。',
        '核对建立常态政企沟通机制、听取建议、提供政策信息及协调解决经营主体困难，协调不等于问题必然解决。',
        'regularMechanism listens informs helpsResolve',
        'regularMechanism && (listens && (informs && helpsResolve))',
        'regularMechanism = true ∧ (listens = true ∧ (informs = true ∧ helpsResolve = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181927f12760193b49e40ac64ed', 54): (
        'businessApplication',
        '市政务服务和数据管理部门应当会同有关部门建设全市政策服务平台。有关部门依托平台开展政策归集共享，为经营主体精准匹配相关政策，提供政策发布、政策推送、政策兑现等服务。对需要提出申请的惠企政策，应当合理设置申报期限、公开申请条件和兑现期限，实现一次申报、按期兑现。',
        '限需要申请的惠企政策，核对申报期限合理性、公开条件与兑现期限、一次申报及按期兑现任一缺项。',
        'applicationNeeded reasonablePeriod publishedEligibility publishedDeadline singleFiling timelyDelivery',
        'applicationNeeded && (!reasonablePeriod || (!publishedEligibility || (!publishedDeadline || (!singleFiling || !timelyDelivery))))',
        'applicationNeeded = true ∧ (reasonablePeriod = false ∨ (publishedEligibility = false ∨ (publishedDeadline = false ∨ (singleFiling = false ∨ timelyDelivery = false))))',
        ['1000001', '0000000', '1011111', '1111110', '1101111', '1110111', '1111011', '1111101']),
    ('ff808181927f12760193b49e40ac64ed', 59): (
        'regulatoryPrinciples',
        '政府及有关部门应当依法履行监管职责，创新监管方式，坚持公平公正监管、信用监管、综合监管，做到严格规范、公正文明执法。',
        '核对依法履职、公平公正监管、信用监管和综合监管四项要求，执法行为细节另核。',
        'lawful fair creditBased integrated',
        'lawful && (fair && (creditBased && integrated))',
        'lawful = true ∧ (fair = true ∧ (creditBased = true ∧ integrated = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181927f12760193b49e40ac64ed', 64): (
        'emergingIndustries',
        '有关政府部门应当按照鼓励创新和发展、确保质量和安全的原则，针对新技术、新产业、新业态、新模式的性质和特点，制定临时性、过渡性监管规则和措施，实行包容审慎监管，引导其健康规范发展。',
        '按四类新事物任一适用情形，核对是否结合性质特点制定阶段性规则措施并实行包容审慎监管。',
        'newTech newSector newBusiness newModel tailored prudent',
        '(newTech || (newSector || (newBusiness || newModel))) && (tailored && prudent)',
        '(newTech = true ∨ (newSector = true ∨ (newBusiness = true ∨ newModel = true))) ∧ (tailored = true ∧ prudent = true)',
        ['1000111', '0000110', '0100111', '0010111', '0001111', '0001010', '0001100']),
    ('ff808181927f12760193b49e40ac64ed', 67): (
        'inspectionPlan',
        '有关政府部门应当制定本部门年度执法检查计划，并于每年三月底前向社会公布。年度执法检查计划应当包括检查主体、检查对象范围、检查方式、检查项目和检查比例等内容。',
        '核对部门制定年度计划、向社会公布并符合当年三月底前的期限，以及计划中五项明列内容。期限由外部按日历确认。',
        'prepared published byMarchDeadline actor objects methods projects ratio',
        'prepared && (published && (byMarchDeadline && (actor && (objects && (methods && (projects && ratio))))))',
        'prepared = true ∧ (published = true ∧ (byMarchDeadline = true ∧ (actor = true ∧ (objects = true ∧ (methods = true ∧ (projects = true ∧ ratio = true))))))',
        ['111111111', '011111110', '101111110', '110111110', '111011110', '111101110', '111110110', '111111010', '111111100']),
    ('ff808181927f12760193b49e40ac64ed', 68): (
        'regulatoryEfficiency',
        '有关政府部门应当提高监管效能，优化监管方式，坚持无事不扰原则，注重运用技术手段及时发现问题，逐步降低现场检查频次。',
        '分别核对优化监管方式、坚持无事不扰、逐步降低现场检查频次，趋势由外部给定。',
        'optimized nonDisruption gradualReduction',
        'optimized && (nonDisruption && gradualReduction)',
        'optimized = true ∧ (nonDisruption = true ∧ gradualReduction = true)',
        ['1111', '0110', '1010', '1100']),
    ('ff808181927f12760193b49e40ac64ed', 72): (
        'penaltyCriteria',
        '市有关政府部门应当根据违法行为的事实、性质、情节以及社会危害程度、危害后果消除情况、违法行为人的主观过错，建立健全本行业、本领域行政处罚裁量基准制度，依法明确从轻、减轻或者不予行政处罚的具体情形。',
        '只核对建立裁量基准制度，依法分别明确从轻、减轻和不予处罚的情形。三类情形的个案适用另核。',
        'criteria lighter mitigated exempted',
        'criteria && (lighter && (mitigated && exempted))',
        'criteria = true ∧ (lighter = true ∧ (mitigated = true ∧ exempted = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181927f12760193b49e40ac64ed', 80): (
        'professionalServices',
        '相关部门应当健全司法鉴定、资产评估、审计审价等行业管理制度，督促相关机构优化工作流程、压缩工作时限、提高工作质量，配合有关方面查明事实。',
        '核对相关部门是否督促机构优化流程、压缩时限、提高质量，并配合查明事实。前三项指督促行为。',
        'process timing quality cooperation',
        'process && (timing && (quality && cooperation))',
        'process = true ∧ (timing = true ∧ (quality = true ∧ cooperation = true))',
        ['11111', '01110', '10110', '11010', '11100']),
    ('ff808181927f12760193b49e40ac64ed', 82): (
        'insolvencySupport',
        '有关政府部门应当与人民法院建立企业破产工作协调机制，支持符合破产条件的企业进行破产清算或者重整，协调解决破产企业信用修复、企业注销、社会稳定等问题。',
        '对符合破产条件的企业，核对部门与法院建立协调机制并支持清算或重整中的适用路径，不要求两种程序同时进行。',
        'eligible coordination liquidationSupport restructuringSupport',
        'eligible && (coordination && (liquidationSupport || restructuringSupport))',
        'eligible = true ∧ (coordination = true ∧ (liquidationSupport = true ∨ restructuringSupport = true))',
        ['11011', '01010', '10010', '11101', '11000']),
    ('ff808181927f12760193b49e40ac64ed', 86): (
        'workerProtection',
        '人力资源和社会保障部门应当加大对破产企业职工权益的保障力度，协调解决职工社会保险关系转移、退休人员社会化管理、档案接转等事项，保障职工合法权益。',
        '限破产企业职工权益保障工作，核对人力资源社会保障部门是否协调解决社保关系转移、退休人员社会化管理和档案接转三类事项。',
        'socialInsurance retireeManagement records',
        'socialInsurance && (retireeManagement && records)',
        'socialInsurance = true ∧ (retireeManagement = true ∧ records = true)',
        ['1111', '0110', '1010', '1100']),
}


def reviewed_block(uid, k, tag, text, names):
    key, quote, note, inputs, condition, meaning, checks = REVIEWED[uid, k]
    label, body = text.split('　', 1)
    plain = re.sub(r'[\s\u200b\ufeff]', '', body)
    if not quote or plain.count(quote) != 1:
        raise ValueError((uid, k, '补充分支引文不匹配'))
    fn = key + '_' + tag
    theorem = fn + '_iff'
    name = 'LocalLaw.Duty.' + theorem
    if name in names:
        raise ValueError(name)
    names.add(name)
    segment = (f'/- 已复核分支 · 原文节选　{label}　{quote} -/\n'
               f'/- {note}各输入均为已查明事实，未命中不推出其他分支的结论。 -/\n'
               f'def {fn} ({inputs} : Bool) : Bool :=\n  {condition}\n'
               f'theorem {theorem} ({inputs} : Bool) :\n'
               f'    {fn} {inputs} = true ↔\n      {meaning} := by\n'
               f'  simp [{fn}]\n')
    if {case[-1] for case in checks} != {'0', '1'}:
        raise ValueError((uid, k, '需含正反例'))
    for case in checks:
        if len(case) != len(inputs.split()) + 1 or set(case) - {'0', '1'}:
            raise ValueError((uid, k, case))
        *args, result = ['true' if v == '1' else 'false' for v in case]
        segment += f'example : {fn} {" ".join(args)} = {result} := by decide\n'
    if key in ('researchSpending', 'careLeave', 'annualAccounts', 'assetReview', 'debtReview'):
        if key == 'researchSpending':
            arg, argtype = 'scienceGrowth regularGrowth', 'Int'
            cond = 'regularGrowth < scienceGrowth'
            examples = [('1 0', True), ('0 0', False), ('(-2) (-1)', False)]
        elif key == 'careLeave':
            arg, argtype = 'workDays', 'Nat'
            cond = 'workDays ≤ 10'
            examples = [('9', True), ('10', True), ('11', False)]
        else:
            limit = {'annualAccounts': 10, 'assetReview': 20, 'debtReview': 30}[key]
            arg, argtype = 'daysBefore', 'Nat'
            cond = f'{limit} ≤ daysBefore'
            examples = [(str(limit - 1), False), (str(limit), True), (str(limit + 1), True)]
        facts, threshold = inputs.rsplit(' ', 1)
        if not meaning.rstrip(')').endswith(threshold + ' = true'):
            raise ValueError((key, meaning))
        statement = meaning.replace(threshold + ' = true', cond)
        full = fn + '_measured'
        fullName = 'LocalLaw.Duty.' + full + '_iff'
        if fullName in names:
            raise ValueError(fullName)
        names.add(fullName)
        segment += (f'\ndef {full} ({facts} : Bool) ({arg} : {argtype}) : Bool :=\n'
                    f'  {fn} {facts} (decide ({cond}))\n'
                    f'theorem {full}_iff ({facts} : Bool) ({arg} : {argtype}) :\n'
                    f'    {full} {facts} {arg} = true ↔\n      {statement} := by\n'
                    f'  simp only [{full}, {theorem}, decide_eq_true_eq]\n')
        for numbers, value in examples:
            bits = ' '.join(['true'] * len(facts.split()))
            segment += f'example : {full} {bits} {numbers} = {str(value).lower()} := by decide\n'
    return segment + '\n'



def generate(file, city, inv, ids, names, out, imports, module):
    prov = file.parts[1]
    groups = json.loads(file.read_text())
    path = file.with_suffix('.lean')
    code = [INTRO]
    supplements = []
    line = INTRO.count('\n') + 1
    if not groups:
        raise ValueError(file)
    for uid, items in groups:
        area, title = ids[uid]
        law = inv[area, title]
        if area != city or not items:
            raise ValueError((file, uid))
        office, raw, marks = read_law(prov, city, title, uid, law['n'])
        if office not in (city+'人民代表大会', city+'人民代表大会常务委员会'):
            raise ValueError((title, office))
        header = f'/- 《{title}》\nhttps://flk.npc.gov.cn/detail?id={uid}\n-/\n'
        if header.count('/-')!=1 or header.count('-/')!=1:
            raise ValueError(title)
        code.append(header)
        line += header.count('\n')
        for k, word, digest in items:
            if k in law['model'] or not 1 <= k < len(marks):
                raise ValueError((title, k, '条号重复或越界'))
            text = article(raw, marks, k)
            parts = extract(text)
            if not parts or parts[1] != word or marker(parts)!=digest:
                raise ValueError((title, k, '首句或规范方向不匹配'))
            who, mode, action = parts
            tag = hashlib.sha256(uid.encode()).hexdigest()[:12]+'_'+str(k)
            name = 'LocalLaw.Duty.cases_'+tag
            if name in names:
                raise ValueError(name)
            names.add(name)
            excerpt = text.split('　',1)[0]+'　'+who+mode+action+'。'
            banned = mode == '不得'
            direction = 'forbid' if banned else 'require'
            results = '.opposed .aligned' if banned else '.aligned .opposed'
            proof = 'prohibition' if banned else 'obligation'
            block = (f'/- 原文节选　{excerpt} -/\n'
                     f'def norm_{tag} : Norm := ⟨"{who}", "{action}", .{direction}⟩\n'
                     f'theorem cases_{tag} : Cases norm_{tag} {results} := {proof} _ _\n\n')
            if (uid, k) in REVIEWED:
                supplements.append(header + reviewed_block(uid, k, tag, text, names))
            law['model'][k] = (path, excerpt, '禁止' if banned else '义务', line)
            code.append(block)
            line += block.count('\n')
    if supplements:
        code[0] = code[0].replace('模型不拆解句内各行为', '首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支')
        code.extend(supplements)
    out[path] = ''.join(code)+'end LocalLaw.Duty\n'
    imports.add(module(path))


# 没有可靠连续条号的归档文本。按原文字符位置登记，一个版本只选一项。
EXCERPT = '条文节选'
LAYOUT = re.compile(r'[\s\ufeff\u200b\ue000-\uf8ff#*>_\\]|(?:\]\{\.[a-z]+\})|\[')


def excerpt_model(kind, quote, args):
    """返回目录标签、判定内容、带类型的参数、计算式和边界实例。"""
    from datetime import date, timedelta

    def check(ok):
        if not ok:
            raise ValueError((kind, quote, args))

    def conjunction(label, note, fields, disjunction=False):
        check(2 <= len(fields) <= 6 and len(set(fields)) == len(fields))
        join = ' || ' if disjunction else ' && '
        base = ['false' if disjunction else 'true'] * len(fields)
        opposite = 'true' if disjunction else 'false'
        cases = [(' '.join(base), base[0])]
        for n in range(len(fields)):
            other = base.copy()
            other[n] = opposite
            cases.append((' '.join(other), opposite))
        return label, note, [(x, 'Bool') for x in fields], join.join('«'+x+'»' for x in fields), cases

    def numeric(label, note, params, expr, tests):
        expr = re.sub(r'[一-龥]+', lambda m: '«'+m[0]+'»', expr)
        return label, note, [(x, 'Bool' if x.startswith('是否') else 'Nat') for x in params.split()], 'decide ('+expr+')', tests

    if kind == '范围':
        area, subject = args
        check(area in quote and subject in quote and ('适用本' in quote or '适用于' in quote))
        return conjunction('适用范围', '只判断节选中的地域和事项或对象是否同时符合。',
                           ['属于'+area+'所指地域', '属于所列对象或事项_'+subject])
    if kind in ('并列', '任选'):
        any_of = kind == '任选'
        return conjunction(args[0], '所列输入至少一项成立。' if any_of else '只核对下列要素是否同时具备。', args[1:], any_of)
    if kind == '交接':
        check('尚未修改' in quote or '修改之前' in quote)
        check('调整到位' in quote and '继续承担' in quote)
        return conjunction('原机关继续承担职责', '只判断机构改革过渡期间原机关继续承担职责的分支。',
                           ['属于方案调整的职责', '相关法规尚未修改', '职责尚未调整到位'])
    if kind == '行为':
        who, mode, action = args
        check(quote[:-1] == who+mode+action and mode in ('应当','要','必须','不得','应'))
        banned = mode == '不得'
        label = '禁止' if banned else ('工作要求' if mode == '要' else '行为要求')
        note = f'主体为{who}。仅核对“{mode}”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。'
        fields = [('主体为'+who, 'Bool'), ('已确认适用', 'Bool'), ('行为_'+action, 'Option Bool')]
        fact = '«行为_'+action+'»'
        expr = 'if «主体为'+who+'» && «已确认适用» then\n    '+fact+('.map Bool.not' if banned else '')+'\n  else none'
        tests = [('true true (some true)', 'some false' if banned else 'some true'),
                 ('true true (some false)', 'some true' if banned else 'some false'),
                 ('true true none','none'), ('false true (some true)','none'), ('true false (some false)','none')]
        return label, note, fields, expr, tests
    if kind == '数值':
        label, unit, sign, value = args
        check(sign in ('=', '≥', '≤', '<') and type(value) is int and value > 0)
        tests = []
        for x in (value-1, value, value+1):
            valid = {'=':x == value,'≥':x >= value,'≤':x <= value,'<':x < value}[sign]
            tests.append((str(x),str(valid).lower()))
        return numeric(label, '仅核对此处的数值和单位，适用情形另核。', unit, f'{unit} {sign} {value}', tests)
    if kind == '日期':
        day, label = args
        d = date.fromisoformat(day)
        check(f'自{d.year}年{d.month}月{d.day}日起' in quote)
        value = day.replace('-', '')
        before = (d-timedelta(days=1)).strftime('%Y%m%d')
        return numeric(label, '仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。', '查询日期',
                       '查询日期 ≥ '+value, [(before,'false'),(value,'true'),((d+timedelta(days=1)).strftime('%Y%m%d'),'true')])
    if kind == '事件':
        event, = args
        check(event in ('公布之日','发布之日','通过之日') and '自'+event+'起' in quote)
        return numeric('自'+event+'起算', '以原文指定事件的实际日期为输入，只判断是否已到起始日期。',
                       event+' 查询日期',event+' ≤ 查询日期',
                       [('20200102 20200101','false'),('20200102 20200102','true'),('20200102 20200103','true')])
    if kind == '期间':
        end, = args
        d = date.fromisoformat(f'{end//10000:04}-{end//100%100:02}-{end%100:02}')
        check('自公布之日起' in quote and f'至{d.year}年{d.month}月{d.day}日' in quote)
        a,b = str(end-1),str(end)
        after = (d+timedelta(days=1)).strftime('%Y%m%d')
        return numeric('公布日至规定期限', '只核对所列起止日，含首尾两日。', '公布日期 查询日期',
                       f'公布日期 ≤ 查询日期 ∧ 查询日期 ≤ {b}',
                       [(b+' '+a,'false'),(a+' '+a,'true'),(a+' '+b,'true'),(a+' '+after,'false')])
    if kind == '纪念日':
        year,month,day = args
        check(f'{month}月{day}日' in quote and (not year or f'{year}年起' in quote))
        params = '年份 月份 日' if year else '月份 日'
        prefix = f'年份 ≥ {year} ∧ ' if year else ''
        t = f'{month} {day}'
        tests = [(t,'true'),(f'{month} {day-1}','false'),(f'{month-1} {day}','false')]
        if year:
            tests = [(f'{year-1} '+t,'false')]+[(f'{year} '+a,b) for a,b in tests]
        return numeric('节日或纪念日','核对节选中指定的日期。',params,prefix+f'月份 = {month} ∧ 日 = {day}',tests)
    if kind == '座椅':
        return numeric('儿童安全座椅使用义务','判断后排规范使用义务是否触发。身体原因包含疾病。','是否所列成人携带 是否小型或微型载客汽车 周岁 是否因身体原因无法使用',
                       '是否所列成人携带 = true ∧ 是否小型或微型载客汽车 = true ∧ 周岁 < 4 ∧ 是否因身体原因无法使用 = false',
                       [('true true 3 false','true'),('true true 4 false','false'),('true true 3 true','false'),
                        ('false true 3 false','false'),('true false 3 false','false')])
    if kind == '植树':
        return numeric('年度义务植树','只判断进入所列义务范围且年度棵数符合区间，范围外也返回 false。性别按原文两档输入。','是否当地条件具备 是否有劳动能力 是否男性 周岁 年植树棵数',
                       '是否当地条件具备 = true ∧ 是否有劳动能力 = true ∧ 18 ≤ 周岁 ∧ 周岁 ≤ (if 是否男性 then 60 else 55) ∧ 3 ≤ 年植树棵数 ∧ 年植树棵数 ≤ 5',
                       [('true true true 60 3','true'),('true true false 55 5','true'),('true true false 56 4','false'),
                        ('true true true 61 4','false'),('true true false 17 3','false'),('true false true 40 3','false'),
                        ('true true false 18 2','false'),('true true true 18 6','false')])
    if kind == '旧规':
        return numeric('日照间距旧规可选条件','只判断办理后续规划许可时，原文所列的三种既有事实是否有一项在界日前发生。','是否后续规划许可 是否界日前按核准条件拆迁或征收 是否界日前取得出让手续 是否界日前取得用地规划许可证',
                       '是否后续规划许可 = true ∧ (是否界日前按核准条件拆迁或征收 = true ∨ 是否界日前取得出让手续 = true ∨ 是否界日前取得用地规划许可证 = true)',
                       [('true true false false','true'),('true false true false','true'),('true false false true','true'),
                        ('true false false false','false'),('false true true true','false')])
    if kind == '议案':
        return numeric('代表提出议案','只判断会议期间代表提出议案的两种途径。','是否在会议期间 附议人数 是否以代表团名义',
                       '是否在会议期间 = true ∧ (附议人数 ≥ 3 ∨ 是否以代表团名义 = true)',
                       [('true 3 false','true'),('true 2 false','false'),('true 0 true','true'),('false 3 true','false')])
    if kind == '两档上限':
        return numeric('设定罚款的两档上限','仅判断普通情形及原文四类特别情形的金额上限。','是否所列特别情形 拟设罚款元',
                       '拟设罚款元 ≤ (if 是否所列特别情形 then 100000 else 50000)',
                       [('false 50000','true'),('false 50001','false'),('true 100000','true'),('true 100001','false')])
    if kind == '退休费':
        return numeric('退休费上限','以同一期间、同一单位的金额作比较。','原工资分 提高后退休费分',
                       '提高后退休费分 ≤ 原工资分',[('100 99','true'),('100 100','true'),('100 101','false')])
    if kind == '罚款幅度':
        return numeric('可处罚款的幅度','选择罚款时，仅检查金额区间。','罚款元',
                       '1000 ≤ 罚款元 ∧ 罚款元 ≤ 30000',[('999','false'),('1000','true'),('30000','true'),('30001','false')])
    raise ValueError(kind)


def generate_excerpts(file, city, inv, ids, names, out, imports, module):
    from texts import dest, id_of

    path = file.with_suffix('.lean')
    chunks = ['''import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/
''']
    items = json.loads(file.read_text())
    if not items:
        raise ValueError(file)
    for entry in items:
        uid, title = entry['id'], entry['title']
        key = city, title
        law = inv[key]
        if ids[uid] != key or law['n'] or law['model'] or 'excerpt' in law:
            raise ValueError((file, key, uid))
        data = dest(file.parts[1], law['archive_city'], title).read_bytes()
        if id_of(data) != uid or hashlib.sha256(data).hexdigest() != entry['sha256']:
            raise ValueError(('版本校验失败', key))
        raw = data.decode('utf-8')
        start, end, quote = entry['start'],entry['end'],entry['text']
        if not (raw.index('\n---\n')+5 <= start < end <= len(raw)) or LAYOUT.sub('', raw[start:end]).replace('||','') != quote:
            raise ValueError(('原文位置不符', key))
        line = raw.count('\n',0,start)+1
        label, note, fields, expr, cases = excerpt_model(entry['kind'],quote,entry['args'])
        if any(bad in s for s in [title, quote, label, note]+[f for f,_ in fields]
               for bad in ('/-','-/','«','»','\n','\r')):
            raise ValueError(('节选含特殊字符',key))
        ns = 'LocalLaw.Excerpts.V'+uid
        name = ns+'.checks'
        if name in names or len({b for _,b in cases}) < 2:
            raise ValueError(name)
        names.add(name)
        lean_line = sum(s.count('\n') for s in chunks)+2
        law['excerpt'] = path, line, lean_line, label
        params = '\n    '.join(f'(«{f}» : {t})' for f,t in fields)
        result = 'Option Bool' if entry['kind']=='行为' else 'Bool'
        tests = ' ∧\n    '.join(f'checkRule {a} = {b}' for a,b in cases)
        chunks.append(f'''
/- 《{title}》 · 原文第 {line} 行起
{law["source"]}
{quote}

{label}。{note}
-/
namespace {ns}

def checkRule
    {params} : {result} :=
  {expr}

theorem checks :
    {tests} := by decide

end {ns}
''')
    imports.add(module(path))
    out[path] = ''.join(chunks)
