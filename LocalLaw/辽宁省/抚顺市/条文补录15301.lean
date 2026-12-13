import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十五条（节选）　经营者应当执行事故处置及死亡报告制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb23beb2c0ac_15 : Rule :=
  ⟨"经营者", "经营者", "", "执行事故处置及死亡报告制度", .duty⟩
theorem rule_cb23beb2c0ac_15 (e : Evidence) :
    review check_cb23beb2c0ac_15 e = outcome check_cb23beb2c0ac_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb23beb2c0ac_15.context = .yes ∧ e.party check_cb23beb2c0ac_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb23beb2c0ac_15.action = .yes ∧ qualification check_cb23beb2c0ac_15 e = .yes :=
  review_iff check_cb23beb2c0ac_15 e
example : tests check_cb23beb2c0ac_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十七条（节选）　生态环境主管部门会同公安部门根据区域声环境保护的需要，可以划定禁行和禁鸣的路段和时间，并向社会公告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eddb072bf372_27 : Rule :=
  ⟨"生态环境主管部门会同公安部门根据区域声环境保护的需要，", "本分句依上下文确定的适用主体", "", "划定禁行和禁鸣的路段和时间，并向社会公告", .choice⟩
theorem rule_eddb072bf372_27 (e : Evidence) :
    review check_eddb072bf372_27 e = outcome check_eddb072bf372_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_eddb072bf372_27.context = .yes ∧ e.party check_eddb072bf372_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eddb072bf372_27.action = .yes ∧ qualification check_eddb072bf372_27 e = .yes :=
  review_iff check_eddb072bf372_27 e
example : tests check_eddb072bf372_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第四十八条（节选）　城乡规划主管部门应当建立固定网站或者其他场所定期公布城乡规划审批、建设工程规划许可、违法建设查处情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f26fa73389_48 : Rule :=
  ⟨"城乡规划主管部门", "城乡规划主管部门", "", "建立固定网站或者其他场所定期公布城乡规划审批、建设工程规划许可、违法建设查处情况", .duty⟩
theorem rule_65f26fa73389_48 (e : Evidence) :
    review check_65f26fa73389_48 e = outcome check_65f26fa73389_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f26fa73389_48.context = .yes ∧ e.party check_65f26fa73389_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f26fa73389_48.action = .yes ∧ qualification check_65f26fa73389_48 e = .yes :=
  review_iff check_65f26fa73389_48 e
example : tests check_65f26fa73389_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第五十六条（节选）　城乡规划主管部门依法作出责令停止建设或者限期拆除决定后，违法当事人不停止建设或者逾期不拆除的，市、县人民政府可以责成有关部门依法采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65f26fa73389_56 : Rule :=
  ⟨"城乡规划主管部门依法作出责令停止建设或者限期拆除决定后，违法当事人不停止建设或者逾期不拆除的", "市、县人民政府", "", "责成有关部门依法采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_65f26fa73389_56 (e : Evidence) :
    review check_65f26fa73389_56 e = outcome check_65f26fa73389_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f26fa73389_56.context = .yes ∧ e.party check_65f26fa73389_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f26fa73389_56.action = .yes ∧ qualification check_65f26fa73389_56 e = .yes :=
  review_iff check_65f26fa73389_56 e
example : tests check_65f26fa73389_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十三条（节选）　植树造林应当科学选择绿化树种，优先使用优良乡土树种和林木良种，优化林种和树种结构，鼓励营造混交林，加强森林经营，提高造林绿化质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de4a3562e15_23 : Rule :=
  ⟨"植树造林", "本分句依上下文确定的适用主体", "", "科学选择绿化树种，优先使用优良乡土树种和林木良种，优化林种和树种结构，鼓励营造混交林，加强森林经营，提高造林绿化质量", .duty⟩
theorem rule_6de4a3562e15_23 (e : Evidence) :
    review check_6de4a3562e15_23 e = outcome check_6de4a3562e15_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de4a3562e15_23.context = .yes ∧ e.party check_6de4a3562e15_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de4a3562e15_23.action = .yes ∧ qualification check_6de4a3562e15_23 e = .yes :=
  review_iff check_6de4a3562e15_23 e
example : tests check_6de4a3562e15_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织对重点保护野生动物栖息地、野生植物原生地及水土流失严重、生态系统脆弱的区域实施生态修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de4a3562e15_24 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "组织对重点保护野生动物栖息地、野生植物原生地及水土流失严重、生态系统脆弱的区域实施生态修复", .duty⟩
theorem rule_6de4a3562e15_24 (e : Evidence) :
    review check_6de4a3562e15_24 e = outcome check_6de4a3562e15_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de4a3562e15_24.context = .yes ∧ e.party check_6de4a3562e15_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de4a3562e15_24.action = .yes ∧ qualification check_6de4a3562e15_24 e = .yes :=
  review_iff check_6de4a3562e15_24 e
example : tests check_6de4a3562e15_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
