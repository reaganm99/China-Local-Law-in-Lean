import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第十五条（节选）　传统村落保护应当在尊重村民的生产方式和生活习惯的基础上，实施整体性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_820066c043cf_15 : Rule :=
  ⟨"传统村落保护", "传统村落保护", "", "在尊重村民的生产方式和生活习惯的基础上，实施整体性保护", .duty⟩
theorem rule_820066c043cf_15 (e : Evidence) :
    review check_820066c043cf_15 e = outcome check_820066c043cf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_820066c043cf_15.context = .yes ∧ e.party check_820066c043cf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_820066c043cf_15.action = .yes ∧ qualification check_820066c043cf_15 e = .yes :=
  review_iff check_820066c043cf_15 e
example : tests check_820066c043cf_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第三十三条（节选）　刘公岛的旅游发展应当突出历史警醒文化的重要地位，深入挖掘其历史文化资源的时代价值，加强跨区域交流合作推广，提升其影响力和辐射带动力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4c35e0d212c_33 : Rule :=
  ⟨"刘公岛的旅游发展", "本分句依上下文确定的适用主体", "", "突出历史警醒文化的重要地位，深入挖掘其历史文化资源的时代价值，加强跨区域交流合作推广，提升其影响力和辐射带动力", .duty⟩
theorem rule_c4c35e0d212c_33 (e : Evidence) :
    review check_c4c35e0d212c_33 e = outcome check_c4c35e0d212c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4c35e0d212c_33.context = .yes ∧ e.party check_c4c35e0d212c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4c35e0d212c_33.action = .yes ∧ qualification check_c4c35e0d212c_33 e = .yes :=
  review_iff check_c4c35e0d212c_33 e
example : tests check_c4c35e0d212c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七条（节选）　制定地方性法规应当从实际出发，符合本市的具体情况和实际需要，突出地方特色，注重实效；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dabf71afec6_7 : Rule :=
  ⟨"制定地方性法规", "本分句依上下文确定的适用主体", "", "从实际出发，符合本市的具体情况和实际需要，突出地方特色，注重实效", .duty⟩
theorem rule_8dabf71afec6_7 (e : Evidence) :
    review check_8dabf71afec6_7 e = outcome check_8dabf71afec6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dabf71afec6_7.context = .yes ∧ e.party check_8dabf71afec6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dabf71afec6_7.action = .yes ∧ qualification check_8dabf71afec6_7 e = .yes :=
  review_iff check_8dabf71afec6_7 e
example : tests check_8dabf71afec6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dabf71afec6_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_8dabf71afec6_49 (e : Evidence) :
    review check_8dabf71afec6_49 e = outcome check_8dabf71afec6_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dabf71afec6_49.context = .yes ∧ e.party check_8dabf71afec6_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dabf71afec6_49.action = .yes ∧ qualification check_8dabf71afec6_49 e = .yes :=
  review_iff check_8dabf71afec6_49 e
example : tests check_8dabf71afec6_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十二条（节选）　市人民政府、市人民代表大会专门委员会组织起草地方性法规草案应当确定起草工作负责人，落实起草工作人员，并根据制定地方性法规计划的要求，作出起草进度安排；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dabf71afec6_52 : Rule :=
  ⟨"市人民政府、市人民代表大会专门委员会组织起草地方性法规草案", "市人民政府、市人民代表大会专门委员会组织起草地方性法规草案", "", "确定起草工作负责人，落实起草工作人员，并根据制定地方性法规计划的要求，作出起草进度安排", .duty⟩
theorem rule_8dabf71afec6_52 (e : Evidence) :
    review check_8dabf71afec6_52 e = outcome check_8dabf71afec6_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dabf71afec6_52.context = .yes ∧ e.party check_8dabf71afec6_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dabf71afec6_52.action = .yes ∧ qualification check_8dabf71afec6_52 e = .yes :=
  review_iff check_8dabf71afec6_52 e
example : tests check_8dabf71afec6_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第三十二条（节选）　市、区（县级市）人民政府应当积极引进国际领先技术、企业，吸引国际高端人才、资本等优势资源，培育壮大新一代信息技术、新医药与医疗器械、先进装备与智能制造、碳纤维等新材料、海洋生物与健康食品、时尚与休闲运动、康养旅游等本市发展重点产业和数字经济、人工智能、生物工程等前沿产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ab13944d29f_32 : Rule :=
  ⟨"市、区（县级市）人民政府", "市、区（县级市）人民政府", "", "积极引进国际领先技术、企业，吸引国际高端人才、资本等优势资源，培育壮大新一代信息技术、新医药与医疗器械、先进装备与智能制造、碳纤维等新材料、海洋生物与健康食品、时尚与休闲运动、康养旅游等本市发展重点产业和数字经济、人工智能、生物工程等前沿产业", .duty⟩
