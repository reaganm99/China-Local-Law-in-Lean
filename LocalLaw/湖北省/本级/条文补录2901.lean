import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第二十七条（节选）　代表对办理结果不满意的，可以向省人民代表大会常务委员会工作机构提出要求，
可选程序对象核对
-/
def check_b3036c6a0651_27 : Rule := ⟨"代表对办理结果不满意的，", .permission, none, "省人民代表大会常务委员会工作机构", "提出", "要求"⟩
theorem rule_b3036c6a0651_27 (e : Evidence) (c : Claim) :
    review check_b3036c6a0651_27 e c = .matched ↔ matchesRule check_b3036c6a0651_27 e c :=
  matches_iff check_b3036c6a0651_27 e c
example : tests check_b3036c6a0651_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十四条（节选）　国家机关、政党、团体、组织以及公民都可以向常务委员会提出制定地方性法规的建议和意见。
可选程序对象核对
-/
def check_52bf21deac90_14 : Rule := ⟨"国家机关、政党、团体、组织以及公民都", .permission, none, "常务委员会", "提出", "制定地方性法规的建议和意见"⟩
theorem rule_52bf21deac90_14 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_14 e c = .matched ↔ matchesRule check_52bf21deac90_14 e c :=
  matches_iff check_52bf21deac90_14 e c
example : tests check_52bf21deac90_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第三十三条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_52bf21deac90_33 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_52bf21deac90_33 (e : Evidence) (c : Claim) :
    review check_52bf21deac90_33 e c = .matched ↔ matchesRule check_52bf21deac90_33 e c :=
  matches_iff check_52bf21deac90_33 e c
example : tests check_52bf21deac90_33 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十三条（节选）　主席团、常务委员会、省人民代表大会各专门委员会、省人民政府，可以向省人民代表大会提出属于省人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_84590a6880d3_23 : Rule := ⟨"主席团、常务委员会、省人民代表大会各专门委员会、省人民政府，", .permission, none, "省人民代表大会", "提出", "属于省人民代表大会职权范围内的议案"⟩
theorem rule_84590a6880d3_23 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_23 e c = .matched ↔ matchesRule check_84590a6880d3_23 e c :=
  matches_iff check_84590a6880d3_23 e c
example : tests check_84590a6880d3_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第二十七条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明和相关资料。
义务接收对象核对
-/
def check_84590a6880d3_27 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明和相关资料"⟩
theorem rule_84590a6880d3_27 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_27 e c = .matched ↔ matchesRule check_84590a6880d3_27 e c :=
  matches_iff check_84590a6880d3_27 e c
example : tests check_84590a6880d3_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十三条（节选）　根据需要，报告机关应当向会议提供相关资料。
义务接收对象核对
-/
def check_84590a6880d3_33 : Rule := ⟨"根据需要，报告机关", .obligation, none, "会议", "提供", "相关资料"⟩
theorem rule_84590a6880d3_33 (e : Evidence) (c : Claim) :
    review check_84590a6880d3_33 e c = .matched ↔ matchesRule check_84590a6880d3_33 e c :=
  matches_iff check_84590a6880d3_33 e c
example : tests check_84590a6880d3_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第二十七条（节选）　供养服务机构在确保当地供养对象集中供养需求和服务水平的基础上，可以向社会提供有偿寄养服务，
可选程序对象核对
-/
def check_d1ef06c1e5ea_27 : Rule := ⟨"供养服务机构在确保当地供养对象集中供养需求和服务水平的基础上，", .permission, none, "社会", "提供", "有偿寄养服务"⟩
theorem rule_d1ef06c1e5ea_27 (e : Evidence) (c : Claim) :
    review check_d1ef06c1e5ea_27 e c = .matched ↔ matchesRule check_d1ef06c1e5ea_27 e c :=
  matches_iff check_d1ef06c1e5ea_27 e c
example : tests check_d1ef06c1e5ea_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第三十条（节选）　因特殊情况不能按期送达的，应当向主任会议作出说明，
义务接收对象核对
-/
def check_6d0701d9bc1f_30 : Rule := ⟨"因特殊情况不能按期送达的，", .obligation, none, "主任会议", "作出", "说明"⟩
theorem rule_6d0701d9bc1f_30 (e : Evidence) (c : Claim) :
    review check_6d0701d9bc1f_30 e c = .matched ↔ matchesRule check_6d0701d9bc1f_30 e c :=
  matches_iff check_6d0701d9bc1f_30 e c
example : tests check_6d0701d9bc1f_30 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十三条（节选）　各级妇女联合会及其团体会员可以向国家机关、群团组织、企业事业单位推荐女干部。
可选程序对象核对
-/
def check_404c86af48be_13 : Rule := ⟨"各级妇女联合会及其团体会员", .permission, none, "国家机关、群团组织、企业事业单位", "推荐", "女干部"⟩
theorem rule_404c86af48be_13 (e : Evidence) (c : Claim) :
    review check_404c86af48be_13 e c = .matched ↔ matchesRule check_404c86af48be_13 e c :=
  matches_iff check_404c86af48be_13 e c
example : tests check_404c86af48be_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第六十六条（节选）　对污染水环境损害社会公共利益的行为，法律规定的机关和有关组织可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_11584eabb1f8_66 : Rule := ⟨"对污染水环境损害社会公共利益的行为，法律规定的机关和有关组织", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_11584eabb1f8_66 (e : Evidence) (c : Claim) :
    review check_11584eabb1f8_66 e c = .matched ↔ matchesRule check_11584eabb1f8_66 e c :=
  matches_iff check_11584eabb1f8_66 e c
example : tests check_11584eabb1f8_66 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十一条（节选）　从事种畜禽生产经营的单位、个人，应当依法向当地县级以上人民政府畜牧兽医行政主管部门申请种畜禽生产经营许可证。
义务接收对象核对
-/
def check_84aaa05e14de_11 : Rule := ⟨"从事种畜禽生产经营的单位、个人，", .obligation, some "依法", "当地县级以上人民政府畜牧兽医行政主管部门", "申请", "种畜禽生产经营许可证"⟩
theorem rule_84aaa05e14de_11 (e : Evidence) (c : Claim) :
    review check_84aaa05e14de_11 e c = .matched ↔ matchesRule check_84aaa05e14de_11 e c :=
  matches_iff check_84aaa05e14de_11 e c
example : tests check_84aaa05e14de_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十二条（节选）　使用实行强制检定计量器具的单位和个人，应当向县级以上人民政府市场监督管理部门指定的计量检定机构申请周期检定。
义务接收对象核对
-/
def check_419863ec2cee_12 : Rule := ⟨"使用实行强制检定计量器具的单位和个人，", .obligation, none, "县级以上人民政府市场监督管理部门指定的计量检定机构", "申请", "周期检定"⟩
theorem rule_419863ec2cee_12 (e : Evidence) (c : Claim) :
    review check_419863ec2cee_12 e c = .matched ↔ matchesRule check_419863ec2cee_12 e c :=
  matches_iff check_419863ec2cee_12 e c
example : tests check_419863ec2cee_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
