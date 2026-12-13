import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十条（节选）　从事农村集体聚餐食品加工制作的厨师及其他食品加工、服务人员应当按照规定取得健康证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cfe4cb3aca7_10 : Rule :=
  ⟨"从事农村集体聚餐食品加工制作的厨师及其他食品加工、服务人员", "从事农村集体聚餐食品加工制作的厨师及其他食品加工、服务人员", "", "按照规定取得健康证明", .duty⟩
theorem rule_0cfe4cb3aca7_10 (e : Evidence) :
    review check_0cfe4cb3aca7_10 e = outcome check_0cfe4cb3aca7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cfe4cb3aca7_10.context = .yes ∧ e.party check_0cfe4cb3aca7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cfe4cb3aca7_10.action = .yes ∧ qualification check_0cfe4cb3aca7_10 e = .yes :=
  review_iff check_0cfe4cb3aca7_10 e
example : tests check_0cfe4cb3aca7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十三条（节选）　贮存食品及原料的场所、设施应当保持清洁，实行分类、分架、离墙、离地存放；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cfe4cb3aca7_13 : Rule :=
  ⟨"贮存食品及原料的场所、设施", "贮存食品及原料的场所、设施", "", "保持清洁，实行分类、分架、离墙、离地存放", .duty⟩
theorem rule_0cfe4cb3aca7_13 (e : Evidence) :
    review check_0cfe4cb3aca7_13 e = outcome check_0cfe4cb3aca7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cfe4cb3aca7_13.context = .yes ∧ e.party check_0cfe4cb3aca7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cfe4cb3aca7_13.action = .yes ∧ qualification check_0cfe4cb3aca7_13 e = .yes :=
  review_iff check_0cfe4cb3aca7_13 e
example : tests check_0cfe4cb3aca7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eda75d09a9c1_49 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会各工作委员会以及县（市、区）人民代表大会常务委员会，", "本分句依上下文确定的适用主体", "", "向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案", .choice⟩
theorem rule_eda75d09a9c1_49 (e : Evidence) :
    review check_eda75d09a9c1_49 e = outcome check_eda75d09a9c1_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_eda75d09a9c1_49.context = .yes ∧ e.party check_eda75d09a9c1_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eda75d09a9c1_49.action = .yes ∧ qualification check_eda75d09a9c1_49 e = .yes :=
  review_iff check_eda75d09a9c1_49 e
example : tests check_eda75d09a9c1_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十一条（节选）　城市行道树、草坪、绿地、游园、景点、公园等园林绿化，应当保持整洁、完好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acb4bdf41d93_41 : Rule :=
  ⟨"城市行道树、草坪、绿地、游园、景点、公园等园林绿化，", "本分句依上下文确定的适用主体", "", "保持整洁、完好", .duty⟩
theorem rule_acb4bdf41d93_41 (e : Evidence) :
    review check_acb4bdf41d93_41 e = outcome check_acb4bdf41d93_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb4bdf41d93_41.context = .yes ∧ e.party check_acb4bdf41d93_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb4bdf41d93_41.action = .yes ∧ qualification check_acb4bdf41d93_41 e = .yes :=
  review_iff check_acb4bdf41d93_41 e
example : tests check_acb4bdf41d93_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十四条（节选）　任何单位和个人不得擅自砍伐树木。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_acb4bdf41d93_44 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "砍伐树木", .ban⟩
theorem rule_acb4bdf41d93_44 (e : Evidence) :
    review check_acb4bdf41d93_44 e = outcome check_acb4bdf41d93_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb4bdf41d93_44.context = .yes ∧ e.party check_acb4bdf41d93_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb4bdf41d93_44.action = .yes ∧ qualification check_acb4bdf41d93_44 e = .yes :=
  review_iff check_acb4bdf41d93_44 e
