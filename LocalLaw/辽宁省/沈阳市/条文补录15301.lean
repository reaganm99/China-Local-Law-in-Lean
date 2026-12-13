import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当依托互联网、大数据、人工智能等信息技术，实现数据融合共享；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1374f146715e_27 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "依托互联网、大数据、人工智能等信息技术，实现数据融合共享", .duty⟩
theorem rule_1374f146715e_27 (e : Evidence) :
    review check_1374f146715e_27 e = outcome check_1374f146715e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1374f146715e_27.context = .yes ∧ e.party check_1374f146715e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1374f146715e_27.action = .yes ∧ qualification check_1374f146715e_27 e = .yes :=
  review_iff check_1374f146715e_27 e
example : tests check_1374f146715e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
原文节选
第三条（节选）　工商、财政、物价、交通、民政等部门应当按照各自职责，做好养犬的管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c11c48ceb4c5_3 : Rule :=
  ⟨"工商、财政、物价、交通、民政等部门", "工商、财政、物价、交通、民政等部门", "", "按照各自职责，做好养犬的管理工作", .duty⟩
theorem rule_c11c48ceb4c5_3 (e : Evidence) :
    review check_c11c48ceb4c5_3 e = outcome check_c11c48ceb4c5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c11c48ceb4c5_3.context = .yes ∧ e.party check_c11c48ceb4c5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c11c48ceb4c5_3.action = .yes ∧ qualification check_c11c48ceb4c5_3 e = .yes :=
  review_iff check_c11c48ceb4c5_3 e
example : tests check_c11c48ceb4c5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十二条（节选）　运输再生资源的专用车辆应当按照公安机关交通管理部门规定的路线和时间行驶。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_66861cdfde92_22 : Rule :=
  ⟨"运输再生资源的专用车辆", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门规定的路线和时间行驶", .duty⟩
theorem rule_66861cdfde92_22 (e : Evidence) :
    review check_66861cdfde92_22 e = outcome check_66861cdfde92_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_66861cdfde92_22.context = .yes ∧ e.party check_66861cdfde92_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66861cdfde92_22.action = .yes ∧ qualification check_66861cdfde92_22 e = .yes :=
  review_iff check_66861cdfde92_22 e
example : tests check_66861cdfde92_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第五条（节选）　供电、供水、供气、排水、通信等有关单位，应当依法保障地铁建设和运营的需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cf88e5d32b3_5 : Rule :=
  ⟨"供电、供水、供气、排水、通信等有关单位，", "本分句依上下文确定的适用主体", "依法", "保障地铁建设和运营的需要", .duty⟩
theorem rule_7cf88e5d32b3_5 (e : Evidence) :
    review check_7cf88e5d32b3_5 e = outcome check_7cf88e5d32b3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf88e5d32b3_5.context = .yes ∧ e.party check_7cf88e5d32b3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf88e5d32b3_5.action = .yes ∧ qualification check_7cf88e5d32b3_5 e = .yes :=
  review_iff check_7cf88e5d32b3_5 e
example : tests check_7cf88e5d32b3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十七条（节选）　驾驶、调度等岗位的工作人员应当经过考核，持证上岗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cf88e5d32b3_37 : Rule :=
  ⟨"驾驶、调度等岗位的工作人员", "驾驶、调度等岗位的工作人员", "", "经过考核，持证上岗", .duty⟩
theorem rule_7cf88e5d32b3_37 (e : Evidence) :
    review check_7cf88e5d32b3_37 e = outcome check_7cf88e5d32b3_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cf88e5d32b3_37.context = .yes ∧ e.party check_7cf88e5d32b3_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cf88e5d32b3_37.action = .yes ∧ qualification check_7cf88e5d32b3_37 e = .yes :=
  review_iff check_7cf88e5d32b3_37 e
example : tests check_7cf88e5d32b3_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十一条（节选）　直接取用地表水和地下水的城市供水单位还应当依法取得取水许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2d8f4d6441a_21 : Rule :=
  ⟨"直接取用地表水和地下水的城市供水单位还", "本分句依上下文确定的适用主体", "依法", "取得取水许可证", .duty⟩
