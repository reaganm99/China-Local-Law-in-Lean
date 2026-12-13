import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十九条（节选）　区（市、县）人民代表大会常务委员会讨论、决定本行政区域内的重大事项，可以根据实际，参照本规定执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_632d27a5ca05_19 : Rule :=
  ⟨"区（市、县）人民代表大会常务委员会讨论、决定本行政区域内的重大事项，", "本分句依上下文确定的适用主体", "", "根据实际，参照本规定执行", .choice⟩
theorem rule_632d27a5ca05_19 (e : Evidence) :
    review check_632d27a5ca05_19 e = outcome check_632d27a5ca05_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_632d27a5ca05_19.context = .yes ∧ e.party check_632d27a5ca05_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_632d27a5ca05_19.action = .yes ∧ qualification check_632d27a5ca05_19 e = .yes :=
  review_iff check_632d27a5ca05_19 e
example : tests check_632d27a5ca05_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十二条（节选）　人民调解员任期3年，任期届满可以连选连任或者续聘；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_619a5241e8c3_12 : Rule :=
  ⟨"人民调解员任期3年，任期届满", "本分句依上下文确定的适用主体", "", "连选连任或者续聘", .choice⟩
theorem rule_619a5241e8c3_12 (e : Evidence) :
    review check_619a5241e8c3_12 e = outcome check_619a5241e8c3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_619a5241e8c3_12.context = .yes ∧ e.party check_619a5241e8c3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_619a5241e8c3_12.action = .yes ∧ qualification check_619a5241e8c3_12 e = .yes :=
  review_iff check_619a5241e8c3_12 e
example : tests check_619a5241e8c3_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第六条（节选）　旅游重点建设项目目录，应当明确项目开发建设的审批事项，期限以及优惠政策；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbcf66140d21_6 : Rule :=
  ⟨"旅游重点建设项目目录，", "本分句依上下文确定的适用主体", "", "明确项目开发建设的审批事项，期限以及优惠政策", .duty⟩
theorem rule_fbcf66140d21_6 (e : Evidence) :
    review check_fbcf66140d21_6 e = outcome check_fbcf66140d21_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbcf66140d21_6.context = .yes ∧ e.party check_fbcf66140d21_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbcf66140d21_6.action = .yes ∧ qualification check_fbcf66140d21_6 e = .yes :=
  review_iff check_fbcf66140d21_6 e
example : tests check_fbcf66140d21_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第二十一条（节选）　委托农村建筑工匠或者建筑施工企业建设住宅的，应当签订农村村民住宅建设施工合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb6772669a0f_21 : Rule :=
  ⟨"委托农村建筑工匠或者建筑施工企业建设住宅的，", "本分句依上下文确定的适用主体", "", "签订农村村民住宅建设施工合同", .duty⟩
theorem rule_bb6772669a0f_21 (e : Evidence) :
    review check_bb6772669a0f_21 e = outcome check_bb6772669a0f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb6772669a0f_21.context = .yes ∧ e.party check_bb6772669a0f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb6772669a0f_21.action = .yes ∧ qualification check_bb6772669a0f_21 e = .yes :=
  review_iff check_bb6772669a0f_21 e
example : tests check_bb6772669a0f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十九条（节选）　列入市人民代表大会会议议程的法规案，除常务委员会决定提请的外，有关专门委员会应当进行审议，向主席团提出审议意见，并且印发会议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01f462d4213f_19 : Rule :=
  ⟨"列入市人民代表大会会议议程的法规案，除常务委员会决定提请的外", "有关专门委员会", "", "进行审议，向主席团提出审议意见，并且印发会议", .duty⟩
theorem rule_01f462d4213f_19 (e : Evidence) :
    review check_01f462d4213f_19 e = outcome check_01f462d4213f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_01f462d4213f_19.context = .yes ∧ e.party check_01f462d4213f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01f462d4213f_19.action = .yes ∧ qualification check_01f462d4213f_19 e = .yes :=
  review_iff check_01f462d4213f_19 e