example : tests check_acb4bdf41d93_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第十八条（节选）　气象部门应当为苹果产业发展提供专项气象预报和服务，及时做好灾害性天气监测、预报、预警，并会同农业农村等部门指导苹果生产经营者做好气象灾害防御工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cef652fa6bf_18 : Rule :=
  ⟨"气象部门", "气象部门", "", "为苹果产业发展提供专项气象预报和服务，及时做好灾害性天气监测、预报、预警，并会同农业农村等部门指导苹果生产经营者做好气象灾害防御工作", .duty⟩
theorem rule_3cef652fa6bf_18 (e : Evidence) :
    review check_3cef652fa6bf_18 e = outcome check_3cef652fa6bf_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cef652fa6bf_18.context = .yes ∧ e.party check_3cef652fa6bf_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cef652fa6bf_18.action = .yes ∧ qualification check_3cef652fa6bf_18 e = .yes :=
  review_iff check_3cef652fa6bf_18 e
example : tests check_3cef652fa6bf_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第十八条（节选）　教育、文化和旅游主管部门应当协同推进陕北民歌进校园，鼓励和支持学校通过开设校本课程，成立陕北民歌社团、兴趣小组，举办展演展示等形式，增强学生对陕北民歌的认同、传承和弘扬意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b33a8b7e0bf3_18 : Rule :=
  ⟨"教育、文化和旅游主管部门", "教育、文化和旅游主管部门", "", "协同推进陕北民歌进校园，鼓励和支持学校通过开设校本课程，成立陕北民歌社团、兴趣小组，举办展演展示等形式，增强学生对陕北民歌的认同、传承和弘扬意识", .duty⟩
theorem rule_b33a8b7e0bf3_18 (e : Evidence) :
    review check_b33a8b7e0bf3_18 e = outcome check_b33a8b7e0bf3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b33a8b7e0bf3_18.context = .yes ∧ e.party check_b33a8b7e0bf3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b33a8b7e0bf3_18.action = .yes ∧ qualification check_b33a8b7e0bf3_18 e = .yes :=
  review_iff check_b33a8b7e0bf3_18 e
example : tests check_b33a8b7e0bf3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第二十一条（节选）　集中供热期内，在正常天气情况下，且供热系统正常运行时，用户卧室、起居室内的供热温度不低于十八摄氏度，其他部位的室内温度应当符合国家住宅设计规范的温度要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_670cafe70ca9_21 : Rule :=
  ⟨"集中供热期内，在正常天气情况下，且供热系统正常运行时，用户卧室、起居室内的供热温度不低于十八摄氏度，其他部位的室内温度", "本分句依上下文确定的适用主体", "", "符合国家住宅设计规范的温度要求", .duty⟩
theorem rule_670cafe70ca9_21 (e : Evidence) :
    review check_670cafe70ca9_21 e = outcome check_670cafe70ca9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_670cafe70ca9_21.context = .yes ∧ e.party check_670cafe70ca9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_670cafe70ca9_21.action = .yes ∧ qualification check_670cafe70ca9_21 e = .yes :=
  review_iff check_670cafe70ca9_21 e
example : tests check_670cafe70ca9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十三条（节选）　魏长城所在地的县人民政府应当对危害魏长城安全、破坏长城历史风貌的建筑物、构筑物及时调查处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7cd2e14b1ae_13 : Rule :=
  ⟨"魏长城所在地的县人民政府", "魏长城所在地的县人民政府", "", "对危害魏长城安全、破坏长城历史风貌的建筑物、构筑物及时调查处理", .duty⟩
theorem rule_e7cd2e14b1ae_13 (e : Evidence) :
    review check_e7cd2e14b1ae_13 e = outcome check_e7cd2e14b1ae_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7cd2e14b1ae_13.context = .yes ∧ e.party check_e7cd2e14b1ae_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7cd2e14b1ae_13.action = .yes ∧ qualification check_e7cd2e14b1ae_13 e = .yes :=
  review_iff check_e7cd2e14b1ae_13 e
example : tests check_e7cd2e14b1ae_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
