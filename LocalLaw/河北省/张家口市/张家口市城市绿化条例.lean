import Std

/- 《张家口市城市绿化条例》
张家口市人民代表大会常务委员会 · 索引公布日 2018-11-23，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市城市绿化条例»

/- 原文
第十八条　鼓励开展屋顶绿化与立体绿化，对实施屋顶绿化与立体绿化的建设项目，可按照相关规范要求计入一定比例的绿地面积。
城市露天停车场应当建设或者改造为林荫停车场。建设工程项目内的林荫停车场可按照相关规范要求计入一定比例的绿地面积。
-/

/- 建设项目绿地面积计入。符合相关规范要求时，建设项目的屋顶绿化、立体绿化或者项目内林荫停车场可以按一定比例计入绿地面积 -/
def mayCreditGreenArea (inProject meetsStandards roofGreen verticalGreen shadedParking : Bool) : Bool :=
  inProject && meetsStandards && (roofGreen || verticalGreen || shadedParking)

theorem greenAreaCreditRequiresProjectAndStandards
    (inProject meetsStandards roofGreen verticalGreen shadedParking : Bool)
    (h : mayCreditGreenArea inProject meetsStandards roofGreen verticalGreen shadedParking = true) :
    inProject = true ∧ meetsStandards = true := by
  cases inProject <;> cases meetsStandards <;> simp_all [mayCreditGreenArea]

example : mayCreditGreenArea true true false false true = true := by decide
example : mayCreditGreenArea true false true false false = false := by decide
example : mayCreditGreenArea false true false false true = false := by decide

/- 原文
第三十二条　违反本条例第十三条规定，城市建设工程项目附属绿化工程未能在规定期限内完工的，由县级以上人民政府城市管理综合行政执法部门责令限期完成，并处未完成绿化建设面积应投资额两倍的罚款。
-/

/- 附属绿化工程逾期完工的处理。违反第十三条且超过规定期限未完工的，责令限期完成并按未完成部分应投资额两倍罚款 -/
def lateGreeningResponse (violatesArticle13 pastDeadline incomplete : Bool)
    (requiredInvestment : Nat) : Option (Bool × Nat) :=
  if violatesArticle13 && pastDeadline && incomplete then
    some (true, 2 * requiredInvestment)
  else
    none

theorem lateGreeningTriggersOrderAndDoubleFine (requiredInvestment : Nat) :
    lateGreeningResponse true true true requiredInvestment =
      some (true, requiredInvestment + requiredInvestment) := by
  simp [lateGreeningResponse, Nat.two_mul]

example : lateGreeningResponse true true true 1200 = some (true, 2400) := by decide
example : lateGreeningResponse true false true 1200 = none := by decide
example : lateGreeningResponse true true false 1200 = none := by decide

end LocalLaw.«河北省».«张家口市».«张家口市城市绿化条例»
