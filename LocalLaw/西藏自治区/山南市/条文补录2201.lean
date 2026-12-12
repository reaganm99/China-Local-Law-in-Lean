import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十条（节选）　属于集体所有的，由集体经济组织组织造林。
组织实施主体
-/
def check_97f37fe3d4c7_10 : Rule := ⟨"属于集体所有的，", "集体经济组织", .organize, "组织造林", false, false⟩
theorem rule_97f37fe3d4c7_10 (e : Evidence) :
    review check_97f37fe3d4c7_10 e = .missing ↔ gap check_97f37fe3d4c7_10 e :=
  gap_iff check_97f37fe3d4c7_10 e
example : tests check_97f37fe3d4c7_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第九条（节选）　市、县（区、市）人民政府国土空间总体规划由本级人民政府组织编制，
组织实施主体
-/
def check_45e070625b82_9 : Rule := ⟨"市、县（区、市）人民政府国土空间总体规划", "本级人民政府", .organize, "组织编制", false, false⟩
theorem rule_45e070625b82_9 (e : Evidence) :
    review check_45e070625b82_9 e = .missing ↔ gap check_45e070625b82_9 e :=
  gap_iff check_45e070625b82_9 e
example : tests check_45e070625b82_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十五条（节选）　无法确定管理责任人的，由城市管理主管部门协调确定。
组织实施主体
-/
def check_45e070625b82_25 : Rule := ⟨"无法确定管理责任人的，", "城市管理主管部门", .organize, "协调确定", false, false⟩
theorem rule_45e070625b82_25 (e : Evidence) :
    review check_45e070625b82_25 e = .missing ↔ gap check_45e070625b82_25 e :=
  gap_iff check_45e070625b82_25 e
example : tests check_45e070625b82_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第八条（节选）　开采零星分散砂石料矿产资源的，由县级以上自然资源主管部门依法审批登记，
决定审批主体
-/
def check_ad216f7c397d_8 : Rule := ⟨"开采零星分散砂石料矿产资源的，", "县级以上自然资源主管部门", .decide, "审批登记", true, false⟩
theorem rule_ad216f7c397d_8 (e : Evidence) :
    review check_ad216f7c397d_8 e = .missing ↔ gap check_ad216f7c397d_8 e :=
  gap_iff check_ad216f7c397d_8 e
example : tests check_ad216f7c397d_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十五条（节选）　采挖过程中的生态环境保护和安全生产监管工作由项目主管部门负责。
办理管理主体
-/
def check_ad216f7c397d_15 : Rule := ⟨"采挖过程中的生态环境保护和安全生产监管工作", "项目主管部门", .administer, "负责", false, false⟩
theorem rule_ad216f7c397d_15 (e : Evidence) :
    review check_ad216f7c397d_15 e = .missing ↔ gap check_ad216f7c397d_15 e :=
  gap_iff check_ad216f7c397d_15 e
example : tests check_ad216f7c397d_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由常务委员会报自治区人民代表大会常务委员会批准。
决定审批主体
-/
def check_c9885e79679d_49 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", "常务委员会报自治区人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_c9885e79679d_49 (e : Evidence) :
    review check_c9885e79679d_49 e = .missing ↔ gap check_c9885e79679d_49 e :=
  gap_iff check_c9885e79679d_49 e
example : tests check_c9885e79679d_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第七十九条（节选）　具体备案审查范围、审查标准、审查程序等相关细则由市人民代表大会常务委员会另行制定。
制定编制主体
-/
def check_c9885e79679d_79 : Rule := ⟨"具体备案审查范围、审查标准、审查程序等相关细则", "市人民代表大会常务委员会", .prepare, "制定", false, true⟩
theorem rule_c9885e79679d_79 (e : Evidence) :
    review check_c9885e79679d_79 e = .missing ↔ gap check_c9885e79679d_79 e :=
  gap_iff check_c9885e79679d_79 e
example : tests check_c9885e79679d_79 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