example : tests check_01f462d4213f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第九条（节选）　用于公共客运设施建设的经营权有偿使用费，应当不低于总金额的35%。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77ce5fab741e_9 : Rule :=
  ⟨"用于公共客运设施建设的经营权有偿使用费，", "本分句依上下文确定的适用主体", "", "不低于总金额的35%", .duty⟩
theorem rule_77ce5fab741e_9 (e : Evidence) :
    review check_77ce5fab741e_9 e = outcome check_77ce5fab741e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_77ce5fab741e_9.context = .yes ∧ e.party check_77ce5fab741e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77ce5fab741e_9.action = .yes ∧ qualification check_77ce5fab741e_9 e = .yes :=
  review_iff check_77ce5fab741e_9 e
example : tests check_77ce5fab741e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十六条（节选）　浪费用水或者发现浪费用水不及时整改，情节特别严重的，城市节水主管部门报经同级人民政府批准，可以在一定时间内停止供水。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_09ed195d39de_26 : Rule :=
  ⟨"浪费用水或者发现浪费用水不及时整改，情节特别严重的，城市节水主管部门报经同级人民政府批准，", "本分句依上下文确定的适用主体", "", "在一定时间内停止供水", .choice⟩
theorem rule_09ed195d39de_26 (e : Evidence) :
    review check_09ed195d39de_26 e = outcome check_09ed195d39de_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_09ed195d39de_26.context = .yes ∧ e.party check_09ed195d39de_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09ed195d39de_26.action = .yes ∧ qualification check_09ed195d39de_26 e = .yes :=
  review_iff check_09ed195d39de_26 e
example : tests check_09ed195d39de_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第二十一条（节选）　城市轨道交通线路安全重点保护区内除必需的接驳通道和市政、水利、园林、环卫、人防等工程外，不得进行其他建设活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb030e4753ed_21 : Rule :=
  ⟨"城市轨道交通线路安全重点保护区内除必需的接驳通道和市政、水利、园林、环卫、人防等工程外，", "本分句依上下文确定的适用主体", "", "进行其他建设活动", .ban⟩
theorem rule_eb030e4753ed_21 (e : Evidence) :
    review check_eb030e4753ed_21 e = outcome check_eb030e4753ed_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb030e4753ed_21.context = .yes ∧ e.party check_eb030e4753ed_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb030e4753ed_21.action = .yes ∧ qualification check_eb030e4753ed_21 e = .yes :=
  review_iff check_eb030e4753ed_21 e
example : tests check_eb030e4753ed_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第七条（节选）　各级人民政府、有关部门、街道办事处、村（居）民委员会、物业服务企业应当加强依法、文明、健康、科学养犬和狂犬病防治等宣传教育引导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36189ff49cb2_7 : Rule :=
  ⟨"各级人民政府、有关部门、街道办事处、村（居）民委员会、物业服务企业", "各级人民政府、有关部门、街道办事处、村（居）民委员会、物业服务企业", "", "加强依法、文明、健康、科学养犬和狂犬病防治等宣传教育引导", .duty⟩
theorem rule_36189ff49cb2_7 (e : Evidence) :
    review check_36189ff49cb2_7 e = outcome check_36189ff49cb2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_36189ff49cb2_7.context = .yes ∧ e.party check_36189ff49cb2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36189ff49cb2_7.action = .yes ∧ qualification check_36189ff49cb2_7 e = .yes :=
  review_iff check_36189ff49cb2_7 e
example : tests check_36189ff49cb2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三十三条（节选）　从事犬只销售、诊疗、寄养、美容等经营活动，应当依法向市场监督管理部门申请办理市场主体登记手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36189ff49cb2_33 : Rule :=
  ⟨"从事犬只销售、诊疗、寄养、美容等经营活动，", "本分句依上下文确定的适用主体", "依法", "向市场监督管理部门申请办理市场主体登记手续", .duty⟩
