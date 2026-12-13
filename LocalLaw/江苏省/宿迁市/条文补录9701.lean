import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第三条（节选）　产业工人服务工作应当坚持党委领导、政府主导、多方参与，兼顾职工与企业利益、促进共同发展的原则。
应为事项正反记录核对
-/
def check_9dd47e6b6c41_3 : Rule :=
  ⟨"产业工人服务工作", .duty, "坚持党委领导、政府主导、多方参与，兼顾职工与企业利益、促进共同发展的原则"⟩
theorem rule_9dd47e6b6c41_3 (e : Evidence) :
    (review check_9dd47e6b6c41_3 e = present check_9dd47e6b6c41_3.mode ↔ eligible check_9dd47e6b6c41_3 e ∧
      e.confirms check_9dd47e6b6c41_3.conduct = .yes ∧ e.refutes check_9dd47e6b6c41_3.conduct = .no) ∧
    (review check_9dd47e6b6c41_3 e = absent check_9dd47e6b6c41_3.mode ↔ eligible check_9dd47e6b6c41_3 e ∧
      e.confirms check_9dd47e6b6c41_3.conduct = .no ∧ e.refutes check_9dd47e6b6c41_3.conduct = .yes) ∧
    (review check_9dd47e6b6c41_3 e = .conflict ↔ eligible check_9dd47e6b6c41_3 e ∧
      e.confirms check_9dd47e6b6c41_3.conduct = .yes ∧ e.refutes check_9dd47e6b6c41_3.conduct = .yes) :=
  outcomes check_9dd47e6b6c41_3 e
example : tests check_9dd47e6b6c41_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三十一条（节选）　前期物业服务合同应当约定服务内容、服务标准、收费项目、收费标准、起止时限以及合同终止的处理方式等内容。
应为事项正反记录核对
-/
def check_9df7081475d8_31 : Rule :=
  ⟨"前期物业服务合同", .duty, "约定服务内容、服务标准、收费项目、收费标准、起止时限以及合同终止的处理方式等内容"⟩
theorem rule_9df7081475d8_31 (e : Evidence) :
    (review check_9df7081475d8_31 e = present check_9df7081475d8_31.mode ↔ eligible check_9df7081475d8_31 e ∧
      e.confirms check_9df7081475d8_31.conduct = .yes ∧ e.refutes check_9df7081475d8_31.conduct = .no) ∧
    (review check_9df7081475d8_31 e = absent check_9df7081475d8_31.mode ↔ eligible check_9df7081475d8_31 e ∧
      e.confirms check_9df7081475d8_31.conduct = .no ∧ e.refutes check_9df7081475d8_31.conduct = .yes) ∧
    (review check_9df7081475d8_31 e = .conflict ↔ eligible check_9df7081475d8_31 e ∧
      e.confirms check_9df7081475d8_31.conduct = .yes ∧ e.refutes check_9df7081475d8_31.conduct = .yes) :=
  outcomes check_9df7081475d8_31 e
example : tests check_9df7081475d8_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六十一条（节选）　利用物业管理区域内业主共用部位、共用设施设备进行经营的公共收益归全体业主所有，物业服务企业应当单独列账保管。
应为事项正反记录核对
-/
def check_9df7081475d8_61 : Rule :=
  ⟨"利用物业管理区域内业主共用部位、共用设施设备进行经营的公共收益归全体业主所有，物业服务企业", .duty, "单独列账保管"⟩
theorem rule_9df7081475d8_61 (e : Evidence) :
    (review check_9df7081475d8_61 e = present check_9df7081475d8_61.mode ↔ eligible check_9df7081475d8_61 e ∧
      e.confirms check_9df7081475d8_61.conduct = .yes ∧ e.refutes check_9df7081475d8_61.conduct = .no) ∧
    (review check_9df7081475d8_61 e = absent check_9df7081475d8_61.mode ↔ eligible check_9df7081475d8_61 e ∧
      e.confirms check_9df7081475d8_61.conduct = .no ∧ e.refutes check_9df7081475d8_61.conduct = .yes) ∧
    (review check_9df7081475d8_61 e = .conflict ↔ eligible check_9df7081475d8_61 e ∧
      e.confirms check_9df7081475d8_61.conduct = .yes ∧ e.refutes check_9df7081475d8_61.conduct = .yes) :=
  outcomes check_9df7081475d8_61 e
example : tests check_9df7081475d8_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第六条（节选）　立法应当从本市实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_293e5007a7be_6 : Rule :=
  ⟨"立法", .duty, "从本市实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_293e5007a7be_6 (e : Evidence) :
    (review check_293e5007a7be_6 e = present check_293e5007a7be_6.mode ↔ eligible check_293e5007a7be_6 e ∧
      e.confirms check_293e5007a7be_6.conduct = .yes ∧ e.refutes check_293e5007a7be_6.conduct = .no) ∧
    (review check_293e5007a7be_6 e = absent check_293e5007a7be_6.mode ↔ eligible check_293e5007a7be_6 e ∧
      e.confirms check_293e5007a7be_6.conduct = .no ∧ e.refutes check_293e5007a7be_6.conduct = .yes) ∧
    (review check_293e5007a7be_6 e = .conflict ↔ eligible check_293e5007a7be_6 e ∧
      e.confirms check_293e5007a7be_6.conduct = .yes ∧ e.refutes check_293e5007a7be_6.conduct = .yes) :=
  outcomes check_293e5007a7be_6 e
