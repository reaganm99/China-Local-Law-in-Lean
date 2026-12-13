import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十一条（节选）　公安机关应当建立信息共享机制，与其他有关行政管理部门和受委托的养犬登记机构以及犬只收治场所、犬只尸体无害化处理场所等实现养犬管理电子档案信息共享，为村民委员会、居民委员会、业主委员会、物业服务人和养犬人提供信息查询服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7977615917f_21 : Rule :=
  ⟨"公安机关", "公安机关", "", "建立信息共享机制，与其他有关行政管理部门和受委托的养犬登记机构以及犬只收治场所、犬只尸体无害化处理场所等实现养犬管理电子档案信息共享，为村民委员会、居民委员会、业主委员会、物业服务人和养犬人提供信息查询服务", .duty⟩
theorem rule_f7977615917f_21 (e : Evidence) :
    review check_f7977615917f_21 e = outcome check_f7977615917f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7977615917f_21.context = .yes ∧ e.party check_f7977615917f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7977615917f_21.action = .yes ∧ qualification check_f7977615917f_21 e = .yes :=
  review_iff check_f7977615917f_21 e
example : tests check_f7977615917f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第三十一条（节选）　从事犬只经营活动不得干扰他人正常生活。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7977615917f_31 : Rule :=
  ⟨"从事犬只经营活动", "从事犬只经营活动", "", "干扰他人正常生活", .ban⟩
theorem rule_f7977615917f_31 (e : Evidence) :
    review check_f7977615917f_31 e = outcome check_f7977615917f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7977615917f_31.context = .yes ∧ e.party check_f7977615917f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7977615917f_31.action = .yes ∧ qualification check_f7977615917f_31 e = .yes :=
  review_iff check_f7977615917f_31 e
example : tests check_f7977615917f_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第五条（节选）　设置户外广告设施和招牌应当安全美观、布局合理、节能环保，符合户外广告规划、城市容貌标准以及户外广告设施和招牌设置技术规范的要求，与城市区域规划功能相适应，与周围环境相协调。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e484efeb2e1_5 : Rule :=
  ⟨"设置户外广告设施和招牌", "本分句依上下文确定的适用主体", "", "安全美观、布局合理、节能环保，符合户外广告规划、城市容貌标准以及户外广告设施和招牌设置技术规范的要求，与城市区域规划功能相适应，与周围环境相协调", .duty⟩
theorem rule_4e484efeb2e1_5 (e : Evidence) :
    review check_4e484efeb2e1_5 e = outcome check_4e484efeb2e1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e484efeb2e1_5.context = .yes ∧ e.party check_4e484efeb2e1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e484efeb2e1_5.action = .yes ∧ qualification check_4e484efeb2e1_5 e = .yes :=
  review_iff check_4e484efeb2e1_5 e
example : tests check_4e484efeb2e1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十九条（节选）　在生产经营活动中产生恶臭气体的化工、石化、制药、制革、骨胶炼制、生物发酵、饲料加工、家具制造等行业以及垃圾处理厂、垃圾中转站、污水处理厂，应当科学选址，设置合理防护距离，并安装净化装置或者采取密闭等其他措施，防止排放含挥发性有机物的恶臭气体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f323c20a92b8_19 : Rule :=
  ⟨"在生产经营活动中产生恶臭气体的化工、石化、制药、制革、骨胶炼制、生物发酵、饲料加工、家具制造等行业以及垃圾处理厂、垃圾中转站、污水处理厂，", "本分句依上下文确定的适用主体", "", "科学选址，设置合理防护距离，并安装净化装置或者采取密闭等其他措施，防止排放含挥发性有机物的恶臭气体", .duty⟩
theorem rule_f323c20a92b8_19 (e : Evidence) :
    review check_f323c20a92b8_19 e = outcome check_f323c20a92b8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f323c20a92b8_19.context = .yes ∧ e.party check_f323c20a92b8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f323c20a92b8_19.action = .yes ∧ qualification check_f323c20a92b8_19 e = .yes :=
  review_iff check_f323c20a92b8_19 e
example : tests check_f323c20a92b8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十五条（节选）　市人民政府、镇人民政府（街道办事处、园区管理委员会）应当采取有效措施保护黄唇鱼、土沉香、莞草、红树林、黄胸鹀等本地特色动植物，加强对本行政区域生态系统有危害的薇甘菊、雀鳝、鳄龟等外来物种的治理，维护生态系统的平衡和生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01c1ef5b7e52_35 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处、园区管理委员会）", "本分句依上下文确定的适用主体", "", "采取有效措施保护黄唇鱼、土沉香、莞草、红树林、黄胸鹀等本地特色动植物，加强对本行政区域生态系统有危害的薇甘菊、雀鳝、鳄龟等外来物种的治理，维护生态系统的平衡和生物多样性", .duty⟩
theorem rule_01c1ef5b7e52_35 (e : Evidence) :
    review check_01c1ef5b7e52_35 e = outcome check_01c1ef5b7e52_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c1ef5b7e52_35.context = .yes ∧ e.party check_01c1ef5b7e52_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c1ef5b7e52_35.action = .yes ∧ qualification check_01c1ef5b7e52_35 e = .yes :=
  review_iff check_01c1ef5b7e52_35 e
example : tests check_01c1ef5b7e52_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二条（节选）　非物质文化遗产保护应当以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展，坚持政府负责、部门协同、社会参与，健全非物质文化遗产分级分类保护制度，正确处理经济建设、社会发展与非物质文化遗产保护的关系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dc571c50201_2 : Rule :=
  ⟨"非物质文化遗产保护", "非物质文化遗产保护", "", "以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展，坚持政府负责、部门协同、社会参与，健全非物质文化遗产分级分类保护制度，正确处理经济建设、社会发展与非物质文化遗产保护的关系", .duty⟩
theorem rule_3dc571c50201_2 (e : Evidence) :
    review check_3dc571c50201_2 e = outcome check_3dc571c50201_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc571c50201_2.context = .yes ∧ e.party check_3dc571c50201_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc571c50201_2.action = .yes ∧ qualification check_3dc571c50201_2 e = .yes :=
  review_iff check_3dc571c50201_2 e
example : tests check_3dc571c50201_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二十四条（节选）　在饮用水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e981f3d65a4_24 : Rule :=
  ⟨"在饮用水源二级保护区内从事网箱养殖、旅游等活动的，", "本分句依上下文确定的适用主体", "", "按照规定采取措施，防止污染饮用水水体", .duty⟩
theorem rule_9e981f3d65a4_24 (e : Evidence) :
    review check_9e981f3d65a4_24 e = outcome check_9e981f3d65a4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e981f3d65a4_24.context = .yes ∧ e.party check_9e981f3d65a4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e981f3d65a4_24.action = .yes ∧ qualification check_9e981f3d65a4_24 e = .yes :=
  review_iff check_9e981f3d65a4_24 e
example : tests check_9e981f3d65a4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