theorem rule_36189ff49cb2_33 (e : Evidence) :
    review check_36189ff49cb2_33 e = outcome check_36189ff49cb2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_36189ff49cb2_33.context = .yes ∧ e.party check_36189ff49cb2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36189ff49cb2_33.action = .yes ∧ qualification check_36189ff49cb2_33 e = .yes :=
  review_iff check_36189ff49cb2_33 e
example : tests check_36189ff49cb2_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十条（节选）　地下管线发生故障需要紧急抢修的，抢修单位可以先行破路抢修，同时通知市政设施管理部门和公安交通管理部门，在24小时内按照规定补办掘路手续，补缴城市道路挖掘修复费。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4af20b95db40_20 : Rule :=
  ⟨"地下管线发生故障需要紧急抢修的", "抢修单位", "", "先行破路抢修，同时通知市政设施管理部门和公安交通管理部门，在24小时内按照规定补办掘路手续，补缴城市道路挖掘修复费", .choice⟩
theorem rule_4af20b95db40_20 (e : Evidence) :
    review check_4af20b95db40_20 e = outcome check_4af20b95db40_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4af20b95db40_20.context = .yes ∧ e.party check_4af20b95db40_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4af20b95db40_20.action = .yes ∧ qualification check_4af20b95db40_20 e = .yes :=
  review_iff check_4af20b95db40_20 e
example : tests check_4af20b95db40_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第十一条（节选）　健身人员入校健身，应当办理登记手续，遵守学校相关管理制度，自觉服从管理，规范使用体育设施，加强自我保护，防止运动伤害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ff56ce39906_11 : Rule :=
  ⟨"健身人员入校健身，", "本分句依上下文确定的适用主体", "", "办理登记手续，遵守学校相关管理制度，自觉服从管理，规范使用体育设施，加强自我保护，防止运动伤害", .duty⟩
theorem rule_1ff56ce39906_11 (e : Evidence) :
    review check_1ff56ce39906_11 e = outcome check_1ff56ce39906_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff56ce39906_11.context = .yes ∧ e.party check_1ff56ce39906_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff56ce39906_11.action = .yes ∧ qualification check_1ff56ce39906_11 e = .yes :=
  review_iff check_1ff56ce39906_11 e
example : tests check_1ff56ce39906_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第十六条（节选）　行政机关通过共享平台获取的文书类、证照类、合同类政府数据，与纸质文书原件具有同等效力，可以作为行政管理、服务和执法的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1a988b059d1_16 : Rule :=
  ⟨"行政机关通过共享平台获取的文书类、证照类、合同类政府数据，与纸质文书原件具有同等效力，", "本分句依上下文确定的适用主体", "", "作为行政管理、服务和执法的依据", .choice⟩
theorem rule_d1a988b059d1_16 (e : Evidence) :
    review check_d1a988b059d1_16 e = outcome check_d1a988b059d1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a988b059d1_16.context = .yes ∧ e.party check_d1a988b059d1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a988b059d1_16.action = .yes ∧ qualification check_d1a988b059d1_16 e = .yes :=
  review_iff check_d1a988b059d1_16 e
example : tests check_d1a988b059d1_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十四条（节选）　重度残疾人可以有1名陪护人员免费陪同进入；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_064d3b7bbd89_14 : Rule :=
  ⟨"重度残疾人", "本分句依上下文确定的适用主体", "", "有1名陪护人员免费陪同进入", .choice⟩
theorem rule_064d3b7bbd89_14 (e : Evidence) :
    review check_064d3b7bbd89_14 e = outcome check_064d3b7bbd89_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_064d3b7bbd89_14.context = .yes ∧ e.party check_064d3b7bbd89_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_064d3b7bbd89_14.action = .yes ∧ qualification check_064d3b7bbd89_14 e = .yes :=
  review_iff check_064d3b7bbd89_14 e
