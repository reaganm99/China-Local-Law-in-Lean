import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第八条（节选）　一个代表团或者十名以上的代表联名，可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_16dfab14d359_8 : Rule :=
  ⟨"一个代表团或者十名以上的代表联名，", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_16dfab14d359_8 (e : Evidence) :
    review check_16dfab14d359_8 e = .matched ↔ confirmed check_16dfab14d359_8 e :=
  matched_iff check_16dfab14d359_8 e
example : tests check_16dfab14d359_8 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第三十一条（节选）　城市轨道交通经营单位应当对从业人员进行安全教育和业务技能培训，
对字限定与同案行为核对
-/
def check_cbeff2c52096_31 : Rule :=
  ⟨"城市轨道交通经营单位", false, .regarding, "从业人员", "进行", "安全教育和业务技能培训"⟩
theorem rule_cbeff2c52096_31 (e : Evidence) :
    review check_cbeff2c52096_31 e = .matched ↔ confirmed check_cbeff2c52096_31 e :=
  matched_iff check_cbeff2c52096_31 e
example : tests check_cbeff2c52096_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三十六条（节选）　知识产权、金融等部门应当与金融机构、相关中介服务机构合作建立知识产权质押融资服务平台，
与字限定与同案行为核对
-/
def check_9bd25fc7e989_36 : Rule :=
  ⟨"知识产权、金融等部门", false, .withParty, "金融机构、相关中介服务机构", "合作", "建立知识产权质押融资服务平台"⟩
theorem rule_9bd25fc7e989_36 (e : Evidence) :
    review check_9bd25fc7e989_36 e = .matched ↔ confirmed check_9bd25fc7e989_36 e :=
  matched_iff check_9bd25fc7e989_36 e
example : tests check_9bd25fc7e989_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第十八条（节选）　市生态环境、水行政部门及河南省陆浑水库管理机构应当与嵩县、栾川县人民政府及有关部门建立信息通报、联合执法等协作机制，
与字限定与同案行为核对
-/
def check_3cf0aa85e823_18 : Rule :=
  ⟨"市生态环境、水行政部门及河南省陆浑水库管理机构", false, .withParty, "嵩县、栾川县人民政府及有关部门", "建立", "信息通报、联合执法等协作机制"⟩
theorem rule_3cf0aa85e823_18 (e : Evidence) :
    review check_3cf0aa85e823_18 e = .matched ↔ confirmed check_3cf0aa85e823_18 e :=
  matched_iff check_3cf0aa85e823_18 e
example : tests check_3cf0aa85e823_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第十七条（节选）　热生产企业应当与热经营企业签订供热合同，
与字限定与同案行为核对
-/
def check_1a591a385af0_17 : Rule :=
  ⟨"热生产企业", false, .withParty, "热经营企业", "签订", "供热合同"⟩
theorem rule_1a591a385af0_17 (e : Evidence) :
    review check_1a591a385af0_17 e = .matched ↔ confirmed check_1a591a385af0_17 e :=
  matched_iff check_1a591a385af0_17 e
example : tests check_1a591a385af0_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
