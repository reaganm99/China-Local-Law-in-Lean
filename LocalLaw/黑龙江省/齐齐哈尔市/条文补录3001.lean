import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十条（节选）　任免案、撤职案应当附有拟任免、撤职人员的基本情况和任免、撤职理由。
附件内容核对
-/
def check_1d64eb3027bf_20 : Rule := ⟨"任免案、撤职案", .attach, none, "附有", "拟任免、撤职人员的基本情况和任免、撤职理由", []⟩
theorem rule_1d64eb3027bf_20 (e : Evidence) :
    review check_1d64eb3027bf_20 e = .unmet ↔ deficient check_1d64eb3027bf_20 e :=
  gap_iff check_1d64eb3027bf_20 e
example : tests check_1d64eb3027bf_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第六条（节选）　新建民用建筑配套建设的管道燃气设施应当包括燃气泄漏报警和自动切断装置。
明确事项核对
-/
def check_4cbf957d3e1e_6 : Rule := ⟨"新建民用建筑配套建设的管道燃气设施", .specify, none, "包括", "燃气泄漏报警和自动切断装置", []⟩
theorem rule_4cbf957d3e1e_6 (e : Evidence) :
    review check_4cbf957d3e1e_6 e = .unmet ↔ deficient check_4cbf957d3e1e_6 e :=
  gap_iff check_4cbf957d3e1e_6 e
example : tests check_4cbf957d3e1e_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
