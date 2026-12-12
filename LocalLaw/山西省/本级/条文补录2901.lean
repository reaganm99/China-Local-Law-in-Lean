import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十八条（节选）　在乡镇人民代表大会审议报告和议案的时候，代表可以向乡镇人民政府提出询问，
可选程序对象核对
-/
def check_adb3eff7335a_18 : Rule := ⟨"在乡镇人民代表大会审议报告和议案的时候，代表", .permission, none, "乡镇人民政府", "提出", "询问"⟩
theorem rule_adb3eff7335a_18 (e : Evidence) (c : Claim) :
    review check_adb3eff7335a_18 e c = .matched ↔ matchesRule check_adb3eff7335a_18 e c :=
  matches_iff check_adb3eff7335a_18 e c
example : tests check_adb3eff7335a_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第八条（节选）　大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
义务接收对象核对
-/
def check_0e2a86c0d302_8 : Rule := ⟨"大会秘书处", .obligation, none, "主席团", "报告", "代表出席会议的情况和缺席的原因"⟩
theorem rule_0e2a86c0d302_8 (e : Evidence) (c : Claim) :
    review check_0e2a86c0d302_8 e c = .matched ↔ matchesRule check_0e2a86c0d302_8 e c :=
  matches_iff check_0e2a86c0d302_8 e c
example : tests check_0e2a86c0d302_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十三条（节选）　主席团、常务委员会、各专门委员会和省人民政府可以向代表大会提出属于代表大会职权范围内的议案，
可选程序对象核对
-/
def check_0e2a86c0d302_23 : Rule := ⟨"主席团、常务委员会、各专门委员会和省人民政府", .permission, none, "代表大会", "提出", "属于代表大会职权范围内的议案"⟩
theorem rule_0e2a86c0d302_23 (e : Evidence) (c : Claim) :
    review check_0e2a86c0d302_23 e c = .matched ↔ matchesRule check_0e2a86c0d302_23 e c :=
  matches_iff check_0e2a86c0d302_23 e c
example : tests check_0e2a86c0d302_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十四条（节选）　代表十人以上联名可以向代表大会提出属于代表大会职权范围内的议案。
可选程序对象核对
-/
def check_0e2a86c0d302_24 : Rule := ⟨"代表十人以上联名", .permission, none, "代表大会", "提出", "属于代表大会职权范围内的议案"⟩
theorem rule_0e2a86c0d302_24 (e : Evidence) (c : Claim) :
    review check_0e2a86c0d302_24 e c = .matched ↔ matchesRule check_0e2a86c0d302_24 e c :=
  matches_iff check_0e2a86c0d302_24 e c
example : tests check_0e2a86c0d302_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第二十五条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明及相关资料。
义务接收对象核对
-/
def check_0e2a86c0d302_25 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明及相关资料"⟩
theorem rule_0e2a86c0d302_25 (e : Evidence) (c : Claim) :
    review check_0e2a86c0d302_25 e c = .matched ↔ matchesRule check_0e2a86c0d302_25 e c :=
  matches_iff check_0e2a86c0d302_25 e c
example : tests check_0e2a86c0d302_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十二条（节选）　省人民代表大会主席团可以向省人民代表大会提出法规案，
可选程序对象核对
-/
def check_5801dd930fe3_22 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "法规案"⟩
theorem rule_5801dd930fe3_22 (e : Evidence) (c : Claim) :
    review check_5801dd930fe3_22 e c = .matched ↔ matchesRule check_5801dd930fe3_22 e c :=
  matches_iff check_5801dd930fe3_22 e c
example : tests check_5801dd930fe3_22 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第十一条（节选）　县级以上的各级人民代表大会代表十人以上联名，乡、镇的人民代表大会代表五人以上联名，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。
可选程序对象核对
-/
def check_7c3410b654ad_11 : Rule := ⟨"县级以上的各级人民代表大会代表十人以上联名，乡、镇的人民代表大会代表五人以上联名，", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_7c3410b654ad_11 (e : Evidence) (c : Claim) :
    review check_7c3410b654ad_11 e c = .matched ↔ matchesRule check_7c3410b654ad_11 e c :=
  matches_iff check_7c3410b654ad_11 e c
example : tests check_7c3410b654ad_11 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第十八条（节选）　妇女联合会及其团体会员可以向国家机关、群团组织、企业事业单位提出推荐女干部的意见。
可选程序对象核对
-/
def check_fac3b17b4d69_18 : Rule := ⟨"妇女联合会及其团体会员", .permission, none, "国家机关、群团组织、企业事业单位", "提出", "推荐女干部的意见"⟩
theorem rule_fac3b17b4d69_18 (e : Evidence) (c : Claim) :
    review check_fac3b17b4d69_18 e c = .matched ↔ matchesRule check_fac3b17b4d69_18 e c :=
  matches_iff check_fac3b17b4d69_18 e c
example : tests check_fac3b17b4d69_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十五条（节选）　妇女合法权益受到侵害，向妇女联合会等妇女组织求助的，妇女联合会等妇女组织应当向有关部门提出意见建议，
义务接收对象核对
-/
def check_fac3b17b4d69_55 : Rule := ⟨"妇女合法权益受到侵害，向妇女联合会等妇女组织求助的，妇女联合会等妇女组织", .obligation, none, "有关部门", "提出", "意见建议"⟩
theorem rule_fac3b17b4d69_55 (e : Evidence) (c : Claim) :
    review check_fac3b17b4d69_55 e c = .matched ↔ matchesRule check_fac3b17b4d69_55 e c :=
  matches_iff check_fac3b17b4d69_55 e c
example : tests check_fac3b17b4d69_55 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第九条（节选）　变更后，经营单位应当向原发证机关申请变更林权证，
义务接收对象核对
-/
def check_06e6f8ea9e51_9 : Rule := ⟨"变更后，经营单位", .obligation, none, "原发证机关", "申请", "变更林权证"⟩
theorem rule_06e6f8ea9e51_9 (e : Evidence) (c : Claim) :
    review check_06e6f8ea9e51_9 e c = .matched ↔ matchesRule check_06e6f8ea9e51_9 e c :=
  matches_iff check_06e6f8ea9e51_9 e c
example : tests check_06e6f8ea9e51_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十一条（节选）　申请从事清真食品生产经营的企业和个体工商户，应当向所在地县级以上人民政府民族事务行政主管部门申请领取清真食品生产经营许可证和清真标志牌。
义务接收对象核对
-/
def check_81b35950058a_11 : Rule := ⟨"申请从事清真食品生产经营的企业和个体工商户，", .obligation, none, "所在地县级以上人民政府民族事务行政主管部门", "申请", "领取清真食品生产经营许可证和清真标志牌"⟩
theorem rule_81b35950058a_11 (e : Evidence) (c : Claim) :
    review check_81b35950058a_11 e c = .matched ↔ matchesRule check_81b35950058a_11 e c :=
  matches_iff check_81b35950058a_11 e c
example : tests check_81b35950058a_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
