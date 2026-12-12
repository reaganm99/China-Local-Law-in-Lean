import Std

/- 《新疆维吾尔自治区清真食品管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2004-11-26，施行日 2005-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区清真食品管理条例»

/- 原文
第八条　生产经营清真食品的企业、个体经营者向所在地县（市、区）民族事务主管部门申领清真标志牌，应当提交下列材料：
（一）书面申请及个人身份证明；
（二）卫生许可证和营业执照；
（三）主要岗位操作人员基本情况和专用清真食品设备、设施的配套情况。
综合经营的商场、超市、集贸市场、宾馆等经营清真食品需要悬挂清真标志牌的，可以依照前款规定申领清真标志牌。
-/

/- 第一款。申领清真标志牌应当提交所列申请材料。 -/
def completeMaterials (application identity healthLicense businessLicense staffDetails facilityDetails : Bool) : Bool :=
  application && identity && healthLicense && businessLicense && staffDetails && facilityDetails

theorem completeMaterialsIncludeLicenses (a i h b s f : Bool)
    (complete : completeMaterials a i h b s f = true) : h = true ∧ b = true := by
  cases h <;> cases b <;> simp_all [completeMaterials, Bool.and_eq_true]

example : completeMaterials true true true true true true = true := by decide
example : completeMaterials true true true true false true = false := by decide

/- 原文
第十九条　违反本条例的规定，对未取得清真标志牌而擅自悬挂清真标志或者标注"清真"字样从事生产经营的，由县级以上人民政府民族事务主管部门责令改正，拒不改正的，处以５００元以上２０００元以下罚款。
-/

/- 全条。无牌擅自悬挂标志或者标注清真字样从事生产经营的，应责令改正，拒不改正的罚款五百至二千元。 -/
def correctionRequired (hasPlaque displaysSign labelsHalal inBusiness : Bool) : Bool :=
  !hasPlaque && (displaysSign || labelsHalal) && inBusiness

def fineAllowed (hasPlaque displaysSign labelsHalal inBusiness refusedCorrection : Bool)
    (yuan : Nat) : Prop :=
  correctionRequired hasPlaque displaysSign labelsHalal inBusiness = true ∧
  refusedCorrection = true ∧ 500 ≤ yuan ∧ yuan ≤ 2000

theorem fineAtLeastFiveHundred (p d l b r : Bool) (yuan : Nat)
    (allowed : fineAllowed p d l b r yuan) : 500 ≤ yuan := allowed.2.2.1

example : fineAllowed false false true true true 2000 := by
  unfold fineAllowed
  decide
example : ¬ fineAllowed false true false true false 500 := by
  unfold fineAllowed
  decide
example : ¬ fineAllowed false true false true true 2001 := by
  unfold fineAllowed
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区清真食品管理条例»
