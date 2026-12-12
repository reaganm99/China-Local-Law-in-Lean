import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十七条（节选）　常务委员会组成人员五人以上联名，可以向常务委员会提出修正案，
可选程序对象核对
-/
def check_4900fe93bf39_27 : Rule := ⟨"常务委员会组成人员五人以上联名，", .permission, none, "常务委员会", "提出", "修正案"⟩
theorem rule_4900fe93bf39_27 (e : Evidence) (c : Claim) :
    review check_4900fe93bf39_27 e c = .matched ↔ matchesRule check_4900fe93bf39_27 e c :=
  matches_iff check_4900fe93bf39_27 e c
example : tests check_4900fe93bf39_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_eed50226ea34_18 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_eed50226ea34_18 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_18 e c = .matched ↔ matchesRule check_eed50226ea34_18 e c :=
  matches_iff check_eed50226ea34_18 e c
example : tests check_eed50226ea34_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十九条（节选）　市人民代表大会代表十人以上联名，可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_eed50226ea34_19 : Rule := ⟨"市人民代表大会代表十人以上联名，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_eed50226ea34_19 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_19 e c = .matched ↔ matchesRule check_eed50226ea34_19 e c :=
  matches_iff check_eed50226ea34_19 e c
example : tests check_eed50226ea34_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会、常务委员会组成人员五人以上联名可以向常务委员会提出解释法规的要求。
可选程序对象核对
-/
def check_eed50226ea34_62 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会、常务委员会组成人员五人以上联名", .permission, none, "常务委员会", "提出", "解释法规的要求"⟩
theorem rule_eed50226ea34_62 (e : Evidence) (c : Claim) :
    review check_eed50226ea34_62 e c = .matched ↔ matchesRule check_eed50226ea34_62 e c :=
  matches_iff check_eed50226ea34_62 e c
example : tests check_eed50226ea34_62 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十七条（节选）　不服人民法院一审判决、裁定上诉的案件，公民申请法律援助的，应当向市级法律援助机构提出申请。
义务接收对象核对
-/
def check_f5ff2b8418a7_17 : Rule := ⟨"不服人民法院一审判决、裁定上诉的案件，公民申请法律援助的，", .obligation, none, "市级法律援助机构", "提出", "申请"⟩
theorem rule_f5ff2b8418a7_17 (e : Evidence) (c : Claim) :
    review check_f5ff2b8418a7_17 e c = .matched ↔ matchesRule check_f5ff2b8418a7_17 e c :=
  matches_iff check_f5ff2b8418a7_17 e c
example : tests check_f5ff2b8418a7_17 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第十六条（节选）　单位用户需要调整用水计划的，应当向水务主管部门提出申请，
义务接收对象核对
-/
def check_cbe905faf8ac_16 : Rule := ⟨"单位用户需要调整用水计划的，", .obligation, none, "水务主管部门", "提出", "申请"⟩
theorem rule_cbe905faf8ac_16 (e : Evidence) (c : Claim) :
    review check_cbe905faf8ac_16 e c = .matched ↔ matchesRule check_cbe905faf8ac_16 e c :=
  matches_iff check_cbe905faf8ac_16 e c
example : tests check_cbe905faf8ac_16 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
