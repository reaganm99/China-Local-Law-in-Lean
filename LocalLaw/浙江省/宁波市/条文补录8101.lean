import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宁波保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d2ba34da5
原文节选
第十三条（节选）　经国家金融主管部门或者其授权机构批准，境内外银行和非银行金融机构可以在保税区内设立经营性机构，
在字限定与同案行为核对
-/
def check_c92b2b524862_13 : Rule :=
  ⟨"经国家金融主管部门或者其授权机构批准，境内外银行和非银行金融机构", true, .setting, "保税区内", "设立", "经营性机构"⟩
theorem rule_c92b2b524862_13 (e : Evidence) :
    review check_c92b2b524862_13 e = .matched ↔ confirmed check_c92b2b524862_13 e :=
  matched_iff check_c92b2b524862_13 e
example : tests check_c92b2b524862_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十条（节选）　市人民代表大会各专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_ff1c158752a9_30 : Rule :=
  ⟨"市人民代表大会各专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_ff1c158752a9_30 (e : Evidence) :
    review check_ff1c158752a9_30 e = .matched ↔ confirmed check_ff1c158752a9_30 e :=
  matched_iff check_ff1c158752a9_30 e
example : tests check_ff1c158752a9_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第六十二条（节选）　常务委员会工作机构可以对有关具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_ff1c158752a9_62 : Rule :=
  ⟨"常务委员会工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_ff1c158752a9_62 (e : Evidence) :
    review check_ff1c158752a9_62 e = .matched ↔ confirmed check_ff1c158752a9_62 e :=
  matched_iff check_ff1c158752a9_62 e
example : tests check_ff1c158752a9_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第四十条（节选）　公民、法人和其他组织可以向地名行政主管部门和专业主管部门反馈地名纠错信息，
向字限定与同案行为核对
-/
def check_f0863ea7d5ca_40 : Rule :=
  ⟨"公民、法人和其他组织", true, .toward, "地名行政主管部门和专业主管部门", "反馈", "地名纠错信息"⟩
theorem rule_f0863ea7d5ca_40 (e : Evidence) :
    review check_f0863ea7d5ca_40 e = .matched ↔ confirmed check_f0863ea7d5ca_40 e :=
  matched_iff check_f0863ea7d5ca_40 e
example : tests check_f0863ea7d5ca_40 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十九条（节选）　工会及其劳动保障法律监督委员会实施劳动保障法律监督时，可以对用人单位进行调查，
对字限定与同案行为核对
-/
def check_832f856add25_19 : Rule :=
  ⟨"工会及其劳动保障法律监督委员会实施劳动保障法律监督时，", true, .regarding, "用人单位", "进行", "调查"⟩
theorem rule_832f856add25_19 (e : Evidence) :
    review check_832f856add25_19 e = .matched ↔ confirmed check_832f856add25_19 e :=
  matched_iff check_832f856add25_19 e
example : tests check_832f856add25_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三十七条（节选）　管道燃气经营者应当为居民用户自行维护更新提供相应的指导服务。
为字限定与同案行为核对
-/
def check_96e9ff15fea7_37 : Rule :=
  ⟨"管道燃气经营者", false, .forParty, "居民用户自行维护更新", "提供", "相应的指导服务"⟩
theorem rule_96e9ff15fea7_37 (e : Evidence) :
    review check_96e9ff15fea7_37 e = .matched ↔ confirmed check_96e9ff15fea7_37 e :=
  matched_iff check_96e9ff15fea7_37 e
example : tests check_96e9ff15fea7_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十五条（节选）　电梯施工单位应当在交付使用前采取切断主电源开关并锁定等措施，
在字限定与同案行为核对
-/
def check_9d4dc449bf19_15 : Rule :=
  ⟨"电梯施工单位", false, .setting, "交付使用前", "采取", "切断主电源开关并锁定等措施"⟩
theorem rule_9d4dc449bf19_15 (e : Evidence) :
    review check_9d4dc449bf19_15 e = .matched ↔ confirmed check_9d4dc449bf19_15 e :=
  matched_iff check_9d4dc449bf19_15 e
example : tests check_9d4dc449bf19_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三十条（节选）　公共机构应当对既有的办公建筑、空调、照明、电梯、锅炉等进行节能改造。
对字限定与同案行为核对
-/
def check_1787aa1f89ec_30 : Rule :=
  ⟨"公共机构", false, .regarding, "既有的办公建筑、空调、照明、电梯、锅炉等", "进行", "节能改造"⟩
theorem rule_1787aa1f89ec_30 (e : Evidence) :
    review check_1787aa1f89ec_30 e = .matched ↔ confirmed check_1787aa1f89ec_30 e :=
  matched_iff check_1787aa1f89ec_30 e
example : tests check_1787aa1f89ec_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
