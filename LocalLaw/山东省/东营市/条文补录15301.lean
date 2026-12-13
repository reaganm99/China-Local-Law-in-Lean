import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当深化科技体制改革，完善对市场主体创新创业的扶持政策和激励措施，提高科技服务能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23826127f011_15 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "深化科技体制改革，完善对市场主体创新创业的扶持政策和激励措施，提高科技服务能力", .duty⟩
theorem rule_23826127f011_15 (e : Evidence) :
    review check_23826127f011_15 e = outcome check_23826127f011_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_23826127f011_15.context = .yes ∧ e.party check_23826127f011_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23826127f011_15.action = .yes ∧ qualification check_23826127f011_15 e = .yes :=
  review_iff check_23826127f011_15 e
example : tests check_23826127f011_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第二十三条（节选）　本市建立政务服务中心进驻事项负面清单制度，清单外各类政务服务事项应当纳入政务服务中心集中办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_23826127f011_23 : Rule :=
  ⟨"本市建立政务服务中心进驻事项负面清单制度", "清单外各类政务服务事项", "", "纳入政务服务中心集中办理", .duty⟩
theorem rule_23826127f011_23 (e : Evidence) :
    review check_23826127f011_23 e = outcome check_23826127f011_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_23826127f011_23.context = .yes ∧ e.party check_23826127f011_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23826127f011_23.action = .yes ∧ qualification check_23826127f011_23 e = .yes :=
  review_iff check_23826127f011_23 e
example : tests check_23826127f011_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十一条（节选）　第一款规定区域的经营管理者应当在显著位置设置醒目的标识，并劝阻、制止他人携犬进入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ef7b94ca5c5_21 : Rule :=
  ⟨"第一款规定区域的经营管理者", "本分句依上下文确定的适用主体", "", "在显著位置设置醒目的标识，并劝阻、制止他人携犬进入", .duty⟩
theorem rule_9ef7b94ca5c5_21 (e : Evidence) :
    review check_9ef7b94ca5c5_21 e = outcome check_9ef7b94ca5c5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ef7b94ca5c5_21.context = .yes ∧ e.party check_9ef7b94ca5c5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ef7b94ca5c5_21.action = .yes ∧ qualification check_9ef7b94ca5c5_21 e = .yes :=
  review_iff check_9ef7b94ca5c5_21 e
example : tests check_9ef7b94ca5c5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_797c8ad1598d_62 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_797c8ad1598d_62 (e : Evidence) :
    review check_797c8ad1598d_62 e = outcome check_797c8ad1598d_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_797c8ad1598d_62.context = .yes ∧ e.party check_797c8ad1598d_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_797c8ad1598d_62.action = .yes ∧ qualification check_797c8ad1598d_62 e = .yes :=
  review_iff check_797c8ad1598d_62 e
example : tests check_797c8ad1598d_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四十七条（节选）　有关部门应当依法及时受理并查处，处理决定及时反馈投诉举报人，并对投诉举报人的身份信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a91a1a6dd0d_47 : Rule :=
  ⟨"有关部门", "有关部门", "依法及时", "受理并查处，处理决定及时反馈投诉举报人，并对投诉举报人的身份信息予以保密", .duty⟩
theorem rule_4a91a1a6dd0d_47 (e : Evidence) :
    review check_4a91a1a6dd0d_47 e = outcome check_4a91a1a6dd0d_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a91a1a6dd0d_47.context = .yes ∧ e.party check_4a91a1a6dd0d_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a91a1a6dd0d_47.action = .yes ∧ qualification check_4a91a1a6dd0d_47 e = .yes :=
  review_iff check_4a91a1a6dd0d_47 e
example : tests check_4a91a1a6dd0d_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十一条（节选）　城镇水域水面、岸坡应当保持清洁，及时清除垃圾、动物尸体、藻类、油污等废弃物、污染物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d281de1720f_31 : Rule :=
  ⟨"城镇水域水面、岸坡", "本分句依上下文确定的适用主体", "", "保持清洁，及时清除垃圾、动物尸体、藻类、油污等废弃物、污染物", .duty⟩
theorem rule_3d281de1720f_31 (e : Evidence) :
    review check_3d281de1720f_31 e = outcome check_3d281de1720f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d281de1720f_31.context = .yes ∧ e.party check_3d281de1720f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d281de1720f_31.action = .yes ∧ qualification check_3d281de1720f_31 e = .yes :=
  review_iff check_3d281de1720f_31 e
