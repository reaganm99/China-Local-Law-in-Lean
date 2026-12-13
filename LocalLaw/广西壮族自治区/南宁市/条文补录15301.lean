import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第十四条（节选）　开发利用五象岭自然资源，应当保护生物多样性，保障生态安全，依法制定有关生态保护和恢复治理方案并予以实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae646ead47a4_14 : Rule :=
  ⟨"开发利用五象岭自然资源，", "本分句依上下文确定的适用主体", "", "保护生物多样性，保障生态安全，依法制定有关生态保护和恢复治理方案并予以实施", .duty⟩
theorem rule_ae646ead47a4_14 (e : Evidence) :
    review check_ae646ead47a4_14 e = outcome check_ae646ead47a4_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae646ead47a4_14.context = .yes ∧ e.party check_ae646ead47a4_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae646ead47a4_14.action = .yes ∧ qualification check_ae646ead47a4_14 e = .yes :=
  review_iff check_ae646ead47a4_14 e
example : tests check_ae646ead47a4_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第四条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，将养犬管理工作经费纳入本级财政预算；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_858182c09009_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加强对养犬管理工作的领导，将养犬管理工作经费纳入本级财政预算", .duty⟩
theorem rule_858182c09009_4 (e : Evidence) :
    review check_858182c09009_4 e = outcome check_858182c09009_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_858182c09009_4.context = .yes ∧ e.party check_858182c09009_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858182c09009_4.action = .yes ∧ qualification check_858182c09009_4 e = .yes :=
  review_iff check_858182c09009_4 e
example : tests check_858182c09009_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第七条（节选）　养犬人应当到公安机关设立的养犬登记服务场所申请办理养犬登记（含延续、变更、注销登记及养犬登记证、犬只识别标识补办等）；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_858182c09009_7 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "到公安机关设立的养犬登记服务场所申请办理养犬登记（含延续、变更、注销登记及养犬登记证、犬只识别标识补办等）", .duty⟩
theorem rule_858182c09009_7 (e : Evidence) :
    review check_858182c09009_7 e = outcome check_858182c09009_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_858182c09009_7.context = .yes ∧ e.party check_858182c09009_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858182c09009_7.action = .yes ∧ qualification check_858182c09009_7 e = .yes :=
  review_iff check_858182c09009_7 e
example : tests check_858182c09009_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二十四条（节选）　动物经营、诊疗机构开展业务时，对犬只吠叫应当即时有效制止，避免影响他人工作和休息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_858182c09009_24 : Rule :=
  ⟨"动物经营、诊疗机构开展业务时，对犬只吠叫", "本分句依上下文确定的适用主体", "", "即时有效制止，避免影响他人工作和休息", .duty⟩
theorem rule_858182c09009_24 (e : Evidence) :
    review check_858182c09009_24 e = outcome check_858182c09009_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_858182c09009_24.context = .yes ∧ e.party check_858182c09009_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_858182c09009_24.action = .yes ∧ qualification check_858182c09009_24 e = .yes :=
  review_iff check_858182c09009_24 e
example : tests check_858182c09009_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第二十条（节选）　场内经营者应当在设置的存放区、宰杀区、售卖区分开进行活禽存放、宰杀、加工、销售。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a2244430007_20 : Rule :=
  ⟨"场内经营者", "场内经营者", "", "在设置的存放区、宰杀区、售卖区分开进行活禽存放、宰杀、加工、销售", .duty⟩
theorem rule_2a2244430007_20 (e : Evidence) :
    review check_2a2244430007_20 e = outcome check_2a2244430007_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a2244430007_20.context = .yes ∧ e.party check_2a2244430007_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a2244430007_20.action = .yes ∧ qualification check_2a2244430007_20 e = .yes :=
  review_iff check_2a2244430007_20 e
example : tests check_2a2244430007_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第十九条（节选）　任何单位和个人非因消防需要，不得从市政消火栓等城市消防供水设施取水。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_517714ca337b_19 : Rule :=
  ⟨"任何单位和个人非因消防需要，", "本分句依上下文确定的适用主体", "", "从市政消火栓等城市消防供水设施取水", .ban⟩
