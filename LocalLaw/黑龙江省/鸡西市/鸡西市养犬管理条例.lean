import Std

/- 《鸡西市养犬管理条例》
鸡西市人民代表大会常务委员会 · 索引公布日 2024-08-28，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
-/

namespace LocalLaw.«黑龙江省».«鸡西市».«鸡西市养犬管理条例»

/- 原文
第二条　本市行政区域内养犬个人或者单位（以下统称养犬人）的养犬行为以及相关管理活动适用本条例。
军用、警用和动物园、科研机构、专业表演团体等饲养的特定用途犬只的管理，依照有关规定执行。
-/

/- 适用范围及特定用途犬只例外。区分本市一般养犬活动和依照有关规定管理的特定用途犬只。 -/
def ordinaryCoverage (withinCity specialPurpose : Bool) : Prop :=
  withinCity = true ∧ specialPurpose = false

theorem specialPurposeUsesSeparateRules (withinCity : Bool) :
    ¬ ordinaryCoverage withinCity true := by
  intro h
  exact Bool.noConfusion h.2

example : ordinaryCoverage true false := by
  unfold ordinaryCoverage
  decide
example : ¬ ordinaryCoverage false false := by
  unfold ordinaryCoverage
  decide

/- 原文
第二十七条　市、县（市、区）人民政府应当支持公安机关按照实际需要，通过组织建设、购买服务或者其他方式，提供犬只收容留检场所，并向社会公布地址及联系方式。犬只收容留检场所应当符合规划、环保、动物防疫等要求，制定专门工作规范。
犬只收容留检场所应当收容下列犬只：
（一）走失犬只；
（二）无主犬只；
（三）养犬人送交的犬只；
（四）暂扣、没收的犬只。
-/

/- 第二款前三级收容来源。分别记录走失、无主和由养犬人送交这三种收容事由。 -/
def listedIntakeGround (lost ownerless ownerSurrendered : Bool) : Prop :=
  lost = true ∨ ownerless = true ∨ ownerSurrendered = true

theorem ownerSurrenderRequiresIntake (lost ownerless : Bool) :
    listedIntakeGround lost ownerless true :=
  Or.inr (Or.inr rfl)

example : listedIntakeGround true false false := by
  unfold listedIntakeGround
  decide
example : ¬ listedIntakeGround false false false := by
  unfold listedIntakeGround
  decide

end LocalLaw.«黑龙江省».«鸡西市».«鸡西市养犬管理条例»
