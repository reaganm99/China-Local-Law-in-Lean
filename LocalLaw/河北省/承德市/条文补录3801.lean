import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第三条（节选）　土壤污染防治应当坚持预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则。
原则适用核对
-/
def check_4d5eaad957ba_3 : Rule := ⟨"土壤污染防治", none, .principle, "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则",
    "预防为主、保护优先、分类管理、风险管控、污染担责、公众参与的原则", [], none⟩
theorem rule_4d5eaad957ba_3 (e : Evidence) :
    review check_4d5eaad957ba_3 e = .unmet ↔ gap check_4d5eaad957ba_3 e :=
  gap_iff check_4d5eaad957ba_3 e
example : tests check_4d5eaad957ba_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二条（节选）　在本市行政区域内从事城市集中供热规划、建设、经营、管理和用热等相关活动,应当遵守本条例。
遵守执行核对
-/
def check_8bd86154a2e1_2 : Rule := ⟨"在本市行政区域内从事城市集中供热规划、建设、经营、管理和用热等相关活动,", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8bd86154a2e1_2 (e : Evidence) :
    review check_8bd86154a2e1_2 e = .unmet ↔ gap check_8bd86154a2e1_2 e :=
  gap_iff check_8bd86154a2e1_2 e
example : tests check_8bd86154a2e1_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三条（节选）　物业管理活动应当坚持党建引领、政府监管、属地管理、业主自治、多方参与、专业服务的原则。
原则适用核对
-/
def check_cde8c0d8a177_3 : Rule := ⟨"物业管理活动", none, .principle, "党建引领、政府监管、属地管理、业主自治、多方参与、专业服务的原则",
    "党建引领、政府监管、属地管理、业主自治、多方参与、专业服务的原则", [], none⟩
theorem rule_cde8c0d8a177_3 (e : Evidence) :
    review check_cde8c0d8a177_3 e = .unmet ↔ gap check_cde8c0d8a177_3 e :=
  gap_iff check_cde8c0d8a177_3 e
example : tests check_cde8c0d8a177_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第四条（节选）　工业遗产的保护与利用，应当遵循政府引导、社会参与、属地管理、保护优先、合理利用的原则。
原则适用核对
-/
def check_0e2179c0ff4c_4 : Rule := ⟨"工业遗产的保护与利用，", none, .principle, "政府引导、社会参与、属地管理、保护优先、合理利用的原则",
    "政府引导、社会参与、属地管理、保护优先、合理利用的原则", [], none⟩
theorem rule_0e2179c0ff4c_4 (e : Evidence) :
    review check_0e2179c0ff4c_4 e = .unmet ↔ gap check_0e2179c0ff4c_4 e :=
  gap_iff check_0e2179c0ff4c_4 e
example : tests check_0e2179c0ff4c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第四条（节选）　停车场管理应当遵循统筹规划、分类施策、政府主导、建管并重、高效利用、公众共享的原则。
原则适用核对
-/
def check_7715a93d7ca0_4 : Rule := ⟨"停车场管理", none, .principle, "统筹规划、分类施策、政府主导、建管并重、高效利用、公众共享的原则",
    "统筹规划、分类施策、政府主导、建管并重、高效利用、公众共享的原则", [], none⟩
theorem rule_7715a93d7ca0_4 (e : Evidence) :
    review check_7715a93d7ca0_4 e = .unmet ↔ gap check_7715a93d7ca0_4 e :=
  gap_iff check_7715a93d7ca0_4 e
example : tests check_7715a93d7ca0_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
