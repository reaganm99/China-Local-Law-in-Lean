import Std

/- 《泉州市文化旅游发展促进条例》
泉州市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市文化旅游发展促进条例»

/- 原文
第六条　文化旅游主管部门设立文化旅游专家智库，由国内法律、文化遗产、建筑园林、文化创意设计、酒店民宿、智慧旅游等方面的专家组成，为文化旅游发展的顶层设计、规划编制、招商选资、考核评估和法治保障等提供决策咨询和技术指导。
-/

/- 专家智库设立与提供服务。文化旅游主管部门设立智库并提供决策咨询和技术指导 -/
def coversExpertBankDuties (established consultation technicalGuidance : Bool) : Bool :=
  established && consultation && technicalGuidance
theorem consultationNeeded (established technicalGuidance : Bool) :
    coversExpertBankDuties established false technicalGuidance = false := by
  simp [coversExpertBankDuties]
example : coversExpertBankDuties true true true = true := by decide
example : coversExpertBankDuties false true true = false := by decide

/- 原文
第三十三条　市、县（市、区）人民政府应当完善旅游投诉统一受理与分类分级的办理机制。在主要交通枢纽、旅游景区、游客中心、酒店、购物广场等公共场所公布文化旅游投诉、举报的途径和方式。
支持有条件的地方根据需要依法设立文化旅游巡回审判点、警务室等，及时化解旅游纠纷矛盾，保障旅游者合法权益。
4.  法律责任
-/

/- 旅游投诉机制与公开渠道。统一受理并分类分级办理，同时公布投诉举报途径和方式 -/
def complaintMechanismComplete (unifiedIntake categorizedTieredHandling publishedChannels : Bool) : Bool :=
  unifiedIntake && categorizedTieredHandling && publishedChannels
theorem classificationNeeded (unifiedIntake publishedChannels : Bool) :
    complaintMechanismComplete unifiedIntake false publishedChannels = false := by
  simp [complaintMechanismComplete]
example : complaintMechanismComplete true true true = true := by decide
example : complaintMechanismComplete true true false = false := by decide

/- 原文
第三十六条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
5.  附 则
-/

/- 已有法律责任规定的适用。存在违反本条例的行为且法律法规已有责任规定时从其规定 -/
def refersToExistingLiability (violatesOrdinance existingLiability : Bool) : Bool :=
  violatesOrdinance && existingLiability
theorem violationNeeded (existingLiability : Bool) :
    refersToExistingLiability false existingLiability = false := by
  simp [refersToExistingLiability]
example : refersToExistingLiability true true = true := by decide
example : refersToExistingLiability true false = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市文化旅游发展促进条例»
