import Std

/- 《安庆市危险化学品安全管理条例》
安庆市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市危险化学品安全管理条例»

/- 原文
第一条　为了加强危险化学品安全管理，预防危险化学品事故，保障人民群众生命财产安全，保护环境，根据《中华人民共和国安全生产法》《中华人民共和国危险化学品安全法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 第一条立法目的。预防事故与保护环境均为明示目的。 -/
def article1Rule (prevention environment : Bool) : Bool := prevention && environment
theorem article1Boundary : article1Rule true true = true := by decide
example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内危险化学品建设项目的规划、建设以及危险化学品生产、储存、使用、经营、运输等活动的安全管理。
法律、法规对燃气的安全管理、废弃危险化学品的处置另有规定的，依照其规定。
民用爆炸物品、烟花爆竹、放射性物品、核能物质以及用于国防科研生产的危险化学品的安全管理，不适用本条例。
-/

/- 第一款和第三款。市域内列举活动且未被第三款排除时适用。 -/
def article2Rule (localActivity excluded : Bool) : Bool := localActivity && !excluded
theorem article2Boundary : article2Rule true false = true := by decide
example : article2Rule true false = true := by decide
example : article2Rule true true = false := by decide

/- 原文
第三条　本条例所称的危险化学品，是指具有毒害、腐蚀、爆炸、燃烧、助燃等性质，对人体、设施、环境具有危害，且列入国家危险化学品目录的化学品。
-/

/- 定义中的目录与危害条件。范围判定包括国家目录和危害条件，危害条件合并条文所述性质及危害。 -/
def article3Rule (listed hazardCriteria : Bool) : Bool := listed && hazardCriteria
theorem article3Boundary : article3Rule true true = true := by decide
example : article3Rule true true = true := by decide
example : article3Rule true false = false := by decide

/- 原文
第四条　危险化学品安全管理工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全。
危险化学品安全管理工作应当坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针。
危险化学品安全管理工作实行管行业必须管安全、管业务必须管安全、管生产经营必须管安全，强化和落实单位主体责任与政府监管责任，建立单位负责、职工参与、政府监管、行业自律、社会监督的机制。
-/

/- 第三款责任机制。单位主体责任和政府监管责任均须落实。 -/
def article4Rule (entityResponsibility governmentOversight : Bool) : Bool := entityResponsibility && governmentOversight
theorem article4Boundary : article4Rule true true = true := by decide
example : article4Rule true true = true := by decide
example : article4Rule true false = false := by decide

/- 原文
第六条　承担危险化学品的生产、储存、使用、经营、运输安全监督管理职责的部门（以下统称负有危险化学品安全监督管理职责的部门），依照下列规定履行职责：
（一）应急管理部门负责危险化学品安全生产监督管理工作和危险化学品安全监督管理综合工作，对新建、改建、扩建生产、储存危险化学品（包括使用长输管道输送危险化学品，下同）的建设项目进行安全条件审查和安全设施设计审查，依法核发危险化学品安全生产许可证、危险化学品安全使用许可证和危险化学品经营许可证，组织危险化学品事故应急处置。
（二）公安机关负责危险化学品的公共安全管理，核发剧毒化学品购买许可证、剧毒化学品道路运输通行证，并负责危险化学品运输车辆的道路交通安全管理。
（三）市场监督管理部门负责依法签发危险化学品生产、储存、经营、运输企业营业执照；负责对纳入工业产品生产许可证管理目录的危险化学品及其包装物、容器（不包括储存危险化学品的固定式大型储罐，下同），实施工业产品生产许可证管理和产品质量监督。
（四）海关依法负责对进出口危险化学品及其包装实施检验。
（五）生态环境部门负责废弃危险化学品处置的监督管理，组织危险化学品的环境危害性鉴定和环境风险程度评估，负责对新化学物质环境管理登记情况进行环境监督管理，依照职责分工调查相关危险化学品环境污染事故和生态破坏事件，负责危险化学品事故现场的应急环境监测。
（六）交通运输部门负责危险化学品道路、水路运输活动安全监督管理，负责危险化学品道路运输、水路运输的许可或者备案，以及运输工具的安全监督管理，负责危险化学品道路运输企业、水路运输企业驾驶人员、船员、装卸管理人员、押运人员、申报人员、集装箱装箱现场检查员的资格认定。铁路管理部门依法负责危险化学品铁路运输及其运输工具的安全管理。民用航空管理部门依法负责危险化学品航空运输以及航空运输企业及其运输工具的安全监督管理。
（七）卫生健康部门负责组织、协调危险化学品事故受伤人员的医疗卫生救援工作，负责危险化学品毒性鉴定的管理，负责危险化学品单位职业健康的监督管理，负责医疗卫生机构危险化学品使用、储存的安全监督管理。
（八）邮政管理部门负责依法查处寄递危险化学品的行为。
（九）发展和改革部门牵头组织化工园区认定申报，负责运行的油气长输管线的安全监管。
（十）工业和信息化部门依照职责负责危险化学品生产、储存的相关产业规划和布局，并推动落后工艺、产能退出。
（十一）自然资源和规划部门负责在编制国土空间规划时，将危险化学品建设项目及化工园区、储存危险化学品的专门区域和周边安全控制距离等有关内容按程序纳入当地国土空间规划，并做好规划监督实施。
（十二）其他部门依照各自职责履行危险化学品安全监督管理职责。
对因涉及新兴行业、领域，危险化学品安全监管职责不明确的，由县级以上人民政府按照业务相近的原则确定监督管理部门。
-/

