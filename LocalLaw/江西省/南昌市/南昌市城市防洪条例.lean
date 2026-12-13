import Std

/- 《南昌市城市防洪条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612873a805319e
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市城市防洪条例»

/- 原文
第一条　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障城市建设和生产顺利进行，根据《中华人民共和国防洪法》及其他有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的中的防洪减灾。条例以防治洪水并防御、减轻洪涝灾害为目的之一 -/
def floodMitigationPurpose (controlsFloods addressesFloodDamage : Bool) : Bool :=
  controlsFloods && addressesFloodDamage
theorem floodMitigationPurposeCriterion : floodMitigationPurpose false true = false := by
  decide
example : floodMitigationPurpose true true = true := by decide
example : floodMitigationPurpose false true = false := by decide

/- 原文
第三条　本条例所称城市防洪，是指在市城市防洪规划范围内进行的防治洪水、防御或者减轻洪涝灾害的各项活动。
-/

/- 城市防洪定义。活动须位于城市防洪规划范围内，且属于防治洪水、防御或减轻洪涝灾害 -/
def urbanFloodControl (inPlan controls prevents mitigates : Bool) : Bool :=
  inPlan && (controls || prevents || mitigates)
theorem urbanFloodControlCriterion (controls prevents mitigates : Bool) : urbanFloodControl false controls prevents mitigates = false := by
  rfl
example : urbanFloodControl true false false true = true := by decide
example : urbanFloodControl false true true true = false := by decide

/- 原文
第十五条　在河道管理范围内进行下列活动，应当按照管理权限报经水主管部门批准；涉及其他部门的，由水主管部门会同有关部门批准：
（一）采砂、采石、取土、淘金；
（二）爆破、钻探、挖筑鱼塘；
（三）在河道滩地存放物料、开采地下资源。
从事前款所列活动，必须按照批准的范围和作业方式进行。
-/

/- 列明活动的批准机关。涉及其他部门时由水主管部门会同有关部门批准 -/
def riverActivityApproved (waterApproved involvesOther otherApproved : Bool) : Bool :=
  waterApproved && (!involvesOther || otherApproved)
theorem riverActivityApprovedCriterion : riverActivityApproved true true false = false := by
  decide
example : riverActivityApproved true false false = true := by decide
example : riverActivityApproved true true false = false := by decide

/- 原文
第二十条　堤防工程管理范围按照以下规定划定：
（一）赣东大堤、富大有堤、新洲堤，其管理范围为迎水面和背水面堤脚外不少于50米（水平距离，其中险段自压浸台脚起算，下同）；
（二）保护耕地5万亩以上的重点堤防，其管理范围为迎水面和背水面堤脚外不少于30米；
（三）其他堤防的管理范围为迎水面和背水面堤脚外不少于20米。
前款三类堤防的保护范围为管理范围边缘分别外延200米、150米、100米。
-/

/- 三类堤防管理范围及外延。按条文三类顺序核对双侧管理范围下限及保护范围外延 -/
def leveeBounds (category waterSide landSide extension : Nat) : Bool :=
  let (minimum, outer) := if category = 1 then (50, 200) else if category = 2 then (30, 150) else (20, 100)
  decide (1 ≤ category ∧ category ≤ 3 ∧ minimum ≤ waterSide ∧ minimum ≤ landSide ∧ extension = outer)
theorem leveeBoundsCriterion (a b e : Nat) : leveeBounds 1 a b e = true ↔ 50 ≤ a ∧ 50 ≤ b ∧ e = 200 := by
  simp [leveeBounds]
example : leveeBounds 2 30 30 150 = true := by decide
example : leveeBounds 2 30 29 150 = false := by decide

/- 原文
第二十三条　在堤防工程、水闸、泵站等城市防洪工程设施的保护范围内，禁止爆破、取土、采石、打井等危害城市防洪工程设施安全的活动。
在堤防工程、水闸、泵站等城市防洪工程设施的管理范围内，除禁止前款规定的活动外，禁止弃置矿渣、石渣、煤灰、泥土、垃圾，建设建筑物、构筑物，堆放物料（防汛物资除外），挖掘草皮以及挖塘、开沟、挖窑、葬坟等危害城市防洪工程设施安全的活动。
-/

