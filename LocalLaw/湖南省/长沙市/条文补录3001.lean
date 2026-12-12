import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十六条（节选）　公告中应当注明制定、批准该地方性法规的机关和时间。
明示记载内容核对
-/
def check_d3f3ca786257_36 : Rule := ⟨"公告中", .record, none, "注明", "制定", ["批准该地方性法规的机关和时间"]⟩
theorem rule_d3f3ca786257_36 (e : Evidence) :
    review check_d3f3ca786257_36 e = .unmet ↔ deficient check_d3f3ca786257_36 e :=
  gap_iff check_d3f3ca786257_36 e
example : tests check_d3f3ca786257_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第九条（节选）　地下管线综合规划应当包括地下管线的建设区域、管线种类、铺设方式、规模及布局、建设时序等内容，
明确事项核对
-/
def check_526bc4b7236d_9 : Rule := ⟨"地下管线综合规划", .specify, none, "包括", "地下管线的建设区域、管线种类、铺设方式、规模及布局、建设时序等内容", []⟩
theorem rule_526bc4b7236d_9 (e : Evidence) :
    review check_526bc4b7236d_9 e = .unmet ↔ deficient check_526bc4b7236d_9 e :=
  gap_iff check_526bc4b7236d_9 e
example : tests check_526bc4b7236d_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十五条（节选）　城市绿化工程竣工后，从事城市绿化工程质量监督管理的机构应当出具质量监督报告，
文书及材料核对
-/
def check_d1bb891ad64f_25 : Rule := ⟨"城市绿化工程竣工后，从事城市绿化工程质量监督管理的机构", .submit, none, "出具", "质量监督报告", []⟩
theorem rule_d1bb891ad64f_25 (e : Evidence) :
    review check_d1bb891ad64f_25 e = .unmet ↔ deficient check_d1bb891ad64f_25 e :=
  gap_iff check_d1bb891ad64f_25 e
example : tests check_d1bb891ad64f_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