theorem rule_f2d8f4d6441a_21 (e : Evidence) :
    review check_f2d8f4d6441a_21 e = outcome check_f2d8f4d6441a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2d8f4d6441a_21.context = .yes ∧ e.party check_f2d8f4d6441a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2d8f4d6441a_21.action = .yes ∧ qualification check_f2d8f4d6441a_21 e = .yes :=
  review_iff check_f2d8f4d6441a_21 e
example : tests check_f2d8f4d6441a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十五条（节选）　因自然灾害、突发事故等特殊原因影响正常供水时，经市人民政府批准，市城市供水主管部门可以对用水单位采取措施限制用水，保障城市居民生活必需用水。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2d8f4d6441a_25 : Rule :=
  ⟨"因自然灾害、突发事故等特殊原因影响正常供水时，经市人民政府批准", "市城市供水主管部门", "", "对用水单位采取措施限制用水，保障城市居民生活必需用水", .choice⟩
theorem rule_f2d8f4d6441a_25 (e : Evidence) :
    review check_f2d8f4d6441a_25 e = outcome check_f2d8f4d6441a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2d8f4d6441a_25.context = .yes ∧ e.party check_f2d8f4d6441a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2d8f4d6441a_25.action = .yes ∧ qualification check_f2d8f4d6441a_25 e = .yes :=
  review_iff check_f2d8f4d6441a_25 e
example : tests check_f2d8f4d6441a_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708b04cba21d8c
原文节选
第二十六条（节选）　城市公共供水管道穿越河床、堤坝，应当于所在位置设立明显标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2d8f4d6441a_26 : Rule :=
  ⟨"城市公共供水管道穿越河床、堤坝，", "本分句依上下文确定的适用主体", "", "于所在位置设立明显标志", .duty⟩
theorem rule_f2d8f4d6441a_26 (e : Evidence) :
    review check_f2d8f4d6441a_26 e = outcome check_f2d8f4d6441a_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2d8f4d6441a_26.context = .yes ∧ e.party check_f2d8f4d6441a_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2d8f4d6441a_26.action = .yes ∧ qualification check_f2d8f4d6441a_26 e = .yes :=
  review_iff check_f2d8f4d6441a_26 e
example : tests check_f2d8f4d6441a_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十四条（节选）　城市地下空间建设项目的地下建设用地使用权出让年限按照依法批准的用途确定，不得超过其地表相同用途建设用地使用权的最高年限。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb6f50f8b131_14 : Rule :=
  ⟨"城市地下空间建设项目的地下建设用地使用权出让年限按照依法批准的用途确定，", "本分句依上下文确定的适用主体", "", "超过其地表相同用途建设用地使用权的最高年限", .ban⟩
theorem rule_bb6f50f8b131_14 (e : Evidence) :
    review check_bb6f50f8b131_14 e = outcome check_bb6f50f8b131_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb6f50f8b131_14.context = .yes ∧ e.party check_bb6f50f8b131_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb6f50f8b131_14.action = .yes ∧ qualification check_bb6f50f8b131_14 e = .yes :=
  review_iff check_bb6f50f8b131_14 e
example : tests check_bb6f50f8b131_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第九条（节选）　市城建档案馆和区、县（市）城建档案馆（室）除按照国家有关规定接收移交的城建档案外，可以通过接受捐献、购买、代存等方式收集其他具有保存价值的城建档案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0567c9cbefc0_9 : Rule :=
  ⟨"市城建档案馆和区、县（市）城建档案馆（室）除按照国家有关规定接收移交的城建档案外，", "本分句依上下文确定的适用主体", "", "通过接受捐献、购买、代存等方式收集其他具有保存价值的城建档案", .choice⟩
theorem rule_0567c9cbefc0_9 (e : Evidence) :
    review check_0567c9cbefc0_9 e = outcome check_0567c9cbefc0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0567c9cbefc0_9.context = .yes ∧ e.party check_0567c9cbefc0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0567c9cbefc0_9.action = .yes ∧ qualification check_0567c9cbefc0_9 e = .yes :=
  review_iff check_0567c9cbefc0_9 e
example : tests check_0567c9cbefc0_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第四十一条（节选）　古树名木、古树名木后备资源的养护管理责任单位（以下简称养护管理责任单位）和养护管理责任人应当按照规定实施养护管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1efe5e31b9a_41 : Rule :=
  ⟨"古树名木、古树名木后备资源的养护管理责任单位（以下简称养护管理责任单位）和养护管理责任人", "古树名木、古树名木后备资源的养护管理责任单位（以下简称养护管理责任单位）和养护管理责任人", "", "按照规定实施养护管理", .duty⟩