example : tests check_064d3b7bbd89_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第五条（节选）　发展改革、公安、财政、市场监管、自然资源和规划、生态环境、林业、卫生健康、人力资源社会保障、综合行政执法（城市管理、园林绿化）、交通、民族宗教、侨务、水务、文化和旅游等主管部门，应当按照各自职责做好殡葬管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db227fe0cec8_5 : Rule :=
  ⟨"发展改革、公安、财政、市场监管、自然资源和规划、生态环境、林业、卫生健康、人力资源社会保障、综合行政执法（城市管理、园林绿化）、交通、民族宗教、侨务、水务、文化和旅游等主管部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好殡葬管理的相关工作", .duty⟩
theorem rule_db227fe0cec8_5 (e : Evidence) :
    review check_db227fe0cec8_5 e = outcome check_db227fe0cec8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_db227fe0cec8_5.context = .yes ∧ e.party check_db227fe0cec8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db227fe0cec8_5.action = .yes ∧ qualification check_db227fe0cec8_5 e = .yes :=
  review_iff check_db227fe0cec8_5 e
example : tests check_db227fe0cec8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第十六条（节选）　新建、改建城市道路，应当保证道路宽度、间距、转弯半径、净空高度、承载力以及消防车回车场等符合消防技术标准，设置完善的消防站出警便利通道。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf892b4be120_16 : Rule :=
  ⟨"新建、改建城市道路，", "本分句依上下文确定的适用主体", "", "保证道路宽度、间距、转弯半径、净空高度、承载力以及消防车回车场等符合消防技术标准，设置完善的消防站出警便利通道", .duty⟩
theorem rule_cf892b4be120_16 (e : Evidence) :
    review check_cf892b4be120_16 e = outcome check_cf892b4be120_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf892b4be120_16.context = .yes ∧ e.party check_cf892b4be120_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf892b4be120_16.action = .yes ∧ qualification check_cf892b4be120_16 e = .yes :=
  review_iff check_cf892b4be120_16 e
example : tests check_cf892b4be120_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第十八条（节选）　无市政消火栓、消防供水不足或者消防取水困难的区域，县级人民政府应当根据消防需要修建或者完善消防供水设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf892b4be120_18 : Rule :=
  ⟨"无市政消火栓、消防供水不足或者消防取水困难的区域", "县级人民政府", "", "根据消防需要修建或者完善消防供水设施", .duty⟩
theorem rule_cf892b4be120_18 (e : Evidence) :
    review check_cf892b4be120_18 e = outcome check_cf892b4be120_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf892b4be120_18.context = .yes ∧ e.party check_cf892b4be120_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf892b4be120_18.action = .yes ∧ qualification check_cf892b4be120_18 e = .yes :=
  review_iff check_cf892b4be120_18 e
example : tests check_cf892b4be120_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第二十七条（节选）　消防控制室应当实行24小时值班。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf892b4be120_27 : Rule :=
  ⟨"消防控制室", "本分句依上下文确定的适用主体", "", "实行24小时值班", .duty⟩
theorem rule_cf892b4be120_27 (e : Evidence) :
    review check_cf892b4be120_27 e = outcome check_cf892b4be120_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf892b4be120_27.context = .yes ∧ e.party check_cf892b4be120_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf892b4be120_27.action = .yes ∧ qualification check_cf892b4be120_27 e = .yes :=
  review_iff check_cf892b4be120_27 e
example : tests check_cf892b4be120_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十八条（节选）　采集国家一、二级保护野生植物，应当征得湿地公园管理机构同意，并依法申请采集证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c73f9a51d1e1_18 : Rule :=
  ⟨"采集国家一、二级保护野生植物，", "本分句依上下文确定的适用主体", "", "征得湿地公园管理机构同意，并依法申请采集证", .duty⟩
theorem rule_c73f9a51d1e1_18 (e : Evidence) :
    review check_c73f9a51d1e1_18 e = outcome check_c73f9a51d1e1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c73f9a51d1e1_18.context = .yes ∧ e.party check_c73f9a51d1e1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c73f9a51d1e1_18.action = .yes ∧ qualification check_c73f9a51d1e1_18 e = .yes :=
  review_iff check_c73f9a51d1e1_18 e