/- 第四项海关职责。海关检验适用于进出口危险化学品及其包装。 -/
def article6Rule (crossBorder goodsOrPackaging : Bool) : Bool := crossBorder && goodsOrPackaging
theorem article6Boundary : article6Rule true true = true := by decide
example : article6Rule true true = true := by decide
example : article6Rule true false = false := by decide

/- 原文
第七条　市、县（市、区）人民政府的负有危险化学品安全监督管理职责的单位和部门按照管行业必须管安全的要求，履行下列监管职责：
（一）排查本行业、领域内危险化学品安全风险，建立危险化学品安全风险分布档案，建立危险化学品重大危险源数据库；
（二）依据法律法规和有关规定要求，制定本部门危险化学品监管的权力清单和责任清单；
（三）负责本行业、领域事故风险和隐患排查治理的监督管理工作；组织开展本行业、领域内危险化学品隐患排查治理工作；督促本行业、领域内危险化学品单位建立并实行风险管控和隐患排查治理制度，消除安全生产事故隐患；
（四）按照规定上报危险化学品安全生产事故，参与本行业、领域危险化学品安全生产事故应急救援；
（五）及时移送本行业、领域内应当由其他有关部门依法处罚的危险化学品案件线索，并形成记录备查；
（六）参加危险化学品联合执法检查。
-/

/- 第二项清单职责。监管部门须制定权力清单和责任清单。 -/
def article7Rule (powerList responsibilityList : Bool) : Bool := powerList && responsibilityList
theorem article7Boundary : article7Rule true true = true := by decide
example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide

/- 原文
第九条　市人民政府可以根据危险化学品的危险特性，针对城镇不同区域对危险化学品生产、储存、使用、经营、运输活动依法实行禁止、限制和控制管理，按照国家规定制定公布本行政区域内危险化学品禁止、限制和控制目录，降低危险化学品安全风险。
-/

/- 目录制定公布。目录权限包含依国家规定制定及公布。 -/
def article9Rule (nationalRulesFollowed published : Bool) : Bool := nationalRulesFollowed && published
theorem article9Boundary : article9Rule true true = true := by decide
example : article9Rule true true = true := by decide
example : article9Rule true false = false := by decide

/- 原文
第十条　市、县（市、区）人民政府应当加强对危险化学品安全生产监督管理的保障，将下列经费纳入年度本级财政预算：
（一）查封、扣押的危险化学品的运输、储存、处理费用；
（二）市、县（市、区）人民政府及其有关部门为危险化学品事故应急救援队伍配备应急抢险装备器材和防护用品的费用；
（三）奖励单位或者个人举报危险化学品违法行为的费用；
（四）市、县（市、区）人民政府及其有关部门按照规定购买应急救援人员人身意外伤害保险的费用；
（五）应当纳入年度本级财政预算的危险化学品安全监管的其他费用。
-/

/- 第三项经费。单位和个人举报奖励费用均列入本级年度预算。 -/
def article10Rule (entityRewardsBudgeted individualRewardsBudgeted : Bool) : Bool := entityRewardsBudgeted && individualRewardsBudgeted
theorem article10Boundary : article10Rule true true = true := by decide
example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide

/- 原文
第十一条　各类产业园区管理机构根据有关法律、法规规定和市人民政府授权履行危险化学品监管职责。化工园区应当实施安全生产一体化监管，分区实行园区封闭化管理，并建立健全安全生产管理机构，配足安全生产管理人员，加强危险化学品信息化建设，实现信息化安全监测、监控和预警。
-/

