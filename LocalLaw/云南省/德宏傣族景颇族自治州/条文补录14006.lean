import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a0f71217ce
原文节选
第十三条（节选）　收集、贮存、运输、利用、处置垃圾的单位和个人，应当采取防扬散、流失、渗漏措施，防止造成二次污染。
应为事项正反记录核对
-/
def check_15fd050bfd24_13 : Rule :=
  ⟨"收集、贮存、运输、利用、处置垃圾的单位和个人，", .duty, "采取防扬散、流失、渗漏措施，防止造成二次污染"⟩
theorem rule_15fd050bfd24_13 (e : Evidence) :
    (review check_15fd050bfd24_13 e = present check_15fd050bfd24_13.mode ↔ eligible check_15fd050bfd24_13 e ∧
      e.confirms check_15fd050bfd24_13.conduct = .yes ∧ e.refutes check_15fd050bfd24_13.conduct = .no) ∧
    (review check_15fd050bfd24_13 e = absent check_15fd050bfd24_13.mode ↔ eligible check_15fd050bfd24_13 e ∧
      e.confirms check_15fd050bfd24_13.conduct = .no ∧ e.refutes check_15fd050bfd24_13.conduct = .yes) ∧
    (review check_15fd050bfd24_13 e = .conflict ↔ eligible check_15fd050bfd24_13 e ∧
      e.confirms check_15fd050bfd24_13.conduct = .yes ∧ e.refutes check_15fd050bfd24_13.conduct = .yes) :=
  outcomes check_15fd050bfd24_13 e
example : tests check_15fd050bfd24_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第十四条（节选）　犬只留检收容场所应当建立犬只领养制度，对收容的犬只，允许符合本条例第八条规定条件的养犬人领养。
应为事项正反记录核对
-/
def check_a0f84fdbd3e2_14 : Rule :=
  ⟨"犬只留检收容场所", .duty, "建立犬只领养制度，对收容的犬只，允许符合本条例第八条规定条件的养犬人领养"⟩
theorem rule_a0f84fdbd3e2_14 (e : Evidence) :
    (review check_a0f84fdbd3e2_14 e = present check_a0f84fdbd3e2_14.mode ↔ eligible check_a0f84fdbd3e2_14 e ∧
      e.confirms check_a0f84fdbd3e2_14.conduct = .yes ∧ e.refutes check_a0f84fdbd3e2_14.conduct = .no) ∧
    (review check_a0f84fdbd3e2_14 e = absent check_a0f84fdbd3e2_14.mode ↔ eligible check_a0f84fdbd3e2_14 e ∧
      e.confirms check_a0f84fdbd3e2_14.conduct = .no ∧ e.refutes check_a0f84fdbd3e2_14.conduct = .yes) ∧
    (review check_a0f84fdbd3e2_14 e = .conflict ↔ eligible check_a0f84fdbd3e2_14 e ∧
      e.confirms check_a0f84fdbd3e2_14.conduct = .yes ∧ e.refutes check_a0f84fdbd3e2_14.conduct = .yes) :=
  outcomes check_a0f84fdbd3e2_14 e
example : tests check_a0f84fdbd3e2_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
