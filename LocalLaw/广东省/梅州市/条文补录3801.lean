import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十一条（节选）　因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护主体应当按照海绵城市建设要求予以恢复。
依规办理核对
-/
def check_28e0f18d3994_21 : Rule := ⟨"因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护主体", none, .applyRule, "海绵城市建设要求",
    "海绵城市建设要求", [], some "予以恢复"⟩
theorem rule_28e0f18d3994_21 (e : Evidence) :
    review check_28e0f18d3994_21 e = .unmet ↔ gap check_28e0f18d3994_21 e :=
  gap_iff check_28e0f18d3994_21 e
example : tests check_28e0f18d3994_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第四条（节选）　红色资源保护应当遵循保护为主、科学规划、属地管理、合理利用的原则。
原则适用核对
-/
def check_dc5c40e35aa3_4 : Rule := ⟨"红色资源保护", none, .principle, "保护为主、科学规划、属地管理、合理利用的原则",
    "保护为主、科学规划、属地管理、合理利用的原则", [], none⟩
theorem rule_dc5c40e35aa3_4 (e : Evidence) :
    review check_dc5c40e35aa3_4 e = .unmet ↔ gap check_dc5c40e35aa3_4 e :=
  gap_iff check_dc5c40e35aa3_4 e
example : tests check_dc5c40e35aa3_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
