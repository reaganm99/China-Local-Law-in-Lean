import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第四条（节选）　建筑工程施工扬尘污染防治应当遵循防治结合、属地管理、公众参与、综合治理的原则。
原则适用核对
-/
def check_d3f127b8f70e_4 : Rule := ⟨"建筑工程施工扬尘污染防治", none, .principle, "防治结合、属地管理、公众参与、综合治理的原则",
    "防治结合、属地管理、公众参与、综合治理的原则", [], none⟩
theorem rule_d3f127b8f70e_4 (e : Evidence) :
    review check_d3f127b8f70e_4 e = .unmet ↔ gap check_d3f127b8f70e_4 e :=
  gap_iff check_d3f127b8f70e_4 e
example : tests check_d3f127b8f70e_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第三条（节选）　红色文化资源的保护传承，应当遵循保护为主、属地管理、科学规划、合理利用、永续传承的原则。
原则适用核对
-/
def check_91d93685b12e_3 : Rule := ⟨"红色文化资源的保护传承，", none, .principle, "保护为主、属地管理、科学规划、合理利用、永续传承的原则",
    "保护为主、属地管理、科学规划、合理利用、永续传承的原则", [], none⟩
theorem rule_91d93685b12e_3 (e : Evidence) :
    review check_91d93685b12e_3 e = .unmet ↔ gap check_91d93685b12e_3 e :=
  gap_iff check_91d93685b12e_3 e
example : tests check_91d93685b12e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
