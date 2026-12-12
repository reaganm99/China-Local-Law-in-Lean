import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第三条（节选）　在合浦汉墓群的保护范围和建设控制地带内进行保护管理、考古发掘、规划建设、生产生活、展示利用或者其他活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8db319d20e08_3 : Rule := ⟨"在合浦汉墓群的保护范围和建设控制地带内进行保护管理、考古发掘、规划建设、生产生活、展示利用或者其他活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8db319d20e08_3 (e : Evidence) :
    review check_8db319d20e08_3 e = .unmet ↔ gap check_8db319d20e08_3 e :=
  gap_iff check_8db319d20e08_3 e
example : tests check_8db319d20e08_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第二条（节选）　在本市行政区域内从事矿产资源勘查、开发利用、保护和管理等活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_acc68d3d4573_2 : Rule := ⟨"在本市行政区域内从事矿产资源勘查、开发利用、保护和管理等活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_acc68d3d4573_2 (e : Evidence) :
    review check_acc68d3d4573_2 e = .unmet ↔ gap check_acc68d3d4573_2 e :=
  gap_iff check_acc68d3d4573_2 e
example : tests check_acc68d3d4573_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第三条（节选）　网格化服务管理工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_bd1c3c02e585_3 : Rule := ⟨"网格化服务管理工作", none, .principle, "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_bd1c3c02e585_3 (e : Evidence) :
    review check_bd1c3c02e585_3 e = .unmet ↔ gap check_bd1c3c02e585_3 e :=
  gap_iff check_bd1c3c02e585_3 e
example : tests check_bd1c3c02e585_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
