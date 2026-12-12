import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十四条（节选）　在乡镇人民代表大会审议议案时，代表可以向本级人民政府提出询问，
可选程序对象核对
-/
def check_adb475454362_14 : Rule := ⟨"在乡镇人民代表大会审议议案时，代表", .permission, none, "本级人民政府", "提出", "询问"⟩
theorem rule_adb475454362_14 (e : Evidence) (c : Claim) :
    review check_adb475454362_14 e c = .matched ↔ matchesRule check_adb475454362_14 e c :=
  matches_iff check_adb475454362_14 e c
example : tests check_adb475454362_14 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十一条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_e331197abdc3_31 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_e331197abdc3_31 (e : Evidence) (c : Claim) :
    review check_e331197abdc3_31 e c = .matched ↔ matchesRule check_e331197abdc3_31 e c :=
  matches_iff check_e331197abdc3_31 e c
example : tests check_e331197abdc3_31 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第九条（节选）　设立农民合作社，应当依法向所在地县（市、区）工商行政管理部门提出设立登记申请，
义务接收对象核对
-/
def check_93c79d4d222c_9 : Rule := ⟨"设立农民合作社，", .obligation, some "依法", "所在地县（市、区）工商行政管理部门", "提出", "设立登记申请"⟩
theorem rule_93c79d4d222c_9 (e : Evidence) (c : Claim) :
    review check_93c79d4d222c_9 e c = .matched ↔ matchesRule check_93c79d4d222c_9 e c :=
  matches_iff check_93c79d4d222c_9 e c
example : tests check_93c79d4d222c_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十四条（节选）　农民合作社应当向其成员提供农业生产经营服务，
义务接收对象核对
-/
def check_93c79d4d222c_14 : Rule := ⟨"农民合作社", .obligation, none, "其成员", "提供", "农业生产经营服务"⟩
theorem rule_93c79d4d222c_14 (e : Evidence) (c : Claim) :
    review check_93c79d4d222c_14 e c = .matched ↔ matchesRule check_93c79d4d222c_14 e c :=
  matches_iff check_93c79d4d222c_14 e c
example : tests check_93c79d4d222c_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十五条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_acb76ce5812d_25 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_acb76ce5812d_25 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_25 e c = .matched ↔ matchesRule check_acb76ce5812d_25 e c :=
  matches_iff check_acb76ce5812d_25 e c
example : tests check_acb76ce5812d_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十六条（节选）　省人民代表大会常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_acb76ce5812d_36 : Rule := ⟨"省人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_acb76ce5812d_36 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_36 e c = .matched ↔ matchesRule check_acb76ce5812d_36 e c :=
  matches_iff check_acb76ce5812d_36 e c
example : tests check_acb76ce5812d_36 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十四条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会，可以向省人民代表大会常务委员会提出地方性法规的解释要求。
可选程序对象核对
-/
def check_acb76ce5812d_64 : Rule := ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会，", .permission, none, "省人民代表大会常务委员会", "提出", "地方性法规的解释要求"⟩
theorem rule_acb76ce5812d_64 (e : Evidence) (c : Claim) :
    review check_acb76ce5812d_64 e c = .matched ↔ matchesRule check_acb76ce5812d_64 e c :=
  matches_iff check_acb76ce5812d_64 e c
example : tests check_acb76ce5812d_64 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十九条（节选）　具有给付内容、债权债务关系明确的和解协议、调解协议，当事人可以向公证机构申请办理具有强制执行效力的债权文书公证。
可选程序对象核对
-/
def check_e8c1c5396bf2_49 : Rule := ⟨"具有给付内容、债权债务关系明确的和解协议、调解协议，当事人", .permission, none, "公证机构", "申请", "办理具有强制执行效力的债权文书公证"⟩
theorem rule_e8c1c5396bf2_49 (e : Evidence) (c : Claim) :
    review check_e8c1c5396bf2_49 e c = .matched ↔ matchesRule check_e8c1c5396bf2_49 e c :=
  matches_iff check_e8c1c5396bf2_49 e c
example : tests check_e8c1c5396bf2_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第十三条（节选）　各级妇女联合会及其团体会员可以向国家机关、社会团体、企业事业单位和其他组织推荐妇女干部，
可选程序对象核对
-/
def check_efb3addc320f_13 : Rule := ⟨"各级妇女联合会及其团体会员", .permission, none, "国家机关、社会团体、企业事业单位和其他组织", "推荐", "妇女干部"⟩
theorem rule_efb3addc320f_13 (e : Evidence) (c : Claim) :
    review check_efb3addc320f_13 e c = .matched ↔ matchesRule check_efb3addc320f_13 e c :=
  matches_iff check_efb3addc320f_13 e c
example : tests check_efb3addc320f_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第七条（节选）　根据工作需要，经主任会议决定，常务委员会指定的工作机构可以向社会公开征集议题建议。
可选程序对象核对
-/
def check_8d5e0ad5b425_7 : Rule := ⟨"根据工作需要，经主任会议决定，常务委员会指定的工作机构", .permission, none, "社会", "公开", "征集议题建议"⟩
theorem rule_8d5e0ad5b425_7 (e : Evidence) (c : Claim) :
    review check_8d5e0ad5b425_7 e c = .matched ↔ matchesRule check_8d5e0ad5b425_7 e c :=
  matches_iff check_8d5e0ad5b425_7 e c
example : tests check_8d5e0ad5b425_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十四条（节选）　建筑装饰装修需要安装、改装、拆除固定的燃气设施的，装修人应当向管道燃气经营企业提出申请，
义务接收对象核对
-/
def check_a922e41480ae_14 : Rule := ⟨"建筑装饰装修需要安装、改装、拆除固定的燃气设施的，装修人", .obligation, none, "管道燃气经营企业", "提出", "申请"⟩
theorem rule_a922e41480ae_14 (e : Evidence) (c : Claim) :
    review check_a922e41480ae_14 e c = .matched ↔ matchesRule check_a922e41480ae_14 e c :=
  matches_iff check_a922e41480ae_14 e c
example : tests check_a922e41480ae_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第六十条（节选）　消费者通过其他渠道维权的，网络交易平台提供者应当向消费者提供其平台上的网络商品销售者的真实名称、地址和有效联系方式，
义务接收对象核对
-/
def check_e832468b6ebf_60 : Rule := ⟨"消费者通过其他渠道维权的，网络交易平台提供者", .obligation, none, "消费者", "提供", "其平台上的网络商品销售者的真实名称、地址和有效联系方式"⟩
theorem rule_e832468b6ebf_60 (e : Evidence) (c : Claim) :
    review check_e832468b6ebf_60 e c = .matched ↔ matchesRule check_e832468b6ebf_60 e c :=
  matches_iff check_e832468b6ebf_60 e c
example : tests check_e832468b6ebf_60 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十三条（节选）　任何单位和个人对稽察特派员在项目稽察活动中的违法行为，有权向有关部门举报。
权利行使对象核对
-/
def check_a0af615bae36_23 : Rule := ⟨"任何单位和个人对稽察特派员在项目稽察活动中的违法行为，", .right, none, "有关部门", "举报", ""⟩
theorem rule_a0af615bae36_23 (e : Evidence) (c : Claim) :
    review check_a0af615bae36_23 e c = .matched ↔ matchesRule check_a0af615bae36_23 e c :=
  matches_iff check_a0af615bae36_23 e c
example : tests check_a0af615bae36_23 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
