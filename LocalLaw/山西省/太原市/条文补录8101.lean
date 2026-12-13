import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三十二条（节选）　监理方应当对工程质量进行监督管理。
对字限定与同案行为核对
-/
def check_76cfd516c917_32 : Rule :=
  ⟨"监理方", false, .regarding, "工程质量", "进行", "监督管理"⟩
theorem rule_76cfd516c917_32 (e : Evidence) :
    review check_76cfd516c917_32 e = .matched ↔ confirmed check_76cfd516c917_32 e :=
  matched_iff check_76cfd516c917_32 e
example : tests check_76cfd516c917_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十八条（节选）　县（市、区）住房和城乡建设部门应当为农村建筑工匠免费提供专业技能、安全知识等培训，
为字限定与同案行为核对
-/
def check_76cfd516c917_48 : Rule :=
  ⟨"县（市、区）住房和城乡建设部门", false, .forParty, "农村建筑工匠免费", "提供", "专业技能、安全知识等培训"⟩
theorem rule_76cfd516c917_48 (e : Evidence) :
    review check_76cfd516c917_48 e = .matched ↔ confirmed check_76cfd516c917_48 e :=
  matched_iff check_76cfd516c917_48 e
example : tests check_76cfd516c917_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十三条（节选）　博物馆应当通过多种方式对本馆及举办的陈列展览、社会教育、特色人文等重要活动进行宣传，
通过字限定与同案行为核对
-/
def check_d61fdf7a08d0_23 : Rule :=
  ⟨"博物馆", false, .channel, "多种方式对本馆及举办的陈列展览、社会教育、特色人文等重要活动", "进行", "宣传"⟩
theorem rule_d61fdf7a08d0_23 (e : Evidence) :
    review check_d61fdf7a08d0_23 e = .matched ↔ confirmed check_d61fdf7a08d0_23 e :=
  matched_iff check_d61fdf7a08d0_23 e
example : tests check_d61fdf7a08d0_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十二条（节选）　城乡环境卫生设施管理单位或者经营单位应当对环境卫生设施实行规范化、标准化管理，
对字限定与同案行为核对
-/
def check_a40f2a7cf73e_22 : Rule :=
  ⟨"城乡环境卫生设施管理单位或者经营单位", false, .regarding, "环境卫生设施", "实行", "规范化、标准化管理"⟩
theorem rule_a40f2a7cf73e_22 (e : Evidence) :
    review check_a40f2a7cf73e_22 e = .matched ↔ confirmed check_a40f2a7cf73e_22 e :=
  matched_iff check_a40f2a7cf73e_22 e
example : tests check_a40f2a7cf73e_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十六条（节选）　供热单位、热源单位、热用户应当对其管理的供热设施进行定期维修、养护，
对字限定与同案行为核对
-/
def check_0d7fe684ef23_16 : Rule :=
  ⟨"供热单位、热源单位、热用户", false, .regarding, "其管理的供热设施", "进行", "定期维修、养护"⟩
theorem rule_0d7fe684ef23_16 (e : Evidence) :
    review check_0d7fe684ef23_16 e = .matched ↔ confirmed check_0d7fe684ef23_16 e :=
  matched_iff check_0d7fe684ef23_16 e
example : tests check_0d7fe684ef23_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第二十五条（节选）　热用户用热应当与供热单位签订合同。
与字限定与同案行为核对
-/
def check_0d7fe684ef23_25 : Rule :=
  ⟨"热用户用热", false, .withParty, "供热单位", "签订", "合同"⟩
theorem rule_0d7fe684ef23_25 (e : Evidence) :
    review check_0d7fe684ef23_25 e = .matched ↔ confirmed check_0d7fe684ef23_25 e :=
  matched_iff check_0d7fe684ef23_25 e
example : tests check_0d7fe684ef23_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十条（节选）　其他机关、团体和企事业单位应当对本系统、本单位的见义勇为人员给予奖励。
对字限定与同案行为核对
-/
def check_86a89776543f_10 : Rule :=
  ⟨"其他机关、团体和企事业单位", false, .regarding, "本系统、本单位的见义勇为人员", "给予", "奖励"⟩
theorem rule_86a89776543f_10 (e : Evidence) :
    review check_86a89776543f_10 e = .matched ↔ confirmed check_86a89776543f_10 e :=
  matched_iff check_86a89776543f_10 e
example : tests check_86a89776543f_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十六条（节选）　森林火灾扑灭后，火灾扑救队伍应当对火灾现场进行全面检查，
对字限定与同案行为核对
-/
def check_79e935a19015_26 : Rule :=
  ⟨"森林火灾扑灭后，火灾扑救队伍", false, .regarding, "火灾现场", "进行", "全面检查"⟩
