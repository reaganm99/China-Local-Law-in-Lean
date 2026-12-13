import Std

/- 《固原市河道管理保护条例》
固原市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市河道管理保护条例»

/- 原文
第一条　为了加强河道管理保护，发挥河道综合功能，推动高质量发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》、《中华人民共和国河道管理条例》等有关法律法规，结合固原市实际，制定本条例。
-/

/- 立法目的。列举三项目的。 -/
def riverPurposeRule (purpose : Nat) : Bool :=
  purpose == 1 || purpose == 2 || purpose == 3

theorem RiverPurpose : riverPurposeRule 1 && riverPurposeRule 2 = true := by decide

example : riverPurposeRule 3 = true := by decide
example : riverPurposeRule 4 = false := by decide

/- 原文
第十一条　全面推行河长湖长制。市、县（区）设立总河长，总河长是本行政区域全面推行河长湖长制工作第一责任人，负责组织领导本行政区域内河道管理保护工作。市、县（区）、乡（镇）设立河长湖长，对辖区内相应河道的管理保护负直接责任，明晰跨行政区域河道管理职责，协调上下游、左右岸实行联防联控，督导下一级河长湖长履职工作。
-/

/- 总河长设置。市及县区设立总河长。层级一至三依次为市、县区及乡镇。 -/
def chiefRiverOfficerRule (level : Nat) : Bool :=
  level == 1 || level == 2

theorem ChiefRiverOfficer : chiefRiverOfficerRule 2 = true := by decide

example : chiefRiverOfficerRule 1 = true := by decide
example : chiefRiverOfficerRule 3 = false := by decide

/- 原文
第十四条　推行河长湖长、警长、检察长联动工作机制，建立信息共享、联合巡查、协同办案等工作制度，促进行政执法、刑事执法、检察监督有效衔接，依法打击涉河湖违法犯罪行为，提高河道管理保护行政执法质量。
-/

/- 联动工作制度。信息共享、联合巡查和协同办案为明列制度。 -/
def riverJointProceduresRule (procedure : Nat) : Bool :=
  procedure == 1 || procedure == 2 || procedure == 3

theorem RiverJointProcedures : riverJointProceduresRule 1 && riverJointProceduresRule 2 = true := by decide

example : riverJointProceduresRule 3 = true := by decide
example : riverJointProceduresRule 4 = false := by decide

/- 原文
第十八条　在河道管理范围内，禁止下列行为：
（一）建设妨碍行洪、排涝、过水的围堤、阻水渠道、阻水道路和建筑物等；
（二）种植阻碍行洪的林木、高秆作物（堤防防护林除外）；
（三）设置拦河渔具、养鱼网箱，在开放水域养殖、投放外来物种和其他非本地物种种质资源；
（四）弃置、倾倒或者填埋石渣、煤灰、泥土、垃圾等固体废弃物，丢弃动物尸体，清洗装贮过油类或者有毒有害物品的车辆、容器，擅自设置排污口，排放未达标的污水、废水；
（五）侵占和毁坏河道堤防、护岸、涵闸、泵站等水工程建筑物及防汛、水文、水质、地质、工程监测等配套设施设备；
（六）围垦河道、开垦荒地，侵占自然湿地等水源涵养空间，擅自砍伐河道两岸的林木；
（七）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
（八）法律、法规禁止的其他行为。
-/

/- 妨碍行洪的种植。管理范围内禁止阻碍行洪的种植，堤防防护林除外。 -/
def riverPlantingBanRule (inside obstructs protectionForest : Bool) : Bool :=
  inside && obstructs && !protectionForest

theorem RiverPlantingBan : riverPlantingBanRule true true true = false := by decide

example : riverPlantingBanRule true true false = true := by decide
example : riverPlantingBanRule false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市河道管理保护条例»