theorem rule_517714ca337b_19 (e : Evidence) :
    review check_517714ca337b_19 e = outcome check_517714ca337b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_517714ca337b_19.context = .yes ∧ e.party check_517714ca337b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517714ca337b_19.action = .yes ∧ qualification check_517714ca337b_19 e = .yes :=
  review_iff check_517714ca337b_19 e
example : tests check_517714ca337b_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第五条（节选）　城镇排水与污水处理规划应当对排水泵站、雨水调蓄和排放、污水处理、再生水利用等城镇排水与污水处理设施，以及污泥转运与处置设施的建设用地和防护距离，予以预留和控制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67da9d6cf326_5 : Rule :=
  ⟨"城镇排水与污水处理规划", "城镇排水与污水处理规划", "", "对排水泵站、雨水调蓄和排放、污水处理、再生水利用等城镇排水与污水处理设施，以及污泥转运与处置设施的建设用地和防护距离，予以预留和控制", .duty⟩
theorem rule_67da9d6cf326_5 (e : Evidence) :
    review check_67da9d6cf326_5 e = outcome check_67da9d6cf326_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_67da9d6cf326_5.context = .yes ∧ e.party check_67da9d6cf326_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67da9d6cf326_5.action = .yes ∧ qualification check_67da9d6cf326_5 e = .yes :=
  review_iff check_67da9d6cf326_5 e
example : tests check_67da9d6cf326_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第二十四条（节选）　城镇排水设施维护运营单位应当在汛前按照防汛要求，对城镇排水设施进行全面检查、维护、清疏；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67da9d6cf326_24 : Rule :=
  ⟨"城镇排水设施维护运营单位", "城镇排水设施维护运营单位", "", "在汛前按照防汛要求，对城镇排水设施进行全面检查、维护、清疏", .duty⟩
theorem rule_67da9d6cf326_24 (e : Evidence) :
    review check_67da9d6cf326_24 e = outcome check_67da9d6cf326_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_67da9d6cf326_24.context = .yes ∧ e.party check_67da9d6cf326_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67da9d6cf326_24.action = .yes ∧ qualification check_67da9d6cf326_24 e = .yes :=
  review_iff check_67da9d6cf326_24 e
example : tests check_67da9d6cf326_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第十一条（节选）　城市公共供水企业负责二次供水设施运行、维护和管理的，其运行维护、修理更新成本计入供水价格，不得另行收费。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_add27807f3fc_11 : Rule :=
  ⟨"城市公共供水企业负责二次供水设施运行、维护和管理的，其运行维护、修理更新成本计入供水价格，", "本分句依上下文确定的适用主体", "", "另行收费", .ban⟩
theorem rule_add27807f3fc_11 (e : Evidence) :
    review check_add27807f3fc_11 e = outcome check_add27807f3fc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_add27807f3fc_11.context = .yes ∧ e.party check_add27807f3fc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_add27807f3fc_11.action = .yes ∧ qualification check_add27807f3fc_11 e = .yes :=
  review_iff check_add27807f3fc_11 e
example : tests check_add27807f3fc_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十一条（节选）　停止开采或者关闭矿山的，应当整修被损坏的道路和露天采矿场的边坡、断面，恢复植被，并按照规定处置矿山开采废弃物，整治和恢复矿山地质环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24ad716a342c_11 : Rule :=
  ⟨"停止开采或者关闭矿山的，", "本分句依上下文确定的适用主体", "", "整修被损坏的道路和露天采矿场的边坡、断面，恢复植被，并按照规定处置矿山开采废弃物，整治和恢复矿山地质环境", .duty⟩
theorem rule_24ad716a342c_11 (e : Evidence) :
    review check_24ad716a342c_11 e = outcome check_24ad716a342c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_24ad716a342c_11.context = .yes ∧ e.party check_24ad716a342c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24ad716a342c_11.action = .yes ∧ qualification check_24ad716a342c_11 e = .yes :=
  review_iff check_24ad716a342c_11 e
