import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十三条（节选）　为战时储备粮食、医药、油料和其他必需物资的工程，应当……
储备工程的用途和物资范围
限所列用途的工程。物资可以是列举的三类之一，也可以是经认定的其他必需物资。只判断该句的适用范围。
-/
def check_233cc09763ac_13 (warReserve grain medicine fuel otherEssential : Bool) : Bool :=
  (warReserve && (grain || (medicine || (fuel || otherEssential))))

theorem rule_233cc09763ac_13 (warReserve grain medicine fuel otherEssential : Bool) :
    check_233cc09763ac_13 warReserve grain medicine fuel otherEssential = true ↔
      (warReserve = true ∧ (grain = true ∨ (medicine = true ∨ (fuel = true ∨ otherEssential = true)))) := by
  simp [check_233cc09763ac_13]
example : check_233cc09763ac_13 true false false false true = true := by decide
example : check_233cc09763ac_13 false false false false true = false := by decide
example : check_233cc09763ac_13 true true false false false = true := by decide
example : check_233cc09763ac_13 true false false false false = false := by decide
example : check_233cc09763ac_13 true false true false false = true := by decide
example : check_233cc09763ac_13 true false false true false = true := by decide

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第二十六条（节选）　实验动物的预防免疫和检疫，应当结合实验动物的特殊要求办理。
两项事务的分别审查
第一句列出两项事务。按实际涉及的事项分别核对是否考虑对应的特殊要求，一项的肯定记录不能替另一项作答。其余句另核。
-/
-- none 表示结论缺失。false 只表示未证成本项，不能推出违法。
def check_114fb6490470_26 (prevention quarantine : Bool) (preventionReview quarantineReview : Option Bool) : Bool :=
  (prevention || quarantine) && ((!prevention || (preventionReview == some true)) && (!quarantine || (quarantineReview == some true)))

theorem rule_114fb6490470_26 (prevention quarantine : Bool) (preventionReview quarantineReview : Option Bool) :
    check_114fb6490470_26 prevention quarantine preventionReview quarantineReview = true ↔
      (prevention = true ∨ quarantine = true) ∧
      (prevention = false ∨ preventionReview = some true) ∧
      (quarantine = false ∨ quarantineReview = some true) := by
  simp [check_114fb6490470_26]
example : check_114fb6490470_26 true false (some true) none = true := by decide
example : check_114fb6490470_26 false true none (some true) = true := by decide
example : check_114fb6490470_26 true true (some true) (some true) = true := by decide
example : check_114fb6490470_26 true true (some true) none = false := by decide
example : check_114fb6490470_26 true true (some false) (some true) = false := by decide
example : check_114fb6490470_26 false false none none = false := by decide

end LocalLaw.Supplement
