import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_ad2f08168a05_16 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_ad2f08168a05_16 (e : Evidence) (c : Claim) :
    review check_ad2f08168a05_16 e c = .matched ↔ matchesRule check_ad2f08168a05_16 e c :=
  matches_iff check_ad2f08168a05_16 e c
example : tests check_ad2f08168a05_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十四条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_2a43a59234a9_34 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_2a43a59234a9_34 (e : Evidence) (c : Claim) :
    review check_2a43a59234a9_34 e c = .matched ↔ matchesRule check_2a43a59234a9_34 e c :=
  matches_iff check_2a43a59234a9_34 e c
example : tests check_2a43a59234a9_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十五条（节选）　市人民代表大会会议审议、审查议案和有关报告的时候，代表可以向有关机关提出询问。
可选程序对象核对
-/
def check_2a43a59234a9_65 : Rule := ⟨"市人民代表大会会议审议、审查议案和有关报告的时候，代表", .permission, none, "有关机关", "提出", "询问"⟩
theorem rule_2a43a59234a9_65 (e : Evidence) (c : Claim) :
    review check_2a43a59234a9_65 e c = .matched ↔ matchesRule check_2a43a59234a9_65 e c :=
  matches_iff check_2a43a59234a9_65 e c
example : tests check_2a43a59234a9_65 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第十七条（节选）　具有相应民事行为能力的人，可以向志愿者组织申请，
可选程序对象核对
-/
def check_1c29325dfb70_17 : Rule := ⟨"具有相应民事行为能力的人，", .permission, none, "志愿者组织", "申请", ""⟩
theorem rule_1c29325dfb70_17 (e : Evidence) (c : Claim) :
    review check_1c29325dfb70_17 e c = .matched ↔ matchesRule check_1c29325dfb70_17 e c :=
  matches_iff check_1c29325dfb70_17 e c
example : tests check_1c29325dfb70_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第二十八条（节选）　任何单位和个人对违法广告活动有权向工商行政管理等部门举报，
权利行使对象核对
-/
def check_9ba129a496f0_28 : Rule := ⟨"任何单位和个人对违法广告活动", .right, none, "工商行政管理等部门", "举报", ""⟩
theorem rule_9ba129a496f0_28 (e : Evidence) (c : Claim) :
    review check_9ba129a496f0_28 e c = .matched ↔ matchesRule check_9ba129a496f0_28 e c :=
  matches_iff check_9ba129a496f0_28 e c
example : tests check_9ba129a496f0_28 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
