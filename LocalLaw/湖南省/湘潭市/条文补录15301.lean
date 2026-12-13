import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
原文节选
第五条（节选）　对违法充电和停放行为，任何单位和个人有权予以劝阻，向物业服务企业、村民委员会、居民委员会反映或者向消防救援机构、公安派出所、市12345政务服务便民热线等举报。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dbb88ad2360d_5 : Rule :=
  ⟨"对违法充电和停放行为", "任何单位和个人", "", "予以劝阻，向物业服务企业、村民委员会、居民委员会反映或者向消防救援机构、公安派出所、市12345政务服务便民热线等举报", .right⟩
theorem rule_dbb88ad2360d_5 (e : Evidence) :
    review check_dbb88ad2360d_5 e = outcome check_dbb88ad2360d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb88ad2360d_5.context = .yes ∧ e.party check_dbb88ad2360d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb88ad2360d_5.action = .yes ∧ qualification check_dbb88ad2360d_5 e = .yes :=
  review_iff check_dbb88ad2360d_5 e
example : tests check_dbb88ad2360d_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十四条（节选）　确因保护需要，无法按照标准、规范设置的，应当由市、县（市）消防救援部门会同同级住房和城乡建设行政主管部门制定相应的防火安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_082a4fa46c50_24 : Rule :=
  ⟨"确因保护需要，无法按照标准、规范设置的，", "本分句依上下文确定的适用主体", "", "由市、县（市）消防救援部门会同同级住房和城乡建设行政主管部门制定相应的防火安全措施", .duty⟩
theorem rule_082a4fa46c50_24 (e : Evidence) :
    review check_082a4fa46c50_24 e = outcome check_082a4fa46c50_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_082a4fa46c50_24.context = .yes ∧ e.party check_082a4fa46c50_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_082a4fa46c50_24.action = .yes ∧ qualification check_082a4fa46c50_24 e = .yes :=
  review_iff check_082a4fa46c50_24 e
example : tests check_082a4fa46c50_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十条（节选）　申请砍伐树木，应当提交拟砍伐树木的品种、数量、规格、位置和权属人意见等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ac078019551_30 : Rule :=
  ⟨"申请砍伐树木，", "本分句依上下文确定的适用主体", "", "提交拟砍伐树木的品种、数量、规格、位置和权属人意见等材料", .duty⟩
theorem rule_5ac078019551_30 (e : Evidence) :
    review check_5ac078019551_30 e = outcome check_5ac078019551_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ac078019551_30.context = .yes ∧ e.party check_5ac078019551_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ac078019551_30.action = .yes ∧ qualification check_5ac078019551_30 e = .yes :=
  review_iff check_5ac078019551_30 e
example : tests check_5ac078019551_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十五条（节选）　有关企业应当建立健全食品药品安全主体责任自查制度，明确企业安全责任人，依法履行生产经营食品药品的安全义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12f1d109c61f_25 : Rule :=
  ⟨"有关企业", "有关企业", "", "建立健全食品药品安全主体责任自查制度，明确企业安全责任人，依法履行生产经营食品药品的安全义务", .duty⟩
theorem rule_12f1d109c61f_25 (e : Evidence) :
    review check_12f1d109c61f_25 e = outcome check_12f1d109c61f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f1d109c61f_25.context = .yes ∧ e.party check_12f1d109c61f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f1d109c61f_25.action = .yes ∧ qualification check_12f1d109c61f_25 e = .yes :=
  review_iff check_12f1d109c61f_25 e
example : tests check_12f1d109c61f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第三十九条（节选）　公安、民政、人社、卫生健康、退役军人事务等相关主管部门应当依法采取相关措施保障平安建设参与者和见义勇为人员的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12f1d109c61f_39 : Rule :=
  ⟨"公安、民政、人社、卫生健康、退役军人事务等相关主管部门", "公安、民政、人社、卫生健康、退役军人事务等相关主管部门", "依法", "采取相关措施保障平安建设参与者和见义勇为人员的合法权益", .duty⟩
theorem rule_12f1d109c61f_39 (e : Evidence) :
    review check_12f1d109c61f_39 e = outcome check_12f1d109c61f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f1d109c61f_39.context = .yes ∧ e.party check_12f1d109c61f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f1d109c61f_39.action = .yes ∧ qualification check_12f1d109c61f_39 e = .yes :=
  review_iff check_12f1d109c61f_39 e
example : tests check_12f1d109c61f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十条（节选）　市、县（市、区）人民政府应当制定和实施健康教育与健康促进工作规划，加强健康教育与健康促进人才和网络建设，组织全社会开展健康教育与健康促进活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5665a8b31a23_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "制定和实施健康教育与健康促进工作规划，加强健康教育与健康促进人才和网络建设，组织全社会开展健康教育与健康促进活动", .duty⟩
theorem rule_5665a8b31a23_10 (e : Evidence) :
    review check_5665a8b31a23_10 e = outcome check_5665a8b31a23_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5665a8b31a23_10.context = .yes ∧ e.party check_5665a8b31a23_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5665a8b31a23_10.action = .yes ∧ qualification check_5665a8b31a23_10 e = .yes :=
  review_iff check_5665a8b31a23_10 e
