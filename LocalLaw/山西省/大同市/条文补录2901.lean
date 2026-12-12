import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十一条（节选）　乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长可以向乡、镇人民代表大会提出辞职，
可选程序对象核对
-/
def check_5b8472ceeae1_21 : Rule := ⟨"乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长", .permission, none, "乡、镇人民代表大会", "提出", "辞职"⟩
theorem rule_5b8472ceeae1_21 (e : Evidence) (c : Claim) :
    review check_5b8472ceeae1_21 e c = .matched ↔ matchesRule check_5b8472ceeae1_21 e c :=
  matches_iff check_5b8472ceeae1_21 e c
example : tests check_5b8472ceeae1_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十三条（节选）　在乡、镇人民代表大会审议议案的时候，代表可以向乡、镇人民政府和有关单位提出询问，
可选程序对象核对
-/
def check_5b8472ceeae1_23 : Rule := ⟨"在乡、镇人民代表大会审议议案的时候，代表", .permission, none, "乡、镇人民政府和有关单位", "提出", "询问"⟩
theorem rule_5b8472ceeae1_23 (e : Evidence) (c : Claim) :
    review check_5b8472ceeae1_23 e c = .matched ↔ matchesRule check_5b8472ceeae1_23 e c :=
  matches_iff check_5b8472ceeae1_23 e c
example : tests check_5b8472ceeae1_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五条（节选）　市人民代表大会常务委员会主任会议、市人民代表大会专门委员会、市人民代表大会常务委员会组成人员五人以上联名可以依法向市人民代表大会常务委员会提出属于常务委员会职权范围内的有关监督的议案。
可选程序对象核对
-/
def check_d204bd00ac2f_5 : Rule := ⟨"市人民代表大会常务委员会主任会议、市人民代表大会专门委员会、市人民代表大会常务委员会组成人员五人以上联名", .permission, some "依法", "市人民代表大会常务委员会", "提出", "属于常务委员会职权范围内的有关监督的议案"⟩
theorem rule_d204bd00ac2f_5 (e : Evidence) (c : Claim) :
    review check_d204bd00ac2f_5 e c = .matched ↔ matchesRule check_d204bd00ac2f_5 e c :=
  matches_iff check_d204bd00ac2f_5 e c
example : tests check_d204bd00ac2f_5 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第七条（节选）　市人大常委会主任会议、市人民政府、市人民代表大会各专门委员会、市人大常委会组成人员五人以上联名和市中级人民法院、市人民检察院，可以向市人大常委会提出本规定第三条、第四条、第五条、第六条所列重大事项的议案。
可选程序对象核对
-/
def check_3a216cf20964_7 : Rule := ⟨"市人大常委会主任会议、市人民政府、市人民代表大会各专门委员会、市人大常委会组成人员五人以上联名和市中级人民法院、市人民检察院，", .permission, none, "市人大常委会", "提出", "本规定第三条、第四条、第五条、第六条所列重大事项的议案"⟩
theorem rule_3a216cf20964_7 (e : Evidence) (c : Claim) :
    review check_3a216cf20964_7 e c = .matched ↔ matchesRule check_3a216cf20964_7 e c :=
  matches_iff check_3a216cf20964_7 e c
example : tests check_3a216cf20964_7 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第二十四条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明及相关资料。
义务接收对象核对
-/
def check_c1021ec9d121_24 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明及相关资料"⟩
theorem rule_c1021ec9d121_24 (e : Evidence) (c : Claim) :
    review check_c1021ec9d121_24 e c = .matched ↔ matchesRule check_c1021ec9d121_24 e c :=
  matches_iff check_c1021ec9d121_24 e c
example : tests check_c1021ec9d121_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第八条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_96651660d287_8 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_96651660d287_8 (e : Evidence) (c : Claim) :
    review check_96651660d287_8 e c = .matched ↔ matchesRule check_96651660d287_8 e c :=
  matches_iff check_96651660d287_8 e c
example : tests check_96651660d287_8 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_96651660d287_20 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_96651660d287_20 (e : Evidence) (c : Claim) :
    review check_96651660d287_20 e c = .matched ↔ matchesRule check_96651660d287_20 e c :=
  matches_iff check_96651660d287_20 e c
example : tests check_96651660d287_20 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第九条（节选）　设置户外广告应当向市场监督管理部门申请办理户外广告登记手续。
义务接收对象核对
-/
def check_bb825c5980f3_9 : Rule := ⟨"设置户外广告", .obligation, none, "市场监督管理部门", "申请", "办理户外广告登记手续"⟩
theorem rule_bb825c5980f3_9 (e : Evidence) (c : Claim) :
    review check_bb825c5980f3_9 e c = .matched ↔ matchesRule check_bb825c5980f3_9 e c :=
  matches_iff check_bb825c5980f3_9 e c
example : tests check_bb825c5980f3_9 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
