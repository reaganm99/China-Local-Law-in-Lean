import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第八条（节选）　立法计划确需调整的，提案人应当说明理由，
说明与告知内容核对
-/
def check_b5313527971d_8 : Rule := ⟨"立法计划确需调整的，提案人", .explain, none, "说明", "理由", []⟩
theorem rule_b5313527971d_8 (e : Evidence) :
    review check_b5313527971d_8 e = .unmet ↔ deficient check_b5313527971d_8 e :=
  gap_iff check_b5313527971d_8 e
example : tests check_b5313527971d_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第八条（节选）　城市工程建设项目的投资中应当包括绿化配套工程投资。
明确事项核对
-/
def check_f6ee7d367eff_8 : Rule := ⟨"城市工程建设项目的投资中", .specify, none, "包括", "绿化配套工程投资", []⟩
theorem rule_f6ee7d367eff_8 (e : Evidence) :
    review check_f6ee7d367eff_8 e = .unmet ↔ deficient check_f6ee7d367eff_8 e :=
  gap_iff check_f6ee7d367eff_8 e
example : tests check_f6ee7d367eff_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第九条（节选）　进行技术交易和技术交易服务活动应当依法订立合同。
签署事项核对
-/
def check_c890c1d4b3fe_9 : Rule := ⟨"进行技术交易和技术交易服务活动", .sign, some "依法", "订立", "合同", []⟩
theorem rule_c890c1d4b3fe_9 (e : Evidence) :
    review check_c890c1d4b3fe_9 e = .unmet ↔ deficient check_c890c1d4b3fe_9 e :=
  gap_iff check_c890c1d4b3fe_9 e
example : tests check_c890c1d4b3fe_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第六条（节选）　水土保持规划的内容应当包括水土流失状况，
明确事项核对
-/
def check_6a6006ead327_6 : Rule := ⟨"水土保持规划的内容", .specify, none, "包括", "水土流失状况", []⟩
theorem rule_6a6006ead327_6 (e : Evidence) :
    review check_6a6006ead327_6 e = .unmet ↔ deficient check_6a6006ead327_6 e :=
  gap_iff check_6a6006ead327_6 e
example : tests check_6a6006ead327_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
