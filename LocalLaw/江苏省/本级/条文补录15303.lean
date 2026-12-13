import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第十一条（节选）　长江、太湖、淮河、京杭大运河、里下河湖荡、沿海滩涂等流域区域地方各级人民政府，应当采取措施加强湿地生态系统生物多样性保护，修复水系、岸线和水体环境，恢复自然河流、自然滩地、洪泛滩地、滨海湿地和滨岸植被带的生态环境，打通生态廊道，构建生态安全屏障，保护和恢复物种栖息地，提升湿地生态系统质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_022ee3b00685_11 : Rule :=
  ⟨"长江、太湖、淮河、京杭大运河、里下河湖荡、沿海滩涂等流域区域地方各级人民政府，", "本分句依上下文确定的适用主体", "", "采取措施加强湿地生态系统生物多样性保护，修复水系、岸线和水体环境，恢复自然河流、自然滩地、洪泛滩地、滨海湿地和滨岸植被带的生态环境，打通生态廊道，构建生态安全屏障，保护和恢复物种栖息地，提升湿地生态系统质量", .duty⟩
theorem rule_022ee3b00685_11 (e : Evidence) :
    review check_022ee3b00685_11 e = outcome check_022ee3b00685_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_022ee3b00685_11.context = .yes ∧ e.party check_022ee3b00685_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_022ee3b00685_11.action = .yes ∧ qualification check_022ee3b00685_11 e = .yes :=
  review_iff check_022ee3b00685_11 e
example : tests check_022ee3b00685_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第十二条（节选）　老山山脉、宁镇山脉、茅山山脉、宜溧山脉、云台山脉等低山丘陵区域地方各级人民政府，应当采取措施加强森林生态系统生物多样性保护，落实天然林全面保护制度，采取林分改造、森林抚育等措施提高公益林生态保护功能，保护、恢复野生动植物重要物种和重要栖息地，提升森林生态系统质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_022ee3b00685_12 : Rule :=
  ⟨"老山山脉、宁镇山脉、茅山山脉、宜溧山脉、云台山脉等低山丘陵区域地方各级人民政府，", "本分句依上下文确定的适用主体", "", "采取措施加强森林生态系统生物多样性保护，落实天然林全面保护制度，采取林分改造、森林抚育等措施提高公益林生态保护功能，保护、恢复野生动植物重要物种和重要栖息地，提升森林生态系统质量", .duty⟩
theorem rule_022ee3b00685_12 (e : Evidence) :
    review check_022ee3b00685_12 e = outcome check_022ee3b00685_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_022ee3b00685_12.context = .yes ∧ e.party check_022ee3b00685_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_022ee3b00685_12.action = .yes ∧ qualification check_022ee3b00685_12 e = .yes :=
  review_iff check_022ee3b00685_12 e
example : tests check_022ee3b00685_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第十三条（节选）　沿海地方各级人民政府应当采取措施加强海洋生态系统生物多样性保护，依法组织实施本级政府管辖海域的海洋生态环境保护、开发利用、修复等工作，结合本地区海洋自然环境的状况和特点加强海岸线分类保护与利用，发展生态渔业，开展海洋生态灾害预防、治理，保护和修复入海河口、海湾、海岛、牡蛎礁等生态系统，提升海洋生态系统质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_022ee3b00685_13 : Rule :=
  ⟨"沿海地方各级人民政府", "沿海地方各级人民政府", "", "采取措施加强海洋生态系统生物多样性保护，依法组织实施本级政府管辖海域的海洋生态环境保护、开发利用、修复等工作，结合本地区海洋自然环境的状况和特点加强海岸线分类保护与利用，发展生态渔业，开展海洋生态灾害预防、治理，保护和修复入海河口、海湾、海岛、牡蛎礁等生态系统，提升海洋生态系统质量", .duty⟩
theorem rule_022ee3b00685_13 (e : Evidence) :
    review check_022ee3b00685_13 e = outcome check_022ee3b00685_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_022ee3b00685_13.context = .yes ∧ e.party check_022ee3b00685_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_022ee3b00685_13.action = .yes ∧ qualification check_022ee3b00685_13 e = .yes :=
  review_iff check_022ee3b00685_13 e
example : tests check_022ee3b00685_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十三条（节选）　农业农村、林业、生态环境等部门应当按照职责分工重点支持对银缕梅、宝华玉兰、秤锤树等珍贵、濒危维管植物资源，丹顶鹤、麋鹿等珍贵、濒危陆生脊椎动物资源，中华虎凤蝶、拉步甲等珍贵、濒危陆生昆虫资源，长江江豚等珍贵、濒危水生生物资源的保护和科学研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_022ee3b00685_23 : Rule :=
  ⟨"农业农村、林业、生态环境等部门", "农业农村、林业、生态环境等部门", "", "按照职责分工重点支持对银缕梅、宝华玉兰、秤锤树等珍贵、濒危维管植物资源，丹顶鹤、麋鹿等珍贵、濒危陆生脊椎动物资源，中华虎凤蝶、拉步甲等珍贵、濒危陆生昆虫资源，长江江豚等珍贵、濒危水生生物资源的保护和科学研究", .duty⟩
theorem rule_022ee3b00685_23 (e : Evidence) :
    review check_022ee3b00685_23 e = outcome check_022ee3b00685_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_022ee3b00685_23.context = .yes ∧ e.party check_022ee3b00685_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_022ee3b00685_23.action = .yes ∧ qualification check_022ee3b00685_23 e = .yes :=
  review_iff check_022ee3b00685_23 e
example : tests check_022ee3b00685_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十六条（节选）　县级以上地方人民政府应当组织、协调和督促农业农村、自然资源、生态环境、住房城乡建设（园林）、交通运输、水行政、林业、海事、海关等部门和单位依法履行外来入侵物种防控管理职责，加强对外来入侵物种的调查、监测、预警、控制、评估、清除以及生态修复等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_022ee3b00685_26 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "组织、协调和督促农业农村、自然资源、生态环境、住房城乡建设（园林）、交通运输、水行政、林业、海事、海关等部门和单位依法履行外来入侵物种防控管理职责，加强对外来入侵物种的调查、监测、预警、控制、评估、清除以及生态修复等工作", .duty⟩
theorem rule_022ee3b00685_26 (e : Evidence) :
    review check_022ee3b00685_26 e = outcome check_022ee3b00685_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_022ee3b00685_26.context = .yes ∧ e.party check_022ee3b00685_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_022ee3b00685_26.action = .yes ∧ qualification check_022ee3b00685_26 e = .yes :=
  review_iff check_022ee3b00685_26 e
example : tests check_022ee3b00685_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第三十六条（节选）　在电力线路保护区内，已有的经过修剪的植物经自然生长后可能危及电力设施安全的，所有人或者管理人应当及时修剪。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f19cabe5c762_36 : Rule :=
  ⟨"在电力线路保护区内，已有的经过修剪的植物经自然生长后可能危及电力设施安全的", "所有人或者管理人", "", "及时修剪", .duty⟩
theorem rule_f19cabe5c762_36 (e : Evidence) :
    review check_f19cabe5c762_36 e = outcome check_f19cabe5c762_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f19cabe5c762_36.context = .yes ∧ e.party check_f19cabe5c762_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f19cabe5c762_36.action = .yes ∧ qualification check_f19cabe5c762_36 e = .yes :=
  review_iff check_f19cabe5c762_36 e
example : tests check_f19cabe5c762_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第四十二条（节选）　商业秘密的获取、披露、使用应当遵守法律、行政法规和商业道德。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62f02681b3e1_42 : Rule :=
  ⟨"商业秘密的获取、披露、使用", "商业秘密的获取、披露、使用", "", "遵守法律、行政法规和商业道德", .duty⟩
