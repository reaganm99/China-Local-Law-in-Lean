import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第二十一条（节选）　村民委员会在乡级人民政府的指导下负责村道的日常管理工作，可以将村道的管理纳入村规民约，
将字限定与同案行为核对
-/
def check_d40ee9839b61_21 : Rule :=
  ⟨"村民委员会在乡级人民政府的指导下负责村道的日常管理工作，", true, .object, "村道的管理", "纳入", "村规民约"⟩
theorem rule_d40ee9839b61_21 (e : Evidence) :
    review check_d40ee9839b61_21 e = .matched ↔ confirmed check_d40ee9839b61_21 e :=
  matched_iff check_d40ee9839b61_21 e
example : tests check_d40ee9839b61_21 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十八条（节选）　公证机构应当对募捐事项进行公证的费用实行优惠。
对字限定与同案行为核对
-/
def check_34028403cd11_28 : Rule :=
  ⟨"公证机构", false, .regarding, "募捐事项", "进行", "公证的费用实行优惠"⟩
theorem rule_34028403cd11_28 (e : Evidence) :
    review check_34028403cd11_28 e = .matched ↔ confirmed check_34028403cd11_28 e :=
  matched_iff check_34028403cd11_28 e
example : tests check_34028403cd11_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十五条（节选）　常务委员会法制工作委员会可以对有关地方性法规具体问题的询问进行研究、予以答复，
对字限定与同案行为核对
-/
def check_fc8a9b27dd84_65 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究、予以答复"⟩
theorem rule_fc8a9b27dd84_65 (e : Evidence) :
    review check_fc8a9b27dd84_65 e = .matched ↔ confirmed check_fc8a9b27dd84_65 e :=
  matched_iff check_fc8a9b27dd84_65 e
example : tests check_fc8a9b27dd84_65 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三十四条（节选）　临时建设使用期限内，建设单位或者个人应当在临时建设的显著位置设置标牌，
在字限定与同案行为核对
-/
def check_b1c5fb2e22f5_34 : Rule :=
  ⟨"临时建设使用期限内，建设单位或者个人", false, .setting, "临时建设的显著位置", "设置", "标牌"⟩
theorem rule_b1c5fb2e22f5_34 (e : Evidence) :
    review check_b1c5fb2e22f5_34 e = .matched ↔ confirmed check_b1c5fb2e22f5_34 e :=
  matched_iff check_b1c5fb2e22f5_34 e
example : tests check_b1c5fb2e22f5_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十条（节选）　依照法律被剥夺政治权利的人编入居民小组，居民委员会应当对他们进行监督和教育。
对字限定与同案行为核对
-/
def check_6751b24836d2_20 : Rule :=
  ⟨"依照法律被剥夺政治权利的人编入居民小组，居民委员会", false, .regarding, "他们", "进行", "监督和教育"⟩
theorem rule_6751b24836d2_20 (e : Evidence) :
    review check_6751b24836d2_20 e = .matched ↔ confirmed check_6751b24836d2_20 e :=
  matched_iff check_6751b24836d2_20 e
example : tests check_6751b24836d2_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十七条（节选）　不设区的市、市辖区人民政府的有关部门，可以对居民委员会有关的下属委员会进行业务指导。
对字限定与同案行为核对
-/
def check_6751b24836d2_27 : Rule :=
  ⟨"不设区的市、市辖区人民政府的有关部门，", true, .regarding, "居民委员会有关的下属委员会", "进行", "业务指导"⟩
theorem rule_6751b24836d2_27 (e : Evidence) :
    review check_6751b24836d2_27 e = .matched ↔ confirmed check_6751b24836d2_27 e :=
  matched_iff check_6751b24836d2_27 e
example : tests check_6751b24836d2_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第四条（节选）　县级以上人民政府应当将民办教育纳入整个教育事业统筹安排，
将字限定与同案行为核对
-/
def check_72f84cd5052d_4 : Rule :=
  ⟨"县级以上人民政府", false, .object, "民办教育", "纳入", "整个教育事业统筹安排"⟩
theorem rule_72f84cd5052d_4 (e : Evidence) :
    review check_72f84cd5052d_4 e = .matched ↔ confirmed check_72f84cd5052d_4 e :=
  matched_iff check_72f84cd5052d_4 e
example : tests check_72f84cd5052d_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十条（节选）　未成年犯服刑场所应当对服刑的未成年人开展思想、法律、文化和职业技术教育，
对字限定与同案行为核对
-/
def check_edab4d55ca21_20 : Rule :=
  ⟨"未成年犯服刑场所", false, .regarding, "服刑的未成年人", "开展", "思想、法律、文化和职业技术教育"⟩
theorem rule_edab4d55ca21_20 (e : Evidence) :
    review check_edab4d55ca21_20 e = .matched ↔ confirmed check_edab4d55ca21_20 e :=
  matched_iff check_edab4d55ca21_20 e
example : tests check_edab4d55ca21_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十条（节选）　志愿服务活动组织者应当对志愿者进行必要的知识技能培训和安全教育。
对字限定与同案行为核对
-/
def check_5f2c037b88ce_10 : Rule :=
  ⟨"志愿服务活动组织者", false, .regarding, "志愿者", "进行", "必要的知识技能培训和安全教育"⟩
theorem rule_5f2c037b88ce_10 (e : Evidence) :
    review check_5f2c037b88ce_10 e = .matched ↔ confirmed check_5f2c037b88ce_10 e :=
  matched_iff check_5f2c037b88ce_10 e
