import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第五条（节选）　市、县（区）应急预案规定的有暴雨灾害防御任务的部门和单位，应当编制本部门、本单位暴雨灾害应急预案，
编制文件
-/
def check_827649f3ef20_5 : Rule := ⟨.compile, "市、县（区）应急预案规定的有暴雨灾害防御任务的部门和单位，", "本部门、本单位暴雨灾害应急预案"⟩
theorem rule_827649f3ef20_5 (e : Evidence) :
    review check_827649f3ef20_5 e = .missing ↔ gap check_827649f3ef20_5 e :=
  gap_iff check_827649f3ef20_5 e
example : tests check_827649f3ef20_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第五条（节选）　市人民政府应当建立协调机制，
建立或设立事项
-/
def check_2f0eb137315d_5 : Rule := ⟨.establish, "市人民政府", "协调机制"⟩
theorem rule_2f0eb137315d_5 (e : Evidence) :
    review check_2f0eb137315d_5 e = .missing ↔ gap check_2f0eb137315d_5 e :=
  gap_iff check_2f0eb137315d_5 e
example : tests check_2f0eb137315d_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