theorem rule_62f02681b3e1_42 (e : Evidence) :
    review check_62f02681b3e1_42 e = outcome check_62f02681b3e1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f02681b3e1_42.context = .yes ∧ e.party check_62f02681b3e1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f02681b3e1_42.action = .yes ∧ qualification check_62f02681b3e1_42 e = .yes :=
  review_iff check_62f02681b3e1_42 e
example : tests check_62f02681b3e1_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第八条（节选）　征缴社会保险费和经办社会保险业务所需经费列入部门预算，由财政拨付，不得从社会保险费中支取。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5503d16dbad6_8 : Rule :=
  ⟨"征缴社会保险费和经办社会保险业务所需经费列入部门预算，由财政拨付，", "本分句依上下文确定的适用主体", "", "从社会保险费中支取", .ban⟩
theorem rule_5503d16dbad6_8 (e : Evidence) :
    review check_5503d16dbad6_8 e = outcome check_5503d16dbad6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5503d16dbad6_8.context = .yes ∧ e.party check_5503d16dbad6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5503d16dbad6_8.action = .yes ∧ qualification check_5503d16dbad6_8 e = .yes :=
  review_iff check_5503d16dbad6_8 e
example : tests check_5503d16dbad6_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第六条（节选）　企业事业单位的主管部门应当加强对本系统社会治安综合治理工作的指导、检查和督促。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_04dab6aed38c_6 : Rule :=
  ⟨"企业事业单位的主管部门", "企业事业单位的主管部门", "", "加强对本系统社会治安综合治理工作的指导、检查和督促", .duty⟩
theorem rule_04dab6aed38c_6 (e : Evidence) :
    review check_04dab6aed38c_6 e = outcome check_04dab6aed38c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_04dab6aed38c_6.context = .yes ∧ e.party check_04dab6aed38c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04dab6aed38c_6.action = .yes ∧ qualification check_04dab6aed38c_6 e = .yes :=
  review_iff check_04dab6aed38c_6 e
example : tests check_04dab6aed38c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十九条（节选）　车站、机场、码头、地铁、公园、游览中心、宾馆、商场、银行、医院、影剧院等公共场所经营管理单位，应当利用宣传栏、信息橱窗、电子视频等载体开展社会科学普及活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7c737ddaa256_19 : Rule :=
  ⟨"车站、机场、码头、地铁、公园、游览中心、宾馆、商场、银行、医院、影剧院等公共场所经营管理单位，", "本分句依上下文确定的适用主体", "", "利用宣传栏、信息橱窗、电子视频等载体开展社会科学普及活动", .duty⟩
theorem rule_7c737ddaa256_19 (e : Evidence) :
    review check_7c737ddaa256_19 e = outcome check_7c737ddaa256_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c737ddaa256_19.context = .yes ∧ e.party check_7c737ddaa256_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c737ddaa256_19.action = .yes ∧ qualification check_7c737ddaa256_19 e = .yes :=
  review_iff check_7c737ddaa256_19 e
example : tests check_7c737ddaa256_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十三条（节选）　对被裁定撤销缓刑、假释，被决定收监执行，或者死亡的社区矫正对象，社区矫正机构应当依法办理社区矫正终止手续，并书面通知社区矫正决定机关和所在地的人民检察院、公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6691669b07e_33 : Rule :=
  ⟨"对被裁定撤销缓刑、假释，被决定收监执行，或者死亡的社区矫正对象", "社区矫正机构", "依法", "办理社区矫正终止手续，并书面通知社区矫正决定机关和所在地的人民检察院、公安机关", .duty⟩
theorem rule_a6691669b07e_33 (e : Evidence) :
    review check_a6691669b07e_33 e = outcome check_a6691669b07e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6691669b07e_33.context = .yes ∧ e.party check_a6691669b07e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6691669b07e_33.action = .yes ∧ qualification check_a6691669b07e_33 e = .yes :=
  review_iff check_a6691669b07e_33 e
example : tests check_a6691669b07e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第五十四条（节选）　对社区矫正机构工作人员、社区矫正专职社会工作者等人员追究责任，应当根据其行为的危害程度、造成的后果以及因果关系、责任大小予以确定，实事求是，过罚相当。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6691669b07e_54 : Rule :=
  ⟨"对社区矫正机构工作人员、社区矫正专职社会工作者等人员追究责任，", "本分句依上下文确定的适用主体", "", "根据其行为的危害程度、造成的后果以及因果关系、责任大小予以确定，实事求是，过罚相当", .duty⟩
theorem rule_a6691669b07e_54 (e : Evidence) :
    review check_a6691669b07e_54 e = outcome check_a6691669b07e_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6691669b07e_54.context = .yes ∧ e.party check_a6691669b07e_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6691669b07e_54.action = .yes ∧ qualification check_a6691669b07e_54 e = .yes :=
  review_iff check_a6691669b07e_54 e
example : tests check_a6691669b07e_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第八条（节选）　地方各级人民政府和有关部门应当建立举报奖励制度，对举报有功的单位和个人予以表彰及奖励，对举报人的身份信息予以保密，保护举报人的人身安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3534dd3b7ce_8 : Rule :=
  ⟨"地方各级人民政府和有关部门", "地方各级人民政府和有关部门", "", "建立举报奖励制度，对举报有功的单位和个人予以表彰及奖励，对举报人的身份信息予以保密，保护举报人的人身安全", .duty⟩
theorem rule_e3534dd3b7ce_8 (e : Evidence) :
    review check_e3534dd3b7ce_8 e = outcome check_e3534dd3b7ce_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3534dd3b7ce_8.context = .yes ∧ e.party check_e3534dd3b7ce_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3534dd3b7ce_8.action = .yes ∧ qualification check_e3534dd3b7ce_8 e = .yes :=
  review_iff check_e3534dd3b7ce_8 e
example : tests check_e3534dd3b7ce_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十七条（节选）　引种其他省、自治区、直辖市审定的农作物品种和林木良种到本省同一适宜生态区的地域的，引种者应当报省人民政府农业、林业主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29db3561825c_17 : Rule :=
  ⟨"引种其他省、自治区、直辖市审定的农作物品种和林木良种到本省同一适宜生态区的地域的，引种者", "本分句依上下文确定的适用主体", "", "报省人民政府农业、林业主管部门备案", .duty⟩
theorem rule_29db3561825c_17 (e : Evidence) :
    review check_29db3561825c_17 e = outcome check_29db3561825c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_29db3561825c_17.context = .yes ∧ e.party check_29db3561825c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29db3561825c_17.action = .yes ∧ qualification check_29db3561825c_17 e = .yes :=
  review_iff check_29db3561825c_17 e
example : tests check_29db3561825c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第十三条（节选）　省自然科学基金可以与地方或者创新型领军企业等社会力量共同实施重大基础研究项目，依托基础研究平台开展科学前沿问题研究。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ee820d50066_13 : Rule :=
  ⟨"省自然科学基金", "本分句依上下文确定的适用主体", "", "与地方或者创新型领军企业等社会力量共同实施重大基础研究项目，依托基础研究平台开展科学前沿问题研究", .choice⟩
theorem rule_1ee820d50066_13 (e : Evidence) :
    review check_1ee820d50066_13 e = outcome check_1ee820d50066_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ee820d50066_13.context = .yes ∧ e.party check_1ee820d50066_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ee820d50066_13.action = .yes ∧ qualification check_1ee820d50066_13 e = .yes :=
  review_iff check_1ee820d50066_13 e
