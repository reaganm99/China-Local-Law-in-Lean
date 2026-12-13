import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第四条（节选）　保护传承吕剧文化应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展的方针，坚持政府负责、部门协同、社会参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a942eebba908_4 : Rule :=
  ⟨"保护传承吕剧文化", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持保护为主、抢救第一、合理利用、传承发展的方针，坚持政府负责、部门协同、社会参与的原则", .duty⟩
theorem rule_a942eebba908_4 (e : Evidence) :
    review check_a942eebba908_4 e = outcome check_a942eebba908_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a942eebba908_4.context = .yes ∧ e.party check_a942eebba908_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a942eebba908_4.action = .yes ∧ qualification check_a942eebba908_4 e = .yes :=
  review_iff check_a942eebba908_4 e
example : tests check_a942eebba908_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十六条（节选）　市、有关县（市、区）人民政府市场监管、农业农村、公安等部门应当根据各自职责开展线上线下一体化执法，推动跨部门、跨区域执法协作，依法查处侵犯注册商标专用权、冒用地理标志专用标志、以假充真、以次充好、伪造产地等违法行为，加强品牌保护，维护冬枣市场秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e613b7ffa3e3_16 : Rule :=
  ⟨"市、有关县（市、区）人民政府市场监管、农业农村、公安等部门", "市、有关县（市、区）人民政府市场监管、农业农村、公安等部门", "", "根据各自职责开展线上线下一体化执法，推动跨部门、跨区域执法协作，依法查处侵犯注册商标专用权、冒用地理标志专用标志、以假充真、以次充好、伪造产地等违法行为，加强品牌保护，维护冬枣市场秩序", .duty⟩
theorem rule_e613b7ffa3e3_16 (e : Evidence) :
    review check_e613b7ffa3e3_16 e = outcome check_e613b7ffa3e3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e613b7ffa3e3_16.context = .yes ∧ e.party check_e613b7ffa3e3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e613b7ffa3e3_16.action = .yes ∧ qualification check_e613b7ffa3e3_16 e = .yes :=
  review_iff check_e613b7ffa3e3_16 e
example : tests check_e613b7ffa3e3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第二十九条（节选）　冬枣生产记录应当至少保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e613b7ffa3e3_29 : Rule :=
  ⟨"冬枣生产记录", "冬枣生产记录", "", "至少保存二年", .duty⟩
theorem rule_e613b7ffa3e3_29 (e : Evidence) :
    review check_e613b7ffa3e3_29 e = outcome check_e613b7ffa3e3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e613b7ffa3e3_29.context = .yes ∧ e.party check_e613b7ffa3e3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e613b7ffa3e3_29.action = .yes ∧ qualification check_e613b7ffa3e3_29 e = .yes :=
  review_iff check_e613b7ffa3e3_29 e
example : tests check_e613b7ffa3e3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十一条（节选）　市人民代表大会常务委员会制定和修改除应当由市人民代表大会制定的地方性法规以外的其他地方性法规；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de3dc0281809_11 : Rule :=
  ⟨"市人民代表大会常务委员会制定和修改除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_de3dc0281809_11 (e : Evidence) :
    review check_de3dc0281809_11 e = outcome check_de3dc0281809_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3dc0281809_11.context = .yes ∧ e.party check_de3dc0281809_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3dc0281809_11.action = .yes ∧ qualification check_de3dc0281809_11 e = .yes :=
  review_iff check_de3dc0281809_11 e
example : tests check_de3dc0281809_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第十二条（节选）　地方性法规内容应当明确、具体，具有针对性和可执行性；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de3dc0281809_12 : Rule :=
  ⟨"地方性法规内容", "地方性法规内容", "", "明确、具体，具有针对性和可执行性", .duty⟩
theorem rule_de3dc0281809_12 (e : Evidence) :
    review check_de3dc0281809_12 e = outcome check_de3dc0281809_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3dc0281809_12.context = .yes ∧ e.party check_de3dc0281809_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3dc0281809_12.action = .yes ∧ qualification check_de3dc0281809_12 e = .yes :=
  review_iff check_de3dc0281809_12 e
example : tests check_de3dc0281809_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同其他设区的市建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de3dc0281809_77 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同其他设区的市建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_de3dc0281809_77 (e : Evidence) :
    review check_de3dc0281809_77 e = outcome check_de3dc0281809_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_de3dc0281809_77.context = .yes ∧ e.party check_de3dc0281809_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de3dc0281809_77.action = .yes ∧ qualification check_de3dc0281809_77 e = .yes :=
  review_iff check_de3dc0281809_77 e
example : tests check_de3dc0281809_77 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十六条（节选）　城市绿地应当以乔木为主，科学配置乔灌木。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2047fc9d98bc_16 : Rule :=
  ⟨"城市绿地", "本分句依上下文确定的适用主体", "", "以乔木为主，科学配置乔灌木", .duty⟩
