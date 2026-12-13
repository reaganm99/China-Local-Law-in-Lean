import Std

/- 《贵港市城市市容和环境卫生管理条例》
贵港市人民代表大会常务委员会 · 索引公布日 2020-12-07，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生管理工作实行统一领导、分区负责、专业管理、公众参与、社会监督的原则。
-/

/- 管理原则。适用统一领导、分区负责、专业管理、公众参与和社会监督原则。 -/
def sanitationPrinciples (unified district professional participatory supervised : Bool) : Bool :=
  unified && district && professional && participatory && supervised

theorem sanitationPrinciplesPositive : sanitationPrinciples true true true true true = true := by decide

example : sanitationPrinciples true true true true true = true := by decide
example : sanitationPrinciples true true true false true = false := by decide

/- 原文
第十一条　任何单位和个人有权对损害、破坏城市市容和环境卫生的行为进行劝阻、投诉和举报，对城市市容和环境卫生行政执法行为进行监督。
市城市市容和环境卫生行政主管部门应当建立城市市容和环境卫生管理领域信用评价制度，将违反本条例受到行政处罚的单位和个人的信息纳入行业监督体系进行管理。
市、县（市、区）城市市容和环境卫生行政主管部门应当依托12345政府服务热线，建立处理和反馈机制，及时受理投诉和举报，及时向投诉人、举报人反馈处理结果，并为其保密。
-/

/- 投诉举报处理。主管部门须依托12345建立处理反馈机制，及时受理、及时反馈并保密。 -/
def sanitationComplaintHandling (viaHotline mechanism promptAcceptance promptReply confidential : Bool) : Bool :=
  viaHotline && mechanism && promptAcceptance && promptReply && confidential

theorem sanitationComplaintHandlingPositive : sanitationComplaintHandling true true true true true = true := by decide

example : sanitationComplaintHandling true true true true true = true := by decide
example : sanitationComplaintHandling true true true true false = false := by decide

/- 原文
第十八条　车辆应当有序停放，不得影响城市市容。
公安机关交通管理部门、城市市容和环境卫生行政主管部门应当利用城市网格化平台，加强对共享自行车、电动自行车、汽车等共享交通工具停放点设置和停放监督管理。
共享交通工具经营者应当按照城市市容和环境卫生行政主管部门的要求维护运营，合理配置运营和维护人员，加强信息平台建设，引导使用人规范停车，及时整理违规停放的车辆，不得影响市容市貌。
共享交通工具使用人应当遵守城市市容市貌管理的法律法规和服务约定，在使用后将共享交通工具整齐停放在规定地点，不得影响市容市貌。
-/

/- 共享交通工具停车。使用人使用后按规定地点整齐停放且不得影响城市市容。 -/
def sharedVehicleParking (atDesignatedPlace orderly harmsAppearance : Bool) : Bool :=
  atDesignatedPlace && orderly && !harmsAppearance

theorem sharedVehicleParkingPositive : sharedVehicleParking true true false = true := by decide

example : sharedVehicleParking true true false = true := by decide
example : sharedVehicleParking true false false = false := by decide

/- 原文
第三十三条　农贸市场的开办者或者管理者应当根据垃圾量设置垃圾分类收集容器，每日清理垃圾，定期消毒，保持经营场所环境卫生整洁。
农贸市场内的摊位经营者应当配备垃圾收集容器，不乱扔垃圾、乱排污水，保持摊位和经营场所环境卫生整洁。
-/

/- 农贸市场开办者或管理者。应按垃圾量配置分类容器、每日清理、定期消毒并保持整洁。 -/
def marketSanitation (containersSized dailyCollection periodicDisinfection clean : Bool) : Bool :=
  containersSized && dailyCollection && periodicDisinfection && clean

theorem marketSanitationPositive : marketSanitation true true true true = true := by decide

example : marketSanitation true true true true = true := by decide
example : marketSanitation true false true true = false := by decide

/- 原文
第三十八条　在城市道路行驶的货运车辆，运载渣土、砂土、泥土、混凝土、煤炭（灰）、木皮（屑）、矿石、石灰、石灰膏等散体、流体物质的，应当采取严实密封或者其他有效防护措施，保持车身整洁干净，不得泄漏、遗撒、飞扬或者带泥运行，影响城市市容和环境卫生。
-/

/- 散体流体运输。城市道路上运载该类物质的货车须有效防护、车身整洁，并防止泄漏等现象。 -/
def bulkCargoCompliant (sealed otherwiseProtected clean leaks spills disperses mud : Bool) : Bool :=
  (sealed || otherwiseProtected) && clean && !(leaks || spills || disperses || mud)

theorem bulkCargoCompliantPositive : bulkCargoCompliant true false true false false false false = true := by decide

example : bulkCargoCompliant true false true false false false false = true := by decide
example : bulkCargoCompliant true false false false false false false = false := by decide

/- 原文
第五十三条　因违反第十七条，第二十四条第一款，第二十七条第一款第一项、第二项，第三十九条第二款规定受到罚款处罚的，行为人可以向城市市容和环境卫生行政主管部门申请参加社会服务，经城市市容和环境卫生行政主管部门同意并完成相应社会服务的，可以减免罚款。
-/

/- 社会服务与罚款减免。法定条项罚款案件经主管部门同意且完成相应社会服务后可以减免。 -/
def fineReliefEligible (qualifyingFine approved completed : Bool) : Bool :=
  qualifyingFine && approved && completed

theorem fineReliefEligiblePositive : fineReliefEligible true true true = true := by decide

example : fineReliefEligible true true true = true := by decide
example : fineReliefEligible true true false = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市城市市容和环境卫生管理条例»