example : tests check_1ee820d50066_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第十八条（节选）　正常储存年限内的粮食，在出库前应当由粮食储存企业自行或者委托粮食质量安全检验机构进行质量安全检验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41ab8e815aa6_18 : Rule :=
  ⟨"正常储存年限内的粮食，在出库前", "本分句依上下文确定的适用主体", "", "由粮食储存企业自行或者委托粮食质量安全检验机构进行质量安全检验", .duty⟩
theorem rule_41ab8e815aa6_18 (e : Evidence) :
    review check_41ab8e815aa6_18 e = outcome check_41ab8e815aa6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ab8e815aa6_18.context = .yes ∧ e.party check_41ab8e815aa6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ab8e815aa6_18.action = .yes ∧ qualification check_41ab8e815aa6_18 e = .yes :=
  review_iff check_41ab8e815aa6_18 e
example : tests check_41ab8e815aa6_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第三十一条（节选）　医疗机构不得因就诊者是精神障碍患者，推诿或者拒绝为其治疗属于本医疗机构诊疗范围的其他疾病。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac36e71ba5c1_31 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "因就诊者是精神障碍患者，推诿或者拒绝为其治疗属于本医疗机构诊疗范围的其他疾病", .ban⟩
theorem rule_ac36e71ba5c1_31 (e : Evidence) :
    review check_ac36e71ba5c1_31 e = outcome check_ac36e71ba5c1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac36e71ba5c1_31.context = .yes ∧ e.party check_ac36e71ba5c1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac36e71ba5c1_31.action = .yes ∧ qualification check_ac36e71ba5c1_31 e = .yes :=
  review_iff check_ac36e71ba5c1_31 e
example : tests check_ac36e71ba5c1_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五十九条（节选）　精神障碍患者的监护人怠于履行监护职责的，卫生健康、民政、公安、残疾人联合会等部门和单位以及乡镇人民政府、街道办事处、村民委员会、居民委员会应当对其进行批评教育，督促其履行监护职责；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ac36e71ba5c1_59 : Rule :=
  ⟨"精神障碍患者的监护人怠于履行监护职责的", "卫生健康、民政、公安、残疾人联合会等部门和单位以及乡镇人民政府、街道办事处、村民委员会、居民委员会", "", "对其进行批评教育，督促其履行监护职责", .duty⟩
theorem rule_ac36e71ba5c1_59 (e : Evidence) :
    review check_ac36e71ba5c1_59 e = outcome check_ac36e71ba5c1_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac36e71ba5c1_59.context = .yes ∧ e.party check_ac36e71ba5c1_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac36e71ba5c1_59.action = .yes ∧ qualification check_ac36e71ba5c1_59 e = .yes :=
  review_iff check_ac36e71ba5c1_59 e
example : tests check_ac36e71ba5c1_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第三十九条（节选）　县级以上地方红十字会接受境内外援助或者捐赠用于救助和公益事业的物资、设备，公安、海关、税务、铁路、民航、邮政等部门应当按照国家规定优先办理有关手续、减免相关税费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b65dfe32da79_39 : Rule :=
  ⟨"县级以上地方红十字会接受境内外援助或者捐赠用于救助和公益事业的物资、设备", "公安、海关、税务、铁路、民航、邮政等部门", "", "按照国家规定优先办理有关手续、减免相关税费", .duty⟩
theorem rule_b65dfe32da79_39 (e : Evidence) :
    review check_b65dfe32da79_39 e = outcome check_b65dfe32da79_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b65dfe32da79_39.context = .yes ∧ e.party check_b65dfe32da79_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b65dfe32da79_39.action = .yes ∧ qualification check_b65dfe32da79_39 e = .yes :=
  review_iff check_b65dfe32da79_39 e
example : tests check_b65dfe32da79_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第八条（节选）　学校与企业开展合作，应当平等协商、签订合作协议，明确合作的目标任务、内容形式、权利义务、合作期限等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b90049f13c7_8 : Rule :=
  ⟨"学校与企业开展合作，", "本分句依上下文确定的适用主体", "", "平等协商、签订合作协议，明确合作的目标任务、内容形式、权利义务、合作期限等事项", .duty⟩
theorem rule_0b90049f13c7_8 (e : Evidence) :
    review check_0b90049f13c7_8 e = outcome check_0b90049f13c7_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b90049f13c7_8.context = .yes ∧ e.party check_0b90049f13c7_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b90049f13c7_8.action = .yes ∧ qualification check_0b90049f13c7_8 e = .yes :=
  review_iff check_0b90049f13c7_8 e
example : tests check_0b90049f13c7_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第十四条（节选）　依法对投资项目负有备案、核准、审批权限的部门应当与卫生健康部门共同建立项目信息共享机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8722aaca1a0_14 : Rule :=
  ⟨"依法对投资项目负有备案、核准、审批权限的部门", "依法对投资项目负有备案、核准、审批权限的部门", "", "与卫生健康部门共同建立项目信息共享机制", .duty⟩
theorem rule_c8722aaca1a0_14 (e : Evidence) :
    review check_c8722aaca1a0_14 e = outcome check_c8722aaca1a0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8722aaca1a0_14.context = .yes ∧ e.party check_c8722aaca1a0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8722aaca1a0_14.action = .yes ∧ qualification check_c8722aaca1a0_14 e = .yes :=
  review_iff check_c8722aaca1a0_14 e
example : tests check_c8722aaca1a0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第十八条（节选）　用人单位应当对接触放射线的工作人员定期开展个人剂量监测，建立并终生保存个人剂量监测档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8722aaca1a0_18 : Rule :=
  ⟨"用人单位", "用人单位", "", "对接触放射线的工作人员定期开展个人剂量监测，建立并终生保存个人剂量监测档案", .duty⟩
theorem rule_c8722aaca1a0_18 (e : Evidence) :
    review check_c8722aaca1a0_18 e = outcome check_c8722aaca1a0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8722aaca1a0_18.context = .yes ∧ e.party check_c8722aaca1a0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8722aaca1a0_18.action = .yes ∧ qualification check_c8722aaca1a0_18 e = .yes :=
  review_iff check_c8722aaca1a0_18 e
example : tests check_c8722aaca1a0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第二十九条（节选）　用人单位已经不存在或者无法确定劳动关系的职业病病人，可以按照规定向医疗保障、民政等部门申请医疗救助和生活等方面的救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8722aaca1a0_29 : Rule :=
  ⟨"用人单位已经不存在或者无法确定劳动关系的职业病病人，", "本分句依上下文确定的适用主体", "", "按照规定向医疗保障、民政等部门申请医疗救助和生活等方面的救助", .choice⟩
theorem rule_c8722aaca1a0_29 (e : Evidence) :
    review check_c8722aaca1a0_29 e = outcome check_c8722aaca1a0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8722aaca1a0_29.context = .yes ∧ e.party check_c8722aaca1a0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8722aaca1a0_29.action = .yes ∧ qualification check_c8722aaca1a0_29 e = .yes :=
  review_iff check_c8722aaca1a0_29 e
example : tests check_c8722aaca1a0_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第五条（节选）　工会、共青团、妇联以及红十字会等团体和组织应当结合自身职责，参与艾滋病防治工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bad29c58b597_5 : Rule :=
  ⟨"工会、共青团、妇联以及红十字会等团体和组织", "工会、共青团、妇联以及红十字会等团体和组织", "", "结合自身职责，参与艾滋病防治工作", .duty⟩
theorem rule_bad29c58b597_5 (e : Evidence) :
    review check_bad29c58b597_5 e = outcome check_bad29c58b597_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bad29c58b597_5.context = .yes ∧ e.party check_bad29c58b597_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bad29c58b597_5.action = .yes ∧ qualification check_bad29c58b597_5 e = .yes :=
  review_iff check_bad29c58b597_5 e