theorem rule_7ab13944d29f_32 (e : Evidence) :
    review check_7ab13944d29f_32 e = outcome check_7ab13944d29f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ab13944d29f_32.context = .yes ∧ e.party check_7ab13944d29f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ab13944d29f_32.action = .yes ∧ qualification check_7ab13944d29f_32 e = .yes :=
  review_iff check_7ab13944d29f_32 e
example : tests check_7ab13944d29f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第十二条（节选）　对纳入保护名录的山体，应当划定保护区域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59c3e7be575d_12 : Rule :=
  ⟨"对纳入保护名录的山体，", "本分句依上下文确定的适用主体", "", "划定保护区域", .duty⟩
theorem rule_59c3e7be575d_12 (e : Evidence) :
    review check_59c3e7be575d_12 e = outcome check_59c3e7be575d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_59c3e7be575d_12.context = .yes ∧ e.party check_59c3e7be575d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59c3e7be575d_12.action = .yes ∧ qualification check_59c3e7be575d_12 e = .yes :=
  review_iff check_59c3e7be575d_12 e
example : tests check_59c3e7be575d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三十六条（节选）　市、区（县级市）人民政府市场监督管理、农业农村、公安等部门应当协作配合，依法查处侵犯文登西洋参知识产权、制售假冒伪劣文登西洋参及其产品等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f1b72052fde5_36 : Rule :=
  ⟨"市、区（县级市）人民政府市场监督管理、农业农村、公安等部门", "市、区（县级市）人民政府市场监督管理、农业农村、公安等部门", "", "协作配合，依法查处侵犯文登西洋参知识产权、制售假冒伪劣文登西洋参及其产品等违法行为", .duty⟩
theorem rule_f1b72052fde5_36 (e : Evidence) :
    review check_f1b72052fde5_36 e = outcome check_f1b72052fde5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1b72052fde5_36.context = .yes ∧ e.party check_f1b72052fde5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1b72052fde5_36.action = .yes ∧ qualification check_f1b72052fde5_36 e = .yes :=
  review_iff check_f1b72052fde5_36 e
example : tests check_f1b72052fde5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第十条（节选）　相关单位或者个人应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58940e2b3e6b_10 : Rule :=
  ⟨"相关单位或者个人", "相关单位或者个人", "", "予以配合", .duty⟩
theorem rule_58940e2b3e6b_10 (e : Evidence) :
    review check_58940e2b3e6b_10 e = outcome check_58940e2b3e6b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_58940e2b3e6b_10.context = .yes ∧ e.party check_58940e2b3e6b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58940e2b3e6b_10.action = .yes ∧ qualification check_58940e2b3e6b_10 e = .yes :=
  review_iff check_58940e2b3e6b_10 e
example : tests check_58940e2b3e6b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十条（节选）　通行和亲近海洋活动不得损害他人的合法养殖、经营活动；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_329ec2c4b1d8_30 : Rule :=
  ⟨"通行和亲近海洋活动", "通行和亲近海洋活动", "", "损害他人的合法养殖、经营活动", .ban⟩
theorem rule_329ec2c4b1d8_30 (e : Evidence) :
    review check_329ec2c4b1d8_30 e = outcome check_329ec2c4b1d8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_329ec2c4b1d8_30.context = .yes ∧ e.party check_329ec2c4b1d8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329ec2c4b1d8_30.action = .yes ∧ qualification check_329ec2c4b1d8_30 e = .yes :=
  review_iff check_329ec2c4b1d8_30 e
example : tests check_329ec2c4b1d8_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十一条（节选）　因养殖污染海域或者严重破坏海洋景观的，养殖者应当予以恢复和整治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_329ec2c4b1d8_31 : Rule :=
  ⟨"因养殖污染海域或者严重破坏海洋景观的，养殖者", "本分句依上下文确定的适用主体", "", "予以恢复和整治", .duty⟩
theorem rule_329ec2c4b1d8_31 (e : Evidence) :
    review check_329ec2c4b1d8_31 e = outcome check_329ec2c4b1d8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_329ec2c4b1d8_31.context = .yes ∧ e.party check_329ec2c4b1d8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329ec2c4b1d8_31.action = .yes ∧ qualification check_329ec2c4b1d8_31 e = .yes :=
  review_iff check_329ec2c4b1d8_31 e
