import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第七十七条（节选）　常务委员会法制工作机构可以对有关地方性法规具体问题的询问进行研究，
对字限定与同案行为核对
-/
def check_36c6976a8d08_77 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究"⟩
theorem rule_36c6976a8d08_77 (e : Evidence) :
    review check_36c6976a8d08_77 e = .matched ↔ confirmed check_36c6976a8d08_77 e :=
  matched_iff check_36c6976a8d08_77 e
example : tests check_36c6976a8d08_77 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十二条（节选）　市人大常委会讨论、决定重大事项，应当对重大事项草案的合法性进行审查，
对字限定与同案行为核对
-/
def check_99d4e1d7223e_12 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，", false, .regarding, "重大事项草案的合法性", "进行", "审查"⟩
theorem rule_99d4e1d7223e_12 (e : Evidence) :
    review check_99d4e1d7223e_12 e = .matched ↔ confirmed check_99d4e1d7223e_12 e :=
  matched_iff check_99d4e1d7223e_12 e
example : tests check_99d4e1d7223e_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十八条（节选）　主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府，可以向市人民代表大会提出属于市人民代表大会职权范围内的议案，
向字限定与同案行为核对
-/
def check_212099df0f53_28 : Rule :=
  ⟨"主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府，", true, .toward, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_212099df0f53_28 (e : Evidence) :
    review check_212099df0f53_28 e = .matched ↔ confirmed check_212099df0f53_28 e :=
  matched_iff check_212099df0f53_28 e
example : tests check_212099df0f53_28 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十五条（节选）　科技企业孵化器可以与被孵企业建立明晰的产权关系，
与字限定与同案行为核对
-/
def check_48f4f5e7cbf3_15 : Rule :=
  ⟨"科技企业孵化器", true, .withParty, "被孵企业", "建立", "明晰的产权关系"⟩
theorem rule_48f4f5e7cbf3_15 (e : Evidence) :
    review check_48f4f5e7cbf3_15 e = .matched ↔ confirmed check_48f4f5e7cbf3_15 e :=
  matched_iff check_48f4f5e7cbf3_15 e
example : tests check_48f4f5e7cbf3_15 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十七条（节选）　市场开办者应当在场内设置公示牌，
在字限定与同案行为核对
-/
def check_ba7d9dd75abb_17 : Rule :=
  ⟨"市场开办者", false, .setting, "场内", "设置", "公示牌"⟩
theorem rule_ba7d9dd75abb_17 (e : Evidence) :
    review check_ba7d9dd75abb_17 e = .matched ↔ confirmed check_ba7d9dd75abb_17 e :=
  matched_iff check_ba7d9dd75abb_17 e
example : tests check_ba7d9dd75abb_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第十六条（节选）　外国投资者投资市及区（市）县重点发展产业内的项目，市及区（市）县人民政府可以在法定权限范围内制定相关费用减免、用地指标保障等鼓励措施。
在字限定与同案行为核对
-/
def check_f976b1814a85_16 : Rule :=
  ⟨"外国投资者投资市及区（市）县重点发展产业内的项目，市及区（市）县人民政府", true, .setting, "法定权限范围内", "制定", "相关费用减免、用地指标保障等鼓励措施"⟩
theorem rule_f976b1814a85_16 (e : Evidence) :
    review check_f976b1814a85_16 e = .matched ↔ confirmed check_f976b1814a85_16 e :=
  matched_iff check_f976b1814a85_16 e
example : tests check_f976b1814a85_16 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文节选
第十九条（节选）　国家机关、企业事业单位、社会团体和其他社会组织应当将控制吸烟工作纳入本单位日常管理，
将字限定与同案行为核对
-/
def check_5201e509f8de_19 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他社会组织", false, .object, "控制吸烟工作", "纳入", "本单位日常管理"⟩
theorem rule_5201e509f8de_19 (e : Evidence) :
    review check_5201e509f8de_19 e = .matched ↔ confirmed check_5201e509f8de_19 e :=
  matched_iff check_5201e509f8de_19 e
