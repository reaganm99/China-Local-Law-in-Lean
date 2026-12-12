import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第二十一条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_97c3cc85b930_21 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_97c3cc85b930_21 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_21 e c = .matched ↔ matchesRule check_97c3cc85b930_21 e c :=
  matches_iff check_97c3cc85b930_21 e c
example : tests check_97c3cc85b930_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十三条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市、自治州人民代表大会常务委员会，可以书面向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_97c3cc85b930_63 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市、自治州人民代表大会常务委员会，", .permission, some "书面", "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_97c3cc85b930_63 (e : Evidence) (c : Claim) :
    review check_97c3cc85b930_63 e c = .matched ↔ matchesRule check_97c3cc85b930_63 e c :=
  matches_iff check_97c3cc85b930_63 e c
example : tests check_97c3cc85b930_63 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十七条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_3160e2171dd0_17 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_3160e2171dd0_17 (e : Evidence) (c : Claim) :
    review check_3160e2171dd0_17 e c = .matched ↔ matchesRule check_3160e2171dd0_17 e c :=
  matches_iff check_3160e2171dd0_17 e c
example : tests check_3160e2171dd0_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第三十三条（节选）　列入会议议程的议案，提案人和省人民代表大会有关的专门委员会、常务委员会有关的工作机构、办事机构应当向代表提供有关的资料。
义务接收对象核对
-/
def check_b8a7c30951b7_33 : Rule := ⟨"列入会议议程的议案，提案人和省人民代表大会有关的专门委员会、常务委员会有关的工作机构、办事机构", .obligation, none, "代表", "提供", "有关的资料"⟩
theorem rule_b8a7c30951b7_33 (e : Evidence) (c : Claim) :
    review check_b8a7c30951b7_33 e c = .matched ↔ matchesRule check_b8a7c30951b7_33 e c :=
  matches_iff check_b8a7c30951b7_33 e c
example : tests check_b8a7c30951b7_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十五条（节选）　建设项目符合法律、行政法规规定以划拨方式使用国有建设用地的，建设单位应当向设区的市、县（市）人民政府自然资源主管部门提出建设用地申请，
义务接收对象核对
-/
def check_05f6355fd45e_45 : Rule := ⟨"建设项目符合法律、行政法规规定以划拨方式使用国有建设用地的，建设单位", .obligation, none, "设区的市、县（市）人民政府自然资源主管部门", "提出", "建设用地申请"⟩
theorem rule_05f6355fd45e_45 (e : Evidence) (c : Claim) :
    review check_05f6355fd45e_45 e c = .matched ↔ matchesRule check_05f6355fd45e_45 e c :=
  matches_iff check_05f6355fd45e_45 e c
example : tests check_05f6355fd45e_45 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四十九条（节选）　也可以依法向仲裁机构申请仲裁；
可选程序对象核对
-/
def check_8db231baf677_49 : Rule := ⟨"也", .permission, some "依法", "仲裁机构", "申请", "仲裁"⟩
theorem rule_8db231baf677_49 (e : Evidence) (c : Claim) :
    review check_8db231baf677_49 e c = .matched ↔ matchesRule check_8db231baf677_49 e c :=
  matches_iff check_8db231baf677_49 e c
example : tests check_8db231baf677_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十一条（节选）　取得资质证书的单位，符合国家和省规定的资质升级条件的，可以向住房城乡建设行政主管部门申请晋升资质等级；
可选程序对象核对
-/
def check_5ef6de54a6c4_11 : Rule := ⟨"取得资质证书的单位，符合国家和省规定的资质升级条件的，", .permission, none, "住房城乡建设行政主管部门", "申请", "晋升资质等级"⟩
theorem rule_5ef6de54a6c4_11 (e : Evidence) (c : Claim) :
    review check_5ef6de54a6c4_11 e c = .matched ↔ matchesRule check_5ef6de54a6c4_11 e c :=
  matches_iff check_5ef6de54a6c4_11 e c
example : tests check_5ef6de54a6c4_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十条（节选）　建设工程竣工后，应当向住房城乡建设部门申请消防验收，
义务接收对象核对
-/
def check_0495550ab552_20 : Rule := ⟨"建设工程竣工后，", .obligation, none, "住房城乡建设部门", "申请", "消防验收"⟩
theorem rule_0495550ab552_20 (e : Evidence) (c : Claim) :
    review check_0495550ab552_20 e c = .matched ↔ matchesRule check_0495550ab552_20 e c :=
  matches_iff check_0495550ab552_20 e c
example : tests check_0495550ab552_20 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十一条（节选）　具有给付内容、债权债务关系明确、载明债务人愿意接受强制执行承诺的和解、调解协议，当事人可以依法向公证机构申请办理具有强制执行效力的公证债权文书。
可选程序对象核对
-/
def check_107e7062defb_41 : Rule := ⟨"具有给付内容、债权债务关系明确、载明债务人愿意接受强制执行承诺的和解、调解协议，当事人", .permission, some "依法", "公证机构", "申请", "办理具有强制执行效力的公证债权文书"⟩
theorem rule_107e7062defb_41 (e : Evidence) (c : Claim) :
    review check_107e7062defb_41 e c = .matched ↔ matchesRule check_107e7062defb_41 e c :=
  matches_iff check_107e7062defb_41 e c
example : tests check_107e7062defb_41 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三十六条（节选）　因履行集体合同发生争议，经协商解决不成的，当事人可以向劳动争议仲裁机构申请仲裁。
可选程序对象核对
-/
def check_64f566872831_36 : Rule := ⟨"因履行集体合同发生争议，经协商解决不成的，当事人", .permission, none, "劳动争议仲裁机构", "申请", "仲裁"⟩
theorem rule_64f566872831_36 (e : Evidence) (c : Claim) :
    review check_64f566872831_36 e c = .matched ↔ matchesRule check_64f566872831_36 e c :=
  matches_iff check_64f566872831_36 e c
example : tests check_64f566872831_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
