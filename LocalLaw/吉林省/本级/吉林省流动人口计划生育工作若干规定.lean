import Std

/- 《吉林省流动人口计划生育工作若干规定》
吉林省人民代表大会常务委员会 · 索引公布日 2001-07-20，施行日 2001-07-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
-/

namespace LocalLaw.«吉林省».«本级».«吉林省流动人口计划生育工作若干规定»

/- 原文
第六条　凡同时符合下列条件的公民为育龄流动人口：
（一）离开户籍所在城市市区或者乡镇；
（二）拟异地居住30日以上；
（三）年龄男18周岁以上，55周岁以下，女18周岁以上，49周岁以下；
（四）从事务工，经商等活动（探亲、访友、就医、上学、出差等除外）。
育龄流动人口外出前，必须到户籍所在地的乡（镇）人民政府或者街道办事处办理流动人口婚育证明。
-/

/- 外出前办理流动人口婚育证明。在适用范围内，同时满足离开户籍所在城市市区或乡镇、拟异地居住至少三十日、相应年龄区间及异地活动条件的，须在外出前办证 -/
inductive Article6AgeCategory where
  | male
  | female

def article6AgeInRange (category : Article6AgeCategory) (age : Nat) : Bool :=
  let upper := match category with
    | .male => 55
    | .female => 49
  decide (18 ≤ age ∧ age ≤ upper)

def article6ApplyBeforeDeparture (withinArticle2 departedHomeArea eligibleActivity : Bool)
    (category : Article6AgeCategory) (age intendedDays : Nat) : Bool :=
  withinArticle2 && departedHomeArea && decide (30 ≤ intendedDays) &&
    article6AgeInRange category age && eligibleActivity

theorem article6_stayBelowThirtyDays (inScope departed activity : Bool)
    (category : Article6AgeCategory) (age days : Nat) (h : days < 30) :
    article6ApplyBeforeDeparture inScope departed activity category age days = false := by
  have hDuration : ¬ 30 ≤ days := Nat.not_le_of_gt h
  simp [article6ApplyBeforeDeparture, hDuration]

example : article6ApplyBeforeDeparture true true true .female 49 30 = true := by decide
example : article6ApplyBeforeDeparture true true true .female 50 30 = false := by decide
example : article6ApplyBeforeDeparture true true false .male 55 30 = false := by decide

/- 原文
第七条　育龄流动人口到达现居住地15日内，应当到当地乡（镇）人民政府或者街道办事处交验婚育证明。
现居住地乡（镇）人民政府或者街道办事处查验婚育证明后，应当对其中的已婚育龄流动人口进行登记，并告知其接受当地乡（镇）人民政府或者街道办事处的管理。婚育证明不完备的，应当要求其补办。
-/

/- 到达现居住地后的婚育证明交验。适用人员须在到达现居住地十五日内向当地乡镇政府或街道办交验证明 -/
def article7TimelyPresentation (coveredPopulation localTownshipOrSubdistrict : Bool)
    (daysAfterArrival : Nat) : Bool :=
  coveredPopulation && localTownshipOrSubdistrict && decide (daysAfterArrival ≤ 15)

theorem article7_presentationAfterDeadline (covered localOffice : Bool)
    (days : Nat) (h : 15 < days) :
    article7TimelyPresentation covered localOffice days = false := by
  have hDeadline : ¬ days ≤ 15 := Nat.not_le_of_gt h
  simp [article7TimelyPresentation, hDeadline]

example : article7TimelyPresentation true true 15 = true := by decide
example : article7TimelyPresentation true true 16 = false := by decide
example : article7TimelyPresentation true false 10 = false := by decide

/- 原文
第九条　用人单位在与育龄流动人口建立劳动关系时，须核查其婚育证明，无婚育证明的，应当要求其补办。
-/

/- 建立劳动关系时的婚育证明核查。用人单位与适用人员建立劳动关系时须核查婚育证明，缺证时须要求补办 -/
def article9MustCheck (establishingEmployment coveredPopulation : Bool) : Bool :=
  establishingEmployment && coveredPopulation

def article9MustRequestReplacement
    (establishingEmployment coveredPopulation hasCertificate : Bool) : Bool :=
  article9MustCheck establishingEmployment coveredPopulation && !hasCertificate

theorem article9_existingCertificateDoesNotRequireReplacement (establishing covered : Bool) :
    article9MustRequestReplacement establishing covered true = false := by
  simp [article9MustRequestReplacement]

example : article9MustCheck true true = true := by decide
example : article9MustRequestReplacement true true false = true := by decide
example : article9MustRequestReplacement false true false = false := by decide

end LocalLaw.«吉林省».«本级».«吉林省流动人口计划生育工作若干规定»
