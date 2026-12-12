import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七十四条（节选）　市人民代表大会闭会期间，由常务委员会决定。
决定审批主体
-/
def check_6a796ffe9ec2_74 : Rule := ⟨"市人民代表大会闭会期间，", "常务委员会", .decide, "决定", false, false⟩
theorem rule_6a796ffe9ec2_74 (e : Evidence) :
    review check_6a796ffe9ec2_74 e = .missing ↔ gap check_6a796ffe9ec2_74 e :=
  gap_iff check_6a796ffe9ec2_74 e
example : tests check_6a796ffe9ec2_74 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第八条（节选）　居民代表由新村聚居点居民以户为单位确定一人，
决定审批主体
-/
def check_4242d7f52e37_8 : Rule := ⟨"居民代表", "新村聚居点居民以户为单位", .decide, "确定一人", false, false⟩
theorem rule_4242d7f52e37_8 (e : Evidence) :
    review check_4242d7f52e37_8 e = .missing ↔ gap check_4242d7f52e37_8 e :=
  gap_iff check_4242d7f52e37_8 e
example : tests check_4242d7f52e37_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第十八条（节选）　编号管理工作由县级人民政府民政部门指导，
办理管理主体
-/
def check_4242d7f52e37_18 : Rule := ⟨"编号管理工作", "县级人民政府民政部门", .administer, "指导", false, false⟩
theorem rule_4242d7f52e37_18 (e : Evidence) :
    review check_4242d7f52e37_18 e = .missing ↔ gap check_4242d7f52e37_18 e :=
  gap_iff check_4242d7f52e37_18 e
example : tests check_4242d7f52e37_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第三十四条（节选）　新村聚居点管理经费由自主管理委员会负责管理和使用，
办理管理主体
-/
def check_4242d7f52e37_34 : Rule := ⟨"新村聚居点管理经费", "自主管理委员会", .administer, "负责管理和使用", false, false⟩
theorem rule_4242d7f52e37_34 (e : Evidence) :
    review check_4242d7f52e37_34 e = .missing ↔ gap check_4242d7f52e37_34 e :=
  gap_iff check_4242d7f52e37_34 e
example : tests check_4242d7f52e37_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第二十一条（节选）　市、县（区）人民政府为村级河（湖）长开展工作提供必要的条件和经费保障，具体办法由市、县（区）人民政府制定。
制定编制主体
-/
def check_8ed7f38ad01a_21 : Rule := ⟨"市、县（区）人民政府为村级河（湖）长开展工作提供必要的条件和经费保障，具体办法", "市、县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_8ed7f38ad01a_21 (e : Evidence) :
    review check_8ed7f38ad01a_21 e = .missing ↔ gap check_8ed7f38ad01a_21 e :=
  gap_iff check_8ed7f38ad01a_21 e
example : tests check_8ed7f38ad01a_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
