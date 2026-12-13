import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第七条（节选）　代表应当与原选举单位和人民群众保持密切联系，
与字限定与同案行为核对
-/
def check_7c242b95790f_7 : Rule :=
  ⟨"代表", false, .withParty, "原选举单位和人民群众", "保持", "密切联系"⟩
theorem rule_7c242b95790f_7 (e : Evidence) :
    review check_7c242b95790f_7 e = .matched ↔ confirmed check_7c242b95790f_7 e :=
  matched_iff check_7c242b95790f_7 e
example : tests check_7c242b95790f_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十四条（节选）　市、区（市）人民政府应当与人民法院建立企业破产工作协调机制，
与字限定与同案行为核对
-/
def check_b9ee649dd88f_14 : Rule :=
  ⟨"市、区（市）人民政府", false, .withParty, "人民法院", "建立", "企业破产工作协调机制"⟩
theorem rule_b9ee649dd88f_14 (e : Evidence) :
    review check_b9ee649dd88f_14 e = .matched ↔ confirmed check_b9ee649dd88f_14 e :=
  matched_iff check_b9ee649dd88f_14 e
example : tests check_b9ee649dd88f_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第四十四条（节选）　建设单位因工程建设需要在供热设施安全防护范围内修筑建筑物、构筑物和堆放物品的，应当与供热单位协商，
与字限定与同案行为核对
-/
def check_9ebeece0cf03_44 : Rule :=
  ⟨"建设单位因工程建设需要在供热设施安全防护范围内修筑建筑物、构筑物和堆放物品的，", false, .withParty, "供热单位", "协商", ""⟩
theorem rule_9ebeece0cf03_44 (e : Evidence) :
    review check_9ebeece0cf03_44 e = .matched ↔ confirmed check_9ebeece0cf03_44 e :=
  matched_iff check_9ebeece0cf03_44 e
example : tests check_9ebeece0cf03_44 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十八条（节选）　幼儿园应当为学前儿童提供适宜的室内外活动场地和体育设施、器材，
为字限定与同案行为核对
-/
def check_ee8c890a4a03_28 : Rule :=
  ⟨"幼儿园", false, .forParty, "学前儿童", "提供", "适宜的室内外活动场地和体育设施、器材"⟩
theorem rule_ee8c890a4a03_28 (e : Evidence) :
    review check_ee8c890a4a03_28 e = .matched ↔ confirmed check_ee8c890a4a03_28 e :=
  matched_iff check_ee8c890a4a03_28 e
example : tests check_ee8c890a4a03_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第四十七条（节选）　市人民代表大会常务委员会法制工作机构可以对有关具体问题的法规询问进行研究，
对字限定与同案行为核对
-/
def check_031b63057dbd_47 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "有关具体问题的法规询问", "进行", "研究"⟩
theorem rule_031b63057dbd_47 (e : Evidence) :
    review check_031b63057dbd_47 e = .matched ↔ confirmed check_031b63057dbd_47 e :=
  matched_iff check_031b63057dbd_47 e
example : tests check_031b63057dbd_47 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四条（节选）　人力资源和社会保障行政部门应当与工会组织、企业方面组织建立情况通报和工作联系制度，
与字限定与同案行为核对
-/
def check_fd76a97fb452_4 : Rule :=
  ⟨"人力资源和社会保障行政部门", false, .withParty, "工会组织、企业方面组织", "建立", "情况通报和工作联系制度"⟩
theorem rule_fd76a97fb452_4 (e : Evidence) :
    review check_fd76a97fb452_4 e = .matched ↔ confirmed check_fd76a97fb452_4 e :=
  matched_iff check_fd76a97fb452_4 e
example : tests check_fd76a97fb452_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十条（节选）　建设单位或者个人应当在建设工程施工现场的显著位置设置建设工程规划公示牌，
在字限定与同案行为核对
-/
def check_01de1bcc0d36_40 : Rule :=
  ⟨"建设单位或者个人", false, .setting, "建设工程施工现场的显著位置", "设置", "建设工程规划公示牌"⟩
theorem rule_01de1bcc0d36_40 (e : Evidence) :
    review check_01de1bcc0d36_40 e = .matched ↔ confirmed check_01de1bcc0d36_40 e :=
  matched_iff check_01de1bcc0d36_40 e
