import Std

/- 《大连市特种海产品资源保护管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2017-06-06，施行日 2017-06-06
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市特种海产品资源保护管理条例»

/- 原文
第五条　市及区(市)县海洋渔业行政管理部门是本级人民政府负责特种海产品资源保护管理的行政主管部门，其所属的渔政监督管理机构具体负责特种海产品资源的保护和监督检查等管理工作，并依法调查处理禁渔期内销售非法捕捞特种海产品的行为。
各级公安、工商行政管理等有关部门应当按照职责分工，密切配合渔政监督管理机构，依照国家法律、法规和本条例的规定，加强对特种海产品资源的保护和管理，查处破坏特种海产品资源的违法行为。
-/

/- 第一款所涉渔政监督管理机构调查处理事项。调查处理禁渔期内销售非法捕捞特种海产品的行为 -/
def isFisherySalesInvestigationCase
    (sale duringClosedSeason specialProduct illegallyCaught : Bool) : Bool :=
  sale && duringClosedSeason && specialProduct && illegallyCaught

theorem lawfulCatchExcludedFromSalesCase
    (sale duringClosedSeason specialProduct : Bool) :
    isFisherySalesInvestigationCase sale duringClosedSeason specialProduct false = false := by
  simp [isFisherySalesInvestigationCase]

example : isFisherySalesInvestigationCase true true true true = true := by decide
example : isFisherySalesInvestigationCase true false true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市特种海产品资源保护管理条例»


/- 《大连市特种海产品资源保护管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2017-06-06，施行日 2017-06-06
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市特种海产品资源保护管理条例».Extra8

/- 原文
第八条　采捕特种海产品，不得小于下列规格：
刺参，鲜品全长十七厘米或重量为150克；
皱纹盘鲍，壳长七厘米；
栉孔扇贝，壳长六厘米；
光棘球海胆，壳径五厘米；
海刺猬，壳径五厘米；
香螺，壳高八厘米；
脉红螺，壳高八厘米；
魁蚶，壳长六厘米；
栉江珧，壳长十七厘米。
-/

/- 特种海产品法定采捕规格。刺参鲜品全长至少十七厘米或重量至少一百五十克，其余物种按条示壳长或壳径壳高核验 -/
inductive SpecialtySeafood where
  | seaCucumber | abalone | scallop | urchin | heartUrchin | whelk | redWhelk | arkClam | penShell

def specialtySeafoodMeetsSize (species : SpecialtySeafood) (specifiedCentimeters grams : Nat) : Bool :=
  match species with
  | .seaCucumber => decide (17 ≤ specifiedCentimeters ∨ 150 ≤ grams)
  | .abalone => decide (7 ≤ specifiedCentimeters)
  | .scallop | .arkClam => decide (6 ≤ specifiedCentimeters)
  | .urchin | .heartUrchin => decide (5 ≤ specifiedCentimeters)
  | .whelk | .redWhelk => decide (8 ≤ specifiedCentimeters)
  | .penShell => decide (17 ≤ specifiedCentimeters)

theorem seaCucumberAlternativeThresholds :
    specialtySeafoodMeetsSize .seaCucumber 17 149 = true ∧
    specialtySeafoodMeetsSize .seaCucumber 16 150 = true ∧
    specialtySeafoodMeetsSize .seaCucumber 16 149 = false := by decide

example : specialtySeafoodMeetsSize .abalone 7 0 = true := by decide
example : specialtySeafoodMeetsSize .penShell 16 1000 = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市特种海产品资源保护管理条例».Extra8