example : tests check_bad29c58b597_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第十三条（节选）　卫生行政部门应当向社会公开本地免费艾滋病咨询检测机构的地点以及联系方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bad29c58b597_13 : Rule :=
  ⟨"卫生行政部门", "卫生行政部门", "", "向社会公开本地免费艾滋病咨询检测机构的地点以及联系方式", .duty⟩
theorem rule_bad29c58b597_13 (e : Evidence) :
    review check_bad29c58b597_13 e = outcome check_bad29c58b597_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bad29c58b597_13.context = .yes ∧ e.party check_bad29c58b597_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bad29c58b597_13.action = .yes ∧ qualification check_bad29c58b597_13 e = .yes :=
  review_iff check_bad29c58b597_13 e
example : tests check_bad29c58b597_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第三十六条（节选）　行政机关依职权作出减损当事人合法权益或者增加当事人义务的行政行为，应当事前告知当事人拟作出的行政行为的主要内容、理由和依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9058c6e11002_36 : Rule :=
  ⟨"行政机关依职权作出减损当事人合法权益或者增加当事人义务的行政行为，", "本分句依上下文确定的适用主体", "", "事前告知当事人拟作出的行政行为的主要内容、理由和依据", .duty⟩
theorem rule_9058c6e11002_36 (e : Evidence) :
    review check_9058c6e11002_36 e = outcome check_9058c6e11002_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9058c6e11002_36.context = .yes ∧ e.party check_9058c6e11002_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9058c6e11002_36.action = .yes ∧ qualification check_9058c6e11002_36 e = .yes :=
  review_iff check_9058c6e11002_36 e
example : tests check_9058c6e11002_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十八条（节选）　行政机关作出重大行政决策，应当向社会公布；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9058c6e11002_78 : Rule :=
  ⟨"行政机关作出重大行政决策，", "本分句依上下文确定的适用主体", "", "向社会公布", .duty⟩
theorem rule_9058c6e11002_78 (e : Evidence) :
    review check_9058c6e11002_78 e = outcome check_9058c6e11002_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_9058c6e11002_78.context = .yes ∧ e.party check_9058c6e11002_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9058c6e11002_78.action = .yes ∧ qualification check_9058c6e11002_78 e = .yes :=
  review_iff check_9058c6e11002_78 e
example : tests check_9058c6e11002_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零三条（节选）　行政机关的行政检查事项清单，应当符合国家关于加快推进全国一体化在线政务服务平台建设和“互联网＋监管”建设有关要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9058c6e11002_103 : Rule :=
  ⟨"行政机关的行政检查事项清单，", "本分句依上下文确定的适用主体", "", "符合国家关于加快推进全国一体化在线政务服务平台建设和“互联网＋监管”建设有关要求", .duty⟩
theorem rule_9058c6e11002_103 (e : Evidence) :
    review check_9058c6e11002_103 e = outcome check_9058c6e11002_103.mode true ↔ e.sameEvent = true ∧
    e.applies check_9058c6e11002_103.context = .yes ∧ e.party check_9058c6e11002_103.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9058c6e11002_103.action = .yes ∧ qualification check_9058c6e11002_103 e = .yes :=
  review_iff check_9058c6e11002_103 e
example : tests check_9058c6e11002_103 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第七条（节选）　财政部门、有关部门开展财会监督，应当加强与纪律监督、监察监督、巡视巡察监督的协调，与人大监督、民主监督的协同，与行政监督、司法监督、审计监督、统计监督的联动，畅通群众监督和舆论监督渠道，形成监督合力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f7a9ca15ba2_7 : Rule :=
  ⟨"财政部门、有关部门开展财会监督，", "本分句依上下文确定的适用主体", "", "加强与纪律监督、监察监督、巡视巡察监督的协调，与人大监督、民主监督的协同，与行政监督、司法监督、审计监督、统计监督的联动，畅通群众监督和舆论监督渠道，形成监督合力", .duty⟩
theorem rule_4f7a9ca15ba2_7 (e : Evidence) :
    review check_4f7a9ca15ba2_7 e = outcome check_4f7a9ca15ba2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7a9ca15ba2_7.context = .yes ∧ e.party check_4f7a9ca15ba2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7a9ca15ba2_7.action = .yes ∧ qualification check_4f7a9ca15ba2_7 e = .yes :=
  review_iff check_4f7a9ca15ba2_7 e
example : tests check_4f7a9ca15ba2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第四十条（节选）　教育、人力资源社会保障、工业和信息化等部门应当在资金扶持、项目合作、培养计划等方面给予支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07f71b14e6f5_40 : Rule :=
  ⟨"教育、人力资源社会保障、工业和信息化等部门", "教育、人力资源社会保障、工业和信息化等部门", "", "在资金扶持、项目合作、培养计划等方面给予支持", .duty⟩
theorem rule_07f71b14e6f5_40 (e : Evidence) :
    review check_07f71b14e6f5_40 e = outcome check_07f71b14e6f5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_07f71b14e6f5_40.context = .yes ∧ e.party check_07f71b14e6f5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07f71b14e6f5_40.action = .yes ∧ qualification check_07f71b14e6f5_40 e = .yes :=
  review_iff check_07f71b14e6f5_40 e
example : tests check_07f71b14e6f5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第七条（节选）　新建、改建、扩建可能产生电离辐射污染的建设项目应当依法进行生态环境影响评价，生态环境影响报告书、生态环境影响报告表报有审批权的生态环境主管部门审批，生态环境影响登记表报所在地生态环境主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2882868ba6d_7 : Rule :=
  ⟨"新建、改建、扩建可能产生电离辐射污染的建设项目", "新建、改建、扩建可能产生电离辐射污染的建设项目", "依法", "进行生态环境影响评价，生态环境影响报告书、生态环境影响报告表报有审批权的生态环境主管部门审批，生态环境影响登记表报所在地生态环境主管部门备案", .duty⟩
theorem rule_b2882868ba6d_7 (e : Evidence) :
    review check_b2882868ba6d_7 e = outcome check_b2882868ba6d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_7.context = .yes ∧ e.party check_b2882868ba6d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_7.action = .yes ∧ qualification check_b2882868ba6d_7 e = .yes :=
  review_iff check_b2882868ba6d_7 e
example : tests check_b2882868ba6d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第十七条（节选）　退役前，有关单位应当编制退役生态环境影响报告书、生态环境影响报告表或者填报生态环境影响登记表，生态环境影响报告书、生态环境影响报告表报有审批权的生态环境主管部门审批，生态环境影响登记表报所在地生态环境主管部门备案，自行验收后方为完成退役。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2882868ba6d_17 : Rule :=
  ⟨"退役前", "有关单位", "", "编制退役生态环境影响报告书、生态环境影响报告表或者填报生态环境影响登记表，生态环境影响报告书、生态环境影响报告表报有审批权的生态环境主管部门审批，生态环境影响登记表报所在地生态环境主管部门备案，自行验收后方为完成退役", .duty⟩
theorem rule_b2882868ba6d_17 (e : Evidence) :
    review check_b2882868ba6d_17 e = outcome check_b2882868ba6d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_17.context = .yes ∧ e.party check_b2882868ba6d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_17.action = .yes ∧ qualification check_b2882868ba6d_17 e = .yes :=
  review_iff check_b2882868ba6d_17 e
example : tests check_b2882868ba6d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十二条（节选）　销售者不得销售无检测报告的产品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2882868ba6d_22 : Rule :=
  ⟨"销售者", "本分句依上下文确定的适用主体", "", "销售无检测报告的产品", .ban⟩
