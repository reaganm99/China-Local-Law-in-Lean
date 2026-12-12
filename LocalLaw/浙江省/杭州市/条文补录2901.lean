import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第十四条（节选）　农村集体经济组织成员对本集体经济组织的财务管理活动享有知情权和监督权，可以向农村集体经济组织成员大会的监督机构反映问题，
可选程序对象核对
-/
def check_e52333f8db5c_14 : Rule := ⟨"农村集体经济组织成员对本集体经济组织的财务管理活动享有知情权和监督权，", .permission, none, "农村集体经济组织成员大会的监督机构", "反映", "问题"⟩
theorem rule_e52333f8db5c_14 (e : Evidence) (c : Claim) :
    review check_e52333f8db5c_14 e c = .matched ↔ matchesRule check_e52333f8db5c_14 e c :=
  matches_iff check_e52333f8db5c_14 e c
example : tests check_e52333f8db5c_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第十三条（节选）　在建设过程中，需要调整分期建设项目内容的，开发建设单位应当向建设行政主管部门申请办理合同变更手续。
义务接收对象核对
-/
def check_19a52761a995_13 : Rule := ⟨"在建设过程中，需要调整分期建设项目内容的，开发建设单位", .obligation, none, "建设行政主管部门", "申请", "办理合同变更手续"⟩
theorem rule_19a52761a995_13 (e : Evidence) (c : Claim) :
    review check_19a52761a995_13 e c = .matched ↔ matchesRule check_19a52761a995_13 e c :=
  matches_iff check_19a52761a995_13 e c
example : tests check_19a52761a995_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第十四条（节选）　在市区设置大型户外广告设施的单位和个人，应当向市市容环卫主管部门提出申请。
义务接收对象核对
-/
def check_614877fca674_14 : Rule := ⟨"在市区设置大型户外广告设施的单位和个人，", .obligation, none, "市市容环卫主管部门", "提出", "申请"⟩
theorem rule_614877fca674_14 (e : Evidence) (c : Claim) :
    review check_614877fca674_14 e c = .matched ↔ matchesRule check_614877fca674_14 e c :=
  matches_iff check_614877fca674_14 e c
example : tests check_614877fca674_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十五条（节选）　犯罪嫌疑人、被告人因经济困难没有委托辩护人的，本人及其近亲属可以向法律援助机构申请法律援助。
可选程序对象核对
-/
def check_d8f27f9cc890_15 : Rule := ⟨"犯罪嫌疑人、被告人因经济困难没有委托辩护人的，本人及其近亲属", .permission, none, "法律援助机构", "申请", "法律援助"⟩
theorem rule_d8f27f9cc890_15 (e : Evidence) (c : Claim) :
    review check_d8f27f9cc890_15 e c = .matched ↔ matchesRule check_d8f27f9cc890_15 e c :=
  matches_iff check_d8f27f9cc890_15 e c
example : tests check_d8f27f9cc890_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三十四条（节选）　对电梯故障高发的住宅小区，市场监督管理部门可以向本级人民政府报告；
可选程序对象核对
-/
def check_def53be66664_34 : Rule := ⟨"对电梯故障高发的住宅小区，市场监督管理部门", .permission, none, "本级人民政府", "报告", ""⟩
theorem rule_def53be66664_34 (e : Evidence) (c : Claim) :
    review check_def53be66664_34 e c = .matched ↔ matchesRule check_def53be66664_34 e c :=
  matches_iff check_def53be66664_34 e c
example : tests check_def53be66664_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第三十八条（节选）　具有给付内容、债权债务关系明确，并载明债务人愿意接受强制执行承诺的和解协议、调解协议，当事人可以向公证机构申请办理具有强制执行效力的债权文书公证。
可选程序对象核对
-/
def check_903ecd00d8eb_38 : Rule := ⟨"具有给付内容、债权债务关系明确，并载明债务人愿意接受强制执行承诺的和解协议、调解协议，当事人", .permission, none, "公证机构", "申请", "办理具有强制执行效力的债权文书公证"⟩
theorem rule_903ecd00d8eb_38 (e : Evidence) (c : Claim) :
    review check_903ecd00d8eb_38 e c = .matched ↔ matchesRule check_903ecd00d8eb_38 e c :=
  matches_iff check_903ecd00d8eb_38 e c
example : tests check_903ecd00d8eb_38 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第十三条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_5a09125f22fb_13 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_5a09125f22fb_13 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_13 e c = .matched ↔ matchesRule check_5a09125f22fb_13 e c :=
  matches_iff check_5a09125f22fb_13 e c
example : tests check_5a09125f22fb_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十五条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_5a09125f22fb_25 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_5a09125f22fb_25 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_25 e c = .matched ↔ matchesRule check_5a09125f22fb_25 e c :=
  matches_iff check_5a09125f22fb_25 e c
example : tests check_5a09125f22fb_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