example : tests check_c73f9a51d1e1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第七条（节选）　社区建设和治理，应当以服务管理完善、治安秩序良好、文化生活丰富、社区环境优美、公众广泛参与、社区文明和谐和居民满意为目标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9eca3a134421_7 : Rule :=
  ⟨"社区建设和治理，", "本分句依上下文确定的适用主体", "", "以服务管理完善、治安秩序良好、文化生活丰富、社区环境优美、公众广泛参与、社区文明和谐和居民满意为目标", .duty⟩
theorem rule_9eca3a134421_7 (e : Evidence) :
    review check_9eca3a134421_7 e = outcome check_9eca3a134421_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eca3a134421_7.context = .yes ∧ e.party check_9eca3a134421_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eca3a134421_7.action = .yes ∧ qualification check_9eca3a134421_7 e = .yes :=
  review_iff check_9eca3a134421_7 e
example : tests check_9eca3a134421_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十三条（节选）　依法进行查询的单位，应当对档案、信息情况予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_454554ce01c4_43 : Rule :=
  ⟨"依法进行查询的单位，", "本分句依上下文确定的适用主体", "", "对档案、信息情况予以保密", .duty⟩
theorem rule_454554ce01c4_43 (e : Evidence) :
    review check_454554ce01c4_43 e = outcome check_454554ce01c4_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_454554ce01c4_43.context = .yes ∧ e.party check_454554ce01c4_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_454554ce01c4_43.action = .yes ∧ qualification check_454554ce01c4_43 e = .yes :=
  review_iff check_454554ce01c4_43 e
example : tests check_454554ce01c4_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第七条（节选）　县级以上人民政府卫生和计划生育行政主管部门，应当对经过批准进行胎儿性别鉴定、人工终止妊娠手术活动的医疗保健、计划生育技术服务机构登记，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4eca6855f486_7 : Rule :=
  ⟨"县级以上人民政府卫生和计划生育行政主管部门，", "本分句依上下文确定的适用主体", "", "对经过批准进行胎儿性别鉴定、人工终止妊娠手术活动的医疗保健、计划生育技术服务机构登记，并向社会公布", .duty⟩
theorem rule_4eca6855f486_7 (e : Evidence) :
    review check_4eca6855f486_7 e = outcome check_4eca6855f486_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eca6855f486_7.context = .yes ∧ e.party check_4eca6855f486_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eca6855f486_7.action = .yes ∧ qualification check_4eca6855f486_7 e = .yes :=
  review_iff check_4eca6855f486_7 e
example : tests check_4eca6855f486_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十四条（节选）　高等院校、科研机构和科学类社会团体应当建立科普组织，负责组织和推动教师、学生、科研人员以及其他科普工作者深入社区、乡村开展科普活动、科普研究。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61c8de13d92_14 : Rule :=
  ⟨"高等院校、科研机构和科学类社会团体", "本分句依上下文确定的适用主体", "", "建立科普组织，负责组织和推动教师、学生、科研人员以及其他科普工作者深入社区、乡村开展科普活动、科普研究", .duty⟩
theorem rule_c61c8de13d92_14 (e : Evidence) :
    review check_c61c8de13d92_14 e = outcome check_c61c8de13d92_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61c8de13d92_14.context = .yes ∧ e.party check_c61c8de13d92_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61c8de13d92_14.action = .yes ∧ qualification check_c61c8de13d92_14 e = .yes :=
  review_iff check_c61c8de13d92_14 e
