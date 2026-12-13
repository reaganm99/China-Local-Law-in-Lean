import Std

/- 《山西省清真食品监督管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2006-09-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
-/

namespace LocalLaw.«山西省».«本级».«山西省清真食品监督管理条例»

/- 原文
第十四条　未领取清真食品生产经营许可证和清真标志牌的，不得生产经营清真食品，不得在招牌、食品包装上使用“清真”字样或者标有清真含义的符号。
清真食品生产经营许可证和清真标志牌，由省人民政府民族事务行政主管部门监制。
县级以上人民政府民族事务行政主管部门核发清真食品生产经营许可证和清真标志牌，不得收取费用。
-/

/- 县级以上民族事务行政主管部门核发证牌的收费禁令。核发清真食品生产经营许可证或清真标志牌均不得收费 -/
def issuanceFeeProhibited
    (competentDepartment issuesPermit issuesSign : Bool) : Bool :=
  competentDepartment && (issuesPermit || issuesSign)

theorem signIssuanceAlsoBarsFees :
    issuanceFeeProhibited true false true = true := rfl

example : issuanceFeeProhibited true true false = true := rfl
example : issuanceFeeProhibited true false false = false := rfl

/- 原文
第十五条　生产经营清真食品的企业和个体工商户，应当对从业人员进行有关法律、法规和民族政策的教育和培训。
-/

/- 清真食品经营主体对从业人员的教育培训义务。从事清真食品生产经营的企业或个体工商户应教育培训从业人员 -/
def trainingRequired (enterprise individualBusiness operatesHalalFood : Bool) : Bool :=
  (enterprise || individualBusiness) && operatesHalalFood

theorem trainingNeedsHalalFoodBusiness (enterprise individualBusiness : Bool) :
    trainingRequired enterprise individualBusiness false = false := by
  cases enterprise <;> cases individualBusiness <;> rfl

example : trainingRequired false true true = true := rfl
example : trainingRequired true false true = true := rfl
example : trainingRequired true false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省清真食品监督管理条例»
