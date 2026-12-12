import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第五条（节选）　市、区人民政府城市绿化行政主管部门负责本行政区域内的城市绿化工作，具体职责分工由市人民政府规定；
制定编制主体
-/
def check_3161adc50523_5 : Rule := ⟨"市、区人民政府城市绿化行政主管部门负责本行政区域内的城市绿化工作，具体职责分工", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_3161adc50523_5 (e : Evidence) :
    review check_3161adc50523_5 e = .missing ↔ gap check_3161adc50523_5 e :=
  gap_iff check_3161adc50523_5 e
example : tests check_3161adc50523_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第十一条（节选）　建设责任人不明确的，由市、区人民政府确定。
决定审批主体
-/
def check_3161adc50523_11 : Rule := ⟨"建设责任人不明确的，", "市、区人民政府", .decide, "确定", false, false⟩
theorem rule_3161adc50523_11 (e : Evidence) :
    review check_3161adc50523_11 e = .missing ↔ gap check_3161adc50523_11 e :=
  gap_iff check_3161adc50523_11 e
example : tests check_3161adc50523_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第十二条（节选）　主体责任不明确的，由住房和城乡建设部门确定。
决定审批主体
-/
def check_15444477d86f_12 : Rule := ⟨"主体责任不明确的，", "住房和城乡建设部门", .decide, "确定", false, false⟩
theorem rule_15444477d86f_12 (e : Evidence) :
    review check_15444477d86f_12 e = .missing ↔ gap check_15444477d86f_12 e :=
  gap_iff check_15444477d86f_12 e
example : tests check_15444477d86f_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