example : tests check_c61c8de13d92_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第十七条（节选）　县级以上人民政府应当加强与京津冀、长三角、粤港澳大湾区、成渝经济圈等重大战略区域和省内外其他地区的科技创新合作，推动创新资源整合与开放共享，促进各类创新要素合理流动和高效集聚。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cbb6ac70293_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强与京津冀、长三角、粤港澳大湾区、成渝经济圈等重大战略区域和省内外其他地区的科技创新合作，推动创新资源整合与开放共享，促进各类创新要素合理流动和高效集聚", .duty⟩
theorem rule_8cbb6ac70293_17 (e : Evidence) :
    review check_8cbb6ac70293_17 e = outcome check_8cbb6ac70293_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cbb6ac70293_17.context = .yes ∧ e.party check_8cbb6ac70293_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cbb6ac70293_17.action = .yes ∧ qualification check_8cbb6ac70293_17 e = .yes :=
  review_iff check_8cbb6ac70293_17 e
example : tests check_8cbb6ac70293_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第二十条（节选）　科技部门应当会同数据主管部门制定政策措施支持算力领域关键技术研究，推动算力技术创新和成果转化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3df7a14eb5b1_20 : Rule :=
  ⟨"科技部门", "科技部门", "", "会同数据主管部门制定政策措施支持算力领域关键技术研究，推动算力技术创新和成果转化", .duty⟩
theorem rule_3df7a14eb5b1_20 (e : Evidence) :
    review check_3df7a14eb5b1_20 e = outcome check_3df7a14eb5b1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3df7a14eb5b1_20.context = .yes ∧ e.party check_3df7a14eb5b1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3df7a14eb5b1_20.action = .yes ∧ qualification check_3df7a14eb5b1_20 e = .yes :=
  review_iff check_3df7a14eb5b1_20 e
example : tests check_3df7a14eb5b1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十二条（节选）　山体植被生态修复应当按照保护优先、一山一策的方式实施，合理配置乔、灌、草、藤等植物，保护生物多样性，提高山体植被综合覆盖度，恢复、增强和提升山体自然景观、生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43158a6b936e_12 : Rule :=
  ⟨"山体植被生态修复", "本分句依上下文确定的适用主体", "", "按照保护优先、一山一策的方式实施，合理配置乔、灌、草、藤等植物，保护生物多样性，提高山体植被综合覆盖度，恢复、增强和提升山体自然景观、生态功能", .duty⟩
theorem rule_43158a6b936e_12 (e : Evidence) :
    review check_43158a6b936e_12 e = outcome check_43158a6b936e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_43158a6b936e_12.context = .yes ∧ e.party check_43158a6b936e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43158a6b936e_12.action = .yes ∧ qualification check_43158a6b936e_12 e = .yes :=
  review_iff check_43158a6b936e_12 e
example : tests check_43158a6b936e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十一条（节选）　在道路上开口或者封闭路口，设置、调整客运站（点）、公交站（点）、公交线路、公交专用车道，应当征求公安交通主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff29260a9f8b_11 : Rule :=
  ⟨"在道路上开口或者封闭路口，设置、调整客运站（点）、公交站（点）、公交线路、公交专用车道，", "本分句依上下文确定的适用主体", "", "征求公安交通主管部门的意见", .duty⟩
theorem rule_ff29260a9f8b_11 (e : Evidence) :
    review check_ff29260a9f8b_11 e = outcome check_ff29260a9f8b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_11.context = .yes ∧ e.party check_ff29260a9f8b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_11.action = .yes ∧ qualification check_ff29260a9f8b_11 e = .yes :=
  review_iff check_ff29260a9f8b_11 e
example : tests check_ff29260a9f8b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十六条（节选）　停车场主管部门设置、调整和撤销城市道路停车泊位，应当征得公安交通主管部门的同意，并向社会公示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff29260a9f8b_26 : Rule :=
  ⟨"停车场主管部门设置、调整和撤销城市道路停车泊位，", "本分句依上下文确定的适用主体", "", "征得公安交通主管部门的同意，并向社会公示", .duty⟩
theorem rule_ff29260a9f8b_26 (e : Evidence) :
    review check_ff29260a9f8b_26 e = outcome check_ff29260a9f8b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_26.context = .yes ∧ e.party check_ff29260a9f8b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_26.action = .yes ∧ qualification check_ff29260a9f8b_26 e = .yes :=
  review_iff check_ff29260a9f8b_26 e
