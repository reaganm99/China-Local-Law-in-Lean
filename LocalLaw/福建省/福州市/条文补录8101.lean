import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十六条（节选）　常务委员会法制工作委员会可以对本市的地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_9a18f0e06cd7_56 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "本市的地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_9a18f0e06cd7_56 (e : Evidence) :
    review check_9a18f0e06cd7_56 e = .matched ↔ confirmed check_9a18f0e06cd7_56 e :=
  matched_iff check_9a18f0e06cd7_56 e
example : tests check_9a18f0e06cd7_56 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十三条（节选）　市、县（市、区）古树名木主管部门应当对本行政区域内古树名木资源每十年至少进行一次普查。
对字限定与同案行为核对
-/
def check_b3096f3b2d62_13 : Rule :=
  ⟨"市、县（市、区）古树名木主管部门", false, .regarding, "本行政区域内古树名木资源每十年至少", "进行", "一次普查"⟩
theorem rule_b3096f3b2d62_13 (e : Evidence) :
    review check_b3096f3b2d62_13 e = .matched ↔ confirmed check_b3096f3b2d62_13 e :=
  matched_iff check_b3096f3b2d62_13 e
example : tests check_b3096f3b2d62_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第三十条（节选）　古树名木主管部门或者古树名木养护责任人可以为古树名木购买保险。
为字限定与同案行为核对
-/
def check_b3096f3b2d62_30 : Rule :=
  ⟨"古树名木主管部门或者古树名木养护责任人", true, .forParty, "古树名木", "购买", "保险"⟩
theorem rule_b3096f3b2d62_30 (e : Evidence) :
    review check_b3096f3b2d62_30 e = .matched ↔ confirmed check_b3096f3b2d62_30 e :=
  matched_iff check_b3096f3b2d62_30 e
example : tests check_b3096f3b2d62_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第二十九条（节选）　树木高度应当与架空线、交通安全设施保持适当的安全净距。
与字限定与同案行为核对
-/
def check_29311054c9b5_29 : Rule :=
  ⟨"树木高度", false, .withParty, "架空线、交通安全设施", "保持", "适当的安全净距"⟩
theorem rule_29311054c9b5_29 (e : Evidence) :
    review check_29311054c9b5_29 e = .matched ↔ confirmed check_29311054c9b5_29 e :=
  matched_iff check_29311054c9b5_29 e
example : tests check_29311054c9b5_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第十五条（节选）　市生态环境主管部门应当对数据进行存储和分析，
对字限定与同案行为核对
-/
def check_d6b2df6b6a33_15 : Rule :=
  ⟨"市生态环境主管部门", false, .regarding, "数据", "进行", "存储和分析"⟩
theorem rule_d6b2df6b6a33_15 (e : Evidence) :
    review check_d6b2df6b6a33_15 e = .matched ↔ confirmed check_d6b2df6b6a33_15 e :=
  matched_iff check_d6b2df6b6a33_15 e
example : tests check_d6b2df6b6a33_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第七条（节选）　市、县（市、区）志愿者联合会是由各类志愿服务组织和个人组成的志愿者联合组织，应当对会员加强自律管理，
对字限定与同案行为核对
-/
def check_7493a0f21be0_7 : Rule :=
  ⟨"市、县（市、区）志愿者联合会是由各类志愿服务组织和个人组成的志愿者联合组织，", false, .regarding, "会员", "加强", "自律管理"⟩
theorem rule_7493a0f21be0_7 (e : Evidence) :
    review check_7493a0f21be0_7 e = .matched ↔ confirmed check_7493a0f21be0_7 e :=
  matched_iff check_7493a0f21be0_7 e
example : tests check_7493a0f21be0_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第三十二条（节选）　文明单位、文明行业、文明村镇等创建活动应当将开展志愿服务活动的成效作为考核的重要内容。
将字限定与同案行为核对
-/
def check_7493a0f21be0_32 : Rule :=
  ⟨"文明单位、文明行业、文明村镇等创建活动", false, .object, "开展志愿服务活动的成效", "作为", "考核的重要内容"⟩
theorem rule_7493a0f21be0_32 (e : Evidence) :
    review check_7493a0f21be0_32 e = .matched ↔ confirmed check_7493a0f21be0_32 e :=
  matched_iff check_7493a0f21be0_32 e
example : tests check_7493a0f21be0_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第九条（节选）　投资建设防洪工程的单位和个人，应当向所在地的市、县(市)水行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_934be0f954a0_9 : Rule :=
  ⟨"投资建设防洪工程的单位和个人，", false, .toward, "所在地的市、县(市)水行政主管部门", "提出", "申请"⟩
theorem rule_934be0f954a0_9 (e : Evidence) :
    review check_934be0f954a0_9 e = .matched ↔ confirmed check_934be0f954a0_9 e :=
  matched_iff check_934be0f954a0_9 e
example : tests check_934be0f954a0_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
