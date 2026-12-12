import Std

/- 《南京市流动人口服务管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-12-13，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
-/

namespace LocalLaw.«江苏省».«南京市».«南京市流动人口服务管理条例»

/- 原文
第十一条　属于下列情形的流动人口，可以不申报居住登记，由有关单位和个人按照以下规定进行身份信息登记和报送：
（一）在旅馆、招待所、网约房、民宿和其他提供住宿服务的经营场所内住宿的，由经营者办理住宿登记；
（二）在医疗机构住院就医的，由医疗机构办理住院登记；
（三）在小学、中学、中高等职业学校或者普通高校就读的，由学校办理入学登记。
探亲、旅游等临时性在本市行政区域内停留的个人，可以不申报居住登记。
-/

/- 居住登记申报例外。住宿经营场所住宿、医疗机构住院、指定学校就读或在本市临时停留均可免申报居住登记。 -/
def residenceReportingExempt (commercialLodging admitted qualifyingSchool temporaryStay : Bool) : Bool :=
  commercialLodging || admitted || qualifyingSchool || temporaryStay

theorem temporaryStaySufficesForRegistrationExemption
    (commercialLodging admitted qualifyingSchool : Bool) :
    residenceReportingExempt commercialLodging admitted qualifyingSchool true = true := by
  simp [residenceReportingExempt]

example : residenceReportingExempt false false false true = true := rfl
example : residenceReportingExempt false false false false = false := rfl

/- 原文
第十二条　拟在本市行政区域内居住六个月以上的流动人口，在申报居住登记的同时可以申领居住证。
流动人口申领居住证，应当按照规定向居住地公安派出所或者受公安机关委托的单位提交真实合法的身份证件、居住地住址、就业、就读等材料。
-/

/- 申报居住登记时同时申领居住证。适用对象为流动人口，在本市拟居住至少六个月并同时申报居住登记时可以申领居住证。 -/
def concurrentPermitApplication
    (migrant inCity registering : Bool) (plannedMonths : Nat) : Prop :=
  migrant = true ∧ inCity = true ∧ 6 ≤ plannedMonths ∧ registering = true

theorem noConcurrentRegistrationBlocksConcurrentApplication
    (migrant inCity : Bool) (plannedMonths : Nat) :
    ¬ concurrentPermitApplication migrant inCity false plannedMonths := by
  simp [concurrentPermitApplication]

example : concurrentPermitApplication true true true 6 := by
  unfold concurrentPermitApplication
  decide

example : ¬ concurrentPermitApplication true true true 5 := by
  unfold concurrentPermitApplication
  decide

end LocalLaw.«江苏省».«南京市».«南京市流动人口服务管理条例»
