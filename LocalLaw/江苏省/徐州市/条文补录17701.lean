import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二十条（节选）　单独发包并应当申领施工许可证的建筑装饰装修工程，装修人应当依法办理建设工程消防设计审核或者备案、建筑垃圾处置核准等手续。
相邻行为分别核对义务与义务
-/
def check_b363c780c26b_20 : Rule :=
  ⟨⟨"单独发包并", .duty, "申领施工许可证的建筑装饰装修工程"⟩, ⟨"装修人", .duty, "依法办理建设工程消防设计审核或者备案、建筑垃圾处置核准等手续"⟩⟩
theorem rule_b363c780c26b_20 (a b : Evidence) :
    review check_b363c780c26b_20 a b =
      (interpret check_b363c780c26b_20.first.mode .yes, interpret check_b363c780c26b_20.second.mode .yes) ↔
      (a.applies check_b363c780c26b_20.first = .yes ∧ a.occurrence check_b363c780c26b_20.first = .yes) ∧
      (b.applies check_b363c780c26b_20.second = .yes ∧ b.occurrence check_b363c780c26b_20.second = .yes) :=
  review_iff check_b363c780c26b_20 a b
example : tests check_b363c780c26b_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
原文节选
第四十五条（节选）　交通运输综合行政执法机构在行政执法中，发现应当由其他国家机关处理的违法行为或者涉嫌犯罪的行为，应当依法移送有关国家机关处理。
相邻行为分别核对义务与义务
-/
def check_ce61188afabf_45 : Rule :=
  ⟨⟨"交通运输综合行政执法机构在行政执法中，发现", .duty, "由其他国家机关处理的违法行为或者涉嫌犯罪的行为"⟩, ⟨"", .duty, "依法移送有关国家机关处理"⟩⟩
theorem rule_ce61188afabf_45 (a b : Evidence) :
    review check_ce61188afabf_45 a b =
      (interpret check_ce61188afabf_45.first.mode .yes, interpret check_ce61188afabf_45.second.mode .yes) ↔
      (a.applies check_ce61188afabf_45.first = .yes ∧ a.occurrence check_ce61188afabf_45.first = .yes) ∧
      (b.applies check_ce61188afabf_45.second = .yes ∧ b.occurrence check_ce61188afabf_45.second = .yes) :=
  review_iff check_ce61188afabf_45 a b
example : tests check_ce61188afabf_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