theorem rule_b2882868ba6d_22 (e : Evidence) :
    review check_b2882868ba6d_22 e = outcome check_b2882868ba6d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_22.context = .yes ∧ e.party check_b2882868ba6d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_22.action = .yes ∧ qualification check_b2882868ba6d_22 e = .yes :=
  review_iff check_b2882868ba6d_22 e
example : tests check_b2882868ba6d_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十六条（节选）　发生辐射事故的，应当立即启动事故应急方案，采取必要防范措施，并在事故发生后一小时内向公安机关、卫生健康主管部门和生态环境主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2882868ba6d_26 : Rule :=
  ⟨"发生辐射事故的，", "本分句依上下文确定的适用主体", "立即", "启动事故应急方案，采取必要防范措施，并在事故发生后一小时内向公安机关、卫生健康主管部门和生态环境主管部门报告", .duty⟩
theorem rule_b2882868ba6d_26 (e : Evidence) :
    review check_b2882868ba6d_26 e = outcome check_b2882868ba6d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_26.context = .yes ∧ e.party check_b2882868ba6d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_26.action = .yes ∧ qualification check_b2882868ba6d_26 e = .yes :=
  review_iff check_b2882868ba6d_26 e
example : tests check_b2882868ba6d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第二十八条（节选）　新建、改建、扩建可能产生电磁辐射污染的建设项目，工业、科研、医疗等活动中使用电磁辐射设施、设备，应当依法进行生态环境影响评价，生态环境影响报告书、生态环境影响报告表报有审批权的生态环境主管部门审批，生态环境影响登记表报所在地生态环境主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2882868ba6d_28 : Rule :=
  ⟨"新建、改建、扩建可能产生电磁辐射污染的建设项目，工业、科研、医疗等活动中使用电磁辐射设施、设备，", "本分句依上下文确定的适用主体", "依法", "进行生态环境影响评价，生态环境影响报告书、生态环境影响报告表报有审批权的生态环境主管部门审批，生态环境影响登记表报所在地生态环境主管部门备案", .duty⟩
theorem rule_b2882868ba6d_28 (e : Evidence) :
    review check_b2882868ba6d_28 e = outcome check_b2882868ba6d_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_28.context = .yes ∧ e.party check_b2882868ba6d_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_28.action = .yes ∧ qualification check_b2882868ba6d_28 e = .yes :=
  review_iff check_b2882868ba6d_28 e
example : tests check_b2882868ba6d_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第三十三条（节选）　在工业、科研、医疗等活动中使用电磁辐射设施、设备的单位，应当采取有效的漏能控制措施和屏蔽措施，定期评估电磁辐射设施、设备的防护性能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2882868ba6d_33 : Rule :=
  ⟨"在工业、科研、医疗等活动中使用电磁辐射设施、设备的单位，", "本分句依上下文确定的适用主体", "", "采取有效的漏能控制措施和屏蔽措施，定期评估电磁辐射设施、设备的防护性能", .duty⟩
theorem rule_b2882868ba6d_33 (e : Evidence) :
    review check_b2882868ba6d_33 e = outcome check_b2882868ba6d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2882868ba6d_33.context = .yes ∧ e.party check_b2882868ba6d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2882868ba6d_33.action = .yes ∧ qualification check_b2882868ba6d_33 e = .yes :=
  review_iff check_b2882868ba6d_33 e
example : tests check_b2882868ba6d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十三条（节选）　因工程建设需要占用、挖掘道路，或者跨越、穿越道路架设、增设管线设施，应当事先征得道路主管部门的同意；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea992f929534_43 : Rule :=
  ⟨"因工程建设需要占用、挖掘道路，或者跨越、穿越道路架设、增设管线设施，", "本分句依上下文确定的适用主体", "事先", "征得道路主管部门的同意", .duty⟩
theorem rule_ea992f929534_43 (e : Evidence) :
    review check_ea992f929534_43 e = outcome check_ea992f929534_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea992f929534_43.context = .yes ∧ e.party check_ea992f929534_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea992f929534_43.action = .yes ∧ qualification check_ea992f929534_43 e = .yes :=
  review_iff check_ea992f929534_43 e
example : tests check_ea992f929534_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六十七条（节选）　发生道路交通事故，仅造成轻微财产损失，并且基本事实清楚的，当事人应当先撤离现场再进行协商处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea992f929534_67 : Rule :=
  ⟨"发生道路交通事故，仅造成轻微财产损失，并且基本事实清楚的", "当事人", "", "先撤离现场再进行协商处理", .duty⟩
theorem rule_ea992f929534_67 (e : Evidence) :
    review check_ea992f929534_67 e = outcome check_ea992f929534_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea992f929534_67.context = .yes ∧ e.party check_ea992f929534_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea992f929534_67.action = .yes ∧ qualification check_ea992f929534_67 e = .yes :=
  review_iff check_ea992f929534_67 e
example : tests check_ea992f929534_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第十四条（节选）　从事道路运输的驾驶人员以及从事危险货物运输的装卸管理人员、押运人员，应当符合国家规定的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11c787d5efb1_14 : Rule :=
  ⟨"从事道路运输的驾驶人员以及从事危险货物运输的装卸管理人员、押运人员，", "本分句依上下文确定的适用主体", "", "符合国家规定的条件", .duty⟩
theorem rule_11c787d5efb1_14 (e : Evidence) :
    review check_11c787d5efb1_14 e = outcome check_11c787d5efb1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_11c787d5efb1_14.context = .yes ∧ e.party check_11c787d5efb1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11c787d5efb1_14.action = .yes ∧ qualification check_11c787d5efb1_14 e = .yes :=
  review_iff check_11c787d5efb1_14 e
example : tests check_11c787d5efb1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十九条（节选）　危险货物装货人应当建立健全危险货物充装或者装载查验、记录制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11c787d5efb1_59 : Rule :=
  ⟨"危险货物装货人", "本分句依上下文确定的适用主体", "", "建立健全危险货物充装或者装载查验、记录制度", .duty⟩
theorem rule_11c787d5efb1_59 (e : Evidence) :
    review check_11c787d5efb1_59 e = outcome check_11c787d5efb1_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_11c787d5efb1_59.context = .yes ∧ e.party check_11c787d5efb1_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11c787d5efb1_59.action = .yes ∧ qualification check_11c787d5efb1_59 e = .yes :=
  review_iff check_11c787d5efb1_59 e
example : tests check_11c787d5efb1_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第四十八条（节选）　为应对突发事件，县级以上地方人民政府和邮政管理部门可以调集和征用邮政企业、快递企业的人员、物资、车辆、场地和相关设备，并按照规定给予补偿。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bfbcb0f3f29_48 : Rule :=
  ⟨"为应对突发事件", "县级以上地方人民政府和邮政管理部门", "", "调集和征用邮政企业、快递企业的人员、物资、车辆、场地和相关设备，并按照规定给予补偿", .choice⟩
theorem rule_9bfbcb0f3f29_48 (e : Evidence) :
    review check_9bfbcb0f3f29_48 e = outcome check_9bfbcb0f3f29_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bfbcb0f3f29_48.context = .yes ∧ e.party check_9bfbcb0f3f29_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bfbcb0f3f29_48.action = .yes ∧ qualification check_9bfbcb0f3f29_48 e = .yes :=
  review_iff check_9bfbcb0f3f29_48 e
example : tests check_9bfbcb0f3f29_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第五十二条（节选）　邮政企业、快递企业、集邮票品集中交易市场开办者以及邮政行业的其他相关企业和组织，应当按照规定向邮政管理部门报送有关经营情况、服务质量自查情况和统计报表，并及时报告重大通信事故和重大服务质量问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bfbcb0f3f29_52 : Rule :=
  ⟨"邮政企业、快递企业、集邮票品集中交易市场开办者以及邮政行业的其他相关企业和组织，", "本分句依上下文确定的适用主体", "", "按照规定向邮政管理部门报送有关经营情况、服务质量自查情况和统计报表，并及时报告重大通信事故和重大服务质量问题", .duty⟩
