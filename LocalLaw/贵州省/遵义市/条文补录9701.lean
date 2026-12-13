import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十六条（节选）　对农村公路以外，实际承担交通运输公共服务功能的农村道路，县级人民政府可以参照本条例制定相应的管理养护及资金管理办法。
可选事项正反记录核对
-/
def check_be816bd445be_36 : Rule :=
  ⟨"对农村公路以外，实际承担交通运输公共服务功能的农村道路，县级人民政府", .choice, "参照本条例制定相应的管理养护及资金管理办法"⟩
theorem rule_be816bd445be_36 (e : Evidence) :
    (review check_be816bd445be_36 e = present check_be816bd445be_36.mode ↔ eligible check_be816bd445be_36 e ∧
      e.confirms check_be816bd445be_36.conduct = .yes ∧ e.refutes check_be816bd445be_36.conduct = .no) ∧
    (review check_be816bd445be_36 e = absent check_be816bd445be_36.mode ↔ eligible check_be816bd445be_36 e ∧
      e.confirms check_be816bd445be_36.conduct = .no ∧ e.refutes check_be816bd445be_36.conduct = .yes) ∧
    (review check_be816bd445be_36 e = .conflict ↔ eligible check_be816bd445be_36 e ∧
      e.confirms check_be816bd445be_36.conduct = .yes ∧ e.refutes check_be816bd445be_36.conduct = .yes) :=
  outcomes check_be816bd445be_36 e
example : tests check_be816bd445be_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第十一条（节选）　确需使用的，审批机关作出使用林地许可前，应当征求凤凰山公园管理机构和市林业主管部门的意见。
应为事项正反记录核对
-/
def check_7f17e2c29315_11 : Rule :=
  ⟨"确需使用的，审批机关作出使用林地许可前，", .duty, "征求凤凰山公园管理机构和市林业主管部门的意见"⟩
theorem rule_7f17e2c29315_11 (e : Evidence) :
    (review check_7f17e2c29315_11 e = present check_7f17e2c29315_11.mode ↔ eligible check_7f17e2c29315_11 e ∧
      e.confirms check_7f17e2c29315_11.conduct = .yes ∧ e.refutes check_7f17e2c29315_11.conduct = .no) ∧
    (review check_7f17e2c29315_11 e = absent check_7f17e2c29315_11.mode ↔ eligible check_7f17e2c29315_11 e ∧
      e.confirms check_7f17e2c29315_11.conduct = .no ∧ e.refutes check_7f17e2c29315_11.conduct = .yes) ∧
    (review check_7f17e2c29315_11 e = .conflict ↔ eligible check_7f17e2c29315_11 e ∧
      e.confirms check_7f17e2c29315_11.conduct = .yes ∧ e.refutes check_7f17e2c29315_11.conduct = .yes) :=
  outcomes check_7f17e2c29315_11 e
example : tests check_7f17e2c29315_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规，市人民政府、市人民代表大会各专门委员会可以向市人民代表大会常务委员会提出法规解释要求或者提出相关法规案。
可选事项正反记录核对
-/
def check_125278d274f5_45 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，市人民政府、市人民代表大会各专门委员会", .choice, "向市人民代表大会常务委员会提出法规解释要求或者提出相关法规案"⟩
theorem rule_125278d274f5_45 (e : Evidence) :
    (review check_125278d274f5_45 e = present check_125278d274f5_45.mode ↔ eligible check_125278d274f5_45 e ∧
      e.confirms check_125278d274f5_45.conduct = .yes ∧ e.refutes check_125278d274f5_45.conduct = .no) ∧
    (review check_125278d274f5_45 e = absent check_125278d274f5_45.mode ↔ eligible check_125278d274f5_45 e ∧
      e.confirms check_125278d274f5_45.conduct = .no ∧ e.refutes check_125278d274f5_45.conduct = .yes) ∧
    (review check_125278d274f5_45 e = .conflict ↔ eligible check_125278d274f5_45 e ∧
      e.confirms check_125278d274f5_45.conduct = .yes ∧ e.refutes check_125278d274f5_45.conduct = .yes) :=
  outcomes check_125278d274f5_45 e
example : tests check_125278d274f5_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十一条（节选）　地方性法规被修改的，应当同时公布新的法规文本。
应为事项正反记录核对
-/
def check_125278d274f5_51 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "同时公布新的法规文本"⟩
theorem rule_125278d274f5_51 (e : Evidence) :
    (review check_125278d274f5_51 e = present check_125278d274f5_51.mode ↔ eligible check_125278d274f5_51 e ∧
      e.confirms check_125278d274f5_51.conduct = .yes ∧ e.refutes check_125278d274f5_51.conduct = .no) ∧
    (review check_125278d274f5_51 e = absent check_125278d274f5_51.mode ↔ eligible check_125278d274f5_51 e ∧
      e.confirms check_125278d274f5_51.conduct = .no ∧ e.refutes check_125278d274f5_51.conduct = .yes) ∧
    (review check_125278d274f5_51 e = .conflict ↔ eligible check_125278d274f5_51 e ∧
      e.confirms check_125278d274f5_51.conduct = .yes ∧ e.refutes check_125278d274f5_51.conduct = .yes) :=
  outcomes check_125278d274f5_51 e
example : tests check_125278d274f5_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