example : tests check_5665a8b31a23_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十一条（节选）　报刊、广播、电视、新闻网站等媒介应当开设健康教育栏目，发布公益健康广告，开展健康知识宣传和教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5665a8b31a23_11 : Rule :=
  ⟨"报刊、广播、电视、新闻网站等媒介", "本分句依上下文确定的适用主体", "", "开设健康教育栏目，发布公益健康广告，开展健康知识宣传和教育", .duty⟩
theorem rule_5665a8b31a23_11 (e : Evidence) :
    review check_5665a8b31a23_11 e = outcome check_5665a8b31a23_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5665a8b31a23_11.context = .yes ∧ e.party check_5665a8b31a23_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5665a8b31a23_11.action = .yes ∧ qualification check_5665a8b31a23_11 e = .yes :=
  review_iff check_5665a8b31a23_11 e
example : tests check_5665a8b31a23_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十条（节选）　在本市建成区、县（市）人民政府所在地镇(街道)建成区以及县级以上人民政府划定并公布的其他区域，携犬出户应当用犬绳牵引犬只，为犬只佩戴嘴套，并即时清理犬只排泄的粪便。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5665a8b31a23_20 : Rule :=
  ⟨"在本市建成区、县（市）人民政府所在地镇(街道)建成区以及县级以上人民政府划定并公布的其他区域，携犬出户", "本分句依上下文确定的适用主体", "", "用犬绳牵引犬只，为犬只佩戴嘴套，并即时清理犬只排泄的粪便", .duty⟩
theorem rule_5665a8b31a23_20 (e : Evidence) :
    review check_5665a8b31a23_20 e = outcome check_5665a8b31a23_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5665a8b31a23_20.context = .yes ∧ e.party check_5665a8b31a23_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5665a8b31a23_20.action = .yes ∧ qualification check_5665a8b31a23_20 e = .yes :=
  review_iff check_5665a8b31a23_20 e
example : tests check_5665a8b31a23_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十七条（节选）　国家机关、企事业单位、社会团体、村民委员会、居民委员会等单位或者组织应当建立日常的病媒生物预防控制制度，采取有效措施，控制病媒生物密度，清除病媒生物孳生地，避免和减少病媒生物危害的发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5665a8b31a23_27 : Rule :=
  ⟨"国家机关、企事业单位、社会团体、村民委员会、居民委员会等单位或者组织", "国家机关、企事业单位、社会团体、村民委员会、居民委员会等单位或者组织", "", "建立日常的病媒生物预防控制制度，采取有效措施，控制病媒生物密度，清除病媒生物孳生地，避免和减少病媒生物危害的发生", .duty⟩
theorem rule_5665a8b31a23_27 (e : Evidence) :
    review check_5665a8b31a23_27 e = outcome check_5665a8b31a23_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5665a8b31a23_27.context = .yes ∧ e.party check_5665a8b31a23_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5665a8b31a23_27.action = .yes ∧ qualification check_5665a8b31a23_27 e = .yes :=
  review_iff check_5665a8b31a23_27 e
example : tests check_5665a8b31a23_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十八条（节选）　学校、医院、酒店、饭店、单位食堂等人员聚集场所，粮库、集贸市场、食品生产经营场所、建筑工地、管道井、公共厕所、废品收购站、垃圾中转站、垃圾处理场等易孳生病媒生物的场所，其经营者或者管理者应当建立健全病媒生物预防控制制度，确定专人负责病媒生物预防控制工作，设置病媒生物预防控制设施，并开展经常性病媒生物灭杀。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5665a8b31a23_28 : Rule :=
  ⟨"学校、医院、酒店、饭店、单位食堂等人员聚集场所，粮库、集贸市场、食品生产经营场所、建筑工地、管道井、公共厕所、废品收购站、垃圾中转站、垃圾处理场等易孳生病媒生物的场所，其经营者或者管理者", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，确定专人负责病媒生物预防控制工作，设置病媒生物预防控制设施，并开展经常性病媒生物灭杀", .duty⟩
theorem rule_5665a8b31a23_28 (e : Evidence) :
    review check_5665a8b31a23_28 e = outcome check_5665a8b31a23_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_5665a8b31a23_28.context = .yes ∧ e.party check_5665a8b31a23_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5665a8b31a23_28.action = .yes ∧ qualification check_5665a8b31a23_28 e = .yes :=
  review_iff check_5665a8b31a23_28 e
example : tests check_5665a8b31a23_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第三十一条（节选）　从事病媒生物预防控制服务的从业人员应当具备相应的知识、技能和资格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5665a8b31a23_31 : Rule :=
  ⟨"从事病媒生物预防控制服务的从业人员", "从事病媒生物预防控制服务的从业人员", "", "具备相应的知识、技能和资格", .duty⟩
theorem rule_5665a8b31a23_31 (e : Evidence) :
    review check_5665a8b31a23_31 e = outcome check_5665a8b31a23_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5665a8b31a23_31.context = .yes ∧ e.party check_5665a8b31a23_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5665a8b31a23_31.action = .yes ∧ qualification check_5665a8b31a23_31 e = .yes :=
  review_iff check_5665a8b31a23_31 e
example : tests check_5665a8b31a23_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
