import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第七条（节选）　任何单位和个人对破坏环城水带内河道、滨水绿地及其附属设施的行为，有权向人民政府及其有关部门举报。
权利行使对象核对
-/
def check_40258fe1ead0_7 : Rule := ⟨"任何单位和个人对破坏环城水带内河道、滨水绿地及其附属设施的行为，", .right, none, "人民政府及其有关部门", "举报", ""⟩
theorem rule_40258fe1ead0_7 (e : Evidence) (c : Claim) :
    review check_40258fe1ead0_7 e c = .matched ↔ matchesRule check_40258fe1ead0_7 e c :=
  matches_iff check_40258fe1ead0_7 e c
example : tests check_40258fe1ead0_7 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第二十条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_6d9f1df4566d_20 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_6d9f1df4566d_20 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_20 e c = .matched ↔ matchesRule check_6d9f1df4566d_20 e c :=
  matches_iff check_6d9f1df4566d_20 e c
example : tests check_6d9f1df4566d_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和旗县区人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_6d9f1df4566d_51 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和旗县区人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_6d9f1df4566d_51 (e : Evidence) (c : Claim) :
    review check_6d9f1df4566d_51 e c = .matched ↔ matchesRule check_6d9f1df4566d_51 e c :=
  matches_iff check_6d9f1df4566d_51 e c
example : tests check_6d9f1df4566d_51 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第二十九条（节选）　常务委员会主任会议，可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_1e6d29cf4ee6_29 : Rule := ⟨"常务委员会主任会议，", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_1e6d29cf4ee6_29 (e : Evidence) (c : Claim) :
    review check_1e6d29cf4ee6_29 e c = .matched ↔ matchesRule check_1e6d29cf4ee6_29 e c :=
  matches_iff check_1e6d29cf4ee6_29 e c
example : tests check_1e6d29cf4ee6_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第七条（节选）　市人大常委会主任会议、市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人大各专门委员会以及市人大常委会组成人员五人以上联名，可以向市人大常委会提出有关重大事项的议案。
可选程序对象核对
-/
def check_ae071b282b93_7 : Rule := ⟨"市人大常委会主任会议、市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人大各专门委员会以及市人大常委会组成人员五人以上联名，", .permission, none, "市人大常委会", "提出", "有关重大事项的议案"⟩
theorem rule_ae071b282b93_7 (e : Evidence) (c : Claim) :
    review check_ae071b282b93_7 e c = .matched ↔ matchesRule check_ae071b282b93_7 e c :=
  matches_iff check_ae071b282b93_7 e c
example : tests check_ae071b282b93_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十五条（节选）　常务委员会主任会议，可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_225dcff0277c_15 : Rule := ⟨"常务委员会主任会议，", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_225dcff0277c_15 (e : Evidence) (c : Claim) :
    review check_225dcff0277c_15 e c = .matched ↔ matchesRule check_225dcff0277c_15 e c :=
  matches_iff check_225dcff0277c_15 e c
example : tests check_225dcff0277c_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十九条（节选）　大会闭会期间，可以向市人民代表大会常务委员会提出辞职，
可选程序对象核对
-/
def check_c55ad1cb84af_49 : Rule := ⟨"大会闭会期间，", .permission, none, "市人民代表大会常务委员会", "提出", "辞职"⟩
theorem rule_c55ad1cb84af_49 (e : Evidence) (c : Claim) :
    review check_c55ad1cb84af_49 e c = .matched ↔ matchesRule check_c55ad1cb84af_49 e c :=
  matches_iff check_c55ad1cb84af_49 e c
example : tests check_c55ad1cb84af_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十二条（节选）　从事工业、建筑、餐饮、医疗等活动并向排水设施排放污水的企业事业单位、个体工商户（以下简称排水户），应当向区人民政府城市排水主管部门申请领取污水排入排水管网许可证。
义务接收对象核对
-/
def check_8b736f9ce5ff_22 : Rule := ⟨"从事工业、建筑、餐饮、医疗等活动并向排水设施排放污水的企业事业单位、个体工商户（以下简称排水户），", .obligation, none, "区人民政府城市排水主管部门", "申请", "领取污水排入排水管网许可证"⟩
theorem rule_8b736f9ce5ff_22 (e : Evidence) (c : Claim) :
    review check_8b736f9ce5ff_22 e c = .matched ↔ matchesRule check_8b736f9ce5ff_22 e c :=
  matches_iff check_8b736f9ce5ff_22 e c
example : tests check_8b736f9ce5ff_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第九条（节选）　任何单位和个人对破坏大黑河郊野公园生态环境和人文休闲景观的行为，有权向人民政府及其有关部门举报。
权利行使对象核对
-/
def check_e2fa5d33bf04_9 : Rule := ⟨"任何单位和个人对破坏大黑河郊野公园生态环境和人文休闲景观的行为，", .right, none, "人民政府及其有关部门", "举报", ""⟩
theorem rule_e2fa5d33bf04_9 (e : Evidence) (c : Claim) :
    review check_e2fa5d33bf04_9 e c = .matched ↔ matchesRule check_e2fa5d33bf04_9 e c :=
  matches_iff check_e2fa5d33bf04_9 e c
example : tests check_e2fa5d33bf04_9 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文节选
第六条（节选）　新建产生排放单位和收集加工单位，应当向市生态环境主管部门申请办理环保审批手续，
义务接收对象核对
-/
def check_cea6d59afd3e_6 : Rule := ⟨"新建产生排放单位和收集加工单位，", .obligation, none, "市生态环境主管部门", "申请", "办理环保审批手续"⟩
theorem rule_cea6d59afd3e_6 (e : Evidence) (c : Claim) :
    review check_cea6d59afd3e_6 e c = .matched ↔ matchesRule check_cea6d59afd3e_6 e c :=
  matches_iff check_cea6d59afd3e_6 e c
example : tests check_cea6d59afd3e_6 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十条（节选）　具备旅游业务经营条件的饭店、商场、度假村、游乐场等，可以向市人民政府旅游行政主管部门提出申请，
可选程序对象核对
-/
def check_664afed4335e_20 : Rule := ⟨"具备旅游业务经营条件的饭店、商场、度假村、游乐场等，", .permission, none, "市人民政府旅游行政主管部门", "提出", "申请"⟩
theorem rule_664afed4335e_20 (e : Evidence) (c : Claim) :
    review check_664afed4335e_20 e c = .matched ↔ matchesRule check_664afed4335e_20 e c :=
  matches_iff check_664afed4335e_20 e c
example : tests check_664afed4335e_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十三条（节选）　具备旅游汽车出租条件的经营者，可以向市人民政府旅游行政主管部门申请，
可选程序对象核对
-/
def check_664afed4335e_23 : Rule := ⟨"具备旅游汽车出租条件的经营者，", .permission, none, "市人民政府旅游行政主管部门", "申请", ""⟩
theorem rule_664afed4335e_23 (e : Evidence) (c : Claim) :
    review check_664afed4335e_23 e c = .matched ↔ matchesRule check_664afed4335e_23 e c :=
  matches_iff check_664afed4335e_23 e c
example : tests check_664afed4335e_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
