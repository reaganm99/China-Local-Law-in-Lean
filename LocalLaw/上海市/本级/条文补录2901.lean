import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十二条（节选）　在市人民代表大会闭会期间，市人大常委会组成人员、各专门委员会组成人员、市长、副市长、市监察委员会主任、市高级人民法院院长、市人民检察院检察长可以向市人大常委会提出辞职，
可选程序对象核对
-/
def check_01c31fa0278a_22 : Rule := ⟨"在市人民代表大会闭会期间，市人大常委会组成人员、各专门委员会组成人员、市长、副市长、市监察委员会主任、市高级人民法院院长、市人民检察院检察长", .permission, none, "市人大常委会", "提出", "辞职"⟩
theorem rule_01c31fa0278a_22 (e : Evidence) (c : Claim) :
    review check_01c31fa0278a_22 e c = .matched ↔ matchesRule check_01c31fa0278a_22 e c :=
  matches_iff check_01c31fa0278a_22 e c
example : tests check_01c31fa0278a_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第二十八条（节选）　主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_7de648ef3620_28 : Rule := ⟨"主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_7de648ef3620_28 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_28 e c = .matched ↔ matchesRule check_7de648ef3620_28 e c :=
  matches_iff check_7de648ef3620_28 e c
example : tests check_7de648ef3620_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十二条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_7de648ef3620_32 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_7de648ef3620_32 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_32 e c = .matched ↔ matchesRule check_7de648ef3620_32 e c :=
  matches_iff check_7de648ef3620_32 e c
example : tests check_7de648ef3620_32 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第四十二条（节选）　市人民代表大会每年举行例会的时候，常务委员会、市人民政府、市高级人民法院、市人民检察院应当分别向会议提出工作报告，
义务接收对象核对
-/
def check_7de648ef3620_42 : Rule := ⟨"市人民代表大会每年举行例会的时候，常务委员会、市人民政府、市高级人民法院、市人民检察院", .obligation, some "分别", "会议", "提出", "工作报告"⟩
theorem rule_7de648ef3620_42 (e : Evidence) (c : Claim) :
    review check_7de648ef3620_42 e c = .matched ↔ matchesRule check_7de648ef3620_42 e c :=
  matches_iff check_7de648ef3620_42 e c
example : tests check_7de648ef3620_42 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第十条（节选）　在本市创办小企业，符合本市促进就业等规定的，可以向所在地的区开业指导服务部门申请一定额度的开业贷款担保和贴息。
可选程序对象核对
-/
def check_475433db1909_10 : Rule := ⟨"在本市创办小企业，符合本市促进就业等规定的，", .permission, none, "所在地的区开业指导服务部门", "申请", "一定额度的开业贷款担保和贴息"⟩
theorem rule_475433db1909_10 (e : Evidence) (c : Claim) :
    review check_475433db1909_10 e c = .matched ↔ matchesRule check_475433db1909_10 e c :=
  matches_iff check_475433db1909_10 e c
example : tests check_475433db1909_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十四条（节选）　当事人因经济困难没有委托代理人，符合法律援助事项范围和条件的，可以依法向法律援助机构申请法律援助。
可选程序对象核对
-/
def check_6fc2556db1f8_64 : Rule := ⟨"当事人因经济困难没有委托代理人，符合法律援助事项范围和条件的，", .permission, some "依法", "法律援助机构", "申请", "法律援助"⟩
theorem rule_6fc2556db1f8_64 (e : Evidence) (c : Claim) :
    review check_6fc2556db1f8_64 e c = .matched ↔ matchesRule check_6fc2556db1f8_64 e c :=
  matches_iff check_6fc2556db1f8_64 e c
example : tests check_6fc2556db1f8_64 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第十一条（节选）　市人民代表大会举行会议的时候，主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_46784262d050_11 : Rule := ⟨"市人民代表大会举行会议的时候，主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_46784262d050_11 (e : Evidence) (c : Claim) :
    review check_46784262d050_11 e c = .matched ↔ matchesRule check_46784262d050_11 e c :=
  matches_iff check_46784262d050_11 e c
example : tests check_46784262d050_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十条（节选）　市人民政府、市高级人民法院、市人民检察院和市人民代表大会各专门委员会以及区人民代表大会常务委员会，可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_46784262d050_50 : Rule := ⟨"市人民政府、市高级人民法院、市人民检察院和市人民代表大会各专门委员会以及区人民代表大会常务委员会，", .permission, some "书面", "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_46784262d050_50 (e : Evidence) (c : Claim) :
    review check_46784262d050_50 e c = .matched ↔ matchesRule check_46784262d050_50 e c :=
  matches_iff check_46784262d050_50 e c
example : tests check_46784262d050_50 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十六条（节选）　妇女联合会及其团体会员，可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_60170d42a2fb_16 : Rule := ⟨"妇女联合会及其团体会员，", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_60170d42a2fb_16 (e : Evidence) (c : Claim) :
    review check_60170d42a2fb_16 e c = .matched ↔ matchesRule check_60170d42a2fb_16 e c :=
  matches_iff check_60170d42a2fb_16 e c