theorem rule_a1efe5e31b9a_41 (e : Evidence) :
    review check_a1efe5e31b9a_41 e = outcome check_a1efe5e31b9a_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1efe5e31b9a_41.context = .yes ∧ e.party check_a1efe5e31b9a_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1efe5e31b9a_41.action = .yes ∧ qualification check_a1efe5e31b9a_41 e = .yes :=
  review_iff check_a1efe5e31b9a_41 e
example : tests check_a1efe5e31b9a_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三十四条（节选）　埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行破路抢修，并同时通知市政设施行政主管部门和公安交通管理部门，在二十四小时内按照有关规定补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_986a460e49dd_34 : Rule :=
  ⟨"埋设在城市道路下的管线发生故障需要紧急抢修的，", "本分句依上下文确定的适用主体", "", "先行破路抢修，并同时通知市政设施行政主管部门和公安交通管理部门，在二十四小时内按照有关规定补办批准手续", .choice⟩
theorem rule_986a460e49dd_34 (e : Evidence) :
    review check_986a460e49dd_34 e = outcome check_986a460e49dd_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_986a460e49dd_34.context = .yes ∧ e.party check_986a460e49dd_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_986a460e49dd_34.action = .yes ∧ qualification check_986a460e49dd_34 e = .yes :=
  review_iff check_986a460e49dd_34 e
example : tests check_986a460e49dd_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第二十七条（节选）　现有排放恶臭污染物的化工、石化、制药、制革、骨胶炼制、生物发酵、饲料加工等行业的企业单位，应当在市生态环境主管部门规定的期限内进行技术改造和工艺更新，防止恶臭污染物排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98dd6e7f29af_27 : Rule :=
  ⟨"现有排放恶臭污染物的化工、石化、制药、制革、骨胶炼制、生物发酵、饲料加工等行业的企业单位，", "本分句依上下文确定的适用主体", "", "在市生态环境主管部门规定的期限内进行技术改造和工艺更新，防止恶臭污染物排放", .duty⟩
theorem rule_98dd6e7f29af_27 (e : Evidence) :
    review check_98dd6e7f29af_27 e = outcome check_98dd6e7f29af_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_98dd6e7f29af_27.context = .yes ∧ e.party check_98dd6e7f29af_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98dd6e7f29af_27.action = .yes ∧ qualification check_98dd6e7f29af_27 e = .yes :=
  review_iff check_98dd6e7f29af_27 e
example : tests check_98dd6e7f29af_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第十六条（节选）　幼儿园提供餐饮服务，应当符合有关法律、法规的规定，落实各项食品安全要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7cc8d1f1f843_16 : Rule :=
  ⟨"幼儿园提供餐饮服务，", "本分句依上下文确定的适用主体", "", "符合有关法律、法规的规定，落实各项食品安全要求", .duty⟩
theorem rule_7cc8d1f1f843_16 (e : Evidence) :
    review check_7cc8d1f1f843_16 e = outcome check_7cc8d1f1f843_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cc8d1f1f843_16.context = .yes ∧ e.party check_7cc8d1f1f843_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cc8d1f1f843_16.action = .yes ∧ qualification check_7cc8d1f1f843_16 e = .yes :=
  review_iff check_7cc8d1f1f843_16 e
example : tests check_7cc8d1f1f843_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第二十一条（节选）　劳务派遣单位应当对被派遣劳动者进行必要的安全生产教育和培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d54bd2d8dd6_21 : Rule :=
  ⟨"劳务派遣单位", "劳务派遣单位", "", "对被派遣劳动者进行必要的安全生产教育和培训", .duty⟩
theorem rule_0d54bd2d8dd6_21 (e : Evidence) :
    review check_0d54bd2d8dd6_21 e = outcome check_0d54bd2d8dd6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d54bd2d8dd6_21.context = .yes ∧ e.party check_0d54bd2d8dd6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d54bd2d8dd6_21.action = .yes ∧ qualification check_0d54bd2d8dd6_21 e = .yes :=
  review_iff check_0d54bd2d8dd6_21 e
