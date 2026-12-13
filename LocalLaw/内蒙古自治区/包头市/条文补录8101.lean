import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十六条（节选）　常务委员会法制工作机构可以对有关地方性法规的询问予以答复，
对字限定与同案行为核对
-/
def check_3cb1c0258161_66 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "有关地方性法规的询问", "予以", "答复"⟩
theorem rule_3cb1c0258161_66 (e : Evidence) :
    review check_3cb1c0258161_66 e = .matched ↔ confirmed check_3cb1c0258161_66 e :=
  matched_iff check_3cb1c0258161_66 e
example : tests check_3cb1c0258161_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第二十九条（节选）　停止用热的热用户应当向供热单位交纳按照房屋建筑面积计收热费总额百分之十五的基本热费。
向字限定与同案行为核对
-/
def check_62d4cfe243e5_29 : Rule :=
  ⟨"停止用热的热用户", false, .toward, "供热单位", "交纳", "按照房屋建筑面积计收热费总额百分之十五的基本热费"⟩
theorem rule_62d4cfe243e5_29 (e : Evidence) :
    review check_62d4cfe243e5_29 e = .matched ↔ confirmed check_62d4cfe243e5_29 e :=
  matched_iff check_62d4cfe243e5_29 e
example : tests check_62d4cfe243e5_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第三十条（节选）　劳动保障、建设等行政部门进行年检，应当将用人单位工资支付情况作为年检的内容。
将字限定与同案行为核对
-/
def check_14d503fd401a_30 : Rule :=
  ⟨"劳动保障、建设等行政部门进行年检，", false, .object, "用人单位工资支付情况", "作为", "年检的内容"⟩
theorem rule_14d503fd401a_30 (e : Evidence) :
    review check_14d503fd401a_30 e = .matched ↔ confirmed check_14d503fd401a_30 e :=
  matched_iff check_14d503fd401a_30 e
example : tests check_14d503fd401a_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十条（节选）　在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向建设项目所在地的市、旗县区人民政府城乡规划主管部门提出建设用地规划许可申请，
向字限定与同案行为核对
-/
def check_4bcc27febdad_40 : Rule :=
  ⟨"在城市、镇规划区内以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位", false, .toward, "建设项目所在地的市、旗县区人民政府城乡规划主管部门", "提出", "建设用地规划许可申请"⟩
theorem rule_4bcc27febdad_40 (e : Evidence) :
    review check_4bcc27febdad_40 e = .matched ↔ confirmed check_4bcc27febdad_40 e :=
  matched_iff check_4bcc27febdad_40 e
example : tests check_4bcc27febdad_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第八条（节选）　市、旗县区人民政府及其有关部门应当通过广播、电视、报刊、网络等媒体开展城市更新公益宣传，
通过字限定与同案行为核对
-/
def check_ece0151f5db6_8 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", false, .channel, "广播、电视、报刊、网络等媒体", "开展", "城市更新公益宣传"⟩
theorem rule_ece0151f5db6_8 (e : Evidence) :
    review check_ece0151f5db6_8 e = .matched ↔ confirmed check_ece0151f5db6_8 e :=
  matched_iff check_ece0151f5db6_8 e
example : tests check_ece0151f5db6_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第二十三条（节选）　人力资源和社会保障主管部门、各级工会组织应当对用人单位执行女职工特殊权益保护专项集体合同制度进行检查、监督。
对字限定与同案行为核对
-/
def check_a0e9d924ed5c_23 : Rule :=
  ⟨"人力资源和社会保障主管部门、各级工会组织", false, .regarding, "用人单位执行女职工特殊权益保护专项集体合同制度", "进行", "检查、监督"⟩
theorem rule_a0e9d924ed5c_23 (e : Evidence) :
    review check_a0e9d924ed5c_23 e = .matched ↔ confirmed check_a0e9d924ed5c_23 e :=
  matched_iff check_a0e9d924ed5c_23 e
example : tests check_a0e9d924ed5c_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第十条（节选）　市、旗县区人民政府文化旅游广电、交通运输等部门和民航、铁路等单位应当在机场、车站、旅游集散中心等公共场所开展文明旅游宣传教育活动。
在字限定与同案行为核对
-/
def check_c2caa68dc84c_10 : Rule :=
  ⟨"市、旗县区人民政府文化旅游广电、交通运输等部门和民航、铁路等单位", false, .setting, "机场、车站、旅游集散中心等公共场所", "开展", "文明旅游宣传教育活动"⟩
theorem rule_c2caa68dc84c_10 (e : Evidence) :
    review check_c2caa68dc84c_10 e = .matched ↔ confirmed check_c2caa68dc84c_10 e :=
  matched_iff check_c2caa68dc84c_10 e
example : tests check_c2caa68dc84c_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十一条（节选）　父母或者其他监护人应当为未成年人的健康成长创造良好环境，
为字限定与同案行为核对
-/
def check_99d6c6655cee_11 : Rule :=
  ⟨"父母或者其他监护人", false, .forParty, "未成年人的健康成长", "创造", "良好环境"⟩
theorem rule_99d6c6655cee_11 (e : Evidence) :
    review check_99d6c6655cee_11 e = .matched ↔ confirmed check_99d6c6655cee_11 e :=
  matched_iff check_99d6c6655cee_11 e
example : tests check_99d6c6655cee_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第九条（节选）　青少年组织、学校和幼儿园应当对青少年和儿童进行敬老、养老、助老的道德教育和维护老年人合法权益的法制教育。
对字限定与同案行为核对
-/
def check_a54a85d9a01c_9 : Rule :=
  ⟨"青少年组织、学校和幼儿园", false, .regarding, "青少年和儿童", "进行", "敬老、养老、助老的道德教育和维护老年人合法权益的法制教育"⟩
theorem rule_a54a85d9a01c_9 (e : Evidence) :
    review check_a54a85d9a01c_9 e = .matched ↔ confirmed check_a54a85d9a01c_9 e :=
  matched_iff check_a54a85d9a01c_9 e
example : tests check_a54a85d9a01c_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第三十五条（节选）　绝对防火期内，专业防扑火队实行二十四小时值班，应当对进入核心保护区的人员进行防火检查，
对字限定与同案行为核对
-/
def check_36e36358ffd1_35 : Rule :=
  ⟨"绝对防火期内，专业防扑火队实行二十四小时值班，", false, .regarding, "进入核心保护区的人员", "进行", "防火检查"⟩
theorem rule_36e36358ffd1_35 (e : Evidence) :
    review check_36e36358ffd1_35 e = .matched ↔ confirmed check_36e36358ffd1_35 e :=
  matched_iff check_36e36358ffd1_35 e
example : tests check_36e36358ffd1_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
