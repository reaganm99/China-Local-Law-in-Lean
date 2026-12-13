import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_ff11cf0aafc1_60 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_ff11cf0aafc1_60 (e : Evidence) :
    (review check_ff11cf0aafc1_60 e = present check_ff11cf0aafc1_60.mode ↔ eligible check_ff11cf0aafc1_60 e ∧
      e.confirms check_ff11cf0aafc1_60.conduct = .yes ∧ e.refutes check_ff11cf0aafc1_60.conduct = .no) ∧
    (review check_ff11cf0aafc1_60 e = absent check_ff11cf0aafc1_60.mode ↔ eligible check_ff11cf0aafc1_60 e ∧
      e.confirms check_ff11cf0aafc1_60.conduct = .no ∧ e.refutes check_ff11cf0aafc1_60.conduct = .yes) ∧
    (review check_ff11cf0aafc1_60 e = .conflict ↔ eligible check_ff11cf0aafc1_60 e ∧
      e.confirms check_ff11cf0aafc1_60.conduct = .yes ∧ e.refutes check_ff11cf0aafc1_60.conduct = .yes) :=
  outcomes check_ff11cf0aafc1_60 e
example : tests check_ff11cf0aafc1_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第三条（节选）　海绵城市建设管理应当坚持政府主导、社会参与，规划引领、统筹推进，生态为本、自然循环的原则。
应为事项正反记录核对
-/
def check_3391d8373615_3 : Rule :=
  ⟨"海绵城市建设管理", .duty, "坚持政府主导、社会参与，规划引领、统筹推进，生态为本、自然循环的原则"⟩
theorem rule_3391d8373615_3 (e : Evidence) :
    (review check_3391d8373615_3 e = present check_3391d8373615_3.mode ↔ eligible check_3391d8373615_3 e ∧
      e.confirms check_3391d8373615_3.conduct = .yes ∧ e.refutes check_3391d8373615_3.conduct = .no) ∧
    (review check_3391d8373615_3 e = absent check_3391d8373615_3.mode ↔ eligible check_3391d8373615_3 e ∧
      e.confirms check_3391d8373615_3.conduct = .no ∧ e.refutes check_3391d8373615_3.conduct = .yes) ∧
    (review check_3391d8373615_3 e = .conflict ↔ eligible check_3391d8373615_3 e ∧
      e.confirms check_3391d8373615_3.conduct = .yes ∧ e.refutes check_3391d8373615_3.conduct = .yes) :=
  outcomes check_3391d8373615_3 e
example : tests check_3391d8373615_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十四条（节选）　渭河流域污染防治应当坚持预防为主、防治结合，统筹推进工业污染、农业面源污染和城乡生活污染等的综合治理、系统治理、源头治理，推进重点河湖环境综合整治。
应为事项正反记录核对
-/
def check_0deb042d1e21_44 : Rule :=
  ⟨"渭河流域污染防治", .duty, "坚持预防为主、防治结合，统筹推进工业污染、农业面源污染和城乡生活污染等的综合治理、系统治理、源头治理，推进重点河湖环境综合整治"⟩
theorem rule_0deb042d1e21_44 (e : Evidence) :
    (review check_0deb042d1e21_44 e = present check_0deb042d1e21_44.mode ↔ eligible check_0deb042d1e21_44 e ∧
      e.confirms check_0deb042d1e21_44.conduct = .yes ∧ e.refutes check_0deb042d1e21_44.conduct = .no) ∧
    (review check_0deb042d1e21_44 e = absent check_0deb042d1e21_44.mode ↔ eligible check_0deb042d1e21_44 e ∧
      e.confirms check_0deb042d1e21_44.conduct = .no ∧ e.refutes check_0deb042d1e21_44.conduct = .yes) ∧
    (review check_0deb042d1e21_44 e = .conflict ↔ eligible check_0deb042d1e21_44 e ∧
      e.confirms check_0deb042d1e21_44.conduct = .yes ∧ e.refutes check_0deb042d1e21_44.conduct = .yes) :=
  outcomes check_0deb042d1e21_44 e
example : tests check_0deb042d1e21_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