/- 管理范围内堆放物料。禁止在管理范围内堆放非防汛物资 -/
def materialStorageProhibited (inManagementArea floodSupplies : Bool) : Bool :=
  inManagementArea && !floodSupplies
theorem materialStorageProhibitedCriterion (inManagementArea : Bool) : materialStorageProhibited inManagementArea true = false := by
  cases inManagementArea <;> rfl
example : materialStorageProhibited true false = true := by decide
example : materialStorageProhibited true true = false := by decide

/- 原文
第二十九条　城市防汛抗洪工作实行各级人民政府行政首长负责制，统一指挥、分级分部门负责。
-/

/- 防汛抗洪工作责任制。实行行政首长负责制，统一指挥并分级、分部门负责 -/
def floodCommandArrangement (administrativeHeadResponsible unifiedCommand tieredResponsibility departmentalResponsibility : Bool) : Bool :=
  administrativeHeadResponsible && unifiedCommand && tieredResponsibility && departmentalResponsibility
theorem floodCommandArrangementCriterion : floodCommandArrangement false true true true = false := by
  decide
example : floodCommandArrangement true true true true = true := by decide
example : floodCommandArrangement false true true true = false := by decide

/- 原文
第三十二条　市城市防汛指挥机构的主要职责是：
（一）贯彻实施有关防汛工作的法律、法规和政策，执行上级有关防汛工作的命令、指示，对城市防汛、抗洪、排涝工作进行具体部署，负责执行市城市防御洪水方案并检查下级城市防汛指挥机构贯彻执行情况，督促开展防汛宣传教育工作；
（二）负责检查、督促下级城市防汛指挥机构的防汛组织领导、防汛队伍、物资器材、抢险措施的落实工作；
（三）负责检查、督促所管辖河道、渠道、堤防的清障工作，对清障不力的及时进行协调、处理；
（四）掌握水情、雨情、防洪工程运行状况，根据不同情况做出相应的部署；
（五）指导下级城市防汛指挥机构做好防汛抢险的技术分析并提出处理方案。
-/

/- 市指挥机构第三项职责。检查督促所辖河道渠道堤防清障，并及时协调处理清障不力的情况 -/
def cityClearanceOversight (inspects supervises respondsPromptlyToInadequateClearance : Bool) : Bool :=
  inspects && supervises && respondsPromptlyToInadequateClearance
theorem cityClearanceOversightCriterion : cityClearanceOversight false true true = false := by
  decide
example : cityClearanceOversight true true true = true := by decide
example : cityClearanceOversight false true true = false := by decide

/- 原文
第三十三条　区城市防汛指挥机构的主要职责是：
1.  贯彻执行市城市防汛指挥机构防汛、抗洪、排涝工作的指示、命令、规定和部署；
（二）负责所管辖堤防的防守和渠道、水闸、泵站等城市防洪工程设施的管理；
（三）负责完成所管辖堤防的清障检查；
（四）负责所管辖的防汛队伍组建、物资器材准备及抢险措施落实等工作；
（五）负责对所辖区域内的单位、居民定期进行防洪宣传教育，普及防洪知识，提高水患意识。
-/

/- 区指挥机构第五项职责。面向辖区内单位和居民定期开展防洪宣传教育 -/
def districtFloodEducation (coversOrganizations coversResidents periodic : Bool) : Bool :=
  coversOrganizations && coversResidents && periodic
theorem districtFloodEducationCriterion : districtFloodEducation false true true = false := by
  decide
example : districtFloodEducation true true true = true := by decide
example : districtFloodEducation false true true = false := by decide

/- 原文
第三十四条　下列部门和机构在防汛抗洪中的主要职责是：
（一）水主管部门负责组织防洪抢险的日常工作、城市水毁防洪工程设施的修复和技术指导工作，城市防洪工程设施的监督管理，保障运行安全以及排涝工程设施的维护管理；
（二）水文管理机构负责及时提供雨情、水情信息和洪水的预测、预报；
（三）气象部门负责及时提供气象预报和雨情、暴雨形势分析工作；
（四）电力部门负责供电系统的安全运行，保障电力供应；
（五）计划、经贸、商贸、财政、民政、物资、农业、粮食、林业等部门按照各自职责负责防汛物资、经费、燃料、生产救灾物资、救济口粮的安排和供应工作；
（六）卫生、医药部门按照各自职责负责医疗、救护、防疫队伍的组建工作，预防控制传染病发生、蔓延工作和救灾药品供应工作；
（七）交通部门、铁路和民航管理机构负责防汛抢险和救灾物资运输，所需车辆、船舶、飞机的调度以及铁路、公路、机场防汛抢险的组织、指挥工作；
（八）电信部门负责通信联络和本系统通信设施的防洪抢险工作，保证汛期通信联络畅通；
（九）公安部门负责防汛抢险的治安保卫工作和交通指挥；
（十）环境保护部门负责进行环境保护评估；
（十一）新闻单位负责按照规定及时发布防汛的有关信息。
其他有关部门负责按期完成所承担的防汛任务。
-/

