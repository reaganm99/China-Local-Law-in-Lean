import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第四十五条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_bb2df585d2b3_45 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_bb2df585d2b3_45 (e : Evidence) :
    (review check_bb2df585d2b3_45 e = present check_bb2df585d2b3_45.mode ↔ eligible check_bb2df585d2b3_45 e ∧
      e.confirms check_bb2df585d2b3_45.conduct = .yes ∧ e.refutes check_bb2df585d2b3_45.conduct = .no) ∧
    (review check_bb2df585d2b3_45 e = absent check_bb2df585d2b3_45.mode ↔ eligible check_bb2df585d2b3_45 e ∧
      e.confirms check_bb2df585d2b3_45.conduct = .no ∧ e.refutes check_bb2df585d2b3_45.conduct = .yes) ∧
    (review check_bb2df585d2b3_45 e = .conflict ↔ eligible check_bb2df585d2b3_45 e ∧
      e.confirms check_bb2df585d2b3_45.conduct = .yes ∧ e.refutes check_bb2df585d2b3_45.conduct = .yes) :=
  outcomes check_bb2df585d2b3_45 e
example : tests check_bb2df585d2b3_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十三条（节选）　在公园和广场内的经营者应当证照齐全，按照经营范围、指定地点依法经营，遵守公园和广场管理规定，接受公园和广场管理机构及相关行政管理部门的监督管理。
应为事项正反记录核对
-/
def check_d0707bcd21d7_13 : Rule :=
  ⟨"在公园和广场内的经营者", .duty, "证照齐全，按照经营范围、指定地点依法经营，遵守公园和广场管理规定，接受公园和广场管理机构及相关行政管理部门的监督管理"⟩
theorem rule_d0707bcd21d7_13 (e : Evidence) :
    (review check_d0707bcd21d7_13 e = present check_d0707bcd21d7_13.mode ↔ eligible check_d0707bcd21d7_13 e ∧
      e.confirms check_d0707bcd21d7_13.conduct = .yes ∧ e.refutes check_d0707bcd21d7_13.conduct = .no) ∧
    (review check_d0707bcd21d7_13 e = absent check_d0707bcd21d7_13.mode ↔ eligible check_d0707bcd21d7_13 e ∧
      e.confirms check_d0707bcd21d7_13.conduct = .no ∧ e.refutes check_d0707bcd21d7_13.conduct = .yes) ∧
    (review check_d0707bcd21d7_13 e = .conflict ↔ eligible check_d0707bcd21d7_13 e ∧
      e.confirms check_d0707bcd21d7_13.conduct = .yes ∧ e.refutes check_d0707bcd21d7_13.conduct = .yes) :=
  outcomes check_d0707bcd21d7_13 e
example : tests check_d0707bcd21d7_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第十五条（节选）　管理责任人应当根据实际需要，在城镇住宅区、农村集中居住区设置大件垃圾、装修垃圾、园林绿化垃圾投放点。
应为事项正反记录核对
-/
def check_e5618af11904_15 : Rule :=
  ⟨"管理责任人", .duty, "根据实际需要，在城镇住宅区、农村集中居住区设置大件垃圾、装修垃圾、园林绿化垃圾投放点"⟩
theorem rule_e5618af11904_15 (e : Evidence) :
    (review check_e5618af11904_15 e = present check_e5618af11904_15.mode ↔ eligible check_e5618af11904_15 e ∧
      e.confirms check_e5618af11904_15.conduct = .yes ∧ e.refutes check_e5618af11904_15.conduct = .no) ∧
    (review check_e5618af11904_15 e = absent check_e5618af11904_15.mode ↔ eligible check_e5618af11904_15 e ∧
      e.confirms check_e5618af11904_15.conduct = .no ∧ e.refutes check_e5618af11904_15.conduct = .yes) ∧
    (review check_e5618af11904_15 e = .conflict ↔ eligible check_e5618af11904_15 e ∧
      e.confirms check_e5618af11904_15.conduct = .yes ∧ e.refutes check_e5618af11904_15.conduct = .yes) :=
  outcomes check_e5618af11904_15 e
example : tests check_e5618af11904_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