example : tests check_5f2c037b88ce_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第三十四条（节选）　在武陵源世界自然遗产保护范围内进行建设活动，建设单位必须在施工方案中制定具体措施，
在字限定与同案行为核对
-/
def check_74947b0dd3d5_34 : Rule :=
  ⟨"在武陵源世界自然遗产保护范围内进行建设活动，建设单位", false, .setting, "施工方案中", "制定", "具体措施"⟩
theorem rule_74947b0dd3d5_34 (e : Evidence) :
    review check_74947b0dd3d5_34 e = .matched ↔ confirmed check_74947b0dd3d5_34 e :=
  matched_iff check_74947b0dd3d5_34 e
example : tests check_74947b0dd3d5_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第三十六条（节选）　餐饮业经营者应当为消费者提供符合卫生条件的餐具。
为字限定与同案行为核对
-/
def check_9719d3949c56_36 : Rule :=
  ⟨"餐饮业经营者", false, .forParty, "消费者", "提供", "符合卫生条件的餐具"⟩
theorem rule_9719d3949c56_36 (e : Evidence) :
    review check_9719d3949c56_36 e = .matched ↔ confirmed check_9719d3949c56_36 e :=
  matched_iff check_9719d3949c56_36 e
example : tests check_9719d3949c56_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十六条（节选）　修理、加工业经营者应当在修理、加工前告知消费者所需要的零部件、材料、期限、费用等真实情况；
在字限定与同案行为核对
-/
def check_9719d3949c56_46 : Rule :=
  ⟨"修理、加工业经营者", false, .setting, "修理、加工前", "告知", "消费者所需要的零部件、材料、期限、费用等真实情况"⟩
theorem rule_9719d3949c56_46 (e : Evidence) :
    review check_9719d3949c56_46 e = .matched ↔ confirmed check_9719d3949c56_46 e :=
  matched_iff check_9719d3949c56_46 e
example : tests check_9719d3949c56_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十九条（节选）　县级以上人民政府生态环境主管部门征收的排污水费用于水域综合整治，应当对渔业水体和渔业资源的保护作出统一安排。
对字限定与同案行为核对
-/
def check_120c656d809b_29 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门征收的排污水费用于水域综合整治，", false, .regarding, "渔业水体和渔业资源的保护", "作出", "统一安排"⟩
theorem rule_120c656d809b_29 (e : Evidence) :
    review check_120c656d809b_29 e = .matched ↔ confirmed check_120c656d809b_29 e :=
  matched_iff check_120c656d809b_29 e
example : tests check_120c656d809b_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第九条（节选）　科协可以对拟定科学技术政策、法规提出意见和建议。
对字限定与同案行为核对
-/
def check_fd3023166bb4_9 : Rule :=
  ⟨"科协", true, .regarding, "拟定科学技术政策、法规", "提出", "意见和建议"⟩
theorem rule_fd3023166bb4_9 (e : Evidence) :
    review check_fd3023166bb4_9 e = .matched ↔ confirmed check_fd3023166bb4_9 e :=
  matched_iff check_fd3023166bb4_9 e
example : tests check_fd3023166bb4_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十条（节选）　省人民政府有关部门和长株潭三市人民政府有关部门应当为自创区内非公有制经济组织和社会组织的有关人才申报参加职称评审等提供便利。
为字限定与同案行为核对
-/
def check_92f6502760a3_20 : Rule :=
  ⟨"省人民政府有关部门和长株潭三市人民政府有关部门", false, .forParty, "自创区内非公有制经济组织和社会组织的有关人才申报参加职称评审等", "提供", "便利"⟩
theorem rule_92f6502760a3_20 (e : Evidence) :
    review check_92f6502760a3_20 e = .matched ↔ confirmed check_92f6502760a3_20 e :=
  matched_iff check_92f6502760a3_20 e
example : tests check_92f6502760a3_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十九条（节选）　森林公园、湿地公园、地质公园、水利公园等各类主题公园与风景名胜区重合或者交叉的，其规划应当与风景名胜区总体规划相协调，
与字限定与同案行为核对
-/
def check_5c502569772d_29 : Rule :=
  ⟨"森林公园、湿地公园、地质公园、水利公园等各类主题公园与风景名胜区重合或者交叉的，其规划", false, .withParty, "风景名胜区总体规划", "相协调", ""⟩
theorem rule_5c502569772d_29 (e : Evidence) :
    review check_5c502569772d_29 e = .matched ↔ confirmed check_5c502569772d_29 e :=
  matched_iff check_5c502569772d_29 e
example : tests check_5c502569772d_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十条（节选）　风景名胜区管理机构应当对风景名胜区内的项目建设进行监督。
对字限定与同案行为核对
-/
def check_5c502569772d_30 : Rule :=
  ⟨"风景名胜区管理机构", false, .regarding, "风景名胜区内的项目建设", "进行", "监督"⟩
theorem rule_5c502569772d_30 (e : Evidence) :
    review check_5c502569772d_30 e = .matched ↔ confirmed check_5c502569772d_30 e :=
  matched_iff check_5c502569772d_30 e
example : tests check_5c502569772d_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第六条（节选）　小作坊、小餐饮和食品摊贩应当对其生产经营食品的安全负责，
对字限定与同案行为核对
-/
def check_8f5076f2d086_6 : Rule :=
  ⟨"小作坊、小餐饮和食品摊贩", false, .regarding, "其生产经营食品的安全", "负责", ""⟩
theorem rule_8f5076f2d086_6 (e : Evidence) :
    review check_8f5076f2d086_6 e = .matched ↔ confirmed check_8f5076f2d086_6 e :=
  matched_iff check_8f5076f2d086_6 e
example : tests check_8f5076f2d086_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