theorem rule_79e935a19015_26 (e : Evidence) :
    review check_79e935a19015_26 e = .matched ↔ confirmed check_79e935a19015_26 e :=
  matched_iff check_79e935a19015_26 e
example : tests check_79e935a19015_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当将法律援助作为公益性宣传的内容，
将字限定与同案行为核对
-/
def check_7b021c09fea8_10 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体", false, .object, "法律援助", "作为", "公益性宣传的内容"⟩
theorem rule_7b021c09fea8_10 (e : Evidence) :
    review check_7b021c09fea8_10 e = .matched ↔ confirmed check_7b021c09fea8_10 e :=
  matched_iff check_7b021c09fea8_10 e
example : tests check_7b021c09fea8_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第二十八条（节选）　物业服务企业承接新建物业项目时，应当对物业管理区域内的共用部位、共用设施设备及其档案资料进行查验，
对字限定与同案行为核对
-/
def check_a9475638fdb3_28 : Rule :=
  ⟨"物业服务企业承接新建物业项目时，", false, .regarding, "物业管理区域内的共用部位、共用设施设备及其档案资料", "进行", "查验"⟩
theorem rule_a9475638fdb3_28 (e : Evidence) :
    review check_a9475638fdb3_28 e = .matched ↔ confirmed check_a9475638fdb3_28 e :=
  matched_iff check_a9475638fdb3_28 e
example : tests check_a9475638fdb3_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十九条（节选）　科技、计划、经济等行政部门应当与金融部门密切配合，
与字限定与同案行为核对
-/
def check_7aa0757f96b2_29 : Rule :=
  ⟨"科技、计划、经济等行政部门", false, .withParty, "金融部门密切", "配合", ""⟩
theorem rule_7aa0757f96b2_29 (e : Evidence) :
    review check_7aa0757f96b2_29 e = .matched ↔ confirmed check_7aa0757f96b2_29 e :=
  matched_iff check_7aa0757f96b2_29 e
example : tests check_7aa0757f96b2_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第九条（节选）　开放共享的科技资源实行有偿使用，科技资源拥有者应当与科技资源使用者订立协议，
与字限定与同案行为核对
-/
def check_1e83094b3ac4_9 : Rule :=
  ⟨"开放共享的科技资源实行有偿使用，科技资源拥有者", false, .withParty, "科技资源使用者", "订立", "协议"⟩
theorem rule_1e83094b3ac4_9 (e : Evidence) :
    review check_1e83094b3ac4_9 e = .matched ↔ confirmed check_1e83094b3ac4_9 e :=
  matched_iff check_1e83094b3ac4_9 e
example : tests check_1e83094b3ac4_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十三条（节选）　县(市、区)人民政府应当在辖区内设立老年活动中心，
在字限定与同案行为核对
-/
def check_8a3ff8ccc4bd_23 : Rule :=
  ⟨"县(市、区)人民政府", false, .setting, "辖区内", "设立", "老年活动中心"⟩
theorem rule_8a3ff8ccc4bd_23 (e : Evidence) :
    review check_8a3ff8ccc4bd_23 e = .matched ↔ confirmed check_8a3ff8ccc4bd_23 e :=
  matched_iff check_8a3ff8ccc4bd_23 e
example : tests check_8a3ff8ccc4bd_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十四条（节选）　宾馆、饭店、旅馆、招待所等提供住宿的公共场所和桑拿浴室、游泳场馆、理发美容、足疗按摩、歌城舞（迪）厅等公共场所的经营者应当在经营场所内采取张贴、摆放宣传品等形式，
在字限定与同案行为核对
-/
def check_dad72953b103_14 : Rule :=
  ⟨"宾馆、饭店、旅馆、招待所等提供住宿的公共场所和桑拿浴室、游泳场馆、理发美容、足疗按摩、歌城舞（迪）厅等公共场所的经营者", false, .setting, "经营场所内", "采取", "张贴、摆放宣传品等形式"⟩
theorem rule_dad72953b103_14 (e : Evidence) :
    review check_dad72953b103_14 e = .matched ↔ confirmed check_dad72953b103_14 e :=
  matched_iff check_dad72953b103_14 e
example : tests check_dad72953b103_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第三十八条（节选）　民政部门应当对生活困难的艾滋病病人给予生活救助；
对字限定与同案行为核对
-/
def check_dad72953b103_38 : Rule :=
  ⟨"民政部门", false, .regarding, "生活困难的艾滋病病人", "给予", "生活救助"⟩
theorem rule_dad72953b103_38 (e : Evidence) :
    review check_dad72953b103_38 e = .matched ↔ confirmed check_dad72953b103_38 e :=
  matched_iff check_dad72953b103_38 e
example : tests check_dad72953b103_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
