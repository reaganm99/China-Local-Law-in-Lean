import Std

/- 《河源市扬尘污染防治条例》
河源市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
-/

namespace LocalLaw.«广东省».«河源市».«河源市扬尘污染防治条例»

/- 原文
第五条　生态环境主管部门对本辖区内扬尘污染防治实施统一监督管理，协调和督促有关部门履行扬尘污染防治管理职责，具体负责工业企业物料堆场扬尘污染防治的监督管理工作。
住房和城乡建设主管部门负责预拌混凝土和预拌砂浆生产单位、已办理施工许可的房屋建筑、市政工程、建（构）筑物拆除、装饰装修工程等扬尘污染防治的监督管理工作。
城市管理和综合执法主管部门负责城市管理、城市建成区违反城乡规划建（构）筑物拆除、市政环卫和市政公用设施、城市道路清扫保洁以及除工业企业、建设工程、港口码头和河道范围之外的物料堆场等扬尘污染防治的监督管理工作。
交通运输主管部门负责铁路、公路、水运等交通基础设施的建设、维修、拆除等施工活动和裸地停车场使用以及公路的清扫保洁和绿化工程、绿化作业、港口码头工程物料贮存、交通运输工程建设用地等扬尘污染防治的监督管理工作。
公安机关交通管理部门负责依法查处余泥渣土、垃圾等易产生扬尘物料运输车辆违反禁行、限行区域和时间通行的道路交通违法行为。
水行政主管部门负责水利工程施工、河道管理范围内砂场以及水利工程范围内的建（构）筑物拆除等扬尘污染防治的监督管理工作。
自然资源主管部门负责矿山开采作业、矿山地质环境治理项目、在册地质灾害治理项目、未确定建设单位的城市建设用地裸露地面、违法用地建（构）筑物拆除工程等扬尘污染防治的监督管理工作。
农业农村主管部门负责农业生产活动排放扬尘污染物和秸秆等农业废弃物综合利用的监督管理工作。
林业、发展改革、财政、应急管理等其他有关主管部门根据各自职责，做好扬尘污染防治的监督管理工作。
-/

/- 城市管理和综合执法主管部门的物料堆场职责。该部门监督除工业企业、建设工程、港口码头和河道范围之外的物料堆场。 -/
def municipalStockyardOversight (stockyard industrial construction port river : Bool) : Bool :=
  stockyard && !(industrial || construction || port || river)

theorem municipalStockyardOversight_accepts : municipalStockyardOversight true false false false false = true := by decide

example : municipalStockyardOversight true false false false false = true := by decide
example : municipalStockyardOversight true false false true false = false := by decide

/- 原文
第十三条　建设工程施工应当采取下列扬尘污染防治措施：
（一）施工围挡外围应当设置公示栏，公示扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报电话等信息。
（二）施工工地边界应当设置硬质、连续密闭的围挡或者围墙，围挡或者围墙底部应当设置不低于二十厘米的硬质防溢座，顶部设置喷雾、喷淋降尘设施。土建工地、市政高架和道路施工等在城市主要干道、景观地区、繁华区域的，其围挡高度不能低于二百五十厘米，其余区域的围挡高度不能低于一百八十厘米。管线铺设工程施工段，其边界应当设置一百五十厘米以上的封闭式或者半封闭式路栏。对于特殊地点及铁路、公路等线状工程无法设置围挡、围墙以及防溢座的，应当设置警示牌，并采取有效措施防止扬尘污染。
（三）城市建成区施工工地出入口内侧应当配备车辆冲洗设备和沉淀设施，车辆出场时应当将车轮、车身清洗干净，不得带泥上路；施工工地出入口通道应当保持清洁，不得有泥浆、泥土和建筑垃圾。
（四）城市建成区施工工地的出入口应当安装扬尘视频监控设备，实时监控车辆出场冲洗情况及车辆车牌号码。建筑面积在五万平方米以上的，应当安装颗粒物在线监测系统，并与相关主管部门的监管系统联网，保证其正常运行和数据真实有效、实时传输。
（五）施工工地的出入口、材料堆放和加工区、生活区、主干道等区域地面应当进行硬底化或者覆盖，并采取洒水等措施。
（六）施工工地内裸露地面四十八小时内不作业的，应当采取定时洒水等措施；超过四十八小时不作业的，应当采取覆盖等措施；超过三个月不作业的，应当采取绿化或者铺装等措施。
（七）施工工地内的建筑土方、建筑垃圾、渣土和散装物料应当及时清运；需要临时堆存在施工工地的，应当集中堆放在围挡内，并采取遮盖密闭式防尘网措施。在施工工地依法使用袋装水泥或者现场搅拌混凝土的，应当采取封闭、降尘等措施。
（八）建筑施工脚手架外侧应当设置符合标准的防尘设施，拆除时应当采取洒水、喷雾等措施。
（九）在实施土石方、地下工程、拆除、爆破等易产生扬尘的工程作业时，应当采取洒水抑尘、湿法施工等措施。
自建房等按规定无需申领施工许可证的小型工程施工时应当采取洒水、覆盖等必要的扬尘污染防治措施，由所在地乡镇人民政府、街道办事处负责该类工程施工的扬尘污染防治的监督管理工作。
-/

