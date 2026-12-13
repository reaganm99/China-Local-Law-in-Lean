import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三条（节选）　赣南客家围屋的保护应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，维护其真实性、完整性和可持续性，实现保护、利用与传承相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6344acd3aa4_3 : Rule :=
  ⟨"赣南客家围屋的保护", "赣南客家围屋的保护", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，维护其真实性、完整性和可持续性，实现保护、利用与传承相协调", .duty⟩
theorem rule_c6344acd3aa4_3 (e : Evidence) :
    review check_c6344acd3aa4_3 e = outcome check_c6344acd3aa4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6344acd3aa4_3.context = .yes ∧ e.party check_c6344acd3aa4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6344acd3aa4_3.action = .yes ∧ qualification check_c6344acd3aa4_3 e = .yes :=
  review_iff check_c6344acd3aa4_3 e
example : tests check_c6344acd3aa4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十七条（节选）　赣南客家围屋实施原址保护，任何单位和个人不得损坏或者擅自迁移、拆除。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6344acd3aa4_17 : Rule :=
  ⟨"赣南客家围屋实施原址保护", "任何单位和个人", "", "损坏或者擅自迁移、拆除", .ban⟩
theorem rule_c6344acd3aa4_17 (e : Evidence) :
    review check_c6344acd3aa4_17 e = outcome check_c6344acd3aa4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6344acd3aa4_17.context = .yes ∧ e.party check_c6344acd3aa4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6344acd3aa4_17.action = .yes ∧ qualification check_c6344acd3aa4_17 e = .yes :=
  review_iff check_c6344acd3aa4_17 e
example : tests check_c6344acd3aa4_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十五条（节选）　在本市行政区域内生产经营脐橙苗木的，应当依法办理农作物种子生产经营许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5b0f644db03_15 : Rule :=
  ⟨"在本市行政区域内生产经营脐橙苗木的，", "本分句依上下文确定的适用主体", "依法", "办理农作物种子生产经营许可证", .duty⟩
theorem rule_b5b0f644db03_15 (e : Evidence) :
    review check_b5b0f644db03_15 e = outcome check_b5b0f644db03_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5b0f644db03_15.context = .yes ∧ e.party check_b5b0f644db03_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5b0f644db03_15.action = .yes ∧ qualification check_b5b0f644db03_15 e = .yes :=
  review_iff check_b5b0f644db03_15 e
example : tests check_b5b0f644db03_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第二十条（节选）　县（市、区）果业管理机构应当根据柑橘木虱等媒介发生情况，在柑橘冬季清园、春梢萌芽前和春梢、夏梢、秋梢萌发等关键期，在同一区域、统一时间，组织统一防治柑橘木虱等媒介，压低虫口密度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5b0f644db03_20 : Rule :=
  ⟨"县（市、区）果业管理机构", "县（市、区）果业管理机构", "", "根据柑橘木虱等媒介发生情况，在柑橘冬季清园、春梢萌芽前和春梢、夏梢、秋梢萌发等关键期，在同一区域、统一时间，组织统一防治柑橘木虱等媒介，压低虫口密度", .duty⟩
theorem rule_b5b0f644db03_20 (e : Evidence) :
    review check_b5b0f644db03_20 e = outcome check_b5b0f644db03_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5b0f644db03_20.context = .yes ∧ e.party check_b5b0f644db03_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5b0f644db03_20.action = .yes ∧ qualification check_b5b0f644db03_20 e = .yes :=
  review_iff check_b5b0f644db03_20 e
example : tests check_b5b0f644db03_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第二十一条（节选）　赣南脐橙生产者应当对种植范围内的柑橘木虱等媒介开展防治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5b0f644db03_21 : Rule :=
  ⟨"赣南脐橙生产者", "本分句依上下文确定的适用主体", "", "对种植范围内的柑橘木虱等媒介开展防治", .duty⟩
theorem rule_b5b0f644db03_21 (e : Evidence) :
    review check_b5b0f644db03_21 e = outcome check_b5b0f644db03_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5b0f644db03_21.context = .yes ∧ e.party check_b5b0f644db03_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5b0f644db03_21.action = .yes ∧ qualification check_b5b0f644db03_21 e = .yes :=
  review_iff check_b5b0f644db03_21 e
