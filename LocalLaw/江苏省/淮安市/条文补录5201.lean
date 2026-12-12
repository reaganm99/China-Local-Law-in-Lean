import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第二十五条（节选）　在有关领域和区域实行相对集中行政许可权、实施综合执法，以及镇人民政府、街道办事处承接有关职权的，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_97295f9ae7d5_25 : Rule :=
  ⟨"在有关领域和区域实行相对集中行政许可权、实施综合执法，以及镇人民政府、街道办事处承接有关职权的，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_97295f9ae7d5_25 (e : Evidence) :
    review check_97295f9ae7d5_25 e = .conforms ↔ aligned check_97295f9ae7d5_25 e :=
  aligned_iff check_97295f9ae7d5_25 e
example : tests check_97295f9ae7d5_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十二条（节选）　国家重要湿地和省级重要湿地保护标志的设立，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_bfc91567ae57_12 : Rule :=
  ⟨"国家重要湿地和省级重要湿地保护标志的设立，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_bfc91567ae57_12 (e : Evidence) :
    review check_bfc91567ae57_12 e = .conforms ↔ aligned check_bfc91567ae57_12 e :=
  aligned_iff check_bfc91567ae57_12 e
example : tests check_bfc91567ae57_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第十四条（节选）　建设项目确需临时占用湿地，或者因抢险救灾、防洪等紧急情形需要临时占用湿地的，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_bfc91567ae57_14 : Rule :=
  ⟨"建设项目确需临时占用湿地，或者因抢险救灾、防洪等紧急情形需要临时占用湿地的，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_bfc91567ae57_14 (e : Evidence) :
    review check_bfc91567ae57_14 e = .conforms ↔ aligned check_bfc91567ae57_14 e :=
  aligned_iff check_bfc91567ae57_14 e
example : tests check_bfc91567ae57_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
