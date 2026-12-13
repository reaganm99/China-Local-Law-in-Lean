import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第七条（节选）　供水、供电、供气、通信等公用企业事业单位应当精简报装材料，推行联合报装，公开服务范围、标准、收费、流程、完成时限等信息，实现全程在线并联办理。
应为事项正反记录核对
-/
def check_ad6a04e1e67a_7 : Rule :=
  ⟨"供水、供电、供气、通信等公用企业事业单位", .duty, "精简报装材料，推行联合报装，公开服务范围、标准、收费、流程、完成时限等信息，实现全程在线并联办理"⟩
theorem rule_ad6a04e1e67a_7 (e : Evidence) :
    (review check_ad6a04e1e67a_7 e = present check_ad6a04e1e67a_7.mode ↔ eligible check_ad6a04e1e67a_7 e ∧
      e.confirms check_ad6a04e1e67a_7.conduct = .yes ∧ e.refutes check_ad6a04e1e67a_7.conduct = .no) ∧
    (review check_ad6a04e1e67a_7 e = absent check_ad6a04e1e67a_7.mode ↔ eligible check_ad6a04e1e67a_7 e ∧
      e.confirms check_ad6a04e1e67a_7.conduct = .no ∧ e.refutes check_ad6a04e1e67a_7.conduct = .yes) ∧
    (review check_ad6a04e1e67a_7 e = .conflict ↔ eligible check_ad6a04e1e67a_7 e ∧
      e.confirms check_ad6a04e1e67a_7.conduct = .yes ∧ e.refutes check_ad6a04e1e67a_7.conduct = .yes) :=
  outcomes check_ad6a04e1e67a_7 e
example : tests check_ad6a04e1e67a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十四条（节选）　市人大常委会组成人员可以个人或者若干人联合就地方性法规案中有关的重要问题进行调查研究、论证。
可选事项正反记录核对
-/
def check_739ad2d3b121_34 : Rule :=
  ⟨"市人大常委会组成人员", .choice, "个人或者若干人联合就地方性法规案中有关的重要问题进行调查研究、论证"⟩
theorem rule_739ad2d3b121_34 (e : Evidence) :
    (review check_739ad2d3b121_34 e = present check_739ad2d3b121_34.mode ↔ eligible check_739ad2d3b121_34 e ∧
      e.confirms check_739ad2d3b121_34.conduct = .yes ∧ e.refutes check_739ad2d3b121_34.conduct = .no) ∧
    (review check_739ad2d3b121_34 e = absent check_739ad2d3b121_34.mode ↔ eligible check_739ad2d3b121_34 e ∧
      e.confirms check_739ad2d3b121_34.conduct = .no ∧ e.refutes check_739ad2d3b121_34.conduct = .yes) ∧
    (review check_739ad2d3b121_34 e = .conflict ↔ eligible check_739ad2d3b121_34 e ∧
      e.confirms check_739ad2d3b121_34.conduct = .yes ∧ e.refutes check_739ad2d3b121_34.conduct = .yes) :=
  outcomes check_739ad2d3b121_34 e
example : tests check_739ad2d3b121_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十四条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_739ad2d3b121_54 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_739ad2d3b121_54 (e : Evidence) :
    (review check_739ad2d3b121_54 e = present check_739ad2d3b121_54.mode ↔ eligible check_739ad2d3b121_54 e ∧
      e.confirms check_739ad2d3b121_54.conduct = .yes ∧ e.refutes check_739ad2d3b121_54.conduct = .no) ∧
    (review check_739ad2d3b121_54 e = absent check_739ad2d3b121_54.mode ↔ eligible check_739ad2d3b121_54 e ∧
      e.confirms check_739ad2d3b121_54.conduct = .no ∧ e.refutes check_739ad2d3b121_54.conduct = .yes) ∧
    (review check_739ad2d3b121_54 e = .conflict ↔ eligible check_739ad2d3b121_54 e ∧
      e.confirms check_739ad2d3b121_54.conduct = .yes ∧ e.refutes check_739ad2d3b121_54.conduct = .yes) :=
  outcomes check_739ad2d3b121_54 e
example : tests check_739ad2d3b121_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