example : tests check_b5b0f644db03_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第二十三条（节选）　赣南脐橙生产经营者应当依照法律、行政法规和国家有关强制性标准等规定，科学合理使用农药、肥料等农业投入品，严格执行农业投入品使用安全间隔期的规定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b5b0f644db03_23 : Rule :=
  ⟨"赣南脐橙生产经营者", "赣南脐橙生产经营者", "", "依照法律、行政法规和国家有关强制性标准等规定，科学合理使用农药、肥料等农业投入品，严格执行农业投入品使用安全间隔期的规定", .duty⟩
theorem rule_b5b0f644db03_23 (e : Evidence) :
    review check_b5b0f644db03_23 e = outcome check_b5b0f644db03_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5b0f644db03_23.context = .yes ∧ e.party check_b5b0f644db03_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5b0f644db03_23.action = .yes ∧ qualification check_b5b0f644db03_23 e = .yes :=
  review_iff check_b5b0f644db03_23 e
example : tests check_b5b0f644db03_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第七条（节选）　财政、市场监督管理、民政、住房城乡建设、交通运输、文广旅等部门应当按照各自职责，协同做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49e04f2055dd_7 : Rule :=
  ⟨"财政、市场监督管理、民政、住房城乡建设、交通运输、文广旅等部门", "财政、市场监督管理、民政、住房城乡建设、交通运输、文广旅等部门", "", "按照各自职责，协同做好养犬管理工作", .duty⟩
theorem rule_49e04f2055dd_7 (e : Evidence) :
    review check_49e04f2055dd_7 e = outcome check_49e04f2055dd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e04f2055dd_7.context = .yes ∧ e.party check_49e04f2055dd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e04f2055dd_7.action = .yes ∧ qualification check_49e04f2055dd_7 e = .yes :=
  review_iff check_49e04f2055dd_7 e
example : tests check_49e04f2055dd_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第十九条（节选）　市、县（市、区）人民政府应当通过组织建设、购买服务等方式，设立犬只收容救助场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_49e04f2055dd_19 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "通过组织建设、购买服务等方式，设立犬只收容救助场所", .duty⟩
theorem rule_49e04f2055dd_19 (e : Evidence) :
    review check_49e04f2055dd_19 e = outcome check_49e04f2055dd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e04f2055dd_19.context = .yes ∧ e.party check_49e04f2055dd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e04f2055dd_19.action = .yes ∧ qualification check_49e04f2055dd_19 e = .yes :=
  review_iff check_49e04f2055dd_19 e
example : tests check_49e04f2055dd_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十四条（节选）　建筑施工企业或者农村建筑工匠不得为未取得宅基地用地审批和乡村建设规划许可的建房村民提供施工服务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_714b3f54f059_24 : Rule :=
  ⟨"建筑施工企业或者农村建筑工匠", "本分句依上下文确定的适用主体", "", "为未取得宅基地用地审批和乡村建设规划许可的建房村民提供施工服务", .ban⟩
theorem rule_714b3f54f059_24 (e : Evidence) :
    review check_714b3f54f059_24 e = outcome check_714b3f54f059_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_714b3f54f059_24.context = .yes ∧ e.party check_714b3f54f059_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714b3f54f059_24.action = .yes ∧ qualification check_714b3f54f059_24 e = .yes :=
  review_iff check_714b3f54f059_24 e
example : tests check_714b3f54f059_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十六条（节选）　高考、中考等重大社会活动期间，县级以上人民政府可以对噪声控制采取临时性管制措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbe634df6daf_36 : Rule :=
  ⟨"高考、中考等重大社会活动期间", "县级以上人民政府", "", "对噪声控制采取临时性管制措施", .choice⟩
theorem rule_cbe634df6daf_36 (e : Evidence) :
    review check_cbe634df6daf_36 e = outcome check_cbe634df6daf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe634df6daf_36.context = .yes ∧ e.party check_cbe634df6daf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe634df6daf_36.action = .yes ∧ qualification check_cbe634df6daf_36 e = .yes :=
  review_iff check_cbe634df6daf_36 e
example : tests check_cbe634df6daf_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第九条（节选）　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推行网上预约、网上办理，提供便捷高效、文明礼貌的服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0eecf66679a_9 : Rule :=
  ⟨"政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "本分句依上下文确定的适用主体", "", "发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推行网上预约、网上办理，提供便捷高效、文明礼貌的服务", .duty⟩
theorem rule_f0eecf66679a_9 (e : Evidence) :
    review check_f0eecf66679a_9 e = outcome check_f0eecf66679a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0eecf66679a_9.context = .yes ∧ e.party check_f0eecf66679a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0eecf66679a_9.action = .yes ∧ qualification check_f0eecf66679a_9 e = .yes :=
  review_iff check_f0eecf66679a_9 e
