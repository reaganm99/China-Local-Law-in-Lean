import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十三条（节选）　饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目和饮用水水源二级保护区内已建成的排放污染物的建设项目，由市人民政府依法责令拆除或者关闭。
依法办理主体核对
-/
def check_a0789d8a85d8_23 : Rule := ⟨"饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目和饮用水水源二级保护区内已建成的排放污染物的建设项目，", "市人民政府", .assigned, "责令拆除或者关闭"⟩
theorem rule_a0789d8a85d8_23 (e : Evidence) :
    review check_a0789d8a85d8_23 e = .confirmed ↔ verified check_a0789d8a85d8_23 e :=
  verified_iff check_a0789d8a85d8_23 e
example : tests check_a0789d8a85d8_23 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