theorem rule_9bfbcb0f3f29_52 (e : Evidence) :
    review check_9bfbcb0f3f29_52 e = outcome check_9bfbcb0f3f29_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bfbcb0f3f29_52.context = .yes ∧ e.party check_9bfbcb0f3f29_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bfbcb0f3f29_52.action = .yes ∧ qualification check_9bfbcb0f3f29_52 e = .yes :=
  review_iff check_9bfbcb0f3f29_52 e
example : tests check_9bfbcb0f3f29_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第十二条（节选）　从国外引进的除珍贵、濒危野生动物外的其他野生动物，以及从省外引进的非原产于我省的野生动物，经省野生动物保护主管部门核准，可以视为省重点保护野生动物。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb938474e9d3_12 : Rule :=
  ⟨"从国外引进的除珍贵、濒危野生动物外的其他野生动物，以及从省外引进的非原产于我省的野生动物，经省野生动物保护主管部门核准，", "本分句依上下文确定的适用主体", "", "视为省重点保护野生动物", .choice⟩
theorem rule_cb938474e9d3_12 (e : Evidence) :
    review check_cb938474e9d3_12 e = outcome check_cb938474e9d3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_12.context = .yes ∧ e.party check_cb938474e9d3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_12.action = .yes ∧ qualification check_cb938474e9d3_12 e = .yes :=
  review_iff check_cb938474e9d3_12 e
example : tests check_cb938474e9d3_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第二十三条（节选）　持有特许猎捕证、特许捕捉证、狩猎证的单位和个人，应当按照特许猎捕证、特许捕捉证、狩猎证核定的种类、数量、地点、期限、工具和方法进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb938474e9d3_23 : Rule :=
  ⟨"持有特许猎捕证、特许捕捉证、狩猎证的单位和个人，", "本分句依上下文确定的适用主体", "", "按照特许猎捕证、特许捕捉证、狩猎证核定的种类、数量、地点、期限、工具和方法进行", .duty⟩
theorem rule_cb938474e9d3_23 (e : Evidence) :
    review check_cb938474e9d3_23 e = outcome check_cb938474e9d3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb938474e9d3_23.context = .yes ∧ e.party check_cb938474e9d3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb938474e9d3_23.action = .yes ∧ qualification check_cb938474e9d3_23 e = .yes :=
  review_iff check_cb938474e9d3_23 e
example : tests check_cb938474e9d3_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三十九条（节选）　铁路车站所在地设区的市、县（市、区）人民政府公安、城市管理等有关部门，应当协助铁路运输企业采取安全保卫措施，保障铁路车站安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dd2126df802_39 : Rule :=
  ⟨"铁路车站所在地设区的市、县（市、区）人民政府公安、城市管理等有关部门，", "本分句依上下文确定的适用主体", "", "协助铁路运输企业采取安全保卫措施，保障铁路车站安全", .duty⟩
theorem rule_3dd2126df802_39 (e : Evidence) :
    review check_3dd2126df802_39 e = outcome check_3dd2126df802_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dd2126df802_39.context = .yes ∧ e.party check_3dd2126df802_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dd2126df802_39.action = .yes ∧ qualification check_3dd2126df802_39 e = .yes :=
  review_iff check_3dd2126df802_39 e
example : tests check_3dd2126df802_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第三十二条（节选）　沿江地区工业固体废物、危险废物、生活垃圾应当依法进行无害化处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9f6219c5c9a_32 : Rule :=
  ⟨"沿江地区工业固体废物、危险废物、生活垃圾", "本分句依上下文确定的适用主体", "依法", "进行无害化处置", .duty⟩
theorem rule_d9f6219c5c9a_32 (e : Evidence) :
    review check_d9f6219c5c9a_32 e = outcome check_d9f6219c5c9a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9f6219c5c9a_32.context = .yes ∧ e.party check_d9f6219c5c9a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9f6219c5c9a_32.action = .yes ∧ qualification check_d9f6219c5c9a_32 e = .yes :=
  review_iff check_d9f6219c5c9a_32 e
example : tests check_d9f6219c5c9a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十二条（节选）　船舶含油类污染物、生活污水应当分别收集储存在经船舶检验机构认可的专用集污舱（柜）。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7c43b52ef60_22 : Rule :=
  ⟨"船舶含油类污染物、生活污水", "本分句依上下文确定的适用主体", "分别", "收集储存在经船舶检验机构认可的专用集污舱（柜）", .duty⟩
theorem rule_f7c43b52ef60_22 (e : Evidence) :
    review check_f7c43b52ef60_22 e = outcome check_f7c43b52ef60_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c43b52ef60_22.context = .yes ∧ e.party check_f7c43b52ef60_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c43b52ef60_22.action = .yes ∧ qualification check_f7c43b52ef60_22 e = .yes :=
  review_iff check_f7c43b52ef60_22 e
example : tests check_f7c43b52ef60_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十七条（节选）　作业活动开始前，作业单位应当按照规定向海事管理机构报告作业时间、作业内容等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7c43b52ef60_37 : Rule :=
  ⟨"作业活动开始前", "作业单位", "", "按照规定向海事管理机构报告作业时间、作业内容等信息", .duty⟩
theorem rule_f7c43b52ef60_37 (e : Evidence) :
    review check_f7c43b52ef60_37 e = outcome check_f7c43b52ef60_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c43b52ef60_37.context = .yes ∧ e.party check_f7c43b52ef60_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c43b52ef60_37.action = .yes ∧ qualification check_f7c43b52ef60_37 e = .yes :=
  review_iff check_f7c43b52ef60_37 e
example : tests check_f7c43b52ef60_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第三十八条（节选）　船舶为水上服务区趸船补给散装货物燃料，或者水上服务区趸船为供油船补给散装货物燃料，应当采取相应的船舶污染防治措施，依法办理水上过驳手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7c43b52ef60_38 : Rule :=
  ⟨"船舶为水上服务区趸船补给散装货物燃料，或者水上服务区趸船为供油船补给散装货物燃料，", "本分句依上下文确定的适用主体", "", "采取相应的船舶污染防治措施，依法办理水上过驳手续", .duty⟩
theorem rule_f7c43b52ef60_38 (e : Evidence) :
    review check_f7c43b52ef60_38 e = outcome check_f7c43b52ef60_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c43b52ef60_38.context = .yes ∧ e.party check_f7c43b52ef60_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c43b52ef60_38.action = .yes ∧ qualification check_f7c43b52ef60_38 e = .yes :=
  review_iff check_f7c43b52ef60_38 e
example : tests check_f7c43b52ef60_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十条（节选）　高速铁路、城市轨道交通、枢纽变电站、主干输油输气管网、核设施等重大工程设施和可能发生严重次生灾害的工程设施，应当逐步将紧急自动处置技术纳入安全运行控制系统，提升应对破坏性地震的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63d1cbdae674_30 : Rule :=
  ⟨"高速铁路、城市轨道交通、枢纽变电站、主干输油输气管网、核设施等重大工程设施和可能发生严重次生灾害的工程设施，", "本分句依上下文确定的适用主体", "", "逐步将紧急自动处置技术纳入安全运行控制系统，提升应对破坏性地震的能力", .duty⟩
theorem rule_63d1cbdae674_30 (e : Evidence) :
    review check_63d1cbdae674_30 e = outcome check_63d1cbdae674_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_63d1cbdae674_30.context = .yes ∧ e.party check_63d1cbdae674_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63d1cbdae674_30.action = .yes ∧ qualification check_63d1cbdae674_30 e = .yes :=
  review_iff check_63d1cbdae674_30 e
