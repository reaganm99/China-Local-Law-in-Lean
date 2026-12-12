import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十四条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明；
义务接收对象核对
-/
def check_7088bbed4a44_24 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_7088bbed4a44_24 (e : Evidence) (c : Claim) :
    review check_7088bbed4a44_24 e c = .matched ↔ matchesRule check_7088bbed4a44_24 e c :=
  matches_iff check_7088bbed4a44_24 e c
example : tests check_7088bbed4a44_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十四条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_7088bbed4a44_34 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_7088bbed4a44_34 (e : Evidence) (c : Claim) :
    review check_7088bbed4a44_34 e c = .matched ↔ matchesRule check_7088bbed4a44_34 e c :=
  matches_iff check_7088bbed4a44_34 e c
example : tests check_7088bbed4a44_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十六条（节选）　闭会期间，可以向常务委员会提出辞职，
可选程序对象核对
-/
def check_7088bbed4a44_46 : Rule := ⟨"闭会期间，", .permission, none, "常务委员会", "提出", "辞职"⟩
theorem rule_7088bbed4a44_46 (e : Evidence) (c : Claim) :
    review check_7088bbed4a44_46 e c = .matched ↔ matchesRule check_7088bbed4a44_46 e c :=
  matches_iff check_7088bbed4a44_46 e c
example : tests check_7088bbed4a44_46 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四十八条（节选）　各代表团审议议案和有关报告时，代表可以向有关国家机关提出询问，
可选程序对象核对
-/
def check_7088bbed4a44_48 : Rule := ⟨"各代表团审议议案和有关报告时，代表", .permission, none, "有关国家机关", "提出", "询问"⟩
theorem rule_7088bbed4a44_48 (e : Evidence) (c : Claim) :
    review check_7088bbed4a44_48 e c = .matched ↔ matchesRule check_7088bbed4a44_48 e c :=
  matches_iff check_7088bbed4a44_48 e c
example : tests check_7088bbed4a44_48 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十二条（节选）　发生合并、分立、改制以及变更名称、地址等事项，应当向市交通部门申请办理变更、注销手续。
义务接收对象核对
-/
def check_eb2336caf7cb_22 : Rule := ⟨"发生合并、分立、改制以及变更名称、地址等事项，", .obligation, none, "市交通部门", "申请", "办理变更、注销手续"⟩
theorem rule_eb2336caf7cb_22 (e : Evidence) (c : Claim) :
    review check_eb2336caf7cb_22 e c = .matched ↔ matchesRule check_eb2336caf7cb_22 e c :=
  matches_iff check_eb2336caf7cb_22 e c
example : tests check_eb2336caf7cb_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十六条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_8857ef91bd5b_16 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_8857ef91bd5b_16 (e : Evidence) (c : Claim) :
    review check_8857ef91bd5b_16 e c = .matched ↔ matchesRule check_8857ef91bd5b_16 e c :=
  matches_iff check_8857ef91bd5b_16 e c
example : tests check_8857ef91bd5b_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十条（节选）　主任会议可以向市人大常委会提出地方性法规案，
可选程序对象核对
-/
def check_8857ef91bd5b_20 : Rule := ⟨"主任会议", .permission, none, "市人大常委会", "提出", "地方性法规案"⟩
theorem rule_8857ef91bd5b_20 (e : Evidence) (c : Claim) :
    review check_8857ef91bd5b_20 e c = .matched ↔ matchesRule check_8857ef91bd5b_20 e c :=
  matches_iff check_8857ef91bd5b_20 e c
example : tests check_8857ef91bd5b_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十二条（节选）　市政设施建设工程承包施工单位在向建设单位提交工程竣工验收报告时，应当向建设单位出具质量保修书，
义务接收对象核对
-/
def check_49e1a0e23cd7_22 : Rule := ⟨"市政设施建设工程承包施工单位在向建设单位提交工程竣工验收报告时，", .obligation, none, "建设单位", "出具", "质量保修书"⟩
theorem rule_49e1a0e23cd7_22 (e : Evidence) (c : Claim) :
    review check_49e1a0e23cd7_22 e c = .matched ↔ matchesRule check_49e1a0e23cd7_22 e c :=
  matches_iff check_49e1a0e23cd7_22 e c
example : tests check_49e1a0e23cd7_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
