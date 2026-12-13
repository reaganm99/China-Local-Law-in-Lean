import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十四条（节选）　传统村落保护应当尊重村民的生活习惯和生产方式，鼓励原住村民在原址居住，合理控制商业开发程度，促进村落原有形态、生活方式的延续传承。
应为事项正反记录核对
-/
def check_7902e4e621f0_14 : Rule :=
  ⟨"传统村落保护", .duty, "尊重村民的生活习惯和生产方式，鼓励原住村民在原址居住，合理控制商业开发程度，促进村落原有形态、生活方式的延续传承"⟩
theorem rule_7902e4e621f0_14 (e : Evidence) :
    (review check_7902e4e621f0_14 e = present check_7902e4e621f0_14.mode ↔ eligible check_7902e4e621f0_14 e ∧
      e.confirms check_7902e4e621f0_14.conduct = .yes ∧ e.refutes check_7902e4e621f0_14.conduct = .no) ∧
    (review check_7902e4e621f0_14 e = absent check_7902e4e621f0_14.mode ↔ eligible check_7902e4e621f0_14 e ∧
      e.confirms check_7902e4e621f0_14.conduct = .no ∧ e.refutes check_7902e4e621f0_14.conduct = .yes) ∧
    (review check_7902e4e621f0_14 e = .conflict ↔ eligible check_7902e4e621f0_14 e ∧
      e.confirms check_7902e4e621f0_14.conduct = .yes ∧ e.refutes check_7902e4e621f0_14.conduct = .yes) :=
  outcomes check_7902e4e621f0_14 e
example : tests check_7902e4e621f0_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_e412f7978218_47 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_e412f7978218_47 (e : Evidence) :
    (review check_e412f7978218_47 e = present check_e412f7978218_47.mode ↔ eligible check_e412f7978218_47 e ∧
      e.confirms check_e412f7978218_47.conduct = .yes ∧ e.refutes check_e412f7978218_47.conduct = .no) ∧
    (review check_e412f7978218_47 e = absent check_e412f7978218_47.mode ↔ eligible check_e412f7978218_47 e ∧
      e.confirms check_e412f7978218_47.conduct = .no ∧ e.refutes check_e412f7978218_47.conduct = .yes) ∧
    (review check_e412f7978218_47 e = .conflict ↔ eligible check_e412f7978218_47 e ∧
      e.confirms check_e412f7978218_47.conduct = .yes ∧ e.refutes check_e412f7978218_47.conduct = .yes) :=
  outcomes check_e412f7978218_47 e
example : tests check_e412f7978218_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三十七条（节选）　建设单位应当按照规定的地上总建筑面积的比例配置物业服务用房。
应为事项正反记录核对
-/
def check_515ba591fc22_37 : Rule :=
  ⟨"建设单位", .duty, "按照规定的地上总建筑面积的比例配置物业服务用房"⟩
theorem rule_515ba591fc22_37 (e : Evidence) :
    (review check_515ba591fc22_37 e = present check_515ba591fc22_37.mode ↔ eligible check_515ba591fc22_37 e ∧
      e.confirms check_515ba591fc22_37.conduct = .yes ∧ e.refutes check_515ba591fc22_37.conduct = .no) ∧
    (review check_515ba591fc22_37 e = absent check_515ba591fc22_37.mode ↔ eligible check_515ba591fc22_37 e ∧
      e.confirms check_515ba591fc22_37.conduct = .no ∧ e.refutes check_515ba591fc22_37.conduct = .yes) ∧
    (review check_515ba591fc22_37 e = .conflict ↔ eligible check_515ba591fc22_37 e ∧
      e.confirms check_515ba591fc22_37.conduct = .yes ∧ e.refutes check_515ba591fc22_37.conduct = .yes) :=
  outcomes check_515ba591fc22_37 e
example : tests check_515ba591fc22_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第十二条（节选）　饮用水水源生态保护补偿资金应当用于补偿因饮用水水源保护造成生产生活等受到影响的组织和个人，用于保护生态环境和发展生态经济。
应为事项正反记录核对
-/
def check_e73df4ca2105_12 : Rule :=
  ⟨"饮用水水源生态保护补偿资金", .duty, "用于补偿因饮用水水源保护造成生产生活等受到影响的组织和个人，用于保护生态环境和发展生态经济"⟩
theorem rule_e73df4ca2105_12 (e : Evidence) :
    (review check_e73df4ca2105_12 e = present check_e73df4ca2105_12.mode ↔ eligible check_e73df4ca2105_12 e ∧
      e.confirms check_e73df4ca2105_12.conduct = .yes ∧ e.refutes check_e73df4ca2105_12.conduct = .no) ∧
    (review check_e73df4ca2105_12 e = absent check_e73df4ca2105_12.mode ↔ eligible check_e73df4ca2105_12 e ∧
      e.confirms check_e73df4ca2105_12.conduct = .no ∧ e.refutes check_e73df4ca2105_12.conduct = .yes) ∧
    (review check_e73df4ca2105_12 e = .conflict ↔ eligible check_e73df4ca2105_12 e ∧
      e.confirms check_e73df4ca2105_12.conduct = .yes ∧ e.refutes check_e73df4ca2105_12.conduct = .yes) :=
  outcomes check_e73df4ca2105_12 e
example : tests check_e73df4ca2105_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