/- 新闻单位职责。依规及时发布防汛有关信息 -/
def floodNewsPublication (compliesWithPublicationRules timely : Bool) : Bool :=
  compliesWithPublicationRules && timely
theorem floodNewsPublicationCriterion : floodNewsPublication false true = false := by
  decide
example : floodNewsPublication true true = true := by decide
example : floodNewsPublication false true = false := by decide

/- 原文
第三十八条　在紧急防汛期，城市防汛指挥机构根据防汛抗洪的需要，有权在其管辖范围内调用物资、设备、交通运输工具和人力，决定采取取土占地、砍伐林木、清除阻水障碍物和其他必要的紧急措施；必要时，公安、交通等有关部门按照城市防汛指挥机构的决定，依法实施陆地和水面交通管制。
依照前款规定调用的物资、设备、交通运输工具等，在汛期结束后应当及时归还；造成损坏或者无法归还的，按照国务院有关规定给予适当补偿或者作其他处理。取土占地、砍伐林木的，在汛期结束后依法向有关部门补办手续；当地人民政府对取土后的土地组织复垦，对砍伐的林木组织补种。
-/

/- 调用财物的汛后归还。依法调用的财物在汛期结束后应及时归还，损坏或无法归还时另行处理 -/
def returnRequisitionedProperty (requisitioned seasonEnded damaged cannotReturn : Bool) : Bool :=
  requisitioned && seasonEnded && !damaged && !cannotReturn
theorem returnRequisitionedPropertyCriterion (requisitioned damaged cannotReturn : Bool) : returnRequisitionedProperty requisitioned false damaged cannotReturn = false := by
  cases requisitioned <;> rfl
example : returnRequisitionedProperty true true false false = true := by decide
example : returnRequisitionedProperty true false false false = false := by decide

/- 原文
第四十条　中国人民解放军、中国人民武装警察部队和民兵在本市执行城市防汛抗洪任务时，各级人民政府、防汛指挥机构和有关单位应当为其提供便利条件。
-/

/- 防汛抗洪期间提供便利。有关单位等应为列明人员在本市执行城市防汛抗洪任务提供便利 -/
def floodMissionFacilitation (listedPersonnel withinCity performingUrbanFloodResponse : Bool) : Bool :=
  listedPersonnel && withinCity && performingUrbanFloodResponse
theorem floodMissionFacilitationCriterion : floodMissionFacilitation false true true = false := by
  decide
example : floodMissionFacilitation true true true = true := by decide
example : floodMissionFacilitation false true true = false := by decide

/- 原文
第四十六条　违反本条例规定有下列行为之一的，由水主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，对单位可以处1万元以上5万元以下的罚款；对个人可以处500元以上1万元以下的罚款：
（一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物的；
（二）在河道、湖泊管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动的；
（三）在行洪河道内种植阻碍行洪林木和高秆作物的。
-/

/- 可处罚款的主体区间。单位与个人适用不同的罚款区间，两端包括在内 -/
def floodObstructionFine (organization : Bool) (amount : Nat) : Bool :=
  if organization then decide (10000 ≤ amount ∧ amount ≤ 50000) else decide (500 ≤ amount ∧ amount ≤ 10000)
theorem floodObstructionFineCriterion (amount : Nat) : floodObstructionFine false amount = true ↔ 500 ≤ amount ∧ amount ≤ 10000 := by
  simp [floodObstructionFine]
example : floodObstructionFine true 50000 = true := by decide
example : floodObstructionFine false 10001 = false := by decide