example : tests check_01de1bcc0d36_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第九条（节选）　新增用水单位或用水单位因进行基本建设及其他需要临时使用城市公共供水的,必须向市节水办或区(市)节水行政主管部门申报用水计划。
向字限定与同案行为核对
-/
def check_4d2331ec7b76_9 : Rule :=
  ⟨"新增用水单位或用水单位因进行基本建设及其他需要临时使用城市公共供水的,", false, .toward, "市节水办或区(市)节水行政主管部门", "申报", "用水计划"⟩
theorem rule_4d2331ec7b76_9 (e : Evidence) :
    review check_4d2331ec7b76_9 e = .matched ↔ confirmed check_4d2331ec7b76_9 e :=
  matched_iff check_4d2331ec7b76_9 e
example : tests check_4d2331ec7b76_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第六条（节选）　学校应当对青少年和儿童进行维护老年人合法权益的法制教育和敬老、养老、助老的传统美德教育，
对字限定与同案行为核对
-/
def check_18ac2ae92b39_6 : Rule :=
  ⟨"学校", false, .regarding, "青少年和儿童", "进行", "维护老年人合法权益的法制教育和敬老、养老、助老的传统美德教育"⟩
theorem rule_18ac2ae92b39_6 (e : Evidence) :
    review check_18ac2ae92b39_6 e = .matched ↔ confirmed check_18ac2ae92b39_6 e :=
  matched_iff check_18ac2ae92b39_6 e
example : tests check_18ac2ae92b39_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二条（节选）　经本级人民政府批准，审计机关可以在其审计管辖范围内设立派出机构。
在字限定与同案行为核对
-/
def check_f4da8b1917eb_2 : Rule :=
  ⟨"经本级人民政府批准，审计机关", true, .setting, "其审计管辖范围内", "设立", "派出机构"⟩
theorem rule_f4da8b1917eb_2 (e : Evidence) :
    review check_f4da8b1917eb_2 e = .matched ↔ confirmed check_f4da8b1917eb_2 e :=
  matched_iff check_f4da8b1917eb_2 e
example : tests check_f4da8b1917eb_2 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第四十五条（节选）　相关区人民政府、风景区管理机构应当在风景区内设置必要的环境卫生设施，
在字限定与同案行为核对
-/
def check_2825c2053589_45 : Rule :=
  ⟨"相关区人民政府、风景区管理机构", false, .setting, "风景区内", "设置", "必要的环境卫生设施"⟩
theorem rule_2825c2053589_45 (e : Evidence) :
    review check_2825c2053589_45 e = .matched ↔ confirmed check_2825c2053589_45 e :=
  matched_iff check_2825c2053589_45 e
example : tests check_2825c2053589_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十四条（节选）　教育行政部门、学校应当将培养青少年志愿服务意识纳入思想品德教育范围,鼓励和支持大学和中学学生利用课余时间参加志愿服务活动。
将字限定与同案行为核对
-/
def check_7c01f934b1eb_24 : Rule :=
  ⟨"教育行政部门、学校", false, .object, "培养青少年志愿服务意识", "纳入", "思想品德教育范围,鼓励和支持大学和中学学生利用课余时间参加志愿服务活动"⟩
theorem rule_7c01f934b1eb_24 (e : Evidence) :
    review check_7c01f934b1eb_24 e = .matched ↔ confirmed check_7c01f934b1eb_24 e :=
  matched_iff check_7c01f934b1eb_24 e
example : tests check_7c01f934b1eb_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第二十五条（节选）　新闻媒体应当对志愿服务活动进行公益性宣传。
对字限定与同案行为核对
-/
def check_7c01f934b1eb_25 : Rule :=
  ⟨"新闻媒体", false, .regarding, "志愿服务活动", "进行", "公益性宣传"⟩
theorem rule_7c01f934b1eb_25 (e : Evidence) :
    review check_7c01f934b1eb_25 e = .matched ↔ confirmed check_7c01f934b1eb_25 e :=
  matched_iff check_7c01f934b1eb_25 e
example : tests check_7c01f934b1eb_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第九条（节选）　需从事机动车驾驶员培训业务的，应当向当地道路运输管理机构提出申请，
向字限定与同案行为核对
-/
def check_9b9ed1827e16_9 : Rule :=
  ⟨"需从事机动车驾驶员培训业务的，", false, .toward, "当地道路运输管理机构", "提出", "申请"⟩
theorem rule_9b9ed1827e16_9 (e : Evidence) :
    review check_9b9ed1827e16_9 e = .matched ↔ confirmed check_9b9ed1827e16_9 e :=
  matched_iff check_9b9ed1827e16_9 e
