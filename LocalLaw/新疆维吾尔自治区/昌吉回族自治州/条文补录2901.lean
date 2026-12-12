import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十三条（节选）　自治州人民代表大会主席团可以向自治州人民代表大会提出法规案，
可选程序对象核对
-/
def check_5618bb46c001_13 : Rule := ⟨"自治州人民代表大会主席团", .permission, none, "自治州人民代表大会", "提出", "法规案"⟩
theorem rule_5618bb46c001_13 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_13 e c = .matched ↔ matchesRule check_5618bb46c001_13 e c :=
  matches_iff check_5618bb46c001_13 e c
example : tests check_5618bb46c001_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第四十七条（节选）　自治州人民政府、监察委员会、中级人民法院、人民检察院、人民代表大会各专门委员会、县级人民代表大会常务委员会，可以向自治州人民代表大会常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_5618bb46c001_47 : Rule := ⟨"自治州人民政府、监察委员会、中级人民法院、人民检察院、人民代表大会各专门委员会、县级人民代表大会常务委员会，", .permission, none, "自治州人民代表大会常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_5618bb46c001_47 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_47 e c = .matched ↔ matchesRule check_5618bb46c001_47 e c :=
  matches_iff check_5618bb46c001_47 e c
example : tests check_5618bb46c001_47 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十九条（节选）　主席团、自治州人民代表大会常务委员会、自治州人民代表大会各专门委员会、自治州人民政府，可以向自治州人民代表大会提出属于自治州人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_6c7a4130b23d_29 : Rule := ⟨"主席团、自治州人民代表大会常务委员会、自治州人民代表大会各专门委员会、自治州人民政府，", .permission, none, "自治州人民代表大会", "提出", "属于自治州人民代表大会职权范围内的议案"⟩
theorem rule_6c7a4130b23d_29 (e : Evidence) (c : Claim) :
    review check_6c7a4130b23d_29 e c = .matched ↔ matchesRule check_6c7a4130b23d_29 e c :=
  matches_iff check_6c7a4130b23d_29 e c
example : tests check_6c7a4130b23d_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十条（节选）　自治州人民代表大会代表十人以上联名，可以向本级人民代表大会提出属于本级人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_6c7a4130b23d_30 : Rule := ⟨"自治州人民代表大会代表十人以上联名，", .permission, none, "本级人民代表大会", "提出", "属于本级人民代表大会职权范围内的议案"⟩
theorem rule_6c7a4130b23d_30 (e : Evidence) (c : Claim) :
    review check_6c7a4130b23d_30 e c = .matched ↔ matchesRule check_6c7a4130b23d_30 e c :=
  matches_iff check_6c7a4130b23d_30 e c
example : tests check_6c7a4130b23d_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