/- 施工围挡防溢座和高度。普通围挡的硬质防溢座至少二十厘米。城市主要干道、景观地区、繁华区域内所列工程至少二百五十厘米，其余区域至少一百八十厘米。 -/
def standardBarrierComplies (mainArea : Bool) (height base : Nat) : Bool :=
  decide ((if mainArea then 250 else 180) ≤ height ∧ 20 ≤ base)

theorem mainAreaBarrierBoundary : standardBarrierComplies true 250 20 = true := by decide

example : standardBarrierComplies false 180 20 = true := by decide
example : standardBarrierComplies true 249 20 = false := by decide
example : standardBarrierComplies false 180 19 = false := by decide

/- 原文
第十四条　道路和管线铺设以及水利工程施工除符合本条例第十三条的规定外，还应当根据施工作业方式采取以下防尘措施：
（一）实施路面切割、破碎等作业时，应当在作业表面采取洒水、喷雾等措施；
（二）采取分段开挖、分段回填方式施工的，对已回填后的沟槽，应当采取覆盖或者洒水等措施；
（三）使用风钻挖掘地面和清扫施工现场时，应当进行洒水降尘；
（四）路面开挖施工后，应当及时回填和硬化；需要暂停施工的，对未回填和硬化的路面应当及时遮盖裸露的砂石、泥土等，采取防止跌落措施并设置警示牌。
-/

/- 分段开挖、分段回填工程的沟槽防尘。采用分段开挖回填时，对已回填沟槽应采取覆盖、洒水等措施。 -/
def filledTrenchDustControl (sectional backfilled covered watered otherMeasure : Bool) : Bool :=
  !(sectional && backfilled) || covered || watered || otherMeasure

theorem filledTrenchDustControl_accepts : filledTrenchDustControl true true true false false = true := by decide

example : filledTrenchDustControl true true true false false = true := by decide
example : filledTrenchDustControl true true false false false = false := by decide

/- 原文
第二十二条　市、县（区）人民政府应当加大扬尘污染执法力度，组织建立公安、生态环境、住房和城乡建设、城市管理和综合执法、交通运输、水行政、自然资源、农业农村等相关主管部门之间的联动执法机制，实现信息共享。
生态环境主管部门负责指导、协调污染天气的应对，及时发布环境空气质量预报预警信息，调查、协调解决扬尘污染防治纠纷。
-/

/- 市县区政府联动执法。加大扬尘执法力度，组织建立相关部门联动机制并实现信息共享。 -/
def jointDustEnforcement (strongerEnforcement coordinationOrganized informationShared : Bool) : Bool :=
  strongerEnforcement && coordinationOrganized && informationShared

theorem jointDustEnforcement_accepts : jointDustEnforcement true true true = true := by decide

example : jointDustEnforcement true true true = true := by decide
example : jointDustEnforcement true true false = false := by decide

/- 原文
第三十一条　企业事业单位和其他生产经营者违反本条例规定，未对建筑施工或者贮存易产生扬尘的物料采取有效措施防治扬尘污染，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。
-/

/- 扬尘违法按日连续处罚。经营主体未有效防尘且受到罚款、被责令改正仍拒不改正，作出处罚的机关可以从责令改正次日起按原额按日处罚。 -/
def dailyDustFinePermitted (operator ineffectiveControl fined ordered refused : Bool)
    (orderDay assessmentDay : Nat) : Bool :=
  operator && ineffectiveControl && fined && ordered && refused && decide (orderDay < assessmentDay)

theorem dailyDustFineNotOnOrderDay (day : Nat) :
    dailyDustFinePermitted true true true true true day day = false := by
  simp [dailyDustFinePermitted]

example : dailyDustFinePermitted true true true true true 12 13 = true := by decide
example : dailyDustFinePermitted true true true true false 12 13 = false := by decide

end LocalLaw.«广东省».«河源市».«河源市扬尘污染防治条例»
