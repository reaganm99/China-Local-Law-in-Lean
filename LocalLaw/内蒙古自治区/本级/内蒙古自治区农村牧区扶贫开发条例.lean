import Std

/- 《内蒙古自治区农村牧区扶贫开发条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2012-11-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农村牧区扶贫开发条例»

/- 原文
第十六条　贫困嘎查村、贫困户确定过程中的公示时间不得少于十个工作日。对公示内容有异议的，苏木乡镇人民政府或者街道办事处、嘎查村民委员会应当在十个工作日内调查核实；调查属实的，应当予以纠正。
任何组织和个人不得弄虚作假、瞒报收入、骗取相关扶贫政策待遇。
-/

/- 贫困嘎查村和贫困户确定过程的公示。公示不得少于十个工作日。公示内容有异议的，须在十个工作日内调查核实，调查属实的须纠正。 -/
def publicationCompliant
    (publicationDays inquiryDays : Nat) (objected verified corrected : Bool) : Prop :=
  10 ≤ publicationDays ∧
    (objected = true → inquiryDays ≤ 10 ∧ (verified = true → corrected = true))

theorem objectionInquiryMustFinishWithinTenDays
    (publicationDays inquiryDays : Nat) (verified corrected : Bool)
    (h : publicationCompliant publicationDays inquiryDays true verified corrected) :
    inquiryDays ≤ 10 := (h.2 rfl).1

example : publicationCompliant 10 10 true true true := by
  unfold publicationCompliant
  decide

example : ¬ publicationCompliant 12 11 true false false := by
  unfold publicationCompliant
  decide

/- 原文
第三十三条　国家或者自治区确定的集中连片特困地区的旗县级人民政府在不改变资金投向的前提下，可以将用于农村牧区的各类项目和资金统筹安排、集中实施。
-/

/- 集中连片特困地区项目和资金统筹。国家或者自治区确定的集中连片特困地区旗县级人民政府，可以统筹用于农村牧区的项目和资金，前提是资金投向不变。 -/
def mayPoolRuralProjects
    (national regional countyGovernment ruralUse preservesDestination : Bool) : Bool :=
  (national || regional) && countyGovernment && ruralUse && preservesDestination

theorem changedDestinationBarsPooling (national regional countyGovernment ruralUse : Bool) :
    mayPoolRuralProjects national regional countyGovernment ruralUse false = false := by
  simp [mayPoolRuralProjects]

example : mayPoolRuralProjects false true true true true = true := rfl
example : mayPoolRuralProjects true true true true false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农村牧区扶贫开发条例»