example : tests check_0d54bd2d8dd6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第三十条（节选）　监督检查不得影响被检查单位正常的生产经营活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0d54bd2d8dd6_30 : Rule :=
  ⟨"监督检查", "本分句依上下文确定的适用主体", "", "影响被检查单位正常的生产经营活动", .ban⟩
theorem rule_0d54bd2d8dd6_30 (e : Evidence) :
    review check_0d54bd2d8dd6_30 e = outcome check_0d54bd2d8dd6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d54bd2d8dd6_30.context = .yes ∧ e.party check_0d54bd2d8dd6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d54bd2d8dd6_30.action = .yes ∧ qualification check_0d54bd2d8dd6_30 e = .yes :=
  review_iff check_0d54bd2d8dd6_30 e
example : tests check_0d54bd2d8dd6_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第八条（节选）　新建、改建、扩建项目的工业热力防护设施，应当与主体设施同时设计、同时建设、同时验收、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e37fe7aefd50_8 : Rule :=
  ⟨"新建、改建、扩建项目的工业热力防护设施，", "本分句依上下文确定的适用主体", "", "与主体设施同时设计、同时建设、同时验收、同时投入使用", .duty⟩
theorem rule_e37fe7aefd50_8 (e : Evidence) :
    review check_e37fe7aefd50_8 e = outcome check_e37fe7aefd50_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e37fe7aefd50_8.context = .yes ∧ e.party check_e37fe7aefd50_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e37fe7aefd50_8.action = .yes ∧ qualification check_e37fe7aefd50_8 e = .yes :=
  review_iff check_e37fe7aefd50_8 e
example : tests check_e37fe7aefd50_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第二十八条（节选）　信用、交通、医疗、就业、社保、教育、环境、气象、企业登记监管等民生保障服务相关领域的政务数据资源应当优先向社会开放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0fc2a046ba2_28 : Rule :=
  ⟨"信用、交通、医疗、就业、社保、教育、环境、气象、企业登记监管等民生保障服务相关领域的政务数据资源", "本分句依上下文确定的适用主体", "优先", "向社会开放", .duty⟩
theorem rule_b0fc2a046ba2_28 (e : Evidence) :
    review check_b0fc2a046ba2_28 e = outcome check_b0fc2a046ba2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0fc2a046ba2_28.context = .yes ∧ e.party check_b0fc2a046ba2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0fc2a046ba2_28.action = .yes ∧ qualification check_b0fc2a046ba2_28 e = .yes :=
  review_iff check_b0fc2a046ba2_28 e
example : tests check_b0fc2a046ba2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第十五条（节选）　在批准前应当征得国务院文物行政部门同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61f5ef844891_15 : Rule :=
  ⟨"在批准前", "本分句依上下文确定的适用主体", "", "征得国务院文物行政部门同意", .duty⟩
theorem rule_61f5ef844891_15 (e : Evidence) :
    review check_61f5ef844891_15 e = outcome check_61f5ef844891_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f5ef844891_15.context = .yes ∧ e.party check_61f5ef844891_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f5ef844891_15.action = .yes ∧ qualification check_61f5ef844891_15 e = .yes :=
  review_iff check_61f5ef844891_15 e
example : tests check_61f5ef844891_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第七条（节选）　市和区、县（市）人民政府应当有计划地开展残疾预防工作，建立健全出生缺陷预防和早期发现、早期治疗机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8507bae058c_7 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "", "有计划地开展残疾预防工作，建立健全出生缺陷预防和早期发现、早期治疗机制", .duty⟩
theorem rule_b8507bae058c_7 (e : Evidence) :
    review check_b8507bae058c_7 e = outcome check_b8507bae058c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8507bae058c_7.context = .yes ∧ e.party check_b8507bae058c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8507bae058c_7.action = .yes ∧ qualification check_b8507bae058c_7 e = .yes :=
  review_iff check_b8507bae058c_7 e
example : tests check_b8507bae058c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第十一条（节选）　市和区、县（市）人民政府卫生行政部门应当组织专门医疗机构为重度精神残疾人免费提供基本公共卫生服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8507bae058c_11 : Rule :=
  ⟨"市和区、县（市）人民政府卫生行政部门", "市和区、县（市）人民政府卫生行政部门", "", "组织专门医疗机构为重度精神残疾人免费提供基本公共卫生服务", .duty⟩
