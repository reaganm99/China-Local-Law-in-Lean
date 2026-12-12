import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十八条（节选）　市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会、十名以上市人民代表大会代表联名，可以向市人民代表大会提出法规案。
可选程序对象核对
-/
def check_3c64ec771c33_18 : Rule := ⟨"市人民代表大会主席团、市人民代表大会常务委员会、市人民政府、市人民代表大会各专门委员会、十名以上市人民代表大会代表联名，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_3c64ec771c33_18 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_18 e c = .matched ↔ matchesRule check_3c64ec771c33_18 e c :=
  matches_iff check_3c64ec771c33_18 e c
example : tests check_3c64ec771c33_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二十九条（节选）　常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，可以向常务委员会提出法规案。
可选程序对象核对
-/
def check_3c64ec771c33_29 : Rule := ⟨"常务委员会主任会议、市人民政府、市人民代表大会各专门委员会、常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_3c64ec771c33_29 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_29 e c = .matched ↔ matchesRule check_3c64ec771c33_29 e c :=
  matches_iff check_3c64ec771c33_29 e c
example : tests check_3c64ec771c33_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十四条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会工作委员会和区县人民代表大会常务委员会，可以向常务委员会提出市地方性法规解释的要求。
可选程序对象核对
-/
def check_3c64ec771c33_54 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、常务委员会工作委员会和区县人民代表大会常务委员会，", .permission, none, "常务委员会", "提出", "市地方性法规解释的要求"⟩
theorem rule_3c64ec771c33_54 (e : Evidence) (c : Claim) :
    review check_3c64ec771c33_54 e c = .matched ↔ matchesRule check_3c64ec771c33_54 e c :=
  matches_iff check_3c64ec771c33_54 e c
example : tests check_3c64ec771c33_54 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第八十条（节选）　对向大气排放污染物，损害社会公共利益的行为，法律规定的机关和有关组织可以向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_cb6296618fdc_80 : Rule := ⟨"对向大气排放污染物，损害社会公共利益的行为，法律规定的机关和有关组织", .permission, none, "人民法院", "提起", "公益诉讼"⟩
theorem rule_cb6296618fdc_80 (e : Evidence) (c : Claim) :
    review check_cb6296618fdc_80 e c = .matched ↔ matchesRule check_cb6296618fdc_80 e c :=
  matches_iff check_cb6296618fdc_80 e c
example : tests check_cb6296618fdc_80 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十二条（节选）　任何组织和个人都可以向有关单位提出改革创新的意见和建议。
可选程序对象核对
-/
def check_9d14d03d1de7_12 : Rule := ⟨"任何组织和个人都", .permission, none, "有关单位", "提出", "改革创新的意见和建议"⟩
theorem rule_9d14d03d1de7_12 (e : Evidence) (c : Claim) :
    review check_9d14d03d1de7_12 e c = .matched ↔ matchesRule check_9d14d03d1de7_12 e c :=
  matches_iff check_9d14d03d1de7_12 e c
example : tests check_9d14d03d1de7_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
