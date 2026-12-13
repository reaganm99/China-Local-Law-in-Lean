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


/- 《张家口市城市绿化条例》
张家口市人民代表大会常务委员会 · 索引公布日 2018-11-23，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市城市绿化条例».Extra35

/- 原文
第三十五条　本条例所指就近等值，就近是指在原项目附近补建欠缺绿地，等值是指原欠缺绿地建设费用加该项目土地价值。
-/

/- 全文。在原项目附近补建欠缺绿地，等值金额为原欠缺绿地建设费用与项目土地价值之和。 -/
def isNearbyEqualValue35 (nearby : Bool) (constructionCost projectLandValue compensation : Nat) : Bool :=
  nearby && decide (compensation = constructionCost + projectLandValue)
theorem nearbyEqualValue35 : isNearbyEqualValue35 true 4 6 10 = true := by decide
example : isNearbyEqualValue35 true 4 6 10 = true := by decide
example : isNearbyEqualValue35 true 4 6 4 = false := by decide
example : isNearbyEqualValue35 false 4 6 10 = false := by decide

/- 原文
第三十七条　张家口市经济技术开发区依照本条例执行，张家口市察北管理区、塞北管理区参照本条例执行。
-/

/- 全文。经济技术开发区直接执行，察北管理区及塞北管理区参照执行。 -/
inductive GreeningArea37 where
  | economicDevelopment | chabei | saibei | other
inductive GreeningApplication37 where
  | direct | byReference | unspecified

def application37 : GreeningArea37 → GreeningApplication37
  | .economicDevelopment => .direct
  | .chabei | .saibei => .byReference
  | .other => .unspecified

theorem developmentZoneDirect37 : application37 .economicDevelopment = .direct := rfl
example : application37 .saibei = .byReference := rfl
example : application37 .chabei ≠ .direct := by intro h; cases h

end LocalLaw.«河北省».«张家口市».«张家口市城市绿化条例».Extra35