example : tests check_60170d42a2fb_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十三条（节选）　宗教团体、宗教院校和寺观教堂需要编印、发送宗教内部资料性出版物，应当向市宗教事务部门提出申请；
义务接收对象核对
-/
def check_d24e8c610dab_33 : Rule := ⟨"宗教团体、宗教院校和寺观教堂需要编印、发送宗教内部资料性出版物，", .obligation, none, "市宗教事务部门", "提出", "申请"⟩
theorem rule_d24e8c610dab_33 (e : Evidence) (c : Claim) :
    review check_d24e8c610dab_33 e c = .matched ↔ matchesRule check_d24e8c610dab_33 e c :=
  matches_iff check_d24e8c610dab_33 e c
example : tests check_d24e8c610dab_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十一条（节选）　体育健身设施没有国家标准、行业标准的，市体育行政管理部门可以向市标准化行政主管部门提出制定体育健身设施等地方标准的建议，
可选程序对象核对
-/
def check_35b03af98b37_31 : Rule := ⟨"体育健身设施没有国家标准、行业标准的，市体育行政管理部门", .permission, none, "市标准化行政主管部门", "提出", "制定体育健身设施等地方标准的建议"⟩
theorem rule_35b03af98b37_31 (e : Evidence) (c : Claim) :
    review check_35b03af98b37_31 e c = .matched ↔ matchesRule check_35b03af98b37_31 e c :=
  matches_iff check_35b03af98b37_31 e c
example : tests check_35b03af98b37_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十三条（节选）　遗体火化后，殡仪馆应当向丧事承办人出具火化证明。
义务接收对象核对
-/
def check_39929d89fc2b_23 : Rule := ⟨"遗体火化后，殡仪馆", .obligation, none, "丧事承办人", "出具", "火化证明"⟩
theorem rule_39929d89fc2b_23 (e : Evidence) (c : Claim) :
    review check_39929d89fc2b_23 e c = .matched ↔ matchesRule check_39929d89fc2b_23 e c :=
  matches_iff check_39929d89fc2b_23 e c
example : tests check_39929d89fc2b_23 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十六条（节选）　民营经济组织及其经营者对生产经营活动是否违法，以及本市国家机关实施的强制措施存在异议的，可以依法向有关机关反映情况、申诉，
可选程序对象核对
-/
def check_c452535b2b0c_76 : Rule := ⟨"民营经济组织及其经营者对生产经营活动是否违法，以及本市国家机关实施的强制措施存在异议的，", .permission, some "依法", "有关机关", "反映", "情况、申诉"⟩
theorem rule_c452535b2b0c_76 (e : Evidence) (c : Claim) :
    review check_c452535b2b0c_76 e c = .matched ↔ matchesRule check_c452535b2b0c_76 e c :=
  matches_iff check_c452535b2b0c_76 e c
example : tests check_c452535b2b0c_76 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十条（节选）　利用互联网、软件工具等提供召车信息的服务商，应当向交通行政管理部门提供客运服务驾驶人和车辆的信息。
义务接收对象核对
-/
def check_6554fedcb342_60 : Rule := ⟨"利用互联网、软件工具等提供召车信息的服务商，", .obligation, none, "交通行政管理部门", "提供", "客运服务驾驶人和车辆的信息"⟩
theorem rule_6554fedcb342_60 (e : Evidence) (c : Claim) :
    review check_6554fedcb342_60 e c = .matched ↔ matchesRule check_6554fedcb342_60 e c :=
  matches_iff check_6554fedcb342_60 e c
example : tests check_6554fedcb342_60 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第五条（节选）　任何单位和个人都有保护饮用水水源环境质量以及保护饮用水水源相关设施的义务，对污染饮用水水源、破坏饮用水水源保护设施的行为，有权向生态环境等有关部门举报。
权利行使对象核对
-/
def check_7cffcf441d6c_5 : Rule := ⟨"任何单位和个人都有保护饮用水水源环境质量以及保护饮用水水源相关设施的义务，对污染饮用水水源、破坏饮用水水源保护设施的行为，", .right, none, "生态环境等有关部门", "举报", ""⟩
theorem rule_7cffcf441d6c_5 (e : Evidence) (c : Claim) :
    review check_7cffcf441d6c_5 e c = .matched ↔ matchesRule check_7cffcf441d6c_5 e c :=
  matches_iff check_7cffcf441d6c_5 e c
example : tests check_7cffcf441d6c_5 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十五条（节选）　列入市吸收与创新年度计划的项目，可以向市经济行政管理部门申请优先列入市技术改造项目计划，
可选程序对象核对
-/
def check_c7d5c65f8696_15 : Rule := ⟨"列入市吸收与创新年度计划的项目，", .permission, none, "市经济行政管理部门", "申请", "优先列入市技术改造项目计划"⟩
theorem rule_c7d5c65f8696_15 (e : Evidence) (c : Claim) :
    review check_c7d5c65f8696_15 e c = .matched ↔ matchesRule check_c7d5c65f8696_15 e c :=
  matches_iff check_c7d5c65f8696_15 e c
example : tests check_c7d5c65f8696_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第十八条（节选）　吸收与创新的产品进行技术质量认证，企业可以向市经济行政管理部门申请有关的经费补贴。
可选程序对象核对
-/
def check_c7d5c65f8696_18 : Rule := ⟨"吸收与创新的产品进行技术质量认证，企业", .permission, none, "市经济行政管理部门", "申请", "有关的经费补贴"⟩
theorem rule_c7d5c65f8696_18 (e : Evidence) (c : Claim) :
    review check_c7d5c65f8696_18 e c = .matched ↔ matchesRule check_c7d5c65f8696_18 e c :=
  matches_iff check_c7d5c65f8696_18 e c
example : tests check_c7d5c65f8696_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
