import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十五条（节选）　市、县（市）区人民政府应当完善人才培养扶持政策，将养老服务专业人才培养纳入高等教育、职业教育、继续教育和职业技能培训体系，建立养老服务实训基地，鼓励和支持各类院校和培训机构设置老年医学、中医药健康养老、康复、护理、社会工作、老年心理学等养老服务相关专业或者培训项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_55da72512b7b_45 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "完善人才培养扶持政策，将养老服务专业人才培养纳入高等教育、职业教育、继续教育和职业技能培训体系，建立养老服务实训基地，鼓励和支持各类院校和培训机构设置老年医学、中医药健康养老、康复、护理、社会工作、老年心理学等养老服务相关专业或者培训项目", .duty⟩
theorem rule_55da72512b7b_45 (e : Evidence) :
    review check_55da72512b7b_45 e = outcome check_55da72512b7b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_55da72512b7b_45.context = .yes ∧ e.party check_55da72512b7b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55da72512b7b_45.action = .yes ∧ qualification check_55da72512b7b_45 e = .yes :=
  review_iff check_55da72512b7b_45 e
example : tests check_55da72512b7b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十五条（节选）　市、县（市）区人民政府应当加强对气象设施和气象探测环境保护工作的组织领导和统筹协调，按照国家有关标准划定气象探测环境保护范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ecbdbed0905e_15 : Rule :=
  ⟨"市、县（市）区人民政府", "市、县（市）区人民政府", "", "加强对气象设施和气象探测环境保护工作的组织领导和统筹协调，按照国家有关标准划定气象探测环境保护范围", .duty⟩
theorem rule_ecbdbed0905e_15 (e : Evidence) :
    review check_ecbdbed0905e_15 e = outcome check_ecbdbed0905e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecbdbed0905e_15.context = .yes ∧ e.party check_ecbdbed0905e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecbdbed0905e_15.action = .yes ∧ qualification check_ecbdbed0905e_15 e = .yes :=
  review_iff check_ecbdbed0905e_15 e
example : tests check_ecbdbed0905e_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十八条（节选）　市和县（市）区人民政府应当合理规划工业布局，促进工业企业实行清洁生产，节约用水，减少水污染物排放量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fe317f3f6e9_18 : Rule :=
  ⟨"市和县（市）区人民政府", "市和县（市）区人民政府", "", "合理规划工业布局，促进工业企业实行清洁生产，节约用水，减少水污染物排放量", .duty⟩
theorem rule_9fe317f3f6e9_18 (e : Evidence) :
    review check_9fe317f3f6e9_18 e = outcome check_9fe317f3f6e9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fe317f3f6e9_18.context = .yes ∧ e.party check_9fe317f3f6e9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fe317f3f6e9_18.action = .yes ∧ qualification check_9fe317f3f6e9_18 e = .yes :=
  review_iff check_9fe317f3f6e9_18 e
example : tests check_9fe317f3f6e9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十条（节选）　物业服务人应当遵守安全生产、公共卫生、治安、消防等有关公共安全法律、法规的规定，制定物业管理区域内公共秩序维护制度和突发事件应急预案，在相关部门指导下做好物业管理区域的安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c3e7ee6c0924_30 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "遵守安全生产、公共卫生、治安、消防等有关公共安全法律、法规的规定，制定物业管理区域内公共秩序维护制度和突发事件应急预案，在相关部门指导下做好物业管理区域的安全管理工作", .duty⟩
theorem rule_c3e7ee6c0924_30 (e : Evidence) :
    review check_c3e7ee6c0924_30 e = outcome check_c3e7ee6c0924_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c3e7ee6c0924_30.context = .yes ∧ e.party check_c3e7ee6c0924_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c3e7ee6c0924_30.action = .yes ∧ qualification check_c3e7ee6c0924_30 e = .yes :=
  review_iff check_c3e7ee6c0924_30 e
example : tests check_c3e7ee6c0924_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