example : tests check_ff29260a9f8b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十八条（节选）　车站、机场、码头、旅游景区（点）、商场、医院、学校、幼儿园、大型住宅小区等场所的经营管理单位，应当在公安交通主管部门的指导下优化交通组织，采取合理化措施维护其管理范围内的交通秩序，协助公安交通主管部门疏导交通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff29260a9f8b_28 : Rule :=
  ⟨"车站、机场、码头、旅游景区（点）、商场、医院、学校、幼儿园、大型住宅小区等场所的经营管理单位，", "本分句依上下文确定的适用主体", "", "在公安交通主管部门的指导下优化交通组织，采取合理化措施维护其管理范围内的交通秩序，协助公安交通主管部门疏导交通", .duty⟩
theorem rule_ff29260a9f8b_28 (e : Evidence) :
    review check_ff29260a9f8b_28 e = outcome check_ff29260a9f8b_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_28.context = .yes ∧ e.party check_ff29260a9f8b_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_28.action = .yes ∧ qualification check_ff29260a9f8b_28 e = .yes :=
  review_iff check_ff29260a9f8b_28 e
example : tests check_ff29260a9f8b_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第四十一条（节选）　发生道路交通事故后，驾驶人应当在确保安全的情况下，立即组织车上人员疏散到路外安全地点，避免发生次生事故。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff29260a9f8b_41 : Rule :=
  ⟨"发生道路交通事故后，驾驶人", "本分句依上下文确定的适用主体", "", "在确保安全的情况下，立即组织车上人员疏散到路外安全地点，避免发生次生事故", .duty⟩
theorem rule_ff29260a9f8b_41 (e : Evidence) :
    review check_ff29260a9f8b_41 e = outcome check_ff29260a9f8b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff29260a9f8b_41.context = .yes ∧ e.party check_ff29260a9f8b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff29260a9f8b_41.action = .yes ∧ qualification check_ff29260a9f8b_41 e = .yes :=
  review_iff check_ff29260a9f8b_41 e
example : tests check_ff29260a9f8b_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第三十三条（节选）　允许进入建设控制地带和核心保护范围的车辆，应当按照规定的时间、线路、速度行驶，在规定地点停放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d95d3177fdf7_33 : Rule :=
  ⟨"允许进入建设控制地带和核心保护范围的车辆，", "本分句依上下文确定的适用主体", "", "按照规定的时间、线路、速度行驶，在规定地点停放", .duty⟩
theorem rule_d95d3177fdf7_33 (e : Evidence) :
    review check_d95d3177fdf7_33 e = outcome check_d95d3177fdf7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_d95d3177fdf7_33.context = .yes ∧ e.party check_d95d3177fdf7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d95d3177fdf7_33.action = .yes ∧ qualification check_d95d3177fdf7_33 e = .yes :=
  review_iff check_d95d3177fdf7_33 e
example : tests check_d95d3177fdf7_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第三十二条（节选）　本条例规定的相关制度，除需要根据建设发展实际逐步配套外，市人民政府及其管委会应当在本条例施行之日起3个月内制定并且公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61a23c41406f_32 : Rule :=
  ⟨"本条例规定的相关制度，除需要根据建设发展实际逐步配套外，市人民政府及其管委会", "本分句依上下文确定的适用主体", "", "在本条例施行之日起3个月内制定并且公布", .duty⟩
theorem rule_61a23c41406f_32 (e : Evidence) :
    review check_61a23c41406f_32 e = outcome check_61a23c41406f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_61a23c41406f_32.context = .yes ∧ e.party check_61a23c41406f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61a23c41406f_32.action = .yes ∧ qualification check_61a23c41406f_32 e = .yes :=
  review_iff check_61a23c41406f_32 e
example : tests check_61a23c41406f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
