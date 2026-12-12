import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三十一条（节选）　市人民政府市长、市中级人民法院院长、市人民检察院检察长可以向市人大常委会提出属于市人大常委会权限范围内的本机关工作人员的撤职案。
可选程序对象核对
-/
def check_bf5276af94bf_31 : Rule := ⟨"市人民政府市长、市中级人民法院院长、市人民检察院检察长", .permission, none, "市人大常委会", "提出", "属于市人大常委会权限范围内的本机关工作人员的撤职案"⟩
theorem rule_bf5276af94bf_31 (e : Evidence) (c : Claim) :
    review check_bf5276af94bf_31 e c = .matched ↔ matchesRule check_bf5276af94bf_31 e c :=
  matches_iff check_bf5276af94bf_31 e c
example : tests check_bf5276af94bf_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十七条（节选）　市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府，可以向大会提出属于市人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_ebd26707a46a_27 : Rule := ⟨"市人民代表大会举行会议的时候，主席团、市人民代表大会常务委员会、市人民代表大会各专门委员会、市人民政府，", .permission, none, "大会", "提出", "属于市人民代表大会职权范围内的议案"⟩
theorem rule_ebd26707a46a_27 (e : Evidence) (c : Claim) :
    review check_ebd26707a46a_27 e c = .matched ↔ matchesRule check_ebd26707a46a_27 e c :=
  matches_iff check_ebd26707a46a_27 e c
example : tests check_ebd26707a46a_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十一条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_44fe35306cd6_21 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_44fe35306cd6_21 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_21 e c = .matched ↔ matchesRule check_44fe35306cd6_21 e c :=
  matches_iff check_44fe35306cd6_21 e c
example : tests check_44fe35306cd6_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第三十二条（节选）　市人民代表大会常务委员会主任会议可以向市人民代表大会常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_44fe35306cd6_32 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规案"⟩
theorem rule_44fe35306cd6_32 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_32 e c = .matched ↔ matchesRule check_44fe35306cd6_32 e c :=
  matches_iff check_44fe35306cd6_32 e c
example : tests check_44fe35306cd6_32 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_44fe35306cd6_53 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会，", .permission, none, "市人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_44fe35306cd6_53 (e : Evidence) (c : Claim) :
    review check_44fe35306cd6_53 e c = .matched ↔ matchesRule check_44fe35306cd6_53 e c :=
  matches_iff check_44fe35306cd6_53 e c
example : tests check_44fe35306cd6_53 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第六条（节选）　在本市举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。
义务接收对象核对
-/
def check_4ea976024e74_6 : Rule := ⟨"在本市举行集会、游行、示威，", .obligation, some "依法", "主管机关", "提出", "申请并获得许可"⟩
theorem rule_4ea976024e74_6 (e : Evidence) (c : Claim) :
    review check_4ea976024e74_6 e c = .matched ↔ matchesRule check_4ea976024e74_6 e c :=
  matches_iff check_4ea976024e74_6 e c
example : tests check_4ea976024e74_6 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第十一条（节选）　在实验区内从事参观考察、旅游活动的，应当向保护区主管部门提出方案，
义务接收对象核对
-/
def check_49b6eea29375_11 : Rule := ⟨"在实验区内从事参观考察、旅游活动的，", .obligation, none, "保护区主管部门", "提出", "方案"⟩
theorem rule_49b6eea29375_11 (e : Evidence) (c : Claim) :
    review check_49b6eea29375_11 e c = .matched ↔ matchesRule check_49b6eea29375_11 e c :=
  matches_iff check_49b6eea29375_11 e c
example : tests check_49b6eea29375_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第十九条（节选）　通讯、电力、有线电视、供暖、给排水、消防等公益性基础设施建设需要在老城区挖掘道路的，应当向老城区保护机构提出申请，
义务接收对象核对
-/
def check_f03be32c6508_19 : Rule := ⟨"通讯、电力、有线电视、供暖、给排水、消防等公益性基础设施建设需要在老城区挖掘道路的，", .obligation, none, "老城区保护机构", "提出", "申请"⟩
theorem rule_f03be32c6508_19 (e : Evidence) (c : Claim) :
    review check_f03be32c6508_19 e c = .matched ↔ matchesRule check_f03be32c6508_19 e c :=
  matches_iff check_f03be32c6508_19 e c
example : tests check_f03be32c6508_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
