import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第二十条（节选）　博斯腾湖周边县人民政府、焉耆垦区团（镇）应当建立健全生态农业体系，
建立与健全事项
-/
def check_a6f8fc744702_20 : Rule := ⟨.both, "博斯腾湖周边县人民政府、焉耆垦区团（镇）", "生态农业体系"⟩
theorem rule_a6f8fc744702_20 (e : Evidence) :
    review check_a6f8fc744702_20 e = .missing ↔ gap check_a6f8fc744702_20 e :=
  gap_iff check_a6f8fc744702_20 e
example : tests check_a6f8fc744702_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
