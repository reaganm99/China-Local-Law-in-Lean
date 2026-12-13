import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第二十三条（节选）　报刊、广播、电视、互联网络等媒体和户外广告公共设施经营管理单位应当开设文明行为宣传栏目、专题节目，刊登、播出文明行为公益广告，开展文明行为宣传教育活动。
应为事项正反记录核对
-/
def check_2555d66fe92e_23 : Rule :=
  ⟨"报刊、广播、电视、互联网络等媒体和户外广告公共设施经营管理单位", .duty, "开设文明行为宣传栏目、专题节目，刊登、播出文明行为公益广告，开展文明行为宣传教育活动"⟩
theorem rule_2555d66fe92e_23 (e : Evidence) :
    (review check_2555d66fe92e_23 e = present check_2555d66fe92e_23.mode ↔ eligible check_2555d66fe92e_23 e ∧
      e.confirms check_2555d66fe92e_23.conduct = .yes ∧ e.refutes check_2555d66fe92e_23.conduct = .no) ∧
    (review check_2555d66fe92e_23 e = absent check_2555d66fe92e_23.mode ↔ eligible check_2555d66fe92e_23 e ∧
      e.confirms check_2555d66fe92e_23.conduct = .no ∧ e.refutes check_2555d66fe92e_23.conduct = .yes) ∧
    (review check_2555d66fe92e_23 e = .conflict ↔ eligible check_2555d66fe92e_23 e ∧
      e.confirms check_2555d66fe92e_23.conduct = .yes ∧ e.refutes check_2555d66fe92e_23.conduct = .yes) :=
  outcomes check_2555d66fe92e_23 e
example : tests check_2555d66fe92e_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五十三条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_918c4982f5e0_53 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_918c4982f5e0_53 (e : Evidence) :
    (review check_918c4982f5e0_53 e = present check_918c4982f5e0_53.mode ↔ eligible check_918c4982f5e0_53 e ∧
      e.confirms check_918c4982f5e0_53.conduct = .yes ∧ e.refutes check_918c4982f5e0_53.conduct = .no) ∧
    (review check_918c4982f5e0_53 e = absent check_918c4982f5e0_53.mode ↔ eligible check_918c4982f5e0_53 e ∧
      e.confirms check_918c4982f5e0_53.conduct = .no ∧ e.refutes check_918c4982f5e0_53.conduct = .yes) ∧
    (review check_918c4982f5e0_53 e = .conflict ↔ eligible check_918c4982f5e0_53 e ∧
      e.confirms check_918c4982f5e0_53.conduct = .yes ∧ e.refutes check_918c4982f5e0_53.conduct = .yes) :=
  outcomes check_918c4982f5e0_53 e
example : tests check_918c4982f5e0_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
