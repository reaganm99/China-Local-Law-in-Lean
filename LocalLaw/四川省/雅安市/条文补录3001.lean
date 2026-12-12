import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二十四条（节选）　工作牌应当包括村级河（湖）长照片、姓名、联系方式、巡查保护水域等基本信息。
明确事项核对
-/
def check_8ed7f38ad01a_24 : Rule := ⟨"工作牌", .specify, none, "包括", "村级河（湖）长照片、姓名、联系方式、巡查保护水域等基本信息", []⟩
theorem rule_8ed7f38ad01a_24 (e : Evidence) :
    review check_8ed7f38ad01a_24 e = .unmet ↔ deficient check_8ed7f38ad01a_24 e :=
  gap_iff check_8ed7f38ad01a_24 e
example : tests check_8ed7f38ad01a_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十六条（节选）　在建电站在申请取水许可时，申报材料中应当明确水电站最小下泄流量值和泄放措施。
明确事项核对
-/
def check_8eb83104e554_46 : Rule := ⟨"在建电站在申请取水许可时，申报材料中", .specify, none, "明确", "水电站最小下泄流量值和泄放措施", []⟩
theorem rule_8eb83104e554_46 (e : Evidence) :
    review check_8eb83104e554_46 e = .unmet ↔ deficient check_8eb83104e554_46 e :=
  gap_iff check_8eb83104e554_46 e
example : tests check_8eb83104e554_46 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
