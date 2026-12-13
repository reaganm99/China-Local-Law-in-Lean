import Std

/- 《濮阳市大气污染防治条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市大气污染防治条例»

/- 原文
第二十四条　下列生产、使用含挥发性有机物的原辅材料和产品的活动，应当按照国家规定，在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放：
（一）石化、煤化工等含挥发性有机物原料的生产；
（二）燃油、溶剂的储存、运输和销售；
（三）涂料、油墨、胶粘剂、农药等以挥发性有机物为原料的生产；
（四）涂装、印刷、粘合、工业清洗等含挥发性有机物的产品使用；
（五）其他生产、使用含挥发性有机物的原辅材料和产品的活动。
-/

/- 涉挥发性有机物活动的行政合规条件。将适用活动、规定的密闭配套措施和有效减排替代措施分别作为输入。 -/
def emissionControlCompliant (coveredActivity enclosed facilitiesInstalled facilitiesUsed effectiveAlternative : Bool) : Bool :=
  !coveredActivity || ((enclosed && facilitiesInstalled && facilitiesUsed) || effectiveAlternative)

theorem effectiveAlternativeSuffices (enclosed installed used : Bool) :
    emissionControlCompliant true enclosed installed used true = true := by
  cases enclosed <;> cases installed <;> cases used <;> rfl

example : emissionControlCompliant true true true true false = true := rfl
example : emissionControlCompliant true true true false false = false := rfl

/- 原文
第二十八条　任何单位和个人不得无证（照）或者证照不齐建设经营加油站（点），不得利用流动加油车等方式违法销售机动车燃油，不得销售假冒伪劣或者不符合国家标准的成品油。
-/

/- 成品油建设经营及销售禁止条件。分别判断证照不齐的加油站建设经营、违法流动销售和不合格成品油销售。 -/
def fuelTradeProhibited (stationActivity completeLicenses unlawfulMobileSale sellsNoncompliantFuel : Bool) : Bool :=
  (stationActivity && !completeLicenses) || unlawfulMobileSale || sellsNoncompliantFuel

theorem completeLicensesDoNotPermitUnlawfulMobileSale (stationActivity sellsNoncompliantFuel : Bool) :
    fuelTradeProhibited stationActivity true true sellsNoncompliantFuel = true := by
  cases stationActivity <;> cases sellsNoncompliantFuel <;> rfl

example : fuelTradeProhibited true false false false = true := rfl
example : fuelTradeProhibited true true false false = false := rfl

end LocalLaw.«河南省».«濮阳市».«濮阳市大气污染防治条例»


/- 《濮阳市大气污染防治条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市大气污染防治条例».Extra16

/- 原文
第十六条　新建、改建、扩建耗煤项目实施煤炭消费减量或者等量替代，并将其作为项目节能审查的重要内容。
-/

/- 新建、改建、扩建耗煤项目。须实施煤炭消费减量或等量替代，并将该替代作为项目节能审查的重要内容。 -/
inductive ProjectChange where
  | newConstruction
  | retrofit
  | expansion
  | other

def article16Applies (change : ProjectChange) (consumesCoal : Bool) : Bool :=
  match change with
  | .newConstruction | .retrofit | .expansion => consumesCoal
  | .other => false

def article16Satisfied (change : ProjectChange) (consumesCoal reducedReplacement
    equalReplacement importantReviewContent : Bool) : Bool :=
  !article16Applies change consumesCoal ||
    ((reducedReplacement || equalReplacement) && importantReviewContent)

theorem retrofitWithoutReplacementFails :
    article16Satisfied .retrofit true false false true = false := by decide

example : article16Satisfied .newConstruction true true false true = true := by decide
example : article16Satisfied .expansion true false true true = true := by decide
example : article16Satisfied .expansion true false true false = false := by decide
example : article16Satisfied .newConstruction false false false false = true := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市大气污染防治条例».Extra16
