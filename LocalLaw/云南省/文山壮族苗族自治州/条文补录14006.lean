import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十五条（节选）　犬只收容留检场所应当建立犬只收容留检档案，记录犬只品种、收容时间、健康状况等信息，对收容犬只的身份信息进行查验。
应为事项正反记录核对
-/
def check_448475a3e855_25 : Rule :=
  ⟨"犬只收容留检场所", .duty, "建立犬只收容留检档案，记录犬只品种、收容时间、健康状况等信息，对收容犬只的身份信息进行查验"⟩
theorem rule_448475a3e855_25 (e : Evidence) :
    (review check_448475a3e855_25 e = present check_448475a3e855_25.mode ↔ eligible check_448475a3e855_25 e ∧
      e.confirms check_448475a3e855_25.conduct = .yes ∧ e.refutes check_448475a3e855_25.conduct = .no) ∧
    (review check_448475a3e855_25 e = absent check_448475a3e855_25.mode ↔ eligible check_448475a3e855_25 e ∧
      e.confirms check_448475a3e855_25.conduct = .no ∧ e.refutes check_448475a3e855_25.conduct = .yes) ∧
    (review check_448475a3e855_25 e = .conflict ↔ eligible check_448475a3e855_25 e ∧
      e.confirms check_448475a3e855_25.conduct = .yes ∧ e.refutes check_448475a3e855_25.conduct = .yes) :=
  outcomes check_448475a3e855_25 e
example : tests check_448475a3e855_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
