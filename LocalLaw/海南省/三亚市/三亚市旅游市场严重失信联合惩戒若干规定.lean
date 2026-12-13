import Std

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
三亚市人民代表大会常务委员会 · 索引公布日 2026-04-24，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市旅游市场严重失信联合惩戒若干规定»

/- 原文
第三条　旅游经营者及其从业人员实施下列违法行为之一，性质恶劣、情节严重、社会危害较大，被处以较重的行政处罚的或者构成犯罪，被处以刑罚或者免予刑事处罚的，应当将其列入旅游市场严重失信主体名单：
（一）以故意隐匿、伪造、变造材料等不正当手段取得许可证、批准文件，或者伪造、变造许可证、批准文件；
（二）未依法取得许可从事旅游经营服务活动；
（三）因经营的旅游设施、设备不符合法定标准或者未按规定履行安全管理职责等情形，导致发生安全事故；
（四）旅游景区超过核定最大承载量接待旅游者，未按照规定公告、报告，未及时采取疏导、分流等措施，或者违反规定提供游览项目；
（五）旅行社擅自改变约定的旅游行程安排、拒不履行约定的义务、降低约定的服务标准、加收服务费用或者以其他方式违反旅游服务合同约定，损害旅游者合法权益；
（六）销售海鲜、水果、旅游特产及其他商品时，强迫购物或者采取短斤缺两、以假充真、以次充好、以不合格商品冒充合格商品等方式欺诈旅游者；
（七）提供婚纱摄影、海鲜餐饮、汽车租赁、房屋租赁等服务或者低空、高速、水上、潜水等旅游项目服务时，对其服务作虚假或者引人误解的商业宣传，误导、欺骗旅游者；
（八）采用给予财物或者其他手段贿赂他人，以谋取交易机会或者竞争优势；
（九）提供商品或者服务时，利用虚假或者使人误解的价格手段，诱骗旅游者与其进行交易；
（十）法律、法规和国家有关规定中规定的其他应当列入旅游市场严重失信主体名单的违法行为。
-/

/- 行政处罚路径。旅游经营者及其从业人员实施列举违法行为，性质恶劣、情节严重、社会危害较大且受到较重行政处罚时应列入名单 -/
def listingOnAdministrativePenalty (tourismActor listedViolation egregious serious substantialHarm heavierPenalty : Bool) : Bool :=
  tourismActor && listedViolation && egregious && serious && substantialHarm && heavierPenalty

theorem listingOnAdministrativePenalty_of_conditions (s h p : Bool) (hs : s = true) (hh : h = true) (hp : p = true) :
    listingOnAdministrativePenalty true true true s h p = true := by
  simp [listingOnAdministrativePenalty, hs, hh, hp]

example : listingOnAdministrativePenalty true true true true true true = true := by decide
example : listingOnAdministrativePenalty true true true true false true = false := by decide

/- 原文
第五条　旅游经营者及其从业人员因受到行政处罚而应当被列入旅游市场严重失信主体名单的，旅游市场有关主管部门应当基于“谁处罚、谁列入”的原则，在作出行政处罚决定时作出列入决定。
旅游经营者及其从业人员因构成犯罪，被处以刑罚或者免予刑事处罚而应当被列入旅游市场严重失信主体名单的，人民法院应当与旅游市场有关主管部门建立生效法律文书推送机制，由旅游市场有关主管部门作出列入决定。
-/

/- 行政处罚路径的决定主体和时点。应因行政处罚列入时，作出处罚的旅游市场有关主管部门应同时作出列入决定 -/
def administrativeListingProcedure (sameAuthority simultaneousDecision : Bool) : Bool :=
  sameAuthority && simultaneousDecision

theorem administrativeListingProcedure_of_conditions (a t : Bool) (ha : a = true) (ht : t = true) :
    administrativeListingProcedure a t = true := by
  simp [administrativeListingProcedure, ha, ht]

example : administrativeListingProcedure true true = true := by decide
example : administrativeListingProcedure true false = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市旅游市场严重失信联合惩戒若干规定»