theorem rule_b8507bae058c_11 (e : Evidence) :
    review check_b8507bae058c_11 e = outcome check_b8507bae058c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8507bae058c_11.context = .yes ∧ e.party check_b8507bae058c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8507bae058c_11.action = .yes ∧ qualification check_b8507bae058c_11 e = .yes :=
  review_iff check_b8507bae058c_11 e
example : tests check_b8507bae058c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第四十条（节选）　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏等措施，并建设地下水水质监测井进行监测，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f52b376657da_40 : Rule :=
  ⟨"化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，", "本分句依上下文确定的适用主体", "", "采取防渗漏等措施，并建设地下水水质监测井进行监测，防止地下水污染", .duty⟩
theorem rule_f52b376657da_40 (e : Evidence) :
    review check_f52b376657da_40 e = outcome check_f52b376657da_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f52b376657da_40.context = .yes ∧ e.party check_f52b376657da_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f52b376657da_40.action = .yes ∧ qualification check_f52b376657da_40 e = .yes :=
  review_iff check_f52b376657da_40 e
example : tests check_f52b376657da_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc14bdf008f2
原文节选
第三十三条（节选）　市和区、县（市）城乡建设主管部门应当会同自然资源等有关主管部门，按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c4013472330_33 : Rule :=
  ⟨"市和区、县（市）城乡建设主管部门", "市和区、县（市）城乡建设主管部门", "", "会同自然资源等有关主管部门，按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .duty⟩
theorem rule_0c4013472330_33 (e : Evidence) :
    review check_0c4013472330_33 e = outcome check_0c4013472330_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c4013472330_33.context = .yes ∧ e.party check_0c4013472330_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c4013472330_33.action = .yes ∧ qualification check_0c4013472330_33 e = .yes :=
  review_iff check_0c4013472330_33 e
example : tests check_0c4013472330_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十一条（节选）　有关主管部门接到报告后，应当对违法行为依法进行处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81d0ef21968e_41 : Rule :=
  ⟨"有关主管部门接到报告后，", "本分句依上下文确定的适用主体", "", "对违法行为依法进行处理", .duty⟩
theorem rule_81d0ef21968e_41 (e : Evidence) :
    review check_81d0ef21968e_41 e = outcome check_81d0ef21968e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d0ef21968e_41.context = .yes ∧ e.party check_81d0ef21968e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d0ef21968e_41.action = .yes ∧ qualification check_81d0ef21968e_41 e = .yes :=
  review_iff check_81d0ef21968e_41 e
example : tests check_81d0ef21968e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f6b55834bb8
原文节选
第十九条（节选）　血站应当加强献血档案信息化建设和管理，依法记录献血者献血时间、献血量等信息，并对献血者个人信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba83d0091929_19 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "加强献血档案信息化建设和管理，依法记录献血者献血时间、献血量等信息，并对献血者个人信息予以保密", .duty⟩
theorem rule_ba83d0091929_19 (e : Evidence) :
    review check_ba83d0091929_19 e = outcome check_ba83d0091929_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba83d0091929_19.context = .yes ∧ e.party check_ba83d0091929_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba83d0091929_19.action = .yes ∧ qualification check_ba83d0091929_19 e = .yes :=
  review_iff check_ba83d0091929_19 e
example : tests check_ba83d0091929_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第三十七条（节选）　街道办事处、乡（镇）人民政府应当协助市或者区、县（市）人民政府有关主管部门做好住宅电梯事故调查处理、隐患整改、日常监督检查等安全管理工作，协调、解决住宅电梯使用安全引发的矛盾纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14b30ad9922a_37 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "街道办事处、乡（镇）人民政府", "", "协助市或者区、县（市）人民政府有关主管部门做好住宅电梯事故调查处理、隐患整改、日常监督检查等安全管理工作，协调、解决住宅电梯使用安全引发的矛盾纠纷", .duty⟩
theorem rule_14b30ad9922a_37 (e : Evidence) :
    review check_14b30ad9922a_37 e = outcome check_14b30ad9922a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_14b30ad9922a_37.context = .yes ∧ e.party check_14b30ad9922a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14b30ad9922a_37.action = .yes ∧ qualification check_14b30ad9922a_37 e = .yes :=
  review_iff check_14b30ad9922a_37 e