example : tests check_3d281de1720f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第十条（节选）　编制海岸带保护规划应当保持滨海湿地、入海河口、沿海防护林及其他滨海独立生态环境单元的完整性，严格保护自然岸线，整治修复受损海岸带，合理布局涉海产业，拓展公众亲海空间，达到生态效益、经济效益、社会效益相统一。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1613ce2759a8_10 : Rule :=
  ⟨"编制海岸带保护规划", "编制海岸带保护规划", "", "保持滨海湿地、入海河口、沿海防护林及其他滨海独立生态环境单元的完整性，严格保护自然岸线，整治修复受损海岸带，合理布局涉海产业，拓展公众亲海空间，达到生态效益、经济效益、社会效益相统一", .duty⟩
theorem rule_1613ce2759a8_10 (e : Evidence) :
    review check_1613ce2759a8_10 e = outcome check_1613ce2759a8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1613ce2759a8_10.context = .yes ∧ e.party check_1613ce2759a8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1613ce2759a8_10.action = .yes ∧ qualification check_1613ce2759a8_10 e = .yes :=
  review_iff check_1613ce2759a8_10 e
example : tests check_1613ce2759a8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十一条（节选）　市、沿海县（区）人民政府应当划定海岸带范围内水产养殖限养区和养殖区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1613ce2759a8_21 : Rule :=
  ⟨"市、沿海县（区）人民政府", "市、沿海县（区）人民政府", "", "划定海岸带范围内水产养殖限养区和养殖区", .duty⟩
theorem rule_1613ce2759a8_21 (e : Evidence) :
    review check_1613ce2759a8_21 e = outcome check_1613ce2759a8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1613ce2759a8_21.context = .yes ∧ e.party check_1613ce2759a8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1613ce2759a8_21.action = .yes ∧ qualification check_1613ce2759a8_21 e = .yes :=
  review_iff check_1613ce2759a8_21 e
example : tests check_1613ce2759a8_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十三条（节选）　沿海农田、林地等施用农药应当严格执行国家农药安全使用的规定和标准，合理使用化肥和植物生长调节剂。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1613ce2759a8_23 : Rule :=
  ⟨"沿海农田、林地等施用农药", "本分句依上下文确定的适用主体", "", "严格执行国家农药安全使用的规定和标准，合理使用化肥和植物生长调节剂", .duty⟩
theorem rule_1613ce2759a8_23 (e : Evidence) :
    review check_1613ce2759a8_23 e = outcome check_1613ce2759a8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1613ce2759a8_23.context = .yes ∧ e.party check_1613ce2759a8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1613ce2759a8_23.action = .yes ∧ qualification check_1613ce2759a8_23 e = .yes :=
  review_iff check_1613ce2759a8_23 e
example : tests check_1613ce2759a8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第二十九条（节选）　沿海防护林应当以防风固沙林和防护性景观林为主，注重保护柽柳、刺槐、白蜡等耐盐树种和原生植被，形成多树种、多层次、生态效益良好的防护林体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1613ce2759a8_29 : Rule :=
  ⟨"沿海防护林", "本分句依上下文确定的适用主体", "", "以防风固沙林和防护性景观林为主，注重保护柽柳、刺槐、白蜡等耐盐树种和原生植被，形成多树种、多层次、生态效益良好的防护林体系", .duty⟩
theorem rule_1613ce2759a8_29 (e : Evidence) :
    review check_1613ce2759a8_29 e = outcome check_1613ce2759a8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1613ce2759a8_29.context = .yes ∧ e.party check_1613ce2759a8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1613ce2759a8_29.action = .yes ∧ qualification check_1613ce2759a8_29 e = .yes :=
  review_iff check_1613ce2759a8_29 e
example : tests check_1613ce2759a8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第七条（节选）　公安、民政、财政、信访、司法行政、人力资源和社会保障、市场监管、生态环境、应急管理、卫生健康、农业农村、自然资源和规划、住房和城乡建设管理等有关部门和单位应当按照各自职责做好网格化服务管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cec95c5852a0_7 : Rule :=
  ⟨"公安、民政、财政、信访、司法行政、人力资源和社会保障、市场监管、生态环境、应急管理、卫生健康、农业农村、自然资源和规划、住房和城乡建设管理等有关部门和单位", "公安、民政、财政、信访、司法行政、人力资源和社会保障、市场监管、生态环境、应急管理、卫生健康、农业农村、自然资源和规划、住房和城乡建设管理等有关部门和单位", "", "按照各自职责做好网格化服务管理工作", .duty⟩
theorem rule_cec95c5852a0_7 (e : Evidence) :
    review check_cec95c5852a0_7 e = outcome check_cec95c5852a0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec95c5852a0_7.context = .yes ∧ e.party check_cec95c5852a0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec95c5852a0_7.action = .yes ∧ qualification check_cec95c5852a0_7 e = .yes :=
  review_iff check_cec95c5852a0_7 e
example : tests check_cec95c5852a0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
