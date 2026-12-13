import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关的设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_650a97aa7304_67 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关的设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_650a97aa7304_67 (e : Evidence) :
    review check_650a97aa7304_67 e = outcome check_650a97aa7304_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_650a97aa7304_67.context = .yes ∧ e.party check_650a97aa7304_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_650a97aa7304_67.action = .yes ∧ qualification check_650a97aa7304_67 e = .yes :=
  review_iff check_650a97aa7304_67 e
example : tests check_650a97aa7304_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十一条（节选）　从高等院校、科研院所、企事业单位专业技术岗位选认选派的科技特派员，可以以科技成果和知识产权入股、资金入股、技术服务和租赁经营等形式，与服务对象结成风险共担、收益共享的经济实体（简称利益共同体）。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1337f75b0e61_31 : Rule :=
  ⟨"从高等院校、科研院所、企事业单位专业技术岗位选认选派的科技特派员，", "本分句依上下文确定的适用主体", "", "以科技成果和知识产权入股、资金入股、技术服务和租赁经营等形式，与服务对象结成风险共担、收益共享的经济实体（简称利益共同体）", .choice⟩
theorem rule_1337f75b0e61_31 (e : Evidence) :
    review check_1337f75b0e61_31 e = outcome check_1337f75b0e61_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1337f75b0e61_31.context = .yes ∧ e.party check_1337f75b0e61_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1337f75b0e61_31.action = .yes ∧ qualification check_1337f75b0e61_31 e = .yes :=
  review_iff check_1337f75b0e61_31 e
example : tests check_1337f75b0e61_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十二条（节选）　新建、改建、扩建交通客运换乘站、医院、学校、公共文化服务场所及其他客流集中的公共场所，应当在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c885bab9d078_12 : Rule :=
  ⟨"新建、改建、扩建交通客运换乘站、医院、学校、公共文化服务场所及其他客流集中的公共场所，", "本分句依上下文确定的适用主体", "", "在项目用地内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用", .duty⟩
theorem rule_c885bab9d078_12 (e : Evidence) :
    review check_c885bab9d078_12 e = outcome check_c885bab9d078_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c885bab9d078_12.context = .yes ∧ e.party check_c885bab9d078_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c885bab9d078_12.action = .yes ∧ qualification check_c885bab9d078_12 e = .yes :=
  review_iff check_c885bab9d078_12 e
example : tests check_c885bab9d078_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十七条（节选）　因自然灾害或者其他因素致使廊桥有损毁危险的，县（市、区）人民政府应当立即组织实施可逆性的除险加固工程，并报告市文化和旅游主管部门以及市住房和城乡建设主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9abaa1212eef_17 : Rule :=
  ⟨"因自然灾害或者其他因素致使廊桥有损毁危险的", "县（市、区）人民政府", "立即", "组织实施可逆性的除险加固工程，并报告市文化和旅游主管部门以及市住房和城乡建设主管部门", .duty⟩
theorem rule_9abaa1212eef_17 (e : Evidence) :
    review check_9abaa1212eef_17 e = outcome check_9abaa1212eef_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9abaa1212eef_17.context = .yes ∧ e.party check_9abaa1212eef_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9abaa1212eef_17.action = .yes ∧ qualification check_9abaa1212eef_17 e = .yes :=
  review_iff check_9abaa1212eef_17 e
example : tests check_9abaa1212eef_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第十八条（节选）　在已经核定公布为文物保护单位的革命旧址的保护范围和建设控制地带内，已有的建筑物、构筑物及其他设施可能危及革命旧址安全或者与革命旧址的历史风貌和环境不协调的，所在地的县级人民政府应当进行改造。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d39b0398f916_18 : Rule :=
  ⟨"在已经核定公布为文物保护单位的革命旧址的保护范围和建设控制地带内，已有的建筑物、构筑物及其他设施可能危及革命旧址安全或者与革命旧址的历史风貌和环境不协调的", "所在地的县级人民政府", "", "进行改造", .duty⟩
theorem rule_d39b0398f916_18 (e : Evidence) :
    review check_d39b0398f916_18 e = outcome check_d39b0398f916_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d39b0398f916_18.context = .yes ∧ e.party check_d39b0398f916_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d39b0398f916_18.action = .yes ∧ qualification check_d39b0398f916_18 e = .yes :=
  review_iff check_d39b0398f916_18 e
example : tests check_d39b0398f916_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
