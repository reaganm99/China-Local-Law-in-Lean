import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文节选
第八条（节选）　市人民代表大会及其常务委员会应当加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法队伍正规化、专业化、职业化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d26e9c8970b_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "", "加强市人民代表大会专门委员会（以下简称专门委员会）和常务委员会工作机构的立法能力建设，推进立法队伍正规化、专业化、职业化", .duty⟩
theorem rule_8d26e9c8970b_8 (e : Evidence) :
    review check_8d26e9c8970b_8 e = outcome check_8d26e9c8970b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d26e9c8970b_8.context = .yes ∧ e.party check_8d26e9c8970b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d26e9c8970b_8.action = .yes ∧ qualification check_8d26e9c8970b_8 e = .yes :=
  review_iff check_8d26e9c8970b_8 e
example : tests check_8d26e9c8970b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第三十七条（节选）　教育、财政、人力资源和社会保障、卫生健康、民政等部门，应当将养老服务专业人才培养纳入职业教育、继续教育和职业技能培训体系，鼓励和支持职业学校、技工学校和培训机构设置老年医学、中医药健康养老、康复、护理、社会工作、老年心理学等养老服务相关专业或者培训项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2fd93f15a258_37 : Rule :=
  ⟨"教育、财政、人力资源和社会保障、卫生健康、民政等部门，", "本分句依上下文确定的适用主体", "", "将养老服务专业人才培养纳入职业教育、继续教育和职业技能培训体系，鼓励和支持职业学校、技工学校和培训机构设置老年医学、中医药健康养老、康复、护理、社会工作、老年心理学等养老服务相关专业或者培训项目", .duty⟩
theorem rule_2fd93f15a258_37 (e : Evidence) :
    review check_2fd93f15a258_37 e = outcome check_2fd93f15a258_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fd93f15a258_37.context = .yes ∧ e.party check_2fd93f15a258_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fd93f15a258_37.action = .yes ∧ qualification check_2fd93f15a258_37 e = .yes :=
  review_iff check_2fd93f15a258_37 e
example : tests check_2fd93f15a258_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十条（节选）　对从事养老服务工作的执业医生、护士、康复医师等专业技术人员，应当执行与医疗卫生机构相同的执业资格、注册考核制度，在职称评定、继续教育、职业技能培训等方面与医疗卫生机构同类专业技术人员享受同等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2fd93f15a258_40 : Rule :=
  ⟨"对从事养老服务工作的执业医生、护士、康复医师等专业技术人员，", "本分句依上下文确定的适用主体", "", "执行与医疗卫生机构相同的执业资格、注册考核制度，在职称评定、继续教育、职业技能培训等方面与医疗卫生机构同类专业技术人员享受同等待遇", .duty⟩
theorem rule_2fd93f15a258_40 (e : Evidence) :
    review check_2fd93f15a258_40 e = outcome check_2fd93f15a258_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fd93f15a258_40.context = .yes ∧ e.party check_2fd93f15a258_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fd93f15a258_40.action = .yes ∧ qualification check_2fd93f15a258_40 e = .yes :=
  review_iff check_2fd93f15a258_40 e
example : tests check_2fd93f15a258_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第二十一条（节选）　移植古树名木应当按照批准的方案就近移植。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a9fe1ffa936_21 : Rule :=
  ⟨"移植古树名木", "本分句依上下文确定的适用主体", "", "按照批准的方案就近移植", .duty⟩
theorem rule_0a9fe1ffa936_21 (e : Evidence) :
    review check_0a9fe1ffa936_21 e = outcome check_0a9fe1ffa936_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a9fe1ffa936_21.context = .yes ∧ e.party check_0a9fe1ffa936_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a9fe1ffa936_21.action = .yes ∧ qualification check_0a9fe1ffa936_21 e = .yes :=
  review_iff check_0a9fe1ffa936_21 e
example : tests check_0a9fe1ffa936_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十二条（节选）　交通运输、公安、教育、应急管理等部门、城市公共交通企业以及社区、学校、新闻媒体等相关单位，应当加强安全乘车和应急知识的宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_828faf43a59b_32 : Rule :=
  ⟨"交通运输、公安、教育、应急管理等部门、城市公共交通企业以及社区、学校、新闻媒体等相关单位，", "本分句依上下文确定的适用主体", "", "加强安全乘车和应急知识的宣传教育", .duty⟩
theorem rule_828faf43a59b_32 (e : Evidence) :
    review check_828faf43a59b_32 e = outcome check_828faf43a59b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_828faf43a59b_32.context = .yes ∧ e.party check_828faf43a59b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_828faf43a59b_32.action = .yes ∧ qualification check_828faf43a59b_32 e = .yes :=
  review_iff check_828faf43a59b_32 e
example : tests check_828faf43a59b_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
