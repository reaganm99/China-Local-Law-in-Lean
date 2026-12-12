import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第三十一条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_443cceb2e3e1_31 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_443cceb2e3e1_31 (e : Evidence) :
    review check_443cceb2e3e1_31 e = .missing ↔ gap check_443cceb2e3e1_31 e :=
  gap_iff check_443cceb2e3e1_31 e
example : tests check_443cceb2e3e1_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第二十六条（节选）　既有的城市二次供水设施的改造、移交及日常管理等，由市人民政府制定具体办法。
制定编制主体
-/
def check_7c72b167ed04_26 : Rule := ⟨"既有的城市二次供水设施的改造、移交及日常管理等，", "市人民政府", .prepare, "制定具体办法", false, false⟩
theorem rule_7c72b167ed04_26 (e : Evidence) :
    review check_7c72b167ed04_26 e = .missing ↔ gap check_7c72b167ed04_26 e :=
  gap_iff check_7c72b167ed04_26 e
example : tests check_7c72b167ed04_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第二条（节选）　城市建成区范围由各县（市、区）人民政府确定并公布。
决定审批主体
-/
def check_a3f9aa505df8_2 : Rule := ⟨"城市建成区范围", "各县（市、区）人民政府", .decide, "确定并公布", false, false⟩
theorem rule_a3f9aa505df8_2 (e : Evidence) :
    review check_a3f9aa505df8_2 e = .missing ↔ gap check_a3f9aa505df8_2 e :=
  gap_iff check_a3f9aa505df8_2 e
example : tests check_a3f9aa505df8_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
