import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十八条（节选）　对安宁河流域已建小水电工程，不符合生态保护要求的，安宁河流域县级以上地方人民政府应当组织分类整改或者采取措施逐步退出。
应为事项正反记录核对
-/
def check_25d18bb74d44_18 : Rule :=
  ⟨"对安宁河流域已建小水电工程，不符合生态保护要求的，安宁河流域县级以上地方人民政府", .duty, "组织分类整改或者采取措施逐步退出"⟩
theorem rule_25d18bb74d44_18 (e : Evidence) :
    (review check_25d18bb74d44_18 e = present check_25d18bb74d44_18.mode ↔ eligible check_25d18bb74d44_18 e ∧
      e.confirms check_25d18bb74d44_18.conduct = .yes ∧ e.refutes check_25d18bb74d44_18.conduct = .no) ∧
    (review check_25d18bb74d44_18 e = absent check_25d18bb74d44_18.mode ↔ eligible check_25d18bb74d44_18 e ∧
      e.confirms check_25d18bb74d44_18.conduct = .no ∧ e.refutes check_25d18bb74d44_18.conduct = .yes) ∧
    (review check_25d18bb74d44_18 e = .conflict ↔ eligible check_25d18bb74d44_18 e ∧
      e.confirms check_25d18bb74d44_18.conduct = .yes ∧ e.refutes check_25d18bb74d44_18.conduct = .yes) :=
  outcomes check_25d18bb74d44_18 e
example : tests check_25d18bb74d44_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
