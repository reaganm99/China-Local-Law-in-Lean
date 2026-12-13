import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十二条（节选）　建设项目停车位的具体配建指标，自然资源和规划主管部门应当依据停车位配建标准及相关要求，结合建设项目具体情况纳入规划条件。
应为事项正反记录核对
-/
def check_7ffe1730425c_12 : Rule :=
  ⟨"建设项目停车位的具体配建指标，自然资源和规划主管部门", .duty, "依据停车位配建标准及相关要求，结合建设项目具体情况纳入规划条件"⟩
theorem rule_7ffe1730425c_12 (e : Evidence) :
    (review check_7ffe1730425c_12 e = present check_7ffe1730425c_12.mode ↔ eligible check_7ffe1730425c_12 e ∧
      e.confirms check_7ffe1730425c_12.conduct = .yes ∧ e.refutes check_7ffe1730425c_12.conduct = .no) ∧
    (review check_7ffe1730425c_12 e = absent check_7ffe1730425c_12.mode ↔ eligible check_7ffe1730425c_12 e ∧
      e.confirms check_7ffe1730425c_12.conduct = .no ∧ e.refutes check_7ffe1730425c_12.conduct = .yes) ∧
    (review check_7ffe1730425c_12 e = .conflict ↔ eligible check_7ffe1730425c_12 e ∧
      e.confirms check_7ffe1730425c_12.conduct = .yes ∧ e.refutes check_7ffe1730425c_12.conduct = .yes) :=
  outcomes check_7ffe1730425c_12 e
example : tests check_7ffe1730425c_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第十七条（节选）　前期物业服务人应当自物业交接三十日内，按有关规定向物业所在地的县级人民政府住房和城乡建设主管部门办理备案手续。
应为事项正反记录核对
-/
def check_499e39475d2a_17 : Rule :=
  ⟨"前期物业服务人", .duty, "自物业交接三十日内，按有关规定向物业所在地的县级人民政府住房和城乡建设主管部门办理备案手续"⟩
theorem rule_499e39475d2a_17 (e : Evidence) :
    (review check_499e39475d2a_17 e = present check_499e39475d2a_17.mode ↔ eligible check_499e39475d2a_17 e ∧
      e.confirms check_499e39475d2a_17.conduct = .yes ∧ e.refutes check_499e39475d2a_17.conduct = .no) ∧
    (review check_499e39475d2a_17 e = absent check_499e39475d2a_17.mode ↔ eligible check_499e39475d2a_17 e ∧
      e.confirms check_499e39475d2a_17.conduct = .no ∧ e.refutes check_499e39475d2a_17.conduct = .yes) ∧
    (review check_499e39475d2a_17 e = .conflict ↔ eligible check_499e39475d2a_17 e ∧
      e.confirms check_499e39475d2a_17.conduct = .yes ∧ e.refutes check_499e39475d2a_17.conduct = .yes) :=
  outcomes check_499e39475d2a_17 e
example : tests check_499e39475d2a_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第四十七条（节选）　物业服务合同可以约定物业服务履约保证金。
可选事项正反记录核对
-/
def check_499e39475d2a_47 : Rule :=
  ⟨"物业服务合同", .choice, "约定物业服务履约保证金"⟩
theorem rule_499e39475d2a_47 (e : Evidence) :
    (review check_499e39475d2a_47 e = present check_499e39475d2a_47.mode ↔ eligible check_499e39475d2a_47 e ∧
      e.confirms check_499e39475d2a_47.conduct = .yes ∧ e.refutes check_499e39475d2a_47.conduct = .no) ∧
    (review check_499e39475d2a_47 e = absent check_499e39475d2a_47.mode ↔ eligible check_499e39475d2a_47 e ∧
      e.confirms check_499e39475d2a_47.conduct = .no ∧ e.refutes check_499e39475d2a_47.conduct = .yes) ∧
    (review check_499e39475d2a_47 e = .conflict ↔ eligible check_499e39475d2a_47 e ∧
      e.confirms check_499e39475d2a_47.conduct = .yes ∧ e.refutes check_499e39475d2a_47.conduct = .yes) :=
  outcomes check_499e39475d2a_47 e
example : tests check_499e39475d2a_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
