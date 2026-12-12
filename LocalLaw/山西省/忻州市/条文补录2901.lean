import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十一条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，
可选程序对象核对
-/
def check_8c9aadab148a_21 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_8c9aadab148a_21 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_21 e c = .matched ↔ matchesRule check_8c9aadab148a_21 e c :=
  matches_iff check_8c9aadab148a_21 e c
example : tests check_8c9aadab148a_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十三条（节选）　主席团、常务委员会、各专门委员会和市人民政府可以向代表大会提出属于代表大会职权范围内的议案，
可选程序对象核对
-/
def check_7984eee300de_23 : Rule := ⟨"主席团、常务委员会、各专门委员会和市人民政府", .permission, none, "代表大会", "提出", "属于代表大会职权范围内的议案"⟩
theorem rule_7984eee300de_23 (e : Evidence) (c : Claim) :
    review check_7984eee300de_23 e c = .matched ↔ matchesRule check_7984eee300de_23 e c :=
  matches_iff check_7984eee300de_23 e c
example : tests check_7984eee300de_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十五条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明及相关资料。
义务接收对象核对
-/
def check_7984eee300de_25 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明及相关资料"⟩
theorem rule_7984eee300de_25 (e : Evidence) (c : Claim) :
    review check_7984eee300de_25 e c = .matched ↔ matchesRule check_7984eee300de_25 e c :=
  matches_iff check_7984eee300de_25 e c
example : tests check_7984eee300de_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十九条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_d7404f1a78c8_19 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_d7404f1a78c8_19 (e : Evidence) (c : Claim) :
    review check_d7404f1a78c8_19 e c = .matched ↔ matchesRule check_d7404f1a78c8_19 e c :=
  matches_iff check_d7404f1a78c8_19 e c
example : tests check_d7404f1a78c8_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《忻州市地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011
原文节选
第十二条（节选）　需要变更取水许可证和采矿许可证载明事项的，采矿权人应当向原审批机关申请，
义务接收对象核对
-/
def check_dd9d1d476297_12 : Rule := ⟨"需要变更取水许可证和采矿许可证载明事项的，采矿权人", .obligation, none, "原审批机关", "申请", ""⟩
theorem rule_dd9d1d476297_12 (e : Evidence) (c : Claim) :
    review check_dd9d1d476297_12 e c = .matched ↔ matchesRule check_dd9d1d476297_12 e c :=
  matches_iff check_dd9d1d476297_12 e c
example : tests check_dd9d1d476297_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第十六条（节选）　设置大型户外广告设施应当依法向行政审批部门申请行政许可，
义务接收对象核对
-/
def check_67704c2485db_16 : Rule := ⟨"设置大型户外广告设施", .obligation, some "依法", "行政审批部门", "申请", "行政许可"⟩
theorem rule_67704c2485db_16 (e : Evidence) (c : Claim) :
    review check_67704c2485db_16 e c = .matched ↔ matchesRule check_67704c2485db_16 e c :=
  matches_iff check_67704c2485db_16 e c
example : tests check_67704c2485db_16 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第二十二条（节选）　在长城及其保护范围和建设控制地带内进行影视、广告等拍摄活动的，活动方应当向长城所在地县（市、区）人民政府文物主管部门报告并备案。
义务接收对象核对
-/
def check_b2f38f12b7e2_22 : Rule := ⟨"在长城及其保护范围和建设控制地带内进行影视、广告等拍摄活动的，活动方", .obligation, none, "长城所在地县（市、区）人民政府文物主管部门", "报告", "并备案"⟩
theorem rule_b2f38f12b7e2_22 (e : Evidence) (c : Claim) :
    review check_b2f38f12b7e2_22 e c = .matched ↔ matchesRule check_b2f38f12b7e2_22 e c :=
  matches_iff check_b2f38f12b7e2_22 e c
example : tests check_b2f38f12b7e2_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
