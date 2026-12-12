import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十一条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当在符合国土空间规划、流域综合治理规划、大运河文化遗产保护和生态保护红线等其他保护性要求的前提下，推动开展下列大运河文化遗产活化利用活动：（一）研发和销售传统特色产品、运河文化纪念品；（二）组织开展文艺创作、主题展览、文化体验、民俗展演、研学旅游等活动传播运河文化；（三）开发、推广大运河特色文化旅游线路；（四）其他有利于大运河文化遗产保护传承利用的活动。
逐项履行核对
-/
def check_1f90e138c4ab_21 : Rule := ⟨.duty, "市、大运河沿线县（区）人民政府及其有关部门应当在符合国土空间规划、流域综合治理规划、大运河文化遗产保护和生态保护红线等其他保护性要求的前提下，推动开展下列大运河文化遗产活化利用活动：", ["研发和销售传统特色产品、运河文化纪念品", "组织开展文艺创作、主题展览、文化体验、民俗展演、研学旅游等活动传播运河文化", "开发、推广大运河特色文化旅游线路", "其他有利于大运河文化遗产保护传承利用的活动"]⟩
theorem rule_1f90e138c4ab_21 (e : Evidence) (k : Nat) (s : String) (h : check_1f90e138c4ab_21.items[k]? = some s) :
    (review check_1f90e138c4ab_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1f90e138c4ab_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1f90e138c4ab_21 e k s h, applicable check_1f90e138c4ab_21 e k s h⟩
example : probes check_1f90e138c4ab_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
