import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第十三条（节选）　审查要求、审查建议由市人大常委会办公室负责接收、登记。
办理管理主体
-/
def check_3d27038124b3_13 : Rule := ⟨"审查要求、审查建议", "市人大常委会办公室", .administer, "负责接收、登记", false, false⟩
theorem rule_3d27038124b3_13 (e : Evidence) :
    review check_3d27038124b3_13 e = .missing ↔ gap check_3d27038124b3_13 e :=
  gap_iff check_3d27038124b3_13 e
example : tests check_3d27038124b3_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十七条（节选）　市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_6cb0dcf265d9_47 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_6cb0dcf265d9_47 (e : Evidence) :
    review check_6cb0dcf265d9_47 e = .missing ↔ gap check_6cb0dcf265d9_47 e :=
  gap_iff check_6cb0dcf265d9_47 e
example : tests check_6cb0dcf265d9_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第十四条（节选）　大气污染防治网格化监督管理办法由市人民政府制定。
制定编制主体
-/
def check_56768805f4ca_14 : Rule := ⟨"大气污染防治网格化监督管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_56768805f4ca_14 (e : Evidence) :
    review check_56768805f4ca_14 e = .missing ↔ gap check_56768805f4ca_14 e :=
  gap_iff check_56768805f4ca_14 e
example : tests check_56768805f4ca_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
