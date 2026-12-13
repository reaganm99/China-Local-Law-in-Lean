import Std

/- 《开封市扬尘污染防治条例》
开封市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
-/

namespace LocalLaw.«河南省».«开封市».«开封市扬尘污染防治条例»

/- 原文
第四条　扬尘污染防治坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
-/

/- 防治原则。核对源头防控与分类管理两项原则。 -/
def dustGovernancePrinciplesRule (sourceControl classifiedManagement : Bool) : Bool := sourceControl && classifiedManagement
theorem dustGovernancePrinciples (classifiedManagement : Bool) (h : dustGovernancePrinciplesRule false classifiedManagement = true) : False := by
  simp [dustGovernancePrinciplesRule] at h
example : dustGovernancePrinciplesRule true true = true := by decide
example : dustGovernancePrinciplesRule true false = false := by decide

/- 原文
第十六条　城市建筑物装饰装修施工，除采取本条例第十四条规定的相应措施以外，墙体拆改、开槽切割、喷涂涂料等还应当采取局部覆盖、遮挡、喷淋等防尘措施，禁止高空抛撒装饰装修垃圾。
-/

/- 城市装饰装修。城市建筑装修施工应遵守高空抛撒装修垃圾禁令。 -/
def decorationWasteControlRule (urbanDecorationWork noWasteThrownFromHeight : Bool) : Bool := !urbanDecorationWork || noWasteThrownFromHeight
theorem decorationWasteControl (noWasteThrownFromHeight : Bool) (h : decorationWasteControlRule true noWasteThrownFromHeight = true) : noWasteThrownFromHeight = true := by
  simpa [decorationWasteControlRule] using h
example : decorationWasteControlRule false false = true := by decide
example : decorationWasteControlRule true false = false := by decide

/- 原文
第十七条　房屋或者其他建（构）筑物拆除施工，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：
（一）全程采取持续加压洒水或者喷淋方式进行湿法作业；
（二）在人口密集区和临街区域的拆除作业应当设置防护排架并外挂密目防尘安全网；
（三）采取爆破方式进行拆除的，爆破前应当采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。
-/

/- 拆除施工。拆除施工应全程进行规定的湿法作业。 -/
def demolitionWetWorkRule (demolition continuousWetWork : Bool) : Bool := !demolition || continuousWetWork
theorem demolitionWetWork (continuousWetWork : Bool) (h : demolitionWetWorkRule true continuousWetWork = true) : continuousWetWork = true := by
  simpa [demolitionWetWorkRule] using h
example : demolitionWetWorkRule false false = true := by decide
example : demolitionWetWorkRule true false = false := by decide

/- 原文
第十九条　绿化施工和养护作业，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：
（一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；
（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，树穴和种植土采取覆盖、洒水等防尘措施；
（三）道路中心隔离带、分车带及路边绿化时，回填土边缘低于路缘石；
（四）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。
-/

/- 行道树栽植。行道树树穴在四十八小时内不能栽植的，树穴和种植土须采取防尘措施。 -/
def treePitDustControlRule (hoursUntilPlanting : Nat) (dustControl : Bool) : Bool := decide (hoursUntilPlanting ≤ 48) || dustControl
theorem treePitDustControl (hours : Nat) (dustControl : Bool) (h : hours > 48 ∧ treePitDustControlRule hours dustControl = true) : dustControl = true := by
  have hLate : ¬ hours ≤ 48 := Nat.not_le.mpr h.1
  simpa [treePitDustControlRule, hLate] using h.2
example : treePitDustControlRule 48 false = true := by decide
example : treePitDustControlRule 49 false = false := by decide

/- 原文
第二十九条　城市规划区内的裸露地面应当进行绿化，不具备绿化条件的，应当硬化、透水铺装或者遮盖、固化，并采取洒水降尘等防尘措施。其责任主体按照下列规定确定：
（一）机关、社会团体、企事业单位、学校院内的裸露地面，由使用或者管理单位负责；
（二）居住区内的裸露地面，实行物业管理的由物业服务企业负责；没有物业服务企业的，由其管理单位负责；没有管理单位的，由所在地乡镇人民政府、街道办事处负责；
（三）市政道路、河道沿线、广场、公共绿地的裸露地面，由其管理部门负责；
（四）储备的土地，由土地储备管理机构负责；
（五）闲置的土地，由土地使用权人负责。
-/

/- 住宅小区裸露地面。有物业服务企业时由该企业负责，缺少物业服务企业时查看管理单位，二者皆无时由所在地乡镇政府或街道办事处负责。 -/
def residentialGroundResponsibilityRule (hasPropertyService hasManager : Bool) (localGovernmentResponsible : Bool) : Bool := localGovernmentResponsible == !(hasPropertyService || hasManager)
theorem residentialGroundResponsibility (localGovernmentResponsible : Bool) (h : residentialGroundResponsibilityRule false false localGovernmentResponsible = true) : localGovernmentResponsible = true := by
  simpa [residentialGroundResponsibilityRule] using h
example : residentialGroundResponsibilityRule false false true = true := by decide
example : residentialGroundResponsibilityRule true false true = false := by decide

/- 原文
第三十五条　对突出的扬尘污染问题，市、县（区）人民政府应当挂牌督办，责成所在地政府限期查处、整改，挂牌督办情况应当向社会公开。对查处整改不力的，依法追究相关责任。
-/

/- 挂牌督办公开。挂牌督办情况应向社会公开。 -/
def publishDustSupervisionRule (listedForSupervision publicDisclosure : Bool) : Bool := !listedForSupervision || publicDisclosure
theorem publishDustSupervision (publicDisclosure : Bool) (h : publishDustSupervisionRule true publicDisclosure = true) : publicDisclosure = true := by
  simpa [publishDustSupervisionRule] using h
example : publishDustSupervisionRule false false = true := by decide
example : publishDustSupervisionRule true false = false := by decide

/- 原文
第四十三条　违反本条例第二十九条规定应当处理的，由相关监督管理部门按照各自职责权限，依法处理。
-/

/- 处理权限。第二十九条所涉应处理的违法事项由相关监管部门依职责权限依法处理。 -/
def exposedGroundEnforcementRule (actionableArticle29Violation handledWithinAuthority : Bool) : Bool := !actionableArticle29Violation || handledWithinAuthority
theorem exposedGroundEnforcement (handledWithinAuthority : Bool) (h : exposedGroundEnforcementRule true handledWithinAuthority = true) : handledWithinAuthority = true := by
  simpa [exposedGroundEnforcementRule] using h
example : exposedGroundEnforcementRule false false = true := by decide
example : exposedGroundEnforcementRule true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市扬尘污染防治条例»
