import Std

/- 《泸州市生活垃圾分类管理条例》
泸州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
-/

/- 生活垃圾的定义。须为固体废物，且来自日常生活、日常生活服务，或者由法律、行政法规规定视为生活垃圾 -/
def isHouseholdWaste (solid fromDailyLife fromDailyService deemedByLaw : Bool) : Bool :=
  solid && (fromDailyLife || fromDailyService || deemedByLaw)
theorem service_solid_waste_is_household_waste :
    isHouseholdWaste true false true false = true := rfl
example : isHouseholdWaste true false false true = true := rfl
example : isHouseholdWaste false true true true = false := rfl

/- 原文
第四条　生活垃圾分类管理工作坚持党委领导、政府推动、全民参与、绿色低碳、城乡统筹、因地制宜、循序渐进的原则。
-/

/- 分类管理原则。分类管理并列采用党委领导、政府推动、全民参与、绿色低碳、城乡统筹、因地制宜和循序渐进原则 -/
structure WastePrinciples where
  partyLeadership : Bool
  governmentPromotion : Bool
  publicParticipation : Bool
  greenLowCarbon : Bool
  urbanRuralCoordination : Bool
  localAdaptation : Bool
  gradualImplementation : Bool
def wastePrinciplesMet (p : WastePrinciples) : Bool :=
  p.partyLeadership && p.governmentPromotion && p.publicParticipation &&
  p.greenLowCarbon && p.urbanRuralCoordination && p.localAdaptation && p.gradualImplementation
theorem urban_rural_coordination_required (p : WastePrinciples) (h : p.urbanRuralCoordination = false) :
    wastePrinciplesMet p = false := by simp [wastePrinciplesMet, h]
example : wastePrinciplesMet ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : wastePrinciplesMet ⟨true, true, true, true, false, true, true⟩ = false := rfl

/- 原文
第十条　生活垃圾分为可回收物、有害垃圾、厨余垃圾、其他垃圾，具体按照下列要求分类：
（一）可回收物，是指适宜回收和资源化利用的垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；
（二）有害垃圾，是指对人体健康或者自然环境造成直接或者潜在危害且应当进行专门处理的垃圾，包括废弃的电池、灯管、家用化学品等；
（三）厨余垃圾，是指容易腐烂的食物残渣、瓜果皮核等含有有机质的垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等；
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾以外的其他生活垃圾，包括受污染的纸巾、烟蒂、灰土等。
-/

/- 生活垃圾分类。按四类的定义条件核验，其他垃圾为前三类以外的生活垃圾 -/
inductive WasteClass where
  | recyclable | hazardous | kitchen | residual
def meetsWasteClass (household fitForRecycling hazardous requiresSpecialHandling
    perishableOrganic : Bool) : WasteClass → Bool
  | .recyclable => household && fitForRecycling
  | .hazardous => household && hazardous && requiresSpecialHandling
  | .kitchen => household && perishableOrganic
  | .residual =>
      household && !(fitForRecycling || (hazardous && requiresSpecialHandling) || perishableOrganic)
theorem hazardous_waste_excluded_from_residual (r k : Bool) :
    meetsWasteClass true r true true k .residual = false := by simp [meetsWasteClass]
example : meetsWasteClass true false false false false .residual = true := rfl
example : meetsWasteClass true true false false false .residual = false := rfl

/- 原文
第十三条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）国家机关、企业事业单位、群团组织以及其他社会组织委托物业服务人负责办公和生产经营场所环境卫生管理的，受委托的物业服务人为管理责任人；自行负责办公和生产经营场所环境卫生管理的，自行管理的单位为管理责任人。
（二）住宅小区委托物业服务人负责环境卫生管理的，受委托的物业服务人为管理责任人；业主自行管理环境卫生的，业主委员会为管理责任人，未成立业主委员会的，村（居）民委员会为管理责任人。
（三）道路、广场、公园、公共绿地等公共场所管理单位或者其委托的环境卫生管理单位为管理责任人。
（四）车站、机场、码头以及旅游、文化、体育、娱乐、商业等公共场所经营管理单位或者其委托的环境卫生管理单位为管理责任人。
按照前款规定不能确定管理责任人的，由所在地县（区）人民政府环境卫生主管部门会同乡（镇）人民政府、街道办事处确定。
-/

/- 管理责任人。按场所和委托方式确定责任人，住宅自管且无业委会时由村居委会承担；无法确定时进入县区主管部门会同属地政府或街道的确定程序 -/
inductive WasteManagementSite where
  | organization (propertyProviderEntrusted : Bool)
  | housing (propertyProviderEntrusted hasOwnersCommittee : Bool)
  | publicSpace (sanitationProviderEntrusted : Bool)
  | publicVenue (sanitationProviderEntrusted : Bool)
  | undetermined
inductive WasteManager where
  | propertyProvider | organization | ownersCommittee | villageOrResidentsCommittee
  | publicSpaceManager | publicVenueOperator | sanitationProvider | jointLocalDesignation
  deriving DecidableEq
def wasteManagerFor : WasteManagementSite → WasteManager
  | .organization true | .housing true _ => .propertyProvider
  | .organization false => .organization
  | .housing false true => .ownersCommittee
  | .housing false false => .villageOrResidentsCommittee
  | .publicSpace true | .publicVenue true => .sanitationProvider
  | .publicSpace false => .publicSpaceManager
  | .publicVenue false => .publicVenueOperator
  | .undetermined => .jointLocalDesignation
theorem self_managed_housing_defaults_to_local_committee :
    wasteManagerFor (.housing false false) = .villageOrResidentsCommittee := rfl
example : wasteManagerFor (.housing true true) = .propertyProvider := rfl
example : wasteManagerFor (.housing false true) ≠ .villageOrResidentsCommittee := by decide

/- 原文
第二十一条　生活垃圾应当按照下列规定分类处理：
（一）可回收物交由再生资源回收利用企业或者资源综合利用企业进行循环利用或者再生利用；
（二）有害垃圾采用无害化方式处理，其中，属于危险废物的，交由具有危险废物处置经营许可证的单位进行无害化处理；
（三）厨余垃圾采用生化处理、脱水后焚烧等方式进行资源化利用、无害化处理；
（四）其他垃圾由具有相应资质条件的处理单位采用焚烧等方式实施无害化处理。
-/

/- 第一项可回收物接收单位。可回收物交由再生资源回收利用企业或资源综合利用企业进行循环或再生利用 -/
inductive RecyclingRecipient where
  | recyclingEnterprise | integratedResourceEnterprise | other
inductive RecyclingUse where
  | circular | regenerative | other
def recyclableTransferComplies : RecyclingRecipient → RecyclingUse → Bool
  | .recyclingEnterprise, .circular | .recyclingEnterprise, .regenerative
  | .integratedResourceEnterprise, .circular | .integratedResourceEnterprise, .regenerative => true
  | _, _ => false
theorem integrated_resource_enterprises_can_receive_recyclables :
    recyclableTransferComplies .integratedResourceEnterprise .circular = true := rfl
example : recyclableTransferComplies .recyclingEnterprise .regenerative = true := rfl
example : recyclableTransferComplies .other .circular = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市生活垃圾分类管理条例»