example : tests check_293e5007a7be_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国与以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_293e5007a7be_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国与以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设"⟩
theorem rule_293e5007a7be_7 (e : Evidence) :
    (review check_293e5007a7be_7 e = present check_293e5007a7be_7.mode ↔ eligible check_293e5007a7be_7 e ∧
      e.confirms check_293e5007a7be_7.conduct = .yes ∧ e.refutes check_293e5007a7be_7.conduct = .no) ∧
    (review check_293e5007a7be_7 e = absent check_293e5007a7be_7.mode ↔ eligible check_293e5007a7be_7 e ∧
      e.confirms check_293e5007a7be_7.conduct = .no ∧ e.refutes check_293e5007a7be_7.conduct = .yes) ∧
    (review check_293e5007a7be_7 e = .conflict ↔ eligible check_293e5007a7be_7 e ∧
      e.confirms check_293e5007a7be_7.conduct = .yes ∧ e.refutes check_293e5007a7be_7.conduct = .yes) :=
  outcomes check_293e5007a7be_7 e
example : tests check_293e5007a7be_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十条（节选）　供水、排水、燃气、热力、电力、通信、广播电视等管线行业主管部门应当根据本行业发展规划，按照规划技术要求，组织编制管线专项规划。
应为事项正反记录核对
-/
def check_2321b96cf4fd_10 : Rule :=
  ⟨"供水、排水、燃气、热力、电力、通信、广播电视等管线行业主管部门", .duty, "根据本行业发展规划，按照规划技术要求，组织编制管线专项规划"⟩
theorem rule_2321b96cf4fd_10 (e : Evidence) :
    (review check_2321b96cf4fd_10 e = present check_2321b96cf4fd_10.mode ↔ eligible check_2321b96cf4fd_10 e ∧
      e.confirms check_2321b96cf4fd_10.conduct = .yes ∧ e.refutes check_2321b96cf4fd_10.conduct = .no) ∧
    (review check_2321b96cf4fd_10 e = absent check_2321b96cf4fd_10.mode ↔ eligible check_2321b96cf4fd_10 e ∧
      e.confirms check_2321b96cf4fd_10.conduct = .no ∧ e.refutes check_2321b96cf4fd_10.conduct = .yes) ∧
    (review check_2321b96cf4fd_10 e = .conflict ↔ eligible check_2321b96cf4fd_10 e ∧
      e.confirms check_2321b96cf4fd_10.conduct = .yes ∧ e.refutes check_2321b96cf4fd_10.conduct = .yes) :=
  outcomes check_2321b96cf4fd_10 e
example : tests check_2321b96cf4fd_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第二十六条（节选）　依法设置的户外广告设施，任何单位和个人不得非法占用、拆除、遮盖、污损、毁坏。
禁止事项正反记录核对
-/
def check_7efeecd3398a_26 : Rule :=
  ⟨"依法设置的户外广告设施，任何单位和个人", .ban, "非法占用、拆除、遮盖、污损、毁坏"⟩
theorem rule_7efeecd3398a_26 (e : Evidence) :
    (review check_7efeecd3398a_26 e = present check_7efeecd3398a_26.mode ↔ eligible check_7efeecd3398a_26 e ∧
      e.confirms check_7efeecd3398a_26.conduct = .yes ∧ e.refutes check_7efeecd3398a_26.conduct = .no) ∧
    (review check_7efeecd3398a_26 e = absent check_7efeecd3398a_26.mode ↔ eligible check_7efeecd3398a_26 e ∧
      e.confirms check_7efeecd3398a_26.conduct = .no ∧ e.refutes check_7efeecd3398a_26.conduct = .yes) ∧
    (review check_7efeecd3398a_26 e = .conflict ↔ eligible check_7efeecd3398a_26 e ∧
      e.confirms check_7efeecd3398a_26.conduct = .yes ∧ e.refutes check_7efeecd3398a_26.conduct = .yes) :=
  outcomes check_7efeecd3398a_26 e
example : tests check_7efeecd3398a_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第三条（节选）　骆马湖水环境保护应当坚持生态优先、绿色发展、预防为主、系统治理、公众参与、损害担责的原则，预防、控制和减少骆马湖水环境污染和生态破坏，促进骆马湖水环境质量改善。
应为事项正反记录核对
-/
def check_2c8c98e524ed_3 : Rule :=
  ⟨"骆马湖水环境保护", .duty, "坚持生态优先、绿色发展、预防为主、系统治理、公众参与、损害担责的原则，预防、控制和减少骆马湖水环境污染和生态破坏，促进骆马湖水环境质量改善"⟩
theorem rule_2c8c98e524ed_3 (e : Evidence) :
    (review check_2c8c98e524ed_3 e = present check_2c8c98e524ed_3.mode ↔ eligible check_2c8c98e524ed_3 e ∧
      e.confirms check_2c8c98e524ed_3.conduct = .yes ∧ e.refutes check_2c8c98e524ed_3.conduct = .no) ∧
    (review check_2c8c98e524ed_3 e = absent check_2c8c98e524ed_3.mode ↔ eligible check_2c8c98e524ed_3 e ∧
      e.confirms check_2c8c98e524ed_3.conduct = .no ∧ e.refutes check_2c8c98e524ed_3.conduct = .yes) ∧
    (review check_2c8c98e524ed_3 e = .conflict ↔ eligible check_2c8c98e524ed_3 e ∧
      e.confirms check_2c8c98e524ed_3.conduct = .yes ∧ e.refutes check_2c8c98e524ed_3.conduct = .yes) :=
  outcomes check_2c8c98e524ed_3 e
example : tests check_2c8c98e524ed_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
