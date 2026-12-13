import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十八条（节选）　主席、副主席，乡长、副乡长，镇长、副镇长，可以向乡镇人民代表大会提出辞职，
向字限定与同案行为核对
-/
def check_adb3eff7335a_28 : Rule :=
  ⟨"主席、副主席，乡长、副乡长，镇长、副镇长，", true, .toward, "乡镇人民代表大会", "提出", "辞职"⟩
theorem rule_adb3eff7335a_28 (e : Evidence) :
    review check_adb3eff7335a_28 e = .matched ↔ confirmed check_adb3eff7335a_28 e :=
  matched_iff check_adb3eff7335a_28 e
example : tests check_adb3eff7335a_28 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十四条（节选）　常务委员会组成人员在视察、调查中，可以向被视察、调查单位提出建议、批评和意见，
向字限定与同案行为核对
-/
def check_091aa65d4696_34 : Rule :=
  ⟨"常务委员会组成人员在视察、调查中，", true, .toward, "被视察、调查单位", "提出", "建议、批评和意见"⟩
theorem rule_091aa65d4696_34 (e : Evidence) :
    review check_091aa65d4696_34 e = .matched ↔ confirmed check_091aa65d4696_34 e :=
  matched_iff check_091aa65d4696_34 e
example : tests check_091aa65d4696_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第二十九条（节选）　传统村落纳入旅游景区的，景区经营者应当与村（居）民委员会订立合同，
与字限定与同案行为核对
-/
def check_21c924dc56f4_29 : Rule :=
  ⟨"传统村落纳入旅游景区的，景区经营者", false, .withParty, "村（居）民委员会", "订立", "合同"⟩
theorem rule_21c924dc56f4_29 (e : Evidence) :
    review check_21c924dc56f4_29 e = .matched ↔ confirmed check_21c924dc56f4_29 e :=
  matched_iff check_21c924dc56f4_29 e
example : tests check_21c924dc56f4_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十三条（节选）　农民专业合作社可以在本社内开展信用合作和资金互助，
在字限定与同案行为核对
-/
def check_ea300d78147b_13 : Rule :=
  ⟨"农民专业合作社", true, .setting, "本社内", "开展", "信用合作和资金互助"⟩
theorem rule_ea300d78147b_13 (e : Evidence) :
    review check_ea300d78147b_13 e = .matched ↔ confirmed check_ea300d78147b_13 e :=
  matched_iff check_ea300d78147b_13 e
example : tests check_ea300d78147b_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第三十一条（节选）　历史文化名村保护范围内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向所在地乡（镇）人民政府提出申请，
向字限定与同案行为核对
-/
def check_19d203796cb7_31 : Rule :=
  ⟨"历史文化名村保护范围内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人", false, .toward, "所在地乡（镇）人民政府", "提出", "申请"⟩
theorem rule_19d203796cb7_31 (e : Evidence) :
    review check_19d203796cb7_31 e = .matched ↔ confirmed check_19d203796cb7_31 e :=
  matched_iff check_19d203796cb7_31 e
example : tests check_19d203796cb7_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六十九条（节选）　报请批准的法规，省人民代表大会常务委员会应当对其合法性进行审查，
对字限定与同案行为核对
-/
def check_5801dd930fe3_69 : Rule :=
  ⟨"报请批准的法规，省人民代表大会常务委员会", false, .regarding, "其合法性", "进行", "审查"⟩
theorem rule_5801dd930fe3_69 (e : Evidence) :
    review check_5801dd930fe3_69 e = .matched ↔ confirmed check_5801dd930fe3_69 e :=
  matched_iff check_5801dd930fe3_69 e
example : tests check_5801dd930fe3_69 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第三十三条（节选）　广播、电视、报刊、网络服务提供者、电信运营商应当对个人求助者求助信息的真实性进行核实，
对字限定与同案行为核对
-/
def check_62dfd32adbe0_33 : Rule :=
  ⟨"广播、电视、报刊、网络服务提供者、电信运营商", false, .regarding, "个人求助者求助信息的真实性", "进行", "核实"⟩
theorem rule_62dfd32adbe0_33 (e : Evidence) :
    review check_62dfd32adbe0_33 e = .matched ↔ confirmed check_62dfd32adbe0_33 e :=
  matched_iff check_62dfd32adbe0_33 e
example : tests check_62dfd32adbe0_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十七条（节选）　凡兴建工程需阻断、损坏、影响水工程的，兴建单位必须向水工程管理单位提出申请，
向字限定与同案行为核对
-/
def check_3de1d05ccfc0_17 : Rule :=
  ⟨"凡兴建工程需阻断、损坏、影响水工程的，兴建单位", false, .toward, "水工程管理单位", "提出", "申请"⟩
theorem rule_3de1d05ccfc0_17 (e : Evidence) :
    review check_3de1d05ccfc0_17 e = .matched ↔ confirmed check_3de1d05ccfc0_17 e :=
  matched_iff check_3de1d05ccfc0_17 e
example : tests check_3de1d05ccfc0_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十条（节选）　各级人民政府、社会、学校、家庭应当对未成年人加强社会主义核心价值观教育，
对字限定与同案行为核对
-/
def check_e2e5ce352c7f_10 : Rule :=
  ⟨"各级人民政府、社会、学校、家庭", false, .regarding, "未成年人", "加强", "社会主义核心价值观教育"⟩
theorem rule_e2e5ce352c7f_10 (e : Evidence) :
    review check_e2e5ce352c7f_10 e = .matched ↔ confirmed check_e2e5ce352c7f_10 e :=
  matched_iff check_e2e5ce352c7f_10 e
example : tests check_e2e5ce352c7f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
