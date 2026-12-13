import Std

/- 《金昌市城市生活垃圾分类管理条例》
金昌市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市城市生活垃圾分类管理条例»

/- 原文
第三条　本条例所称的生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
城市工业固体废物、危险废物、建筑垃圾、园林绿化垃圾、病死动物等，不属于生活垃圾，依照法律法规和其他有关规定进行管理。
-/

/- 生活垃圾的定义。日常生活或其服务活动产生的固体废物以及法定视同固体废物适用该定义，并排除条文列举的另行管理废物。 -/
def isHouseholdWaste (solid dailyLife dailyService deemed excluded : Bool) : Bool :=
  solid && (dailyLife || dailyService || deemed) && !excluded

theorem isHouseholdWaste_rule (solid dailyLife dailyService deemed excluded : Bool) : isHouseholdWaste solid dailyLife dailyService deemed excluded = (solid && (dailyLife || dailyService || deemed) && !excluded) := by rfl

example : isHouseholdWaste true false true false false = true := by decide
example : isHouseholdWaste true false true false true = false := by decide

/- 原文
第十四条　生活垃圾分类投放实行管理责任人制度，管理责任人按照下列规定确定：
（一）机关、社会团体、企业事业单位、部队及其他组织的办公或者生产场所，本单位为管理责任人。
（二）住宅小区实行物业管理的，物业服务人为管理责任人；业主自行管理的，业主委员会或者业主约定的实际管理人为管理责任人；尚未实行物业管理和业主委员会管理的小区，村（居）民委员会为管理责任人。
（三）宾馆、娱乐、商场、商铺、餐饮、集（农）贸市场、展览展销等经营场所，经营单位为管理责任人。
（四）车站、机场、图书馆、展览馆、公园广场、旅游景区、体育馆等公共场所，管理单位为管理责任人。
（五）公路、城市道路、过街天桥、地下通道等，管理单位为管理责任人。
（六）建设工程的施工场所，施工单位为管理责任人。
按照前款规定无法确定管理责任人的，由县（区）人民政府城市市容和环境卫生主管部门确定。
-/

/- 分类投放管理责任人无法确定时的指定程序。按场所规则无法确定责任人的，由县区市容和环境卫生主管部门确定。 -/
def designatesWasteSortingManager (countySanitationAuthority managerDetermined : Bool) : Bool :=
  countySanitationAuthority && !managerDetermined

theorem designatesWasteSortingManager_rule (countySanitationAuthority managerDetermined : Bool) : designatesWasteSortingManager countySanitationAuthority managerDetermined = (countySanitationAuthority && !managerDetermined) := by rfl

example : designatesWasteSortingManager true false = true := by decide
example : designatesWasteSortingManager true true = false := by decide

/- 原文
第二十条　从事生活垃圾分类处理的单位应当具备相应的资质条件，并遵守下列规定：
（一）配备城市生活垃圾处置设备、设施和相应的管理人员及操作人员；
（二）健全安全管理制度，配备安全设施，制定安全应急预案，确保处理设施安全稳定运行；
（三）按照规定处理作业过程中产生的污水、废气、残渣、粉尘等，防止二次污染；
（四）按照规定的时间和要求接收生活垃圾，建立生活垃圾处理台帐，真实、完整记录所处理生活垃圾的时间、来源、数量以及加工产品的种类、数量、流向等情况；
（五）按照要求定期进行水、气、土壤等环境影响监测，对生活垃圾处理设施的性能和环保指标进行检测、评价；
（六）法律、法规的其他规定。
-/

/- 分类处理台账。分类处理单位应当建立台账，真实、完整记录条文列举的处理情况。 -/
def wasteLedgerBreach (treatmentOperator ledger truthful complete : Bool) : Bool :=
  treatmentOperator && !(ledger && truthful && complete)

theorem wasteLedgerBreach_rule (treatmentOperator ledger truthful complete : Bool) : wasteLedgerBreach treatmentOperator ledger truthful complete = (treatmentOperator && !(ledger && truthful && complete)) := by rfl

example : wasteLedgerBreach true true false true = true := by decide
example : wasteLedgerBreach true true true true = false := by decide

/- 原文
第二十八条　单位和个人应当遵守下列生活垃圾源头减量规定：
（一）机关、企业事业单位、社会团体和其他组织推行绿色办公，节约使用和重复利用办公用品，减少使用一次性办公用品；
（二）生产经营者减少包装材料的过度使用和包装废弃物的产生；
（三）旅游、住宿等行业应当按照国家有关规定推行不主动提供一次性用品；
（四）餐饮经营者应当在明显位置设置提示牌，指导消费者理性、适量点餐，不主动向消费者提供一次性餐具；
（五）商场、超市、农贸市场、药店、书店等场所应当推行使用菜篮子、环保布袋、纸袋等环保产品，不得提供不符合国家标准的塑料购物袋。
-/

/- 餐饮一次性餐具的源头减量。餐饮经营者不主动向消费者提供一次性餐具。 -/
def cateringUtensilBreach (catering proactivelyOffersDisposableUtensils : Bool) : Bool :=
  catering && proactivelyOffersDisposableUtensils

theorem cateringUtensilBreach_rule (catering proactivelyOffersDisposableUtensils : Bool) : cateringUtensilBreach catering proactivelyOffersDisposableUtensils = (catering && proactivelyOffersDisposableUtensils) := by rfl

example : cateringUtensilBreach true true = true := by decide
example : cateringUtensilBreach true false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市城市生活垃圾分类管理条例»
