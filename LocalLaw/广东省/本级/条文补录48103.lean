import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十六条（节选）　实验动物的饲育室和实验室应当……。……不同品种、品系、等级和不同实验目的的实验动物，应当……
两句规范的审查对象
首句以所列场所为规范对象，后句以具有所列区别的动物为对象。仅核对本案涉及的各项是否分别有肯定结论，前一项不能代替后一项。
-/
-- none 表示结论缺失。false 只表示未证成本项，不能推出违法。
def check_ffc39548f648_16 (facilityMatter animalMatter : Bool) (facilityReview animalReview : Option Bool) : Bool :=
  (facilityMatter || animalMatter) && ((!facilityMatter || (facilityReview == some true)) && (!animalMatter || (animalReview == some true)))

theorem rule_ffc39548f648_16 (facilityMatter animalMatter : Bool) (facilityReview animalReview : Option Bool) :
    check_ffc39548f648_16 facilityMatter animalMatter facilityReview animalReview = true ↔
      (facilityMatter = true ∨ animalMatter = true) ∧
      (facilityMatter = false ∨ facilityReview = some true) ∧
      (animalMatter = false ∨ animalReview = some true) := by
  simp [check_ffc39548f648_16]
example : check_ffc39548f648_16 true false (some true) none = true := by decide
example : check_ffc39548f648_16 false true none (some true) = true := by decide
example : check_ffc39548f648_16 true true (some true) (some true) = true := by decide
example : check_ffc39548f648_16 true true (some true) none = false := by decide
example : check_ffc39548f648_16 true true (some false) (some true) = false := by decide
example : check_ffc39548f648_16 false false none none = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十七条（节选）　运输实验动物时，使用的笼器具、运输工具应当符合安全和微生物控制等级要求……
运输事项和两个要求
只译前一分句。以一件实际使用的列举对象为单位，分别核对两项外部结论是否均为肯定，后续禁止事项另核。
-/
def check_ffc39548f648_17 (duringTransport enclosure vehicle safetyConfirmed gradeConfirmed : Bool) : Bool :=
  (duringTransport && ((enclosure || vehicle) && (safetyConfirmed && gradeConfirmed)))

theorem rule_ffc39548f648_17 (duringTransport enclosure vehicle safetyConfirmed gradeConfirmed : Bool) :
    check_ffc39548f648_17 duringTransport enclosure vehicle safetyConfirmed gradeConfirmed = true ↔
      (duringTransport = true ∧ ((enclosure = true ∨ vehicle = true) ∧ (safetyConfirmed = true ∧ gradeConfirmed = true))) := by
  simp [check_ffc39548f648_17]
example : check_ffc39548f648_17 true false true true true = true := by decide
example : check_ffc39548f648_17 false false true true true = false := by decide
example : check_ffc39548f648_17 true true false true true = true := by decide
example : check_ffc39548f648_17 true false false true true = false := by decide
example : check_ffc39548f648_17 true false true false true = false := by decide
example : check_ffc39548f648_17 true false true true false = false := by decide

end LocalLaw.Supplement
