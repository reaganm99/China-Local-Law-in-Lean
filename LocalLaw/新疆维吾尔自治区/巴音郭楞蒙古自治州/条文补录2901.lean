import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第三十条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_995ca5643240_30 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_995ca5643240_30 (e : Evidence) (c : Claim) :
    review check_995ca5643240_30 e c = .matched ↔ matchesRule check_995ca5643240_30 e c :=
  matches_iff check_995ca5643240_30 e c
example : tests check_995ca5643240_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十三条（节选）　主席团、自治州人民代表大会常务委员会、自治州人民代表大会专门委员会、自治州人民政府，可以向自治州人民代表大会提出属于自治州人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_ff1f610a09ca_23 : Rule := ⟨"主席团、自治州人民代表大会常务委员会、自治州人民代表大会专门委员会、自治州人民政府，", .permission, none, "自治州人民代表大会", "提出", "属于自治州人民代表大会职权范围内的议案"⟩
theorem rule_ff1f610a09ca_23 (e : Evidence) (c : Claim) :
    review check_ff1f610a09ca_23 e c = .matched ↔ matchesRule check_ff1f610a09ca_23 e c :=
  matches_iff check_ff1f610a09ca_23 e c
example : tests check_ff1f610a09ca_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第三十六条（节选）　自治州人民代表大会举行会议时，自治州人民政府应当向会议提出关于上一年度自治州国民经济和社会发展计划执行情况与本年度自治州国民经济和社会发展计划草案的报告、自治州国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_ff1f610a09ca_36 : Rule := ⟨"自治州人民代表大会举行会议时，自治州人民政府", .obligation, none, "会议", "提出", "关于上一年度自治州国民经济和社会发展计划执行情况与本年度自治州国民经济和社会发展计划草案的报告、自治州国民经济和社会发展计划草案"⟩
theorem rule_ff1f610a09ca_36 (e : Evidence) (c : Claim) :
    review check_ff1f610a09ca_36 e c = .matched ↔ matchesRule check_ff1f610a09ca_36 e c :=
  matches_iff check_ff1f610a09ca_36 e c
example : tests check_ff1f610a09ca_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
