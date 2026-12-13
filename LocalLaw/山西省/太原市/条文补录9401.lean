import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十二条（节选）　村级组织统一组织在农村集体建设用地上集中建设村民住宅的，由村级组织提出申请，参照本条例中有关宅基地上建房规划许可的规定执行。
按参照援引核对办理
-/
def check_76cfd516c917_22 : Rule :=
  ⟨"村级组织统一组织在农村集体建设用地上集中建设村民住宅的，由村级组织提出申请，", "参照", "本条例中有关宅基地上建房规划许可的规定", "执行", .analogous⟩
theorem rule_76cfd516c917_22 (e : Evidence) :
    review check_76cfd516c917_22 e = success check_76cfd516c917_22.mode ↔
    e.scope check_76cfd516c917_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76cfd516c917_22.authority = .yes ∧ e.version check_76cfd516c917_22.authority = .yes ∧
    route check_76cfd516c917_22 e = .yes ∧ e.performed check_76cfd516c917_22.act = .yes ∧
    e.conformity check_76cfd516c917_22.authority check_76cfd516c917_22.act = .yes :=
  success_iff check_76cfd516c917_22 e
example : tests check_76cfd516c917_22 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第二十五条（节选）　宅基地之外的农村自建房的规划与用地的审批、验收和监督按照《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律规定实施。
按明文援引核对办理
-/
def check_76cfd516c917_25 : Rule :=
  ⟨"宅基地之外的农村自建房的规划与用地的审批、验收和监督", "按照", "《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律规定", "实施", .direct⟩
theorem rule_76cfd516c917_25 (e : Evidence) :
    review check_76cfd516c917_25 e = success check_76cfd516c917_25.mode ↔
    e.scope check_76cfd516c917_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_76cfd516c917_25.authority = .yes ∧ e.version check_76cfd516c917_25.authority = .yes ∧
    route check_76cfd516c917_25 e = .yes ∧ e.performed check_76cfd516c917_25.act = .yes ∧
    e.conformity check_76cfd516c917_25.authority check_76cfd516c917_25.act = .yes :=
  success_iff check_76cfd516c917_25 e
example : tests check_76cfd516c917_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第十条（节选）　晋阳湖保护区天际线管控范围内建筑高度按照晋阳湖生态保护与修复规划的有关规定执行。
按明文援引核对办理
-/
def check_d7d3b02e592c_10 : Rule :=
  ⟨"晋阳湖保护区天际线管控范围内建筑高度", "按照", "晋阳湖生态保护与修复规划的有关规定", "执行", .direct⟩
theorem rule_d7d3b02e592c_10 (e : Evidence) :
    review check_d7d3b02e592c_10 e = success check_d7d3b02e592c_10.mode ↔
    e.scope check_d7d3b02e592c_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d7d3b02e592c_10.authority = .yes ∧ e.version check_d7d3b02e592c_10.authority = .yes ∧
    route check_d7d3b02e592c_10 e = .yes ∧ e.performed check_d7d3b02e592c_10.act = .yes ∧
    e.conformity check_d7d3b02e592c_10.authority check_d7d3b02e592c_10.act = .yes :=
  success_iff check_d7d3b02e592c_10 e
example : tests check_d7d3b02e592c_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第四十条（节选）　符合有关法律、法规和政策规定，从事科技风险投资中介服务的机构，按照规定享受非营利科研机构的相应待遇。
按明文援引核对办理
-/
def check_4bca7d91571b_40 : Rule :=
  ⟨"符合有关法律、法规和政策规定，从事科技风险投资中介服务的机构，", "按照", "规定", "享受非营利科研机构的相应待遇", .direct⟩
theorem rule_4bca7d91571b_40 (e : Evidence) :
    review check_4bca7d91571b_40 e = success check_4bca7d91571b_40.mode ↔
    e.scope check_4bca7d91571b_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4bca7d91571b_40.authority = .yes ∧ e.version check_4bca7d91571b_40.authority = .yes ∧
    route check_4bca7d91571b_40 e = .yes ∧ e.performed check_4bca7d91571b_40.act = .yes ∧
    e.conformity check_4bca7d91571b_40.authority check_4bca7d91571b_40.act = .yes :=
  success_iff check_4bca7d91571b_40 e
example : tests check_4bca7d91571b_40 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和备案审查，依照本条例有关规定执行。
按明文援引核对办理
-/
def check_ed9f88aacf0d_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和备案审查，", "依照", "本条例有关规定", "执行", .direct⟩
theorem rule_ed9f88aacf0d_2 (e : Evidence) :
    review check_ed9f88aacf0d_2 e = success check_ed9f88aacf0d_2.mode ↔
    e.scope check_ed9f88aacf0d_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ed9f88aacf0d_2.authority = .yes ∧ e.version check_ed9f88aacf0d_2.authority = .yes ∧
    route check_ed9f88aacf0d_2 e = .yes ∧ e.performed check_ed9f88aacf0d_2.act = .yes ∧
    e.conformity check_ed9f88aacf0d_2.authority check_ed9f88aacf0d_2.act = .yes :=
  success_iff check_ed9f88aacf0d_2 e
example : tests check_ed9f88aacf0d_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十一条（节选）　市人民代表大会及其常务委员会依照法律规定，制定城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的地方性法规。
按明文援引核对办理
-/
def check_ed9f88aacf0d_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "依照", "法律规定", "制定城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的地方性法规", .direct⟩
theorem rule_ed9f88aacf0d_11 (e : Evidence) :
    review check_ed9f88aacf0d_11 e = success check_ed9f88aacf0d_11.mode ↔
    e.scope check_ed9f88aacf0d_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ed9f88aacf0d_11.authority = .yes ∧ e.version check_ed9f88aacf0d_11.authority = .yes ∧
    route check_ed9f88aacf0d_11 e = .yes ∧ e.performed check_ed9f88aacf0d_11.act = .yes ∧
    e.conformity check_ed9f88aacf0d_11.authority check_ed9f88aacf0d_11.act = .yes :=
  success_iff check_ed9f88aacf0d_11 e
example : tests check_ed9f88aacf0d_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