theorem rule_2047fc9d98bc_16 (e : Evidence) :
    review check_2047fc9d98bc_16 e = outcome check_2047fc9d98bc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2047fc9d98bc_16.context = .yes ∧ e.party check_2047fc9d98bc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2047fc9d98bc_16.action = .yes ∧ qualification check_2047fc9d98bc_16 e = .yes :=
  review_iff check_2047fc9d98bc_16 e
example : tests check_2047fc9d98bc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十条（节选）　市、县（市、区）城市绿地养护管理责任人应当按照城市绿地养护管理标准进行养护管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2047fc9d98bc_20 : Rule :=
  ⟨"市、县（市、区）城市绿地养护管理责任人", "市、县（市、区）城市绿地养护管理责任人", "", "按照城市绿地养护管理标准进行养护管理", .duty⟩
theorem rule_2047fc9d98bc_20 (e : Evidence) :
    review check_2047fc9d98bc_20 e = outcome check_2047fc9d98bc_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2047fc9d98bc_20.context = .yes ∧ e.party check_2047fc9d98bc_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2047fc9d98bc_20.action = .yes ∧ qualification check_2047fc9d98bc_20 e = .yes :=
  review_iff check_2047fc9d98bc_20 e
example : tests check_2047fc9d98bc_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第二十一条（节选）　城市绿化行政主管部门应当组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2047fc9d98bc_21 : Rule :=
  ⟨"城市绿化行政主管部门", "城市绿化行政主管部门", "", "组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理", .duty⟩
theorem rule_2047fc9d98bc_21 (e : Evidence) :
    review check_2047fc9d98bc_21 e = outcome check_2047fc9d98bc_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2047fc9d98bc_21.context = .yes ∧ e.party check_2047fc9d98bc_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2047fc9d98bc_21.action = .yes ∧ qualification check_2047fc9d98bc_21 e = .yes :=
  review_iff check_2047fc9d98bc_21 e
example : tests check_2047fc9d98bc_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十一条（节选）　市、县（区）人民政府应当根据沿海实际情况开展防护堤整治养护工作，防止海浪、风暴潮侵蚀，确保沿海工农业生产、生活及群众生命财产安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f21cdff5701b_21 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "根据沿海实际情况开展防护堤整治养护工作，防止海浪、风暴潮侵蚀，确保沿海工农业生产、生活及群众生命财产安全", .duty⟩
theorem rule_f21cdff5701b_21 (e : Evidence) :
    review check_f21cdff5701b_21 e = outcome check_f21cdff5701b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f21cdff5701b_21.context = .yes ∧ e.party check_f21cdff5701b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f21cdff5701b_21.action = .yes ∧ qualification check_f21cdff5701b_21 e = .yes :=
  review_iff check_f21cdff5701b_21 e
example : tests check_f21cdff5701b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十二条（节选）　市、县（区）人民政府有关部门应当对海岸带内的珍稀物种、特有物种和重要经济物种等进行分类排查登记，建立严格保护与利用制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f21cdff5701b_22 : Rule :=
  ⟨"市、县（区）人民政府有关部门", "市、县（区）人民政府有关部门", "", "对海岸带内的珍稀物种、特有物种和重要经济物种等进行分类排查登记，建立严格保护与利用制度", .duty⟩
theorem rule_f21cdff5701b_22 (e : Evidence) :
    review check_f21cdff5701b_22 e = outcome check_f21cdff5701b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f21cdff5701b_22.context = .yes ∧ e.party check_f21cdff5701b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f21cdff5701b_22.action = .yes ∧ qualification check_f21cdff5701b_22 e = .yes :=
  review_iff check_f21cdff5701b_22 e
example : tests check_f21cdff5701b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立与海岸带生态保护相关的海洋环境监测、海洋灾害观测监测体系，合理布局监测能力和资源，提高海洋环境污染及自然灾害预警处理能力；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f21cdff5701b_26 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立与海岸带生态保护相关的海洋环境监测、海洋灾害观测监测体系，合理布局监测能力和资源，提高海洋环境污染及自然灾害预警处理能力", .duty⟩
theorem rule_f21cdff5701b_26 (e : Evidence) :
    review check_f21cdff5701b_26 e = outcome check_f21cdff5701b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f21cdff5701b_26.context = .yes ∧ e.party check_f21cdff5701b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f21cdff5701b_26.action = .yes ∧ qualification check_f21cdff5701b_26 e = .yes :=
  review_iff check_f21cdff5701b_26 e
example : tests check_f21cdff5701b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第二十九条（节选）　供电企业计划停电，应当按照规定提前通知使用管理单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_292afea25931_29 : Rule :=
  ⟨"供电企业计划停电，", "本分句依上下文确定的适用主体", "", "按照规定提前通知使用管理单位", .duty⟩
theorem rule_292afea25931_29 (e : Evidence) :
    review check_292afea25931_29 e = outcome check_292afea25931_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_292afea25931_29.context = .yes ∧ e.party check_292afea25931_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_292afea25931_29.action = .yes ∧ qualification check_292afea25931_29 e = .yes :=
  review_iff check_292afea25931_29 e
example : tests check_292afea25931_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