example : tests check_329ec2c4b1d8_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三十四条（节选）　沿海农田、林地等施用化肥、农药、植物生长调节剂等，应当严格执行国家安全规定和标准，减少施肥、施药量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_329ec2c4b1d8_34 : Rule :=
  ⟨"沿海农田、林地等施用化肥、农药、植物生长调节剂等，", "本分句依上下文确定的适用主体", "", "严格执行国家安全规定和标准，减少施肥、施药量", .duty⟩
theorem rule_329ec2c4b1d8_34 (e : Evidence) :
    review check_329ec2c4b1d8_34 e = outcome check_329ec2c4b1d8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_329ec2c4b1d8_34.context = .yes ∧ e.party check_329ec2c4b1d8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329ec2c4b1d8_34.action = .yes ∧ qualification check_329ec2c4b1d8_34 e = .yes :=
  review_iff check_329ec2c4b1d8_34 e
example : tests check_329ec2c4b1d8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十五条（节选）　市、区（县级市）人民政府应当鼓励通过建设人工鱼礁和实施增殖放流等措施，养护近岸渔业资源，保护和修复海洋生态环境，推动海洋牧场绿色发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5cae19aab85_15 : Rule :=
  ⟨"市、区（县级市）人民政府", "市、区（县级市）人民政府", "", "鼓励通过建设人工鱼礁和实施增殖放流等措施，养护近岸渔业资源，保护和修复海洋生态环境，推动海洋牧场绿色发展", .duty⟩
theorem rule_d5cae19aab85_15 (e : Evidence) :
    review check_d5cae19aab85_15 e = outcome check_d5cae19aab85_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5cae19aab85_15.context = .yes ∧ e.party check_d5cae19aab85_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5cae19aab85_15.action = .yes ∧ qualification check_d5cae19aab85_15 e = .yes :=
  review_iff check_d5cae19aab85_15 e
example : tests check_d5cae19aab85_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第八条（节选）　编制城市建设详细规划和制定城市更新计划，应当将环境卫生、园林绿化、停车场所、农贸市场、公交场站、公共文化、市民健身和社区教育、医疗、养老以及行政服务等公共服务设施纳入规划、计划要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a351da003a05_8 : Rule :=
  ⟨"编制城市建设详细规划和制定城市更新计划，", "本分句依上下文确定的适用主体", "", "将环境卫生、园林绿化、停车场所、农贸市场、公交场站、公共文化、市民健身和社区教育、医疗、养老以及行政服务等公共服务设施纳入规划、计划要求", .duty⟩
theorem rule_a351da003a05_8 (e : Evidence) :
    review check_a351da003a05_8 e = outcome check_a351da003a05_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a351da003a05_8.context = .yes ∧ e.party check_a351da003a05_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a351da003a05_8.action = .yes ∧ qualification check_a351da003a05_8 e = .yes :=
  review_iff check_a351da003a05_8 e
example : tests check_a351da003a05_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十七条（节选）　总体城市设计、区段城市设计和专项城市设计的管控要求应当纳入国土空间详细规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a351da003a05_27 : Rule :=
  ⟨"总体城市设计、区段城市设计和专项城市设计的管控要求", "总体城市设计、区段城市设计和专项城市设计的管控要求", "", "纳入国土空间详细规划", .duty⟩
theorem rule_a351da003a05_27 (e : Evidence) :
    review check_a351da003a05_27 e = outcome check_a351da003a05_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a351da003a05_27.context = .yes ∧ e.party check_a351da003a05_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a351da003a05_27.action = .yes ∧ qualification check_a351da003a05_27 e = .yes :=
  review_iff check_a351da003a05_27 e
example : tests check_a351da003a05_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十三条（节选）　区、县级市人民政府应当在饮用水水源保护区建立农药包装物、反光膜等污染水源农用生产资料产品废弃物的回收制度，具体办法由各区、县级市人民政府根据本地区实际情况制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccbaa8488601_23 : Rule :=
  ⟨"区、县级市人民政府", "区、县级市人民政府", "", "在饮用水水源保护区建立农药包装物、反光膜等污染水源农用生产资料产品废弃物的回收制度，具体办法由各区、县级市人民政府根据本地区实际情况制定", .duty⟩
theorem rule_ccbaa8488601_23 (e : Evidence) :
    review check_ccbaa8488601_23 e = outcome check_ccbaa8488601_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccbaa8488601_23.context = .yes ∧ e.party check_ccbaa8488601_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccbaa8488601_23.action = .yes ∧ qualification check_ccbaa8488601_23 e = .yes :=
  review_iff check_ccbaa8488601_23 e
example : tests check_ccbaa8488601_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
