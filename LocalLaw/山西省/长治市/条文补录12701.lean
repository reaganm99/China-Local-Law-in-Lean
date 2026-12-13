import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第三条（节选）　本条例所称规章，是指按照法定职权和程序，由市人民政府根据法律、行政法规、上级和本级人民代表大会及其常务委员会制定的地方性法规而制定的实施细则、规定、规则、办法等规范性文件。
本法规术语与完整定义的双向比对
-/
def check_ff67299ea24b_3 : Rule :=
  ⟨"规章", "按照法定职权和程序，由市人民政府根据法律、行政法规、上级和本级人民代表大会及其常务委员会制定的地方性法规而制定的实施细则、规定、规则、办法等规范性文件"⟩
theorem rule_ff67299ea24b_3 (e : Review) :
    assess check_ff67299ea24b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ff67299ea24b_3.term = .yes ∧
      ((e.description check_ff67299ea24b_3.meaning = .yes ∧ e.usage check_ff67299ea24b_3.term = .no) ∨
       (e.description check_ff67299ea24b_3.meaning = .no ∧ e.usage check_ff67299ea24b_3.term = .yes)) :=
  conflict_iff check_ff67299ea24b_3 e
example : tests check_ff67299ea24b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第四十九条（节选）　本条例所称城市照明，是指城市道路、河道、桥梁、隧道、住宅区、城中村、城市广场、公园、公共绿地、名胜古迹以及其他建（构）筑物的功能照明和景观照明。
本法规术语与完整定义的双向比对
-/
def check_d4a65dce4aa6_49 : Rule :=
  ⟨"城市照明", "城市道路、河道、桥梁、隧道、住宅区、城中村、城市广场、公园、公共绿地、名胜古迹以及其他建（构）筑物的功能照明和景观照明"⟩
theorem rule_d4a65dce4aa6_49 (e : Review) :
    assess check_d4a65dce4aa6_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d4a65dce4aa6_49.term = .yes ∧
      ((e.description check_d4a65dce4aa6_49.meaning = .yes ∧ e.usage check_d4a65dce4aa6_49.term = .no) ∨
       (e.description check_d4a65dce4aa6_49.meaning = .no ∧ e.usage check_d4a65dce4aa6_49.term = .yes)) :=
  conflict_iff check_d4a65dce4aa6_49 e
example : tests check_d4a65dce4aa6_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