/- 原文
第四十七条　违反本条例规定，未经批准在河道管理范围内采砂、采石、取土、淘金的，由水主管部门责令纠正违法行为，造成损失的，责令赔偿损失，并可以处违法所得1倍以上2倍以下的罚款。
违反本条例规定，未经批准在河道管理范围内进行爆破、钻探、挖筑鱼塘等活动，或者在河道滩地存放物料、开采地下资源的，由水主管部门责令纠正违法行为，恢复原貌，或者赔偿损失，或者采取补救措施，并可以处恢复原貌或者采取补救措施所需资金10%以上20%以下罚款。
-/

/- 第一款违法所得倍数罚款。第一款罚款以下限为违法所得、以上限为违法所得两倍 -/
def unauthorizedExtractionFine (proceeds amount : Nat) : Bool :=
  decide (proceeds ≤ amount ∧ amount ≤ 2 * proceeds)
theorem unauthorizedExtractionFineCriterion (proceeds amount : Nat) : unauthorizedExtractionFine proceeds amount = true ↔ proceeds ≤ amount ∧ amount ≤ 2 * proceeds := by
  simp [unauthorizedExtractionFine]
example : unauthorizedExtractionFine 300 600 = true := by decide
example : unauthorizedExtractionFine 300 601 = false := by decide

/- 原文
第五十一条　违反本条例规定有下列行为之一的，由水主管部门责令停止违法行为，采取补救措施，可以处1000元以上５万元以下的罚款：
（一）在堤防工程、水闸、泵站等城市防洪工程设施管理范围内进行爆破、取土、采石、打井、堆放物料（防汛物资除外）、挖掘草皮以及挖塘、开沟、挖窑、葬坟等活动，或者弃置矿渣、石渣、煤灰、泥土、垃圾，或者建设建筑物、构筑物，危害城市防洪工程设施安全的；
（二）在堤上行驶铁轮式、履带式或者重型车辆的。
-/

/- 可处罚款区间。条文所列违法行为可并处罚款的区间为一千元至五万元 -/
def floodFacilityFine (amount : Nat) : Bool :=
  decide (1000 ≤ amount ∧ amount ≤ 50000)
theorem floodFacilityFineCriterion (amount : Nat) : floodFacilityFine amount = true ↔ 1000 ≤ amount ∧ amount ≤ 50000 := by
  simp [floodFacilityFine]
example : floodFacilityFine 1000 = true := by decide
example : floodFacilityFine 50001 = false := by decide

/- 原文
第五十二条　阻碍、威胁防汛指挥机构、水主管部门和其他有关部门的工作人员依法执行职务，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，由有关主管机关或者所在单位依法给予行政处分，违反《中华人民共和国治安管理处罚法》的，由公安机关依法处罚。
-/

/- 未构成犯罪的行政处分。阻碍或威胁依法履职且未构成犯罪时，由有关主管机关或者所在单位给予行政处分 -/
def obstructionDiscipline (obstructsOrThreatens lawfulDuty criminal : Bool) : Bool :=
  obstructsOrThreatens && lawfulDuty && !criminal
theorem obstructionDisciplineCriterion (obstructsOrThreatens lawfulDuty : Bool) : obstructionDiscipline obstructsOrThreatens lawfulDuty true = false := by
  cases obstructsOrThreatens <;> cases lawfulDuty <;> rfl
example : obstructionDiscipline true true false = true := by decide
example : obstructionDiscipline true true true = false := by decide

/- 原文
第五十六条　国家工作人员有下列行为之一，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，由所在单位或者主管机关给予行政处分：
（一）滥用职权、玩忽职守、徇私舞弊，致使防汛抗洪工作遭受重大损失的；
（二）拒不执行防御洪水方案、防汛抢险指令、防汛调度方案的；
（三）因监管不力致使防洪工程出现质量问题，造成重大险情和损失的。
-/

/- 拒不执行列明方案或指令时的处理分流。国家工作人员有第二项行为且未构成犯罪时，由所在单位或者主管机关给予行政处分 -/
def floodOrderDiscipline (stateEmployee refusesListedOrder criminal : Bool) : Bool :=
  stateEmployee && refusesListedOrder && !criminal
theorem floodOrderDisciplineCriterion (criminal : Bool) : floodOrderDiscipline true false criminal = false := by
  rfl
example : floodOrderDiscipline true true false = true := by decide
example : floodOrderDiscipline true false false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市城市防洪条例»