example : tests check_24ad716a342c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第八条（节选）　昆仑关总体规划应当与文物保护等专项规划以及周边县（区）相关规划衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ffb79c0b015_8 : Rule :=
  ⟨"昆仑关总体规划", "昆仑关总体规划", "", "与文物保护等专项规划以及周边县（区）相关规划衔接", .duty⟩
theorem rule_7ffb79c0b015_8 (e : Evidence) :
    review check_7ffb79c0b015_8 e = outcome check_7ffb79c0b015_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ffb79c0b015_8.context = .yes ∧ e.party check_7ffb79c0b015_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ffb79c0b015_8.action = .yes ∧ qualification check_7ffb79c0b015_8 e = .yes :=
  review_iff check_7ffb79c0b015_8 e
example : tests check_7ffb79c0b015_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十四条（节选）　在用机动车不得超过国家标准排放大气污染物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e0acf13b01c_14 : Rule :=
  ⟨"在用机动车", "本分句依上下文确定的适用主体", "", "超过国家标准排放大气污染物", .ban⟩
theorem rule_3e0acf13b01c_14 (e : Evidence) :
    review check_3e0acf13b01c_14 e = outcome check_3e0acf13b01c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e0acf13b01c_14.context = .yes ∧ e.party check_3e0acf13b01c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e0acf13b01c_14.action = .yes ∧ qualification check_3e0acf13b01c_14 e = .yes :=
  review_iff check_3e0acf13b01c_14 e
example : tests check_3e0acf13b01c_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十四条（节选）　埋葬遗体，墓穴占地面积不得超过3平方米；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb2c1575f409_14 : Rule :=
  ⟨"埋葬遗体，墓穴占地面积", "本分句依上下文确定的适用主体", "", "超过3平方米", .ban⟩
theorem rule_cb2c1575f409_14 (e : Evidence) :
    review check_cb2c1575f409_14 e = outcome check_cb2c1575f409_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb2c1575f409_14.context = .yes ∧ e.party check_cb2c1575f409_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb2c1575f409_14.action = .yes ∧ qualification check_cb2c1575f409_14 e = .yes :=
  review_iff check_cb2c1575f409_14 e
example : tests check_cb2c1575f409_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十六条（节选）　本条例实施前，在耕地、林地、城市公园、街道两旁、风景名胜区、文物保护区、水库河流堤坝附近、水源保护区和铁路、公路主干线两侧已有的坟墓，除受国家保护的具有历史、艺术、科研价值的墓地予以保留外，当地人民政府和有关部门应当有计划、有步骤地进行清理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb2c1575f409_16 : Rule :=
  ⟨"本条例实施前，在耕地、林地、城市公园、街道两旁、风景名胜区、文物保护区、水库河流堤坝附近、水源保护区和铁路、公路主干线两侧已有的坟墓，除受国家保护的具有历史、艺术、科研价值的墓地予以保留外", "当地人民政府和有关部门", "", "有计划、有步骤地进行清理", .duty⟩
theorem rule_cb2c1575f409_16 (e : Evidence) :
    review check_cb2c1575f409_16 e = outcome check_cb2c1575f409_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb2c1575f409_16.context = .yes ∧ e.party check_cb2c1575f409_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb2c1575f409_16.action = .yes ∧ qualification check_cb2c1575f409_16 e = .yes :=
  review_iff check_cb2c1575f409_16 e
example : tests check_cb2c1575f409_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第六条（节选）　报刊、广播、电视、网络等媒体应当安排专门时段、版块无偿刊播消防公益广告，开展消防安全宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ce3e9d15f02_6 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", "本分句依上下文确定的适用主体", "", "安排专门时段、版块无偿刊播消防公益广告，开展消防安全宣传", .duty⟩
theorem rule_4ce3e9d15f02_6 (e : Evidence) :
    review check_4ce3e9d15f02_6 e = outcome check_4ce3e9d15f02_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ce3e9d15f02_6.context = .yes ∧ e.party check_4ce3e9d15f02_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ce3e9d15f02_6.action = .yes ∧ qualification check_4ce3e9d15f02_6 e = .yes :=
  review_iff check_4ce3e9d15f02_6 e