example : tests check_5201e509f8de_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十三条（节选）　在城乡规划、重大建设工程、重大区域性经济开发、大型太阳能和风能气候资源开发利用等与气候影响密切相关的项目论证中，应当将气候可行性论证作为项目可行性研究的内容。
将字限定与同案行为核对
-/
def check_d349e684a890_13 : Rule :=
  ⟨"在城乡规划、重大建设工程、重大区域性经济开发、大型太阳能和风能气候资源开发利用等与气候影响密切相关的项目论证中，", false, .object, "气候可行性论证", "作为", "项目可行性研究的内容"⟩
theorem rule_d349e684a890_13 (e : Evidence) :
    review check_d349e684a890_13 e = .matched ↔ confirmed check_d349e684a890_13 e :=
  matched_iff check_d349e684a890_13 e
example : tests check_d349e684a890_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第九条（节选）　市及区（市）县人民政府、司法行政部门应当对在法律援助工作中做出突出贡献的组织和个人给予表彰、奖励。
对字限定与同案行为核对
-/
def check_ba7f9f4980ba_9 : Rule :=
  ⟨"市及区（市）县人民政府、司法行政部门", false, .regarding, "在法律援助工作中做出突出贡献的组织和个人", "给予", "表彰、奖励"⟩
theorem rule_ba7f9f4980ba_9 (e : Evidence) :
    review check_ba7f9f4980ba_9 e = .matched ↔ confirmed check_ba7f9f4980ba_9 e :=
  matched_iff check_ba7f9f4980ba_9 e
example : tests check_ba7f9f4980ba_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第二十九条（节选）　区（市）县物业主管部门、街道办事处或者乡镇人民政府应当对业主委员会委员、候补委员进行物业管理法律法规、业务知识及职业道德等岗前培训和定期培训，
对字限定与同案行为核对
-/
def check_588eaf6617b7_29 : Rule :=
  ⟨"区（市）县物业主管部门、街道办事处或者乡镇人民政府", false, .regarding, "业主委员会委员、候补委员", "进行", "物业管理法律法规、业务知识及职业道德等岗前培训和定期培训"⟩
theorem rule_588eaf6617b7_29 (e : Evidence) :
    review check_588eaf6617b7_29 e = .matched ↔ confirmed check_588eaf6617b7_29 e :=
  matched_iff check_588eaf6617b7_29 e
example : tests check_588eaf6617b7_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十条（节选）　开展群众性精神文明创建活动和环境卫生方面的创建活动，应当将生活垃圾分类管理情况纳入评选标准。
将字限定与同案行为核对
-/
def check_4f9a76a581cd_30 : Rule :=
  ⟨"开展群众性精神文明创建活动和环境卫生方面的创建活动，", false, .object, "生活垃圾分类管理情况", "纳入", "评选标准"⟩
theorem rule_4f9a76a581cd_30 (e : Evidence) :
    review check_4f9a76a581cd_30 e = .matched ↔ confirmed check_4f9a76a581cd_30 e :=
  matched_iff check_4f9a76a581cd_30 e
example : tests check_4f9a76a581cd_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第三十三条（节选）　经营快递业务的企业应当对其从业人员加强法制教育、职业道德教育和业务技能培训，
对字限定与同案行为核对
-/
def check_282d85aeb833_33 : Rule :=
  ⟨"经营快递业务的企业", false, .regarding, "其从业人员", "加强", "法制教育、职业道德教育和业务技能培训"⟩
theorem rule_282d85aeb833_33 (e : Evidence) :
    review check_282d85aeb833_33 e = .matched ↔ confirmed check_282d85aeb833_33 e :=
  matched_iff check_282d85aeb833_33 e
example : tests check_282d85aeb833_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
