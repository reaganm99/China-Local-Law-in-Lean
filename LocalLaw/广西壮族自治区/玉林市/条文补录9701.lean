import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第三十条（节选）　水能资源开发利用项目应当严格按照水能资源开发利用规划进行。
应为事项正反记录核对
-/
def check_5958eb69a7e1_30 : Rule :=
  ⟨"水能资源开发利用项目", .duty, "严格按照水能资源开发利用规划进行"⟩
theorem rule_5958eb69a7e1_30 (e : Evidence) :
    (review check_5958eb69a7e1_30 e = present check_5958eb69a7e1_30.mode ↔ eligible check_5958eb69a7e1_30 e ∧
      e.confirms check_5958eb69a7e1_30.conduct = .yes ∧ e.refutes check_5958eb69a7e1_30.conduct = .no) ∧
    (review check_5958eb69a7e1_30 e = absent check_5958eb69a7e1_30.mode ↔ eligible check_5958eb69a7e1_30 e ∧
      e.confirms check_5958eb69a7e1_30.conduct = .no ∧ e.refutes check_5958eb69a7e1_30.conduct = .yes) ∧
    (review check_5958eb69a7e1_30 e = .conflict ↔ eligible check_5958eb69a7e1_30 e ∧
      e.confirms check_5958eb69a7e1_30.conduct = .yes ∧ e.refutes check_5958eb69a7e1_30.conduct = .yes) :=
  outcomes check_5958eb69a7e1_30 e
example : tests check_5958eb69a7e1_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_ff8c0b74d175_6 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_ff8c0b74d175_6 (e : Evidence) :
    (review check_ff8c0b74d175_6 e = present check_ff8c0b74d175_6.mode ↔ eligible check_ff8c0b74d175_6 e ∧
      e.confirms check_ff8c0b74d175_6.conduct = .yes ∧ e.refutes check_ff8c0b74d175_6.conduct = .no) ∧
    (review check_ff8c0b74d175_6 e = absent check_ff8c0b74d175_6.mode ↔ eligible check_ff8c0b74d175_6 e ∧
      e.confirms check_ff8c0b74d175_6.conduct = .no ∧ e.refutes check_ff8c0b74d175_6.conduct = .yes) ∧
    (review check_ff8c0b74d175_6 e = .conflict ↔ eligible check_ff8c0b74d175_6 e ∧
      e.confirms check_ff8c0b74d175_6.conduct = .yes ∧ e.refutes check_ff8c0b74d175_6.conduct = .yes) :=
  outcomes check_ff8c0b74d175_6 e
example : tests check_ff8c0b74d175_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的法规案，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_ff8c0b74d175_52 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的法规案，常务委员会法制工作机构", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ff8c0b74d175_52 (e : Evidence) :
    (review check_ff8c0b74d175_52 e = present check_ff8c0b74d175_52.mode ↔ eligible check_ff8c0b74d175_52 e ∧
      e.confirms check_ff8c0b74d175_52.conduct = .yes ∧ e.refutes check_ff8c0b74d175_52.conduct = .no) ∧
    (review check_ff8c0b74d175_52 e = absent check_ff8c0b74d175_52.mode ↔ eligible check_ff8c0b74d175_52 e ∧
      e.confirms check_ff8c0b74d175_52.conduct = .no ∧ e.refutes check_ff8c0b74d175_52.conduct = .yes) ∧
    (review check_ff8c0b74d175_52 e = .conflict ↔ eligible check_ff8c0b74d175_52 e ∧
      e.confirms check_ff8c0b74d175_52.conduct = .yes ∧ e.refutes check_ff8c0b74d175_52.conduct = .yes) :=
  outcomes check_ff8c0b74d175_52 e
example : tests check_ff8c0b74d175_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
