import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第六条（节选）　地方立法应当从本市实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务，以及国家机关、具有管理公共事务职能的组织的权力与责任。
应为事项正反记录核对
-/
def check_b1817d99a17d_6 : Rule :=
  ⟨"地方立法", .duty, "从本市实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务，以及国家机关、具有管理公共事务职能的组织的权力与责任"⟩
theorem rule_b1817d99a17d_6 (e : Evidence) :
    (review check_b1817d99a17d_6 e = present check_b1817d99a17d_6.mode ↔ eligible check_b1817d99a17d_6 e ∧
      e.confirms check_b1817d99a17d_6.conduct = .yes ∧ e.refutes check_b1817d99a17d_6.conduct = .no) ∧
    (review check_b1817d99a17d_6 e = absent check_b1817d99a17d_6.mode ↔ eligible check_b1817d99a17d_6 e ∧
      e.confirms check_b1817d99a17d_6.conduct = .no ∧ e.refutes check_b1817d99a17d_6.conduct = .yes) ∧
    (review check_b1817d99a17d_6 e = .conflict ↔ eligible check_b1817d99a17d_6 e ∧
      e.confirms check_b1817d99a17d_6.conduct = .yes ∧ e.refutes check_b1817d99a17d_6.conduct = .yes) :=
  outcomes check_b1817d99a17d_6 e
example : tests check_b1817d99a17d_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识、推进中华民族共同体建设，维护祖国统一、民族团结和社会稳定。
应为事项正反记录核对
-/
def check_b1817d99a17d_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识、推进中华民族共同体建设，维护祖国统一、民族团结和社会稳定"⟩
theorem rule_b1817d99a17d_7 (e : Evidence) :
    (review check_b1817d99a17d_7 e = present check_b1817d99a17d_7.mode ↔ eligible check_b1817d99a17d_7 e ∧
      e.confirms check_b1817d99a17d_7.conduct = .yes ∧ e.refutes check_b1817d99a17d_7.conduct = .no) ∧
    (review check_b1817d99a17d_7 e = absent check_b1817d99a17d_7.mode ↔ eligible check_b1817d99a17d_7 e ∧
      e.confirms check_b1817d99a17d_7.conduct = .no ∧ e.refutes check_b1817d99a17d_7.conduct = .yes) ∧
    (review check_b1817d99a17d_7 e = .conflict ↔ eligible check_b1817d99a17d_7 e ∧
      e.confirms check_b1817d99a17d_7.conduct = .yes ∧ e.refutes check_b1817d99a17d_7.conduct = .yes) :=
  outcomes check_b1817d99a17d_7 e
example : tests check_b1817d99a17d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十一条（节选）　修改地方性法规的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_b1817d99a17d_51 : Rule :=
  ⟨"修改地方性法规的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_b1817d99a17d_51 (e : Evidence) :
    (review check_b1817d99a17d_51 e = present check_b1817d99a17d_51.mode ↔ eligible check_b1817d99a17d_51 e ∧
      e.confirms check_b1817d99a17d_51.conduct = .yes ∧ e.refutes check_b1817d99a17d_51.conduct = .no) ∧
    (review check_b1817d99a17d_51 e = absent check_b1817d99a17d_51.mode ↔ eligible check_b1817d99a17d_51 e ∧
      e.confirms check_b1817d99a17d_51.conduct = .no ∧ e.refutes check_b1817d99a17d_51.conduct = .yes) ∧
    (review check_b1817d99a17d_51 e = .conflict ↔ eligible check_b1817d99a17d_51 e ∧
      e.confirms check_b1817d99a17d_51.conduct = .yes ∧ e.refutes check_b1817d99a17d_51.conduct = .yes) :=
  outcomes check_b1817d99a17d_51 e
example : tests check_b1817d99a17d_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十九条（节选）　新建、改建、扩建住宅区、商业区、工业园区以及其他公共场所，开发建设单位应当按照环境卫生专项规划及设置标准配套建设公共厕所、密闭式垃圾收集站和其他环境卫生设施。
应为事项正反记录核对
-/
def check_aca150766727_49 : Rule :=
  ⟨"新建、改建、扩建住宅区、商业区、工业园区以及其他公共场所，开发建设单位", .duty, "按照环境卫生专项规划及设置标准配套建设公共厕所、密闭式垃圾收集站和其他环境卫生设施"⟩
theorem rule_aca150766727_49 (e : Evidence) :
    (review check_aca150766727_49 e = present check_aca150766727_49.mode ↔ eligible check_aca150766727_49 e ∧
      e.confirms check_aca150766727_49.conduct = .yes ∧ e.refutes check_aca150766727_49.conduct = .no) ∧
    (review check_aca150766727_49 e = absent check_aca150766727_49.mode ↔ eligible check_aca150766727_49 e ∧
      e.confirms check_aca150766727_49.conduct = .no ∧ e.refutes check_aca150766727_49.conduct = .yes) ∧
    (review check_aca150766727_49 e = .conflict ↔ eligible check_aca150766727_49 e ∧
      e.confirms check_aca150766727_49.conduct = .yes ∧ e.refutes check_aca150766727_49.conduct = .yes) :=
  outcomes check_aca150766727_49 e
example : tests check_aca150766727_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