example : tests check_f0eecf66679a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十五条（节选）　城市管理、公安、生态环境、文广新旅、交通运输、民政、农业农村、卫生健康、市场监督管理、网信等部门，应当加强日常检查，及时发现、制止、查处相关领域的不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0eecf66679a_35 : Rule :=
  ⟨"城市管理、公安、生态环境、文广新旅、交通运输、民政、农业农村、卫生健康、市场监督管理、网信等部门，", "本分句依上下文确定的适用主体", "", "加强日常检查，及时发现、制止、查处相关领域的不文明行为", .duty⟩
theorem rule_f0eecf66679a_35 (e : Evidence) :
    review check_f0eecf66679a_35 e = outcome check_f0eecf66679a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0eecf66679a_35.context = .yes ∧ e.party check_f0eecf66679a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0eecf66679a_35.action = .yes ∧ qualification check_f0eecf66679a_35 e = .yes :=
  review_iff check_f0eecf66679a_35 e
example : tests check_f0eecf66679a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十五条（节选）　人民调解委员会在调解过程中发现基层社会治理问题或者矛盾纠纷隐患的，应当及时向乡镇（街道）或者村（居）民委员会提出意见建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12aaa2da370d_25 : Rule :=
  ⟨"人民调解委员会在调解过程中发现基层社会治理问题或者矛盾纠纷隐患的，", "本分句依上下文确定的适用主体", "及时", "向乡镇（街道）或者村（居）民委员会提出意见建议", .duty⟩
theorem rule_12aaa2da370d_25 (e : Evidence) :
    review check_12aaa2da370d_25 e = outcome check_12aaa2da370d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_12aaa2da370d_25.context = .yes ∧ e.party check_12aaa2da370d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12aaa2da370d_25.action = .yes ∧ qualification check_12aaa2da370d_25 e = .yes :=
  review_iff check_12aaa2da370d_25 e
example : tests check_12aaa2da370d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第四十五条（节选）　人民调解员因从事调解工作致伤致残，生活发生困难的，当地人民政府应当提供必要的医疗、生活救助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12aaa2da370d_45 : Rule :=
  ⟨"人民调解员因从事调解工作致伤致残，生活发生困难的", "当地人民政府", "", "提供必要的医疗、生活救助", .duty⟩
theorem rule_12aaa2da370d_45 (e : Evidence) :
    review check_12aaa2da370d_45 e = outcome check_12aaa2da370d_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_12aaa2da370d_45.context = .yes ∧ e.party check_12aaa2da370d_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12aaa2da370d_45.action = .yes ∧ qualification check_12aaa2da370d_45 e = .yes :=
  review_iff check_12aaa2da370d_45 e
example : tests check_12aaa2da370d_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第三条（节选）　科技创新工作应当坚持中国共产党的全面领导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc53005dcdc_3 : Rule :=
  ⟨"科技创新工作", "科技创新工作", "", "坚持中国共产党的全面领导", .duty⟩
theorem rule_ebc53005dcdc_3 (e : Evidence) :
    review check_ebc53005dcdc_3 e = outcome check_ebc53005dcdc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc53005dcdc_3.context = .yes ∧ e.party check_ebc53005dcdc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc53005dcdc_3.action = .yes ∧ qualification check_ebc53005dcdc_3 e = .yes :=
  review_iff check_ebc53005dcdc_3 e
example : tests check_ebc53005dcdc_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十五条（节选）　市、县（市、区）人民政府自然资源主管部门在制定、修改用地供应计划时，应当优先保障符合条件的高新技术产业、战略性新兴产业、未来产业等科技创新类产业的用地需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ebc53005dcdc_25 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源主管部门在制定、修改用地供应计划时，", "本分句依上下文确定的适用主体", "优先", "保障符合条件的高新技术产业、战略性新兴产业、未来产业等科技创新类产业的用地需求", .duty⟩
theorem rule_ebc53005dcdc_25 (e : Evidence) :
    review check_ebc53005dcdc_25 e = outcome check_ebc53005dcdc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc53005dcdc_25.context = .yes ∧ e.party check_ebc53005dcdc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc53005dcdc_25.action = .yes ∧ qualification check_ebc53005dcdc_25 e = .yes :=
  review_iff check_ebc53005dcdc_25 e
example : tests check_ebc53005dcdc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
