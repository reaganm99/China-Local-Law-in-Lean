import Std

/- 《桂林市漓江风景名胜区管理条例》
桂林市人民代表大会常务委员会 · 索引公布日 2020-06-03，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172faaffc241d6b
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市漓江风景名胜区管理条例»

/- 原文
第五条　市人民政府、有关县级人民政府的发展和改革、民族宗教、公安、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化广电和旅游、市场监督管理、城市管理、林业和园林等有关部门以及海事、船检、航道部门，按照规定的职责分工，负责做好漓江风景名胜区的有关监督管理工作。
-/

/- 区内监督管理分工。有关部门按规定分工对漓江风景名胜区实施监督管理。 -/
def scenicOversightDuty (designatedDepartment assignedMatter : Bool) : Bool :=
  designatedDepartment && assignedMatter
theorem scenicOversight (department : Bool) : scenicOversightDuty department false = false := by
  cases department <;> rfl
example : scenicOversightDuty true true = true := by decide
example : scenicOversightDuty false true = false := by decide

/- 原文
第八条　任何单位和个人都有保护风景名胜资源的义务，并有权制止、检举破坏风景名胜资源的行为。
漓江风景名胜区管理机构和有关县级人民政府应当建立投诉举报制度，向社会公布举报电话，对投诉举报人的信息应当保密，并将处理结果及时反馈给实名投诉举报人。
-/

/- 投诉举报处理。对投诉举报人保密，并对实名投诉举报人及时反馈。 -/
def complaintPrivacyCompliant (filed keptPrivate : Bool) : Bool := !filed || keptPrivate
def complaintFeedback (filed realName : Bool) : Bool := filed && realName
theorem anonymousComplaintsConfidential :
    complaintPrivacyCompliant true false = false ∧ complaintFeedback true false = false := by decide
example : complaintPrivacyCompliant true true = true := by decide
example : complaintFeedback true true = true := by decide
example : complaintFeedback false true = false := by decide

/- 原文
第十四条　禁止在下列区域实施破坏生态环境的行为：
（一）在漓江干流河堤、河滩、洲岛烧烤、野炊和经营餐饮；
（二）在漓江干流两岸五百米范围内露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质，露天焚烧秸秆、树枝叶、枯草等产生烟尘污染的农林废弃物；
（三）在漓江干流水域进行船舶拆解作业；
（四）在漓江干流水域泊靠以居住为目的的生活船舶或者排筏。
-/

/- 河堤河滩洲岛与干流两岸。干流河堤、河滩、洲岛禁止烧烤野炊和经营餐饮。两岸五百米范围内禁止露天焚烧所列物质。 -/
def riversideDiningBan (mainRiverSite barbecuePicnicOrDining : Bool) : Bool :=
  mainRiverSite && barbecuePicnicOrDining
def listedBurningBan (distanceMetres : Nat) (openBurning listedMaterial : Bool) : Bool :=
  decide (distanceMetres ≤ 500) && openBurning && listedMaterial
theorem listedBurningWithinRange (distanceMetres : Nat) (h : distanceMetres ≤ 500) :
    listedBurningBan distanceMetres true true = true := by
  simp [listedBurningBan, h]
example : riversideDiningBan true true = true ∧ listedBurningBan 500 true true = true := by decide
example : riversideDiningBan false true = false ∧ listedBurningBan 501 true true = false := by decide

/- 原文
第十五条　在漓江风景名胜区内禁止下列活动：
（一）开山、采石、开矿、挖沙、取土、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）乱扔垃圾；
（四）在景物或者公共设施上刻划、涂污；
（五）擅自移动或者破坏界桩、提示和安全警示等标识标牌；
（六）法律、法规禁止的其他活动。
-/

/- 环境、景物及标识保护。风景区内乱扔垃圾、刻划涂污景物或公共设施、擅自移动或破坏标识均列入禁令。 -/
def scenicProtectionBan (inside littering defacing signInterference : Bool) : Bool :=
  inside && (littering || defacing || signInterference)
theorem scenicLitteringProhibited (defacing signInterference : Bool) :
    scenicProtectionBan true true defacing signInterference = true := by rfl
example : scenicProtectionBan true false false true = true := by decide
example : scenicProtectionBan false true true true = false := by decide

/- 原文
第十六条　在漓江风景名胜区内开展法律、法规禁止范围以外的建设活动，应当经漓江风景名胜区管理机构审核后，依照有关法律、法规办理审批手续。
-/

/- 区内建设的审核与审批。风景区内未被法律法规禁止的建设活动，须经管理机构审核后依法办理审批。 -/
def scenicConstructionCompliance (inside notProhibited reviewed thenApproved : Bool) : Bool :=
  !(inside && notProhibited) || (reviewed && thenApproved)
theorem scenicConstructionRequiresReview (thenApproved : Bool) :
    scenicConstructionCompliance true true false thenApproved = false := by rfl
example : scenicConstructionCompliance true true true true = true := by decide
example : scenicConstructionCompliance true true true false = false := by decide

/- 原文
第十九条　在漓江风景名胜区内从事游览经营活动的单位和个人，应当在指定的地点、区域和规定的营业范围内依法经营、文明经商，不得围追兜售、强买强卖或者拦截、围堵游船车辆强行揽客，不得欺诈和误导游客，不得向游客索要统一票价或者明码标价以外的费用。
-/

/- 游览经营的范围与收费。游览经营须在指定地点和区域、规定营业范围内，并不得索要统一票价或明码标价外费用。 -/
def tourBusinessCompliance (designatedLocation designatedArea prescribedScope noExtraCharge : Bool) : Bool :=
  designatedLocation && designatedArea && prescribedScope && noExtraCharge
theorem extraChargeViolatesScenicRules (designatedArea : Bool) :
    tourBusinessCompliance true designatedArea true false = false := by
  cases designatedArea <;> rfl
example : tourBusinessCompliance true true true true = true := by decide
example : tourBusinessCompliance true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市漓江风景名胜区管理条例»
