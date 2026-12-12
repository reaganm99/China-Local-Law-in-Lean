import Std

/- 《宁波市全民阅读促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2019-12-13，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市全民阅读促进条例»

/- 原文
第十八条　每年4月份为宁波读书月，每年10月31日为书香宁波日。
市和区县（市）人民政府及新闻出版、文化旅游等有关主管部门、人民团体、公共图书馆、实体书店和其他阅读服务组织应当在宁波读书月、书香宁波日期间，通过开展主题论坛、演讲诵读、读书沙龙、图书展览、优秀读物推介、阅读品牌展示等途径，组织公众参与具有地方、行业特色的公益性、普惠性阅读活动。
-/

/- 第二款活动日期。年度活动安排的日期条件为四月任意有效日，或者十月三十一日 -/
def isReadingEventDate (month day : Nat) : Prop :=
  (month = 4 ∧ 1 ≤ day ∧ day ≤ 30) ∨ (month = 10 ∧ day = 31)

theorem readingDateOutsideApril {month day : Nat} (outsideApril : month ≠ 4)
    (eventDate : isReadingEventDate month day) : month = 10 ∧ day = 31 := by
  rcases eventDate with april | october
  · exact (outsideApril april.1).elim
  · exact october

example : isReadingEventDate 4 30 := by unfold isReadingEventDate; decide
example : ¬ isReadingEventDate 10 30 := by unfold isReadingEventDate; decide

/- 原文
第三十五条　违反本条例第十五条规定，公共阅读服务设施的管理单位未建立公共阅读服务设施管理、维护制度和服务规范、未按服务规范开放公共阅读服务设施或者未明确公共阅读服务设施管理人的，由其主管部门责令限期改正；逾期不改正或者造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 公共阅读服务设施管理单位的处分条件。违反第十五条列明的设施管理要求且逾期不改正或造成严重后果时，直接责任人员依法受处分 -/
def article35Discipline (missingRules notOpened missingManager overdue serious : Bool) : Prop :=
  (missingRules = true ∨ notOpened = true ∨ missingManager = true) ∧
    (overdue = true ∨ serious = true)

theorem seriousConsequenceWithoutOverdue (missingRules notOpened : Bool) :
    article35Discipline missingRules notOpened true false true :=
  ⟨Or.inr (Or.inr rfl), Or.inr rfl⟩

example : article35Discipline false true false true false := by
  unfold article35Discipline
  decide

example : ¬ article35Discipline true false false false false := by
  unfold article35Discipline
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市全民阅读促进条例»
