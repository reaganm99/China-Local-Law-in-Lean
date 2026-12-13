import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十五条（节选）　区域评估费用不得由市场主体承担。
禁止事项正反记录核对
-/
def check_04431e27f7f3_25 : Rule :=
  ⟨"区域评估费用", .ban, "由市场主体承担"⟩
theorem rule_04431e27f7f3_25 (e : Evidence) :
    (review check_04431e27f7f3_25 e = present check_04431e27f7f3_25.mode ↔ eligible check_04431e27f7f3_25 e ∧
      e.confirms check_04431e27f7f3_25.conduct = .yes ∧ e.refutes check_04431e27f7f3_25.conduct = .no) ∧
    (review check_04431e27f7f3_25 e = absent check_04431e27f7f3_25.mode ↔ eligible check_04431e27f7f3_25 e ∧
      e.confirms check_04431e27f7f3_25.conduct = .no ∧ e.refutes check_04431e27f7f3_25.conduct = .yes) ∧
    (review check_04431e27f7f3_25 e = .conflict ↔ eligible check_04431e27f7f3_25 e ∧
      e.confirms check_04431e27f7f3_25.conduct = .yes ∧ e.refutes check_04431e27f7f3_25.conduct = .yes) :=
  outcomes check_04431e27f7f3_25 e
example : tests check_04431e27f7f3_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第三十六条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_39c4f781ddd1_36 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请有关市人民代表大会代表列席会议"⟩
theorem rule_39c4f781ddd1_36 (e : Evidence) :
    (review check_39c4f781ddd1_36 e = present check_39c4f781ddd1_36.mode ↔ eligible check_39c4f781ddd1_36 e ∧
      e.confirms check_39c4f781ddd1_36.conduct = .yes ∧ e.refutes check_39c4f781ddd1_36.conduct = .no) ∧
    (review check_39c4f781ddd1_36 e = absent check_39c4f781ddd1_36.mode ↔ eligible check_39c4f781ddd1_36 e ∧
      e.confirms check_39c4f781ddd1_36.conduct = .no ∧ e.refutes check_39c4f781ddd1_36.conduct = .yes) ∧
    (review check_39c4f781ddd1_36 e = .conflict ↔ eligible check_39c4f781ddd1_36 e ∧
      e.confirms check_39c4f781ddd1_36.conduct = .yes ∧ e.refutes check_39c4f781ddd1_36.conduct = .yes) :=
  outcomes check_39c4f781ddd1_36 e
example : tests check_39c4f781ddd1_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第三十九条（节选）　漠阳江流域内饮用水水源发生污染，所在地人民政府应当按规定及时上报，向可能受到污染的区域通报，采取控制或者切断污染源等措施依法处置，并将处置情况依法向社会公布。
应为事项正反记录核对
-/
def check_324fa73f4996_39 : Rule :=
  ⟨"漠阳江流域内饮用水水源发生污染，所在地人民政府", .duty, "按规定及时上报，向可能受到污染的区域通报，采取控制或者切断污染源等措施依法处置，并将处置情况依法向社会公布"⟩
theorem rule_324fa73f4996_39 (e : Evidence) :
    (review check_324fa73f4996_39 e = present check_324fa73f4996_39.mode ↔ eligible check_324fa73f4996_39 e ∧
      e.confirms check_324fa73f4996_39.conduct = .yes ∧ e.refutes check_324fa73f4996_39.conduct = .no) ∧
    (review check_324fa73f4996_39 e = absent check_324fa73f4996_39.mode ↔ eligible check_324fa73f4996_39 e ∧
      e.confirms check_324fa73f4996_39.conduct = .no ∧ e.refutes check_324fa73f4996_39.conduct = .yes) ∧
    (review check_324fa73f4996_39 e = .conflict ↔ eligible check_324fa73f4996_39 e ∧
      e.confirms check_324fa73f4996_39.conduct = .yes ∧ e.refutes check_324fa73f4996_39.conduct = .yes) :=
  outcomes check_324fa73f4996_39 e
example : tests check_324fa73f4996_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
