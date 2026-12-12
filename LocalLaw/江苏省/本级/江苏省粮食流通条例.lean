import Std

/- 《江苏省粮食流通条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
-/

namespace LocalLaw.«江苏省».«本级».«江苏省粮食流通条例»

/- 原文
第十条　从事粮食收购的经营主体，应当具备与其收购粮食品种、数量相适应的能力。
从事粮食收购的企业，应当向收购地的县级人民政府粮食部门备案企业名称、地址、负责人以及仓储设施等信息，备案内容发生变化的，应当及时变更备案。
-/

/- 粮食收购企业备案更新义务。从事粮食收购的企业向收购地县级粮食部门备案，备案内容变化时应及时变更。 -/
def initialPurchaseFilingRequired (isEnterprise purchasesGrain : Bool) : Bool :=
  isEnterprise && purchasesGrain

def purchaseFilingUpdateRequired
    (isEnterprise purchasesGrain filingContentsChanged : Bool) : Bool :=
  initialPurchaseFilingRequired isEnterprise purchasesGrain && filingContentsChanged

theorem purchaseFilingUpdate_implies_initialScope
    (enterprise purchaser changed : Bool)
    (h : purchaseFilingUpdateRequired enterprise purchaser changed = true) :
    initialPurchaseFilingRequired enterprise purchaser = true :=
  (Bool.and_eq_true_iff.mp h).1

example : purchaseFilingUpdateRequired true true true = true := by decide
example : purchaseFilingUpdateRequired true true false = false := by decide

/- 原文
第四十五条　从事粮食收购、加工、销售的规模以上经营主体，应当执行特定情况下的粮食库存量。具体标准和实施时间由省粮食部门提出，报省人民政府批准后向社会公布并实施。
-/

/- 特定情形粮食库存标准义务范围。特定情形下，规模以上从事粮食收购、加工或销售的经营主体应执行粮食库存量要求。特定情形是否适用作为输入。 -/
def stockQuantityRequired
    (aboveSize applicableSituation purchases processes sells : Bool) : Bool :=
  aboveSize && applicableSituation && (purchases || processes || sells)

theorem stockQuantityRequired_of_sales (purchases processes : Bool) :
    stockQuantityRequired true true purchases processes true = true := by
  cases purchases <;> cases processes <;> decide

example : stockQuantityRequired true true false true false = true := by decide
example : stockQuantityRequired true false true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省粮食流通条例»