example : tests check_4ce3e9d15f02_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十五条（节选）　新闻媒体应当通过公益广告、专题报道、典型宣传等方式积极开展健康知识宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c3f6b84805c_15 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "通过公益广告、专题报道、典型宣传等方式积极开展健康知识宣传", .duty⟩
theorem rule_5c3f6b84805c_15 (e : Evidence) :
    review check_5c3f6b84805c_15 e = outcome check_5c3f6b84805c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c3f6b84805c_15.context = .yes ∧ e.party check_5c3f6b84805c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c3f6b84805c_15.action = .yes ∧ qualification check_5c3f6b84805c_15 e = .yes :=
  review_iff check_5c3f6b84805c_15 e
example : tests check_5c3f6b84805c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十七条（节选）　学校、托幼机构应当利用多种形式组织开展健康教育活动，加强健康心理辅导，培养学生健康的生活方式和行为习惯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c3f6b84805c_17 : Rule :=
  ⟨"学校、托幼机构", "学校、托幼机构", "", "利用多种形式组织开展健康教育活动，加强健康心理辅导，培养学生健康的生活方式和行为习惯", .duty⟩
theorem rule_5c3f6b84805c_17 (e : Evidence) :
    review check_5c3f6b84805c_17 e = outcome check_5c3f6b84805c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c3f6b84805c_17.context = .yes ∧ e.party check_5c3f6b84805c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c3f6b84805c_17.action = .yes ∧ qualification check_5c3f6b84805c_17 e = .yes :=
  review_iff check_5c3f6b84805c_17 e
example : tests check_5c3f6b84805c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当推进农贸市场合理布局和标准化建设，推进老旧农贸市场升级改造，维护市场周边环境卫生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c3f6b84805c_29 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "推进农贸市场合理布局和标准化建设，推进老旧农贸市场升级改造，维护市场周边环境卫生", .duty⟩
theorem rule_5c3f6b84805c_29 (e : Evidence) :
    review check_5c3f6b84805c_29 e = outcome check_5c3f6b84805c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c3f6b84805c_29.context = .yes ∧ e.party check_5c3f6b84805c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c3f6b84805c_29.action = .yes ∧ qualification check_5c3f6b84805c_29 e = .yes :=
  review_iff check_5c3f6b84805c_29 e
example : tests check_5c3f6b84805c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第八条（节选）　从事本规定第三条第三项至第十一项规定的特种行业经营活动的，有关审批部门颁发营业执照时，应当将审批信息通过广西数字政务一体化平台与公安机关共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18dd069506f0_8 : Rule :=
  ⟨"从事本规定第三条第三项至第十一项规定的特种行业经营活动的，有关审批部门颁发营业执照时，", "本分句依上下文确定的适用主体", "", "将审批信息通过广西数字政务一体化平台与公安机关共享", .duty⟩
theorem rule_18dd069506f0_8 (e : Evidence) :
    review check_18dd069506f0_8 e = outcome check_18dd069506f0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_18dd069506f0_8.context = .yes ∧ e.party check_18dd069506f0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18dd069506f0_8.action = .yes ∧ qualification check_18dd069506f0_8 e = .yes :=
  review_iff check_18dd069506f0_8 e
example : tests check_18dd069506f0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第十五条（节选）　邕江滨水区域公共空间内应当推进智慧充电桩、智慧路灯等物联网融合设施建设，利用多种感知技术，加强治安、交通、水利、市政、城市管理、气象、生态环境等领域公共服务设施的联动，为社会公众提供应用服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_720546f42490_15 : Rule :=
  ⟨"邕江滨水区域公共空间内", "本分句依上下文确定的适用主体", "", "推进智慧充电桩、智慧路灯等物联网融合设施建设，利用多种感知技术，加强治安、交通、水利、市政、城市管理、气象、生态环境等领域公共服务设施的联动，为社会公众提供应用服务", .duty⟩
theorem rule_720546f42490_15 (e : Evidence) :
    review check_720546f42490_15 e = outcome check_720546f42490_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_720546f42490_15.context = .yes ∧ e.party check_720546f42490_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_720546f42490_15.action = .yes ∧ qualification check_720546f42490_15 e = .yes :=
  review_iff check_720546f42490_15 e
example : tests check_720546f42490_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
