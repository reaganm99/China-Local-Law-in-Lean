import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五条（节选）　地方立法应当从实际出发，适应本市建设发展的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，体现地方特色。
应为事项正反记录核对
-/
def check_31c058ae6067_5 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应本市建设发展的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，体现地方特色"⟩
theorem rule_31c058ae6067_5 (e : Evidence) :
    (review check_31c058ae6067_5 e = present check_31c058ae6067_5.mode ↔ eligible check_31c058ae6067_5 e ∧
      e.confirms check_31c058ae6067_5.conduct = .yes ∧ e.refutes check_31c058ae6067_5.conduct = .no) ∧
    (review check_31c058ae6067_5 e = absent check_31c058ae6067_5.mode ↔ eligible check_31c058ae6067_5 e ∧
      e.confirms check_31c058ae6067_5.conduct = .no ∧ e.refutes check_31c058ae6067_5.conduct = .yes) ∧
    (review check_31c058ae6067_5 e = .conflict ↔ eligible check_31c058ae6067_5 e ∧
      e.confirms check_31c058ae6067_5.conduct = .yes ∧ e.refutes check_31c058ae6067_5.conduct = .yes) :=
  outcomes check_31c058ae6067_5 e
example : tests check_31c058ae6067_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十七条（节选）　市人大常委会组成人员可以个人或者若干人联合就地方性法规案中有关的重要问题进行调查研究、论证。
可选事项正反记录核对
-/
def check_31c058ae6067_37 : Rule :=
  ⟨"市人大常委会组成人员", .choice, "个人或者若干人联合就地方性法规案中有关的重要问题进行调查研究、论证"⟩
theorem rule_31c058ae6067_37 (e : Evidence) :
    (review check_31c058ae6067_37 e = present check_31c058ae6067_37.mode ↔ eligible check_31c058ae6067_37 e ∧
      e.confirms check_31c058ae6067_37.conduct = .yes ∧ e.refutes check_31c058ae6067_37.conduct = .no) ∧
    (review check_31c058ae6067_37 e = absent check_31c058ae6067_37.mode ↔ eligible check_31c058ae6067_37 e ∧
      e.confirms check_31c058ae6067_37.conduct = .no ∧ e.refutes check_31c058ae6067_37.conduct = .yes) ∧
    (review check_31c058ae6067_37 e = .conflict ↔ eligible check_31c058ae6067_37 e ∧
      e.confirms check_31c058ae6067_37.conduct = .yes ∧ e.refutes check_31c058ae6067_37.conduct = .yes) :=
  outcomes check_31c058ae6067_37 e
example : tests check_31c058ae6067_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十九条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_31c058ae6067_59 : Rule :=
  ⟨"地方性法规部分条文被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_31c058ae6067_59 (e : Evidence) :
    (review check_31c058ae6067_59 e = present check_31c058ae6067_59.mode ↔ eligible check_31c058ae6067_59 e ∧
      e.confirms check_31c058ae6067_59.conduct = .yes ∧ e.refutes check_31c058ae6067_59.conduct = .no) ∧
    (review check_31c058ae6067_59 e = absent check_31c058ae6067_59.mode ↔ eligible check_31c058ae6067_59 e ∧
      e.confirms check_31c058ae6067_59.conduct = .no ∧ e.refutes check_31c058ae6067_59.conduct = .yes) ∧
    (review check_31c058ae6067_59 e = .conflict ↔ eligible check_31c058ae6067_59 e ∧
      e.confirms check_31c058ae6067_59.conduct = .yes ∧ e.refutes check_31c058ae6067_59.conduct = .yes) :=
  outcomes check_31c058ae6067_59 e
example : tests check_31c058ae6067_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第四条（节选）　海洋环境保护应当坚持保护优先、预防为主、源头防控、陆海统筹、综合治理、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_461eca087b79_4 : Rule :=
  ⟨"海洋环境保护", .duty, "坚持保护优先、预防为主、源头防控、陆海统筹、综合治理、公众参与、损害担责的原则"⟩
theorem rule_461eca087b79_4 (e : Evidence) :
    (review check_461eca087b79_4 e = present check_461eca087b79_4.mode ↔ eligible check_461eca087b79_4 e ∧
      e.confirms check_461eca087b79_4.conduct = .yes ∧ e.refutes check_461eca087b79_4.conduct = .no) ∧
    (review check_461eca087b79_4 e = absent check_461eca087b79_4.mode ↔ eligible check_461eca087b79_4 e ∧
      e.confirms check_461eca087b79_4.conduct = .no ∧ e.refutes check_461eca087b79_4.conduct = .yes) ∧
    (review check_461eca087b79_4 e = .conflict ↔ eligible check_461eca087b79_4 e ∧
      e.confirms check_461eca087b79_4.conduct = .yes ∧ e.refutes check_461eca087b79_4.conduct = .yes) :=
  outcomes check_461eca087b79_4 e
example : tests check_461eca087b79_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第十七条（节选）　为了加强海洋生态和环境保护，市人民政府及其有关部门应当对海洋环境质量和污染物排放从严监管。
应为事项正反记录核对
-/
def check_461eca087b79_17 : Rule :=
  ⟨"为了加强海洋生态和环境保护，市人民政府及其有关部门", .duty, "对海洋环境质量和污染物排放从严监管"⟩
theorem rule_461eca087b79_17 (e : Evidence) :
    (review check_461eca087b79_17 e = present check_461eca087b79_17.mode ↔ eligible check_461eca087b79_17 e ∧
      e.confirms check_461eca087b79_17.conduct = .yes ∧ e.refutes check_461eca087b79_17.conduct = .no) ∧
    (review check_461eca087b79_17 e = absent check_461eca087b79_17.mode ↔ eligible check_461eca087b79_17 e ∧
      e.confirms check_461eca087b79_17.conduct = .no ∧ e.refutes check_461eca087b79_17.conduct = .yes) ∧
    (review check_461eca087b79_17 e = .conflict ↔ eligible check_461eca087b79_17 e ∧
      e.confirms check_461eca087b79_17.conduct = .yes ∧ e.refutes check_461eca087b79_17.conduct = .yes) :=
  outcomes check_461eca087b79_17 e
example : tests check_461eca087b79_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