example : tests check_9b9ed1827e16_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第三十条（节选）　有关部门设立的公共就业服务机构，应当为残疾人免费提供就业服务。
为字限定与同案行为核对
-/
def check_99d386e0fb91_30 : Rule :=
  ⟨"有关部门设立的公共就业服务机构，", false, .forParty, "残疾人免费", "提供", "就业服务"⟩
theorem rule_99d386e0fb91_30 (e : Evidence) :
    review check_99d386e0fb91_30 e = .matched ↔ confirmed check_99d386e0fb91_30 e :=
  matched_iff check_99d386e0fb91_30 e
example : tests check_99d386e0fb91_30 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十二条（节选）　既有民用建筑节能改造应当与旧城区改造、城中村改造、建筑物修缮、热源系统改造等结合进行。
与字限定与同案行为核对
-/
def check_f571ba7bf12b_22 : Rule :=
  ⟨"既有民用建筑节能改造", false, .withParty, "旧城区改造、城中村改造、建筑物修缮、热源系统改造等", "结合", "进行"⟩
theorem rule_f571ba7bf12b_22 (e : Evidence) :
    review check_f571ba7bf12b_22 e = .matched ↔ confirmed check_f571ba7bf12b_22 e :=
  matched_iff check_f571ba7bf12b_22 e
example : tests check_f571ba7bf12b_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十二条（节选）　物业管理区域划定后，相关业主委员会或者专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主，可以向区（市）物业主管部门提出调整物业管理区域的申请。
向字限定与同案行为核对
-/
def check_8eaa158c8689_12 : Rule :=
  ⟨"物业管理区域划定后，相关业主委员会或者专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主，", true, .toward, "区（市）物业主管部门", "提出", "调整物业管理区域的申请"⟩
theorem rule_8eaa158c8689_12 (e : Evidence) :
    review check_8eaa158c8689_12 e = .matched ↔ confirmed check_8eaa158c8689_12 e :=
  matched_iff check_8eaa158c8689_12 e
example : tests check_8eaa158c8689_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十九条（节选）　物业服务人应当在物业管理区域内显著位置设置公示栏，
在字限定与同案行为核对
-/
def check_8eaa158c8689_59 : Rule :=
  ⟨"物业服务人", false, .setting, "物业管理区域内显著位置", "设置", "公示栏"⟩
theorem rule_8eaa158c8689_59 (e : Evidence) :
    review check_8eaa158c8689_59 e = .matched ↔ confirmed check_8eaa158c8689_59 e :=
  matched_iff check_8eaa158c8689_59 e
example : tests check_8eaa158c8689_59 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第二十八条（节选）　在轨道交通车站、车辆等设施内拍摄电影、电视作品、广告等，应当与轨道交通经营单位协商，
与字限定与同案行为核对
-/
def check_b80a31a8a63a_28 : Rule :=
  ⟨"在轨道交通车站、车辆等设施内拍摄电影、电视作品、广告等，", false, .withParty, "轨道交通经营单位", "协商", ""⟩
theorem rule_b80a31a8a63a_28 (e : Evidence) :
    review check_b80a31a8a63a_28 e = .matched ↔ confirmed check_b80a31a8a63a_28 e :=
  matched_iff check_b80a31a8a63a_28 e
example : tests check_b80a31a8a63a_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二十三条（节选）　对重大项目或者跨年度项目支出，可以在执行过程中实施阶段性绩效评价。
在字限定与同案行为核对
-/
def check_a4cb8e30f921_23 : Rule :=
  ⟨"对重大项目或者跨年度项目支出，", true, .setting, "执行过程中", "实施", "阶段性绩效评价"⟩
theorem rule_a4cb8e30f921_23 (e : Evidence) :
    review check_a4cb8e30f921_23 e = .matched ↔ confirmed check_a4cb8e30f921_23 e :=
  matched_iff check_a4cb8e30f921_23 e
example : tests check_a4cb8e30f921_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第二十四条（节选）　预算年度终了，项目承担单位应当对项目支出绩效目标完成情况进行自评，
对字限定与同案行为核对
-/
def check_a4cb8e30f921_24 : Rule :=
  ⟨"预算年度终了，项目承担单位", false, .regarding, "项目支出绩效目标完成情况", "进行", "自评"⟩
theorem rule_a4cb8e30f921_24 (e : Evidence) :
    review check_a4cb8e30f921_24 e = .matched ↔ confirmed check_a4cb8e30f921_24 e :=
  matched_iff check_a4cb8e30f921_24 e
example : tests check_a4cb8e30f921_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