example : tests check_14b30ad9922a_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba09269a45155
原文节选
第四十一条（节选）　市和区、县（市）知识产权主管部门和知识产权管理部门应当公开投诉、举报的方式和渠道，依法处理收到的投诉和举报，并及时将处理结果告知投诉人或者举报人，并对投诉、举报内容和投诉人、举报人信息依法予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e39de1ad2ede_41 : Rule :=
  ⟨"市和区、县（市）知识产权主管部门和知识产权管理部门", "市和区、县（市）知识产权主管部门和知识产权管理部门", "", "公开投诉、举报的方式和渠道，依法处理收到的投诉和举报，并及时将处理结果告知投诉人或者举报人，并对投诉、举报内容和投诉人、举报人信息依法予以保密", .duty⟩
theorem rule_e39de1ad2ede_41 (e : Evidence) :
    review check_e39de1ad2ede_41 e = outcome check_e39de1ad2ede_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e39de1ad2ede_41.context = .yes ∧ e.party check_e39de1ad2ede_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e39de1ad2ede_41.action = .yes ∧ qualification check_e39de1ad2ede_41 e = .yes :=
  review_iff check_e39de1ad2ede_41 e
example : tests check_e39de1ad2ede_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十一条（节选）　环境保护、医药卫生和计划生育机构应当结合环境保护、资源合理利用、医疗保健、计划生育等方面内容开展科普工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8911e70accc4_21 : Rule :=
  ⟨"环境保护、医药卫生和计划生育机构", "环境保护、医药卫生和计划生育机构", "", "结合环境保护、资源合理利用、医疗保健、计划生育等方面内容开展科普工作", .duty⟩
theorem rule_8911e70accc4_21 (e : Evidence) :
    review check_8911e70accc4_21 e = outcome check_8911e70accc4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8911e70accc4_21.context = .yes ∧ e.party check_8911e70accc4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8911e70accc4_21.action = .yes ∧ qualification check_8911e70accc4_21 e = .yes :=
  review_iff check_8911e70accc4_21 e
example : tests check_8911e70accc4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
原文节选
第四十一条（节选）　市人民政府应当完善科技创新国际交流合作机制，积极融入“一带一路”国际科技合作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c66ead70a2b7_41 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "完善科技创新国际交流合作机制，积极融入“一带一路”国际科技合作", .duty⟩
theorem rule_c66ead70a2b7_41 (e : Evidence) :
    review check_c66ead70a2b7_41 e = outcome check_c66ead70a2b7_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c66ead70a2b7_41.context = .yes ∧ e.party check_c66ead70a2b7_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c66ead70a2b7_41.action = .yes ∧ qualification check_c66ead70a2b7_41 e = .yes :=
  review_iff check_c66ead70a2b7_41 e
example : tests check_c66ead70a2b7_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第十七条（节选）　存在职业病危害的用人单位，应当委托具有相应资质的职业卫生技术服务机构，每年至少进行一次职业病危害因素检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2510e7210ace_17 : Rule :=
  ⟨"存在职业病危害的用人单位，", "本分句依上下文确定的适用主体", "", "委托具有相应资质的职业卫生技术服务机构，每年至少进行一次职业病危害因素检测", .duty⟩
theorem rule_2510e7210ace_17 (e : Evidence) :
    review check_2510e7210ace_17 e = outcome check_2510e7210ace_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2510e7210ace_17.context = .yes ∧ e.party check_2510e7210ace_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2510e7210ace_17.action = .yes ∧ qualification check_2510e7210ace_17 e = .yes :=
  review_iff check_2510e7210ace_17 e
example : tests check_2510e7210ace_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第十三条（节选）　防雷装置设计未经审核或者审核不合格的，不得施工；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a042d6476bf_13 : Rule :=
  ⟨"防雷装置设计未经审核或者审核不合格的，", "本分句依上下文确定的适用主体", "", "施工", .ban⟩
theorem rule_1a042d6476bf_13 (e : Evidence) :
    review check_1a042d6476bf_13 e = outcome check_1a042d6476bf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a042d6476bf_13.context = .yes ∧ e.party check_1a042d6476bf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a042d6476bf_13.action = .yes ∧ qualification check_1a042d6476bf_13 e = .yes :=
  review_iff check_1a042d6476bf_13 e
example : tests check_1a042d6476bf_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