example : tests check_63d1cbdae674_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四十条（节选）　地震灾害发生后，所在地的地方各级人民政府应当按照有关规定立即启动地震应急预案，开展抗震救灾工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63d1cbdae674_40 : Rule :=
  ⟨"地震灾害发生后", "所在地的地方各级人民政府", "", "按照有关规定立即启动地震应急预案，开展抗震救灾工作", .duty⟩
theorem rule_63d1cbdae674_40 (e : Evidence) :
    review check_63d1cbdae674_40 e = outcome check_63d1cbdae674_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_63d1cbdae674_40.context = .yes ∧ e.party check_63d1cbdae674_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63d1cbdae674_40.action = .yes ∧ qualification check_63d1cbdae674_40 e = .yes :=
  review_iff check_63d1cbdae674_40 e
example : tests check_63d1cbdae674_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第十一条（节选）　公安机关、消防救援机构等应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5104edbc44a2_11 : Rule :=
  ⟨"公安机关、消防救援机构等", "本分句依上下文确定的适用主体", "", "予以协助", .duty⟩
theorem rule_5104edbc44a2_11 (e : Evidence) :
    review check_5104edbc44a2_11 e = outcome check_5104edbc44a2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5104edbc44a2_11.context = .yes ∧ e.party check_5104edbc44a2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5104edbc44a2_11.action = .yes ∧ qualification check_5104edbc44a2_11 e = .yes :=
  review_iff check_5104edbc44a2_11 e
example : tests check_5104edbc44a2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第五十二条（节选）　发生涉及人数较多、影响较大的集体协商争议，县级以上地方人民政府应当统筹人力资源社会保障、公安、司法行政、国有资产监督管理、信访等有关部门，会同同级工会、企业代表组织共同协调处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7456336c1af2_52 : Rule :=
  ⟨"发生涉及人数较多、影响较大的集体协商争议", "县级以上地方人民政府", "", "统筹人力资源社会保障、公安、司法行政、国有资产监督管理、信访等有关部门，会同同级工会、企业代表组织共同协调处理", .duty⟩
theorem rule_7456336c1af2_52 (e : Evidence) :
    review check_7456336c1af2_52 e = outcome check_7456336c1af2_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_7456336c1af2_52.context = .yes ∧ e.party check_7456336c1af2_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7456336c1af2_52.action = .yes ∧ qualification check_7456336c1af2_52 e = .yes :=
  review_iff check_7456336c1af2_52 e
example : tests check_7456336c1af2_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三条（节选）　预防化解矛盾纠纷应当坚持以人民为中心，践行全过程人民民主，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，坚持和发展新时代“枫桥经验”，加强源头预防，及时有效化解各类矛盾纠纷，推进高效能治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfddedf5b047_3 : Rule :=
  ⟨"预防化解矛盾纠纷", "本分句依上下文确定的适用主体", "", "坚持以人民为中心，践行全过程人民民主，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，坚持和发展新时代“枫桥经验”，加强源头预防，及时有效化解各类矛盾纠纷，推进高效能治理", .duty⟩
theorem rule_bfddedf5b047_3 (e : Evidence) :
    review check_bfddedf5b047_3 e = outcome check_bfddedf5b047_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfddedf5b047_3.context = .yes ∧ e.party check_bfddedf5b047_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfddedf5b047_3.action = .yes ∧ qualification check_bfddedf5b047_3 e = .yes :=
  review_iff check_bfddedf5b047_3 e
example : tests check_bfddedf5b047_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第十八条（节选）　设区的市、县（市、区）、乡镇（街道）应当改进和完善网格化社会治理，深化网格多元共治，加强网格员队伍建设，组织开展矛盾纠纷常态化巡查走访和矛盾纠纷风险隐患网格定期排查，及时发现、上报各类矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfddedf5b047_18 : Rule :=
  ⟨"设区的市、县（市、区）、乡镇（街道）", "本分句依上下文确定的适用主体", "", "改进和完善网格化社会治理，深化网格多元共治，加强网格员队伍建设，组织开展矛盾纠纷常态化巡查走访和矛盾纠纷风险隐患网格定期排查，及时发现、上报各类矛盾纠纷", .duty⟩
theorem rule_bfddedf5b047_18 (e : Evidence) :
    review check_bfddedf5b047_18 e = outcome check_bfddedf5b047_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfddedf5b047_18.context = .yes ∧ e.party check_bfddedf5b047_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfddedf5b047_18.action = .yes ∧ qualification check_bfddedf5b047_18 e = .yes :=
  review_iff check_bfddedf5b047_18 e
example : tests check_bfddedf5b047_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第三十六条（节选）　矛盾纠纷多元化解“一站式”平台应当建立和完善综合协调、分析研判、监测预警、督办落实、定期通报、跟踪回访等运行管理机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfddedf5b047_36 : Rule :=
  ⟨"矛盾纠纷多元化解“一站式”平台", "本分句依上下文确定的适用主体", "", "建立和完善综合协调、分析研判、监测预警、督办落实、定期通报、跟踪回访等运行管理机制", .duty⟩
theorem rule_bfddedf5b047_36 (e : Evidence) :
    review check_bfddedf5b047_36 e = outcome check_bfddedf5b047_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfddedf5b047_36.context = .yes ∧ e.party check_bfddedf5b047_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfddedf5b047_36.action = .yes ∧ qualification check_bfddedf5b047_36 e = .yes :=
  review_iff check_bfddedf5b047_36 e
example : tests check_bfddedf5b047_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第四十条（节选）　村（社区）社会治安综合治理中心应当对接乡镇（街道）矛盾纠纷多元化解“一站式”平台，排查上报、合理引导、及时化解矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bfddedf5b047_40 : Rule :=
  ⟨"村（社区）社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "对接乡镇（街道）矛盾纠纷多元化解“一站式”平台，排查上报、合理引导、及时化解矛盾纠纷", .duty⟩
theorem rule_bfddedf5b047_40 (e : Evidence) :
    review check_bfddedf5b047_40 e = outcome check_bfddedf5b047_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfddedf5b047_40.context = .yes ∧ e.party check_bfddedf5b047_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfddedf5b047_40.action = .yes ∧ qualification check_bfddedf5b047_40 e = .yes :=
  review_iff check_bfddedf5b047_40 e
example : tests check_bfddedf5b047_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四条（节选）　国家机关、人民团体、社会组织、企业事业单位、居（村）民委员会、学校、家庭等应当各负其责、相互配合，共同做好预防未成年人犯罪工作，消除滋生未成年人违法犯罪行为的消极因素，为未成年人健康成长创造良好的社会环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e484e80ff537_4 : Rule :=
  ⟨"国家机关、人民团体、社会组织、企业事业单位、居（村）民委员会、学校、家庭等", "本分句依上下文确定的适用主体", "", "各负其责、相互配合，共同做好预防未成年人犯罪工作，消除滋生未成年人违法犯罪行为的消极因素，为未成年人健康成长创造良好的社会环境", .duty⟩
theorem rule_e484e80ff537_4 (e : Evidence) :
    review check_e484e80ff537_4 e = outcome check_e484e80ff537_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e484e80ff537_4.context = .yes ∧ e.party check_e484e80ff537_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e484e80ff537_4.action = .yes ∧ qualification check_e484e80ff537_4 e = .yes :=
  review_iff check_e484e80ff537_4 e
