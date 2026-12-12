import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十九条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_9a18f0e06cd7_19 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_9a18f0e06cd7_19 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_19 e c = .matched ↔ matchesRule check_9a18f0e06cd7_19 e c :=
  matches_iff check_9a18f0e06cd7_19 e c
example : tests check_9a18f0e06cd7_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十九条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_9a18f0e06cd7_29 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_9a18f0e06cd7_29 (e : Evidence) (c : Claim) :
    review check_9a18f0e06cd7_29 e c = .matched ↔ matchesRule check_9a18f0e06cd7_29 e c :=
  matches_iff check_9a18f0e06cd7_29 e c
example : tests check_9a18f0e06cd7_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十三条（节选）　个别特殊情况不能按时报送的，提名机关应当向主任会议作出说明，
义务接收对象核对
-/
def check_06b594e3f5ab_13 : Rule := ⟨"个别特殊情况不能按时报送的，提名机关", .obligation, none, "主任会议", "作出", "说明"⟩
theorem rule_06b594e3f5ab_13 (e : Evidence) (c : Claim) :
    review check_06b594e3f5ab_13 e c = .matched ↔ matchesRule check_06b594e3f5ab_13 e c :=
  matches_iff check_06b594e3f5ab_13 e c
example : tests check_06b594e3f5ab_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十七条（节选）　因特殊情况不能到会的，经主任会议同意，可以向市人大常委会提交书面供职发言材料。
可选程序对象核对
-/
def check_06b594e3f5ab_17 : Rule := ⟨"因特殊情况不能到会的，经主任会议同意，", .permission, none, "市人大常委会", "提交", "书面供职发言材料"⟩
theorem rule_06b594e3f5ab_17 (e : Evidence) (c : Claim) :
    review check_06b594e3f5ab_17 e c = .matched ↔ matchesRule check_06b594e3f5ab_17 e c :=
  matches_iff check_06b594e3f5ab_17 e c
example : tests check_06b594e3f5ab_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第七条（节选）　常委会组成人员五人以上联名、专门委员会、常委会工作机构，可以向常委会主任会议提出举行听证会的要求。
可选程序对象核对
-/
def check_71a1000ee845_7 : Rule := ⟨"常委会组成人员五人以上联名、专门委员会、常委会工作机构，", .permission, none, "常委会主任会议", "提出", "举行听证会的要求"⟩
theorem rule_71a1000ee845_7 (e : Evidence) (c : Claim) :
    review check_71a1000ee845_7 e c = .matched ↔ matchesRule check_71a1000ee845_7 e c :=
  matches_iff check_71a1000ee845_7 e c
example : tests check_71a1000ee845_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十八条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明，
义务接收对象核对
-/
def check_89354d4785b3_28 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_89354d4785b3_28 (e : Evidence) (c : Claim) :
    review check_89354d4785b3_28 e c = .matched ↔ matchesRule check_89354d4785b3_28 e c :=
  matches_iff check_89354d4785b3_28 e c
example : tests check_89354d4785b3_28 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十九条（节选）　大会闭会期间，可以向常务委员会提出辞职，
可选程序对象核对
-/
def check_89354d4785b3_49 : Rule := ⟨"大会闭会期间，", .permission, none, "常务委员会", "提出", "辞职"⟩
theorem rule_89354d4785b3_49 (e : Evidence) (c : Claim) :
    review check_89354d4785b3_49 e c = .matched ↔ matchesRule check_89354d4785b3_49 e c :=
  matches_iff check_89354d4785b3_49 e c
example : tests check_89354d4785b3_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十五条（节选）　任何单位和个人可以向古树名木主管部门提供未经认定的古树名木资源信息，
可选程序对象核对
-/
def check_b3096f3b2d62_15 : Rule := ⟨"任何单位和个人", .permission, none, "古树名木主管部门", "提供", "未经认定的古树名木资源信息"⟩
theorem rule_b3096f3b2d62_15 (e : Evidence) (c : Claim) :
    review check_b3096f3b2d62_15 e c = .matched ↔ matchesRule check_b3096f3b2d62_15 e c :=
  matches_iff check_b3096f3b2d62_15 e c
example : tests check_b3096f3b2d62_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文节选
第六条（节选）　开采寿山石的单位和个人应当向福州市国土资源行政主管部门提出申请，
义务接收对象核对
-/
def check_48bfa20e89df_6 : Rule := ⟨"开采寿山石的单位和个人", .obligation, none, "福州市国土资源行政主管部门", "提出", "申请"⟩
theorem rule_48bfa20e89df_6 (e : Evidence) (c : Claim) :
    review check_48bfa20e89df_6 e c = .matched ↔ matchesRule check_48bfa20e89df_6 e c :=
  matches_iff check_48bfa20e89df_6 e c
example : tests check_48bfa20e89df_6 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十四条（节选）　用户与燃气经营企业发生纠纷时，可以向燃气行政主管部门投诉，
可选程序对象核对
-/
def check_101afdfa5aa6_24 : Rule := ⟨"用户与燃气经营企业发生纠纷时，", .permission, none, "燃气行政主管部门", "投诉", ""⟩
theorem rule_101afdfa5aa6_24 (e : Evidence) (c : Claim) :
    review check_101afdfa5aa6_24 e c = .matched ↔ matchesRule check_101afdfa5aa6_24 e c :=
  matches_iff check_101afdfa5aa6_24 e c
example : tests check_101afdfa5aa6_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
