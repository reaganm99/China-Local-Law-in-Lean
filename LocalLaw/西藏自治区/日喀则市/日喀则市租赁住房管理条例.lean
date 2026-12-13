import Std

/- 《日喀则市租赁住房管理条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2025-09-27，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市租赁住房管理条例»

/- 原文
第一条　为了加强租赁住房管理，保护公众人身和财产安全，维护公共安全和社会秩序，根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》《住房租赁条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举原文的立法目的。 -/
def rentalPurpose (item : String) : Bool :=
  (["加强租赁住房管理", "保护公众人身和财产安全", "维护公共安全和社会秩序"] : List String).contains item

theorem rentalPurposeRule  : rentalPurpose "加强租赁住房管理" = true := by
  simp [rentalPurpose]

example : rentalPurpose "保护公众人身和财产安全" = true := by decide
example : rentalPurpose "扩大酒店规模" = false := by decide

/- 原文
第二条　本市行政区域内用作居住或者兼用作居住的出租房屋的租赁、治安、消防的监督管理适用于本条例；旅馆业客房、廉租房、公共租赁房屋、周转房适用其他规定。
-/

/- 适用范围。本市出租房用作或兼作住宅且不属于另有规定的类别时，纳入租赁、治安和消防监督管理范围。 -/
def rentalScope (inCity rented housing lodging subsidized turnover : Bool) : Bool :=
  inCity && rented && housing && !lodging && !subsidized && !turnover

theorem rentalScopeRule (a b c d e : Bool) : rentalScope a b c d e true = false := by
  simp [rentalScope]

example : rentalScope true true true false false false = true := by decide
example : rentalScope true true true false true false = false := by decide

/- 原文
第七条　业主大会、业主委员会和物业服务人应当配合住房城乡建设部门、公安机关、消防救援机构以及街道办事处、乡（镇）人民政府，与居（村）民委员会相互协作，共同做好住宅小区内租赁住房的管理工作。
-/

/- 小区协同管理。业主大会、业委会和物业服务人配合所列机构并与居村委会协作开展小区租赁住房管理。 -/
def housingCooperationDuty (coveredActor residentialCommunity rentalHousing : Bool) : Bool :=
  coveredActor && residentialCommunity && rentalHousing

theorem housingCooperationDutyRule (a b : Bool) : housingCooperationDuty a b false = false := by
  simp [housingCooperationDuty]

example : housingCooperationDuty true true true = true := by decide
example : housingCooperationDuty true false true = false := by decide

/- 原文
第十一条　出租人应当遵守下列租赁和治安管理规定：
（一）向承租人出示身份证明材料、拟出租住房的不动产权属证书或者其他证明其具有合法出租权利的材料，并配合承租人依法查询、核实拟出租住房有关信息；
（二）核验承租人身份证明材料，不得将住房出租给拒绝出示身份证明材料的单位或者个人；
（三）与公安机关签订治安责任保证书；
（四）督促承租人按规定及时申报流动人口居住登记；
（五）告知承租人遵守居民公约或者村规民约、物业管理规约，安全、合理使用房屋及其设施设备等安全事项；
（六）按规定如实登记并报送承租人及实际居住人信息，发现违法犯罪活动及时向公安机关报告；
（七）法律、法规规定的其他规定。
-/

/- 出租人核验义务。拟承租人拒绝出示身份证明材料时禁止出租。 -/
def banRentingToRefusingApplicant (residentialRental refusesIdentity : Bool) : Bool :=
  residentialRental && refusesIdentity

theorem banRentingToRefusingApplicantRule  : banRentingToRefusingApplicant true true = true := by
  simp [banRentingToRefusingApplicant]

example : banRentingToRefusingApplicant true true = true := by decide
example : banRentingToRefusingApplicant true false = false := by decide

/- 原文
第十三条　承租人应当遵守下列租赁和治安管理规定：
（一）向出租人如实告知租房用途，出示承租人、实际居住人身份证明材料；
（二）按照规定向公安机关申报流动人口居住登记；
（三）不得留宿无合法有效身份证明的人员；
（四）安全、合理使用租赁住房，不得损坏、擅自拆除、停用消防设施或者改动租赁住房承重结构，不得私拉乱接水、电、燃气管线；
（五）未经出租人同意，不得擅自改变租赁住房用途、拆改室内设施或者改动租赁住房其他结构；
（六）遵守居民公约或者村规民约、物业管理规约，不得任意弃置垃圾、超标准排放污染物或者产生噪声、违反规定饲养动物、违章搭建、侵占公共通道、高空抛物或者实施其他损害他人合法权益的行为；
（七）不得利用租赁住房实施违法犯罪活动；
（八）法律、法规规定的其他规定。
-/

/- 承租人义务。擅自改变租赁用途、拆改室内设施或者改动其他结构，均须受出租人同意这一前提约束。 -/
def unauthorizedRentalChange (landlordConsent purposeChange fixtureChange structureChange : Bool) : Bool :=
  !landlordConsent && (purposeChange || fixtureChange || structureChange)

theorem unauthorizedRentalChangeRule (a b c : Bool) : unauthorizedRentalChange true a b c = false := by
  simp [unauthorizedRentalChange]

example : unauthorizedRentalChange false false true false = true := by decide
example : unauthorizedRentalChange true true false false = false := by decide

/- 原文
第十四条　出租人、承租人应当以书面形式约定双方消防安全责任。
未以书面形式约定或者约定不明确的，出租人对共用的疏散通道、安全出口、建筑消防设施等负责统一管理，承租人对租赁住房的消防安全负责。
-/

/- 消防责任分配。缺少明确书面约定时，按法定规则由出租人统一管理共用设施并由承租人负责租赁住房消防安全。 -/
def statutoryFireResponsibility (written clear : Bool) : Bool :=
  !(written && clear)

theorem statutoryFireResponsibilityRule (clear : Bool) : statutoryFireResponsibility false clear = true := by
  simp [statutoryFireResponsibility]

example : statutoryFireResponsibility true false = true := by decide
example : statutoryFireResponsibility true true = false := by decide

/- 原文
第十八条　违反本条例规定，住房城乡建设、公安、消防救援等部门在租赁住房监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
-/

/- 监管责任处分。租赁住房监管中的滥用职权、玩忽职守或徇私舞弊触发依法处分责任人员。 -/
def rentalOversightDiscipline (responsiblePerson abuse neglect favoritism : Bool) : Bool :=
  responsiblePerson && (abuse || neglect || favoritism)

theorem rentalOversightDisciplineRule (a b c : Bool) : rentalOversightDiscipline false a b c = false := by
  simp [rentalOversightDiscipline]

example : rentalOversightDiscipline true false true false = true := by decide
example : rentalOversightDiscipline false true true true = false := by decide

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市租赁住房管理条例»
