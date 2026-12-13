import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第二条（节选）　法律、法规对蒙顶山茶文化保护中涉及的文物、非物质文化遗产、历史建筑、古树名木、档案、数据等另有规定的，从其规定。
另有规定援引核对
-/
def check_38cd5cd7c107_2 : Rule :=
  ⟨"", "法律、法规对蒙顶山茶文化保护中涉及的文物、非物质文化遗产、历史建筑、古树名木、档案、数据等另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_38cd5cd7c107_2 (e : Evidence) :
    review check_38cd5cd7c107_2 e = branch check_38cd5cd7c107_2 ↔ matched check_38cd5cd7c107_2 e :=
  branch_iff check_38cd5cd7c107_2 e
example : tests check_38cd5cd7c107_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三十四条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_8eb83104e554_34 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_8eb83104e554_34 (e : Evidence) :
    review check_8eb83104e554_34 e = branch check_8eb83104e554_34 ↔ matched check_8eb83104e554_34 e :=
  branch_iff check_8eb83104e554_34 e
example : tests check_8eb83104e554_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