example : tests check_e484e80ff537_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十一条（节选）　公安机关、居（村）民委员会发现本辖区内未成年人有不良行为的，应当及时制止，并督促其父母或者其他监护人依法履行监护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e484e80ff537_21 : Rule :=
  ⟨"公安机关、居（村）民委员会发现本辖区内未成年人有不良行为的，", "本分句依上下文确定的适用主体", "及时", "制止，并督促其父母或者其他监护人依法履行监护职责", .duty⟩
theorem rule_e484e80ff537_21 (e : Evidence) :
    review check_e484e80ff537_21 e = outcome check_e484e80ff537_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e484e80ff537_21.context = .yes ∧ e.party check_e484e80ff537_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e484e80ff537_21.action = .yes ∧ qualification check_e484e80ff537_21 e = .yes :=
  review_iff check_e484e80ff537_21 e
example : tests check_e484e80ff537_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十八条（节选）　社会工作、公安、司法行政、人力资源社会保障等有关部门，人民检察院、人民法院，以及共产主义青年团、妇女联合会等人民团体，应当根据预防未成年人犯罪工作需要，加强未成年人社会工作专业人才培养和志愿者队伍建设，为涉及未成年人的警务、检察、审判、执行等工作提供社会支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e484e80ff537_48 : Rule :=
  ⟨"社会工作、公安、司法行政、人力资源社会保障等有关部门，人民检察院、人民法院，以及共产主义青年团、妇女联合会等人民团体，", "本分句依上下文确定的适用主体", "", "根据预防未成年人犯罪工作需要，加强未成年人社会工作专业人才培养和志愿者队伍建设，为涉及未成年人的警务、检察、审判、执行等工作提供社会支持", .duty⟩
theorem rule_e484e80ff537_48 (e : Evidence) :
    review check_e484e80ff537_48 e = outcome check_e484e80ff537_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e484e80ff537_48.context = .yes ∧ e.party check_e484e80ff537_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e484e80ff537_48.action = .yes ∧ qualification check_e484e80ff537_48 e = .yes :=
  review_iff check_e484e80ff537_48 e
example : tests check_e484e80ff537_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十四条（节选）　风景名胜区内文物保护和管理，应当执行《中华人民共和国文物保护法》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2f536304f663_24 : Rule :=
  ⟨"风景名胜区内文物保护和管理，", "本分句依上下文确定的适用主体", "", "执行《中华人民共和国文物保护法》", .duty⟩
theorem rule_2f536304f663_24 (e : Evidence) :
    review check_2f536304f663_24 e = outcome check_2f536304f663_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f536304f663_24.context = .yes ∧ e.party check_2f536304f663_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f536304f663_24.action = .yes ∧ qualification check_2f536304f663_24 e = .yes :=
  review_iff check_2f536304f663_24 e
example : tests check_2f536304f663_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第二条（节选）　本省行政区域内食品、食品添加剂、食品相关产品的生产经营，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，对食品、食品添加剂、食品相关产品的安全管理等活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62d68ff1a1b0_2 : Rule :=
  ⟨"本省行政区域内食品、食品添加剂、食品相关产品的生产经营，食品生产经营者使用食品添加剂、食品相关产品，食品的贮存和运输，对食品、食品添加剂、食品相关产品的安全管理等活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_62d68ff1a1b0_2 (e : Evidence) :
    review check_62d68ff1a1b0_2 e = outcome check_62d68ff1a1b0_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_62d68ff1a1b0_2.context = .yes ∧ e.party check_62d68ff1a1b0_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62d68ff1a1b0_2.action = .yes ∧ qualification check_62d68ff1a1b0_2 e = .yes :=
  review_iff check_62d68ff1a1b0_2 e
example : tests check_62d68ff1a1b0_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三十八条（节选）　药品零售企业销售特定全营养配方食品以外的特殊食品，应当取得食品经营许可或者办理仅销售预包装食品备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62d68ff1a1b0_38 : Rule :=
  ⟨"药品零售企业销售特定全营养配方食品以外的特殊食品，", "本分句依上下文确定的适用主体", "", "取得食品经营许可或者办理仅销售预包装食品备案", .duty⟩
theorem rule_62d68ff1a1b0_38 (e : Evidence) :
    review check_62d68ff1a1b0_38 e = outcome check_62d68ff1a1b0_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_62d68ff1a1b0_38.context = .yes ∧ e.party check_62d68ff1a1b0_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62d68ff1a1b0_38.action = .yes ∧ qualification check_62d68ff1a1b0_38 e = .yes :=
  review_iff check_62d68ff1a1b0_38 e
example : tests check_62d68ff1a1b0_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五十四条（节选）　县级以上地方人民政府应当整合食品检验资源，建立协调统一的适应区域性检验需求的食品安全检验体系，实现资源共享，提高食品安全检验能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62d68ff1a1b0_54 : Rule :=
  ⟨"县级以上地方人民政府", "县级以上地方人民政府", "", "整合食品检验资源，建立协调统一的适应区域性检验需求的食品安全检验体系，实现资源共享，提高食品安全检验能力", .duty⟩
theorem rule_62d68ff1a1b0_54 (e : Evidence) :
    review check_62d68ff1a1b0_54 e = outcome check_62d68ff1a1b0_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_62d68ff1a1b0_54.context = .yes ∧ e.party check_62d68ff1a1b0_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62d68ff1a1b0_54.action = .yes ∧ qualification check_62d68ff1a1b0_54 e = .yes :=
  review_iff check_62d68ff1a1b0_54 e
example : tests check_62d68ff1a1b0_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第三十一条（节选）　车辆在高速公路上正常行驶时，最低时速不得低于六十公里；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c88e4faede7c_31 : Rule :=
  ⟨"车辆在高速公路上正常行驶时，最低时速", "本分句依上下文确定的适用主体", "", "低于六十公里", .ban⟩
theorem rule_c88e4faede7c_31 (e : Evidence) :
    review check_c88e4faede7c_31 e = outcome check_c88e4faede7c_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88e4faede7c_31.context = .yes ∧ e.party check_c88e4faede7c_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88e4faede7c_31.action = .yes ∧ qualification check_c88e4faede7c_31 e = .yes :=
  review_iff check_c88e4faede7c_31 e
example : tests check_c88e4faede7c_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十二条（节选）　公安机关、交通运输部门依法对危险物品运输车辆通行高速公路进行监督检查时，高速公路经营管理单位应当予以配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c88e4faede7c_42 : Rule :=
  ⟨"公安机关、交通运输部门依法对危险物品运输车辆通行高速公路进行监督检查时", "高速公路经营管理单位", "", "予以配合", .duty⟩
theorem rule_c88e4faede7c_42 (e : Evidence) :
    review check_c88e4faede7c_42 e = outcome check_c88e4faede7c_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c88e4faede7c_42.context = .yes ∧ e.party check_c88e4faede7c_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c88e4faede7c_42.action = .yes ∧ qualification check_c88e4faede7c_42 e = .yes :=
  review_iff check_c88e4faede7c_42 e
example : tests check_c88e4faede7c_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第十五条（节选）　高速公路消防救援队员依法享受社会保险和福利待遇，工资、福利等待遇标准应当与其专业技术能力和职业风险等相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef4f1b806b2_15 : Rule :=
  ⟨"高速公路消防救援队员依法享受社会保险和福利待遇", "工资、福利等待遇标准", "", "与其专业技术能力和职业风险等相适应", .duty⟩
theorem rule_aef4f1b806b2_15 (e : Evidence) :
    review check_aef4f1b806b2_15 e = outcome check_aef4f1b806b2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef4f1b806b2_15.context = .yes ∧ e.party check_aef4f1b806b2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef4f1b806b2_15.action = .yes ∧ qualification check_aef4f1b806b2_15 e = .yes :=
  review_iff check_aef4f1b806b2_15 e
example : tests check_aef4f1b806b2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