/- 第二句人员和机构。化工园区须健全安全生产管理机构并配足管理人员。 -/
def article11Rule (safetyOffice enoughStaff : Bool) : Bool := safetyOffice && enoughStaff
theorem article11Boundary : article11Rule true true = true := by decide
example : article11Rule true true = true := by decide
example : article11Rule true false = false := by decide

/- 原文
第十二条　市、县（市、区）人民政府及其有关部门应当按照强化监督与便利服务相结合原则，科学设置危险化学品监管工作程序，优化工作流程，简化办事环节，实施网上公开办理，接受社会监督；加强危险化学品方面的法律、法规和相关知识的宣传，增强全社会安全生产意识。
-/

/- 第一句办理程序。实施网上公开办理并接受社会监督。 -/
def article12Rule (publicOnlineService publicOversight : Bool) : Bool := publicOnlineService && publicOversight
theorem article12Boundary : article12Rule true true = true := by decide
example : article12Rule true true = true := by decide
example : article12Rule true false = false := by decide

/- 原文
第十四条　新建危险化学品生产建设项目应当进入化工园区，与其他行业生产装置配套建设的项目和符合国家规定的其他项目除外。
除为化工企业提供配套服务的企业外，非化工企业禁止进入化工园区。
-/

/- 第一款选址。新建生产项目应进入化工园区，配套项目及符合国规的其他项目除外。 -/
def article14Rule (inPark supporting nationalException : Bool) : Bool := inPark || supporting || nationalException
theorem article14Boundary : article14Rule false true false = true := by decide
example : article14Rule false true false = true := by decide
example : article14Rule false false false = false := by decide

/- 原文
第十五条　未进入化工园区的现有危险化学品生产企业，不得进行扩大规模、增加生产品种等扩能改造建设。
鼓励企业进行改善安全条件的技术改造。
危险化学品生产、储存单位周边有其他新建、改建、扩建项目时，批准建设的管理部门应当根据法律、法规、国家标准、技术规范规定的安全距离要求，以及安全生产、环境保护、城市管理、港口等行业管理部门划定、审定的安全保护范围和控制要求，在规划环节加强对有关建设项目的准入管理。
-/

/- 第一款扩能改造。园区外现有生产企业不得扩能改造。 -/
def article15Rule (existing outside expansion : Bool) : Bool := !(existing && outside && expansion)
theorem article15Boundary : article15Rule true true false = true := by decide
example : article15Rule true true false = true := by decide
example : article15Rule true true true = false := by decide

/- 原文
第十七条　冶金、有色、建材、机械、轻工、纺织、烟草、商贸等行业企业以及其他生产经营单位配套建设的危险化学品生产装置和储存设施按照下列规定执行：
（一）新建、改建、扩建项目，其安全设施应当与主体工程同时设计、同时施工、同时投入生产和使用（以下简称“三同时”）。
（二）对未经规范设计的危险化学品生产装置和储存设施的建设项目，应当按照规定进行安全设计核查，消除安全隐患。
（三）安全设施“三同时”以及安全设计核查应当报县级应急管理部门备案，并抄送行业管理部门。涉及重点监管的危险化工工艺、重点监管的危险化学品和重大危险源的建设项目报市应急管理部门备案，并抄送市行业管理部门。
-/

/- 第三项普通项目备案。非市级备案情形向县应急管理部门备案并抄送行业管理部门。 -/
def article17Rule (countyFiling industryCopy : Bool) : Bool := countyFiling && industryCopy
theorem article17Boundary : article17Rule true true = true := by decide
example : article17Rule true true = true := by decide
example : article17Rule true false = false := by decide

/- 原文
第二十一条　化工园区内的化工企业可以在内部建设中试项目，参照化工生产项目进行管理，但不得与生产装置在同一建构筑物内。禁止在生产装置上进行危险化学品新工艺的中试和工业化试验。
涉及危险化学品研制开发的企业应当建立过程安全管理体系，开展新工艺的安全风险评估，并加强研制过程的安全管理，确保研制开发过程安全。
化工园区管理机构应当建立涉及危险化学品研制开发企业的安全管理制度，负责对涉及危险化学品的研制开发企业及其危险化学品的安全监管。
-/

/- 第三款园区管理职责。园区机构应建立相关管理制度并履行监管职责。 -/
def article21Rule (rulesEstablished oversightPerformed : Bool) : Bool := rulesEstablished && oversightPerformed
theorem article21Boundary : article21Rule true true = true := by decide
example : article21Rule true true = true := by decide
example : article21Rule true false = false := by decide

