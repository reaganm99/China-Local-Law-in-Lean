import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第二十七条（节选）　经批准砍伐城市树木的，砍伐单位或者个人应当在城市绿化行政主管部门规定的地点补植不少于砍伐数量的树木并保证其成活，或者采取其他补救措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b254d3e25eaa_27 : Rule :=
  ⟨"经批准砍伐城市树木的", "砍伐单位或者个人", "", "在城市绿化行政主管部门规定的地点补植不少于砍伐数量的树木并保证其成活，或者采取其他补救措施", .duty⟩
theorem rule_b254d3e25eaa_27 (e : Evidence) :
    review check_b254d3e25eaa_27 e = outcome check_b254d3e25eaa_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b254d3e25eaa_27.context = .yes ∧ e.party check_b254d3e25eaa_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b254d3e25eaa_27.action = .yes ∧ qualification check_b254d3e25eaa_27 e = .yes :=
  review_iff check_b254d3e25eaa_27 e
example : tests check_b254d3e25eaa_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a255dc4127fb9
原文节选
第十六条（节选）　海绵城市设施运行维护主体应当在存在安全风险的城市雨水行泄通道、易发生内涝路段、湿地、坑塘等建设海绵城市设施的区域设置警示标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0201aaa4c06d_16 : Rule :=
  ⟨"海绵城市设施运行维护主体", "海绵城市设施运行维护主体", "", "在存在安全风险的城市雨水行泄通道、易发生内涝路段、湿地、坑塘等建设海绵城市设施的区域设置警示标识", .duty⟩
theorem rule_0201aaa4c06d_16 (e : Evidence) :
    review check_0201aaa4c06d_16 e = outcome check_0201aaa4c06d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0201aaa4c06d_16.context = .yes ∧ e.party check_0201aaa4c06d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0201aaa4c06d_16.action = .yes ∧ qualification check_0201aaa4c06d_16 e = .yes :=
  review_iff check_0201aaa4c06d_16 e
example : tests check_0201aaa4c06d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第八条（节选）　市、县（市、区）人民政府农业农村主管部门应当加强芒果生产技术培训与推广。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce0ed6dd129c_8 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", "市、县（市、区）人民政府农业农村主管部门", "", "加强芒果生产技术培训与推广", .duty⟩
theorem rule_ce0ed6dd129c_8 (e : Evidence) :
    review check_ce0ed6dd129c_8 e = outcome check_ce0ed6dd129c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0ed6dd129c_8.context = .yes ∧ e.party check_ce0ed6dd129c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0ed6dd129c_8.action = .yes ∧ qualification check_ce0ed6dd129c_8 e = .yes :=
  review_iff check_ce0ed6dd129c_8 e
example : tests check_ce0ed6dd129c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十二条（节选）　芒果生产记录应当至少保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce0ed6dd129c_12 : Rule :=
  ⟨"芒果生产记录", "芒果生产记录", "", "至少保存二年", .duty⟩
theorem rule_ce0ed6dd129c_12 (e : Evidence) :
    review check_ce0ed6dd129c_12 e = outcome check_ce0ed6dd129c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0ed6dd129c_12.context = .yes ∧ e.party check_ce0ed6dd129c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0ed6dd129c_12.action = .yes ∧ qualification check_ce0ed6dd129c_12 e = .yes :=
  review_iff check_ce0ed6dd129c_12 e
example : tests check_ce0ed6dd129c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门应当支持农业科研机构开展芒果新品种新技术研究和推广应用工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce0ed6dd129c_35 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "支持农业科研机构开展芒果新品种新技术研究和推广应用工作", .duty⟩
theorem rule_ce0ed6dd129c_35 (e : Evidence) :
    review check_ce0ed6dd129c_35 e = outcome check_ce0ed6dd129c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0ed6dd129c_35.context = .yes ∧ e.party check_ce0ed6dd129c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0ed6dd129c_35.action = .yes ∧ qualification check_ce0ed6dd129c_35 e = .yes :=
  review_iff check_ce0ed6dd129c_35 e
example : tests check_ce0ed6dd129c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第四条（节选）　非物质文化遗产保护应当坚持以社会主义核心价值观为引领，铸牢中华民族共同体意识，坚持党委领导、政府负责、部门协同、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c6bd195432b_4 : Rule :=
  ⟨"非物质文化遗产保护", "非物质文化遗产保护", "", "坚持以社会主义核心价值观为引领，铸牢中华民族共同体意识，坚持党委领导、政府负责、部门协同、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_7c6bd195432b_4 (e : Evidence) :
    review check_7c6bd195432b_4 e = outcome check_7c6bd195432b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c6bd195432b_4.context = .yes ∧ e.party check_7c6bd195432b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c6bd195432b_4.action = .yes ∧ qualification check_7c6bd195432b_4 e = .yes :=
  review_iff check_7c6bd195432b_4 e
example : tests check_7c6bd195432b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
