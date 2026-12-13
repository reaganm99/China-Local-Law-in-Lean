import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十一条（节选）　犬只收容留检场所应当建立犬只领养制度，允许个人和单位按照规定领养无主犬只。
应为事项正反记录核对
-/
def check_f11c667e11e8_31 : Rule :=
  ⟨"犬只收容留检场所", .duty, "建立犬只领养制度，允许个人和单位按照规定领养无主犬只"⟩
theorem rule_f11c667e11e8_31 (e : Evidence) :
    (review check_f11c667e11e8_31 e = present check_f11c667e11e8_31.mode ↔ eligible check_f11c667e11e8_31 e ∧
      e.confirms check_f11c667e11e8_31.conduct = .yes ∧ e.refutes check_f11c667e11e8_31.conduct = .no) ∧
    (review check_f11c667e11e8_31 e = absent check_f11c667e11e8_31.mode ↔ eligible check_f11c667e11e8_31 e ∧
      e.confirms check_f11c667e11e8_31.conduct = .no ∧ e.refutes check_f11c667e11e8_31.conduct = .yes) ∧
    (review check_f11c667e11e8_31 e = .conflict ↔ eligible check_f11c667e11e8_31 e ∧
      e.confirms check_f11c667e11e8_31.conduct = .yes ∧ e.refutes check_f11c667e11e8_31.conduct = .yes) :=
  outcomes check_f11c667e11e8_31 e
example : tests check_f11c667e11e8_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十条（节选）　市人民代表大会常务委员会可以制定除本条例第九条规定范围外的地方性法规。
可选事项正反记录核对
-/
def check_f3155e3327e6_10 : Rule :=
  ⟨"市人民代表大会常务委员会", .choice, "制定除本条例第九条规定范围外的地方性法规"⟩
theorem rule_f3155e3327e6_10 (e : Evidence) :
    (review check_f3155e3327e6_10 e = present check_f3155e3327e6_10.mode ↔ eligible check_f3155e3327e6_10 e ∧
      e.confirms check_f3155e3327e6_10.conduct = .yes ∧ e.refutes check_f3155e3327e6_10.conduct = .no) ∧
    (review check_f3155e3327e6_10 e = absent check_f3155e3327e6_10.mode ↔ eligible check_f3155e3327e6_10 e ∧
      e.confirms check_f3155e3327e6_10.conduct = .no ∧ e.refutes check_f3155e3327e6_10.conduct = .yes) ∧
    (review check_f3155e3327e6_10 e = .conflict ↔ eligible check_f3155e3327e6_10 e ∧
      e.confirms check_f3155e3327e6_10.conduct = .yes ∧ e.refutes check_f3155e3327e6_10.conduct = .yes) :=
  outcomes check_f3155e3327e6_10 e
example : tests check_f3155e3327e6_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十一条（节选）　市、县人民政府依据省人民政府批准的红色文化遗址保护名录分别公布市级、县级红色文化遗址保护名录，县人民政府应当自公布之日起二年内完成永久性保护标志设置。
应为事项正反记录核对
-/
def check_833689853cc3_11 : Rule :=
  ⟨"市、县人民政府依据省人民政府批准的红色文化遗址保护名录分别公布市级、县级红色文化遗址保护名录，县人民政府", .duty, "自公布之日起二年内完成永久性保护标志设置"⟩
theorem rule_833689853cc3_11 (e : Evidence) :
    (review check_833689853cc3_11 e = present check_833689853cc3_11.mode ↔ eligible check_833689853cc3_11 e ∧
      e.confirms check_833689853cc3_11.conduct = .yes ∧ e.refutes check_833689853cc3_11.conduct = .no) ∧
    (review check_833689853cc3_11 e = absent check_833689853cc3_11.mode ↔ eligible check_833689853cc3_11 e ∧
      e.confirms check_833689853cc3_11.conduct = .no ∧ e.refutes check_833689853cc3_11.conduct = .yes) ∧
    (review check_833689853cc3_11 e = .conflict ↔ eligible check_833689853cc3_11 e ∧
      e.confirms check_833689853cc3_11.conduct = .yes ∧ e.refutes check_833689853cc3_11.conduct = .yes) :=
  outcomes check_833689853cc3_11 e
example : tests check_833689853cc3_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