/- 原文
第二十二条　危险化学品的生产、进口单位应当申请对其生产、进口的危险特性尚未确定的化学品进行物理危险性鉴定。经鉴定分类属于危险化学品的，按照危险化学品相关规定管理。
-/

/- 第一句鉴定申请条件。生产或进口单位对危险特性未确定的化学品申请物理危险性鉴定。 -/
def article22Rule (producer importer undetermined : Bool) : Bool := (producer || importer) && undetermined
theorem article22Boundary : article22Rule false true true = true := by decide
example : article22Rule false true true = true := by decide
example : article22Rule true false false = false := by decide

/- 原文
第二十三条　企业、学校、科研机构、医疗卫生机构、检测机构、检验机构等使用危险化学品的单位应当建立危险化学品使用过程记录制度，如实记录危险化学品的品种、用途、使用方式、使用情况和储存数量、装置、设施等信息。
-/

/- 记录义务。使用单位应建立记录制度并如实记录。 -/
def article23Rule (recordSystem accurateRecords : Bool) : Bool := recordSystem && accurateRecords
theorem article23Boundary : article23Rule true true = true := by decide
example : article23Rule true true = true := by decide
example : article23Rule true false = false := by decide

/- 原文
第二十八条　成品油零售经营企业为施工工地、农田作业、水利建设以及应急救援等大型机械设备提供现场成品油加油服务的，需经批准，并具备下列条件：
（一）加油车应当符合国家标准要求的安全技术条件，并按照国家有关规定定期进行安全技术检验，应当悬挂或者喷涂符合国家标准要求的警示标志；
（二）对从业人员进行安全生产教育培训，保证从业人员具备必要的安全生产知识，熟悉相关安全生产规章制度和安全操作规程，掌握本岗位的安全操作技能，了解事故应急处理措施；
（三）应当配备押运安全员，并保证所运输的成品油处于押运安全员的监控之下；
（四）法律法规规定的其他条件。
市应急管理部门应当会同交通运输、商务、市场监督管理、公安、生态环境等部门制定现场成品油加油服务的具体管理措施，报市人民政府批准后执行。
-/

/- 末款具体管理措施。市应急管理部门会同有关部门制定措施并报市政府批准后执行。 -/
def article28Rule (jointlyDrafted cityApproved : Bool) : Bool := jointlyDrafted && cityApproved
theorem article28Boundary : article28Rule true true = true := by decide
example : article28Rule true true = true := by decide
example : article28Rule true false = false := by decide

/- 原文
第三十一条　市、县（市）人民政府应当结合本地实际，建设或者确定危险化学品道路运输车辆公共专用停车场，应当配备消防、环保设施并设置明显警示标志。
交通运输、生态环境、住房和城乡建设、消防救援部门依照下列职责对危险化学品道路运输车辆专用停车场进行监管：
（一）交通运输部门负责停放的危险化学品运输车辆的安全管理。
（二）生态环境部门负责危险化学品残液处置及废水、废气处理的监督管理。
（三）住房和城乡建设部门负责危险化学品运输车辆停车场消防设施的验收管理。
（四）消防救援部门负责危险化学品运输车辆停车场消防设施配备的监督检查工作。
公安机关负责对危险化学品运输车辆违法停放的监督管理，严禁危险化学品车辆停放在学校、医院、居民区、道路平交路口等人员密集场所。
-/

/- 第一款公共专用停车场。建设或者确定公共专用停车场。 -/
def article31Rule (built designated : Bool) : Bool := built || designated
theorem article31Boundary : article31Rule false true = true := by decide
example : article31Rule false true = true := by decide
example : article31Rule false false = false := by decide

/- 原文
第三十四条　穿越厂区外公共区域的危险化学品输送管道所有权或者运行管理权的单位（以下简称管道单位）应当建立、健全并落实有关危险化学品管道安全生产的规章制度和操作规程。
管道单位应当将管道巡查和管理人员名单报管道穿越区域县级人民政府管道安全保护管理部门，按月报告隐患排查情况；情况紧急的应当立即报告。
非管道单位原因造成的管道隐患，由属地人民政府协调，督促隐患整改。
-/

/- 第二款隐患报告。紧急情形应立即报告，普通情形按月报告。 -/
def article34Rule (urgent immediate monthly : Bool) : Bool := if urgent then immediate else monthly
theorem article34Boundary : article34Rule true true false = true := by decide
example : article34Rule true true false = true := by decide
example : article34Rule true false true = false := by decide

/- 原文
第三十六条　公众发现、捡拾的无主危险化学品，由公安机关接收。
公安机关接收或者有关部门依法没收的危险化学品，需要进行无害化处理的，交由生态环境部门组织其认定的专业单位进行处理，或者交由有关危险化学品生产企业进行处理。公安机关应当配合生态环境部门做好剧毒化学品废弃物的转移处置的监管工作。
-/

/- 第一款公众发现无主物接收。公众发现或捡拾且无主的危险化学品由公安接收。 -/
def article36Rule (foundByPublic ownerless : Bool) : Bool := foundByPublic && ownerless
theorem article36Boundary : article36Rule true true = true := by decide
example : article36Rule true true = true := by decide
example : article36Rule true false = false := by decide

/- 原文
第三十八条　市、县（市、区）人民政府根据需要，可以依法制定危险化学品联合执法办法，保障公共安全。
-/

/- 联合执法办法制定权限。市县政府根据需要依法制定。 -/
def article38Rule (needed legalRequirementsMet : Bool) : Bool := needed && legalRequirementsMet
theorem article38Boundary : article38Rule true true = true := by decide
example : article38Rule true true = true := by decide
example : article38Rule true false = false := by decide

/- 原文
第三十九条　危险化学品生产、储存以及使用危险化学品从事生产的单位应当制定安全作业方案和生产安全事故应急预案，加强应急管理，配备安全生产管理人员，建立专职或者兼职应急救援队伍，制定落实全员应急管理制度，并根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练。
-/

/- 演练频次。综合或专项演练每年至少一次，现场处置演练每半年至少一次。 -/
def article39Rule (annual firstHalf secondHalf : Nat) : Bool := decide (1 ≤ annual ∧ 1 ≤ firstHalf ∧ 1 ≤ secondHalf)
theorem article39Boundary : article39Rule 1 1 1 = true := by decide
example : article39Rule 1 1 1 = true := by decide
example : article39Rule 1 2 0 = false := by decide

/- 原文
第四十一条　市、县（市、区）人民政府以及各类产业园区应当建立或者整合本区域危险化学品事故应急救援队伍，储备事故应急救援物资，实行事故应急救援的统一指挥。
事故应急救援的统一指挥体系依照有关法律法规的规定由市、县（市、区）人民政府确定。
-/

/- 第一款救援队伍。区域救援队伍可以建立或整合。 -/
def article41Rule (established integrated : Bool) : Bool := established || integrated
theorem article41Boundary : article41Rule false true = true := by decide
example : article41Rule false true = true := by decide
example : article41Rule false false = false := by decide

/- 原文
第四十三条　违反本条例第十八条第二款规定，生产经营单位将场所出租给不具备安全生产条件或相应资质的单位或者个人从事危险化学品生产、储存等活动的，由应急管理部门责令停止违法行为，有违法所得的，没收违法所得，并处罚款。
-/

/- 违法所得没收。发生本条所列违法出租且有违法所得时予以没收。 -/
def article43Rule (unlawfulRental hasProceeds : Bool) : Bool := unlawfulRental && hasProceeds
theorem article43Boundary : article43Rule true true = true := by decide
example : article43Rule true true = true := by decide
example : article43Rule true false = false := by decide

/- 原文
第五十条　本条例中“违法所得”按照下列规定计算：
（一）生产、加工产品的，以生产、加工产品的销售收入作为违法所得；
（二）销售商品的，以销售收入作为违法所得；
（三）提供安全生产中介、租赁等服务的，以服务收入或者报酬作为违法所得；
（四）销售收入无法计算的，按当地同类同等规模的生产经营单位的平均销售收入计算；
（五）服务收入、报酬无法计算的，按照当地同行业同种服务的平均收入或者报酬计算。
-/

/- 第三项和第五项服务收入。可计算时取服务收入或报酬，否则取当地同业同种服务平均额。 -/
def article50Rule (income : Option Nat) (localAverage expected : Nat) : Bool := decide (income.getD localAverage = expected)
theorem article50Boundary : article50Rule none 8 8 = true := by decide
example : article50Rule none 8 8 = true := by decide
example : article50Rule (some 3) 8 8 = false := by decide

/- 原文
第五十一条　本条例自2026年10月1日起实施。
-/

/- 施行日。以年月日编码比较条文所载起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article51Rule (day : Nat) : Bool := decide (20261001 ≤ day)
theorem article51Boundary : article51Rule 20261001 = true := by decide
example : article51Rule 20261001 = true := by decide
example : article51Rule 20260930 = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市危险化学品安全管理条例»
