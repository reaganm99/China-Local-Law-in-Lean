import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第十三条（节选）　遗体火化后，殡仪馆应当向丧事承办人出具火化证明。
义务接收对象核对
-/
def check_f739e30f605d_13 : Rule := ⟨"遗体火化后，殡仪馆", .obligation, none, "丧事承办人", "出具", "火化证明"⟩
theorem rule_f739e30f605d_13 (e : Evidence) (c : Claim) :
    review check_f739e30f605d_13 e c = .matched ↔ matchesRule check_f739e30f605d_13 e c :=
  matches_iff check_f739e30f605d_13 e c
example : tests check_f739e30f605d_13 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第二十一条（节选）　市人民代表大会会议期间，主席团、常务委员会、专门委员会、市人民政府、市人民代表大会代表十人以上联名，可以向市人民代表大会提出属于市人民代表大会职权范围内的法规案。
可选程序对象核对
-/
def check_93fd6904b1ab_21 : Rule := ⟨"市人民代表大会会议期间，主席团、常务委员会、专门委员会、市人民政府、市人民代表大会代表十人以上联名，", .permission, none, "市人民代表大会", "提出", "属于市人民代表大会职权范围内的法规案"⟩
theorem rule_93fd6904b1ab_21 (e : Evidence) (c : Claim) :
    review check_93fd6904b1ab_21 e c = .matched ↔ matchesRule check_93fd6904b1ab_21 e c :=
  matches_iff check_93fd6904b1ab_21 e c
example : tests check_93fd6904b1ab_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第十五条（节选）　自愿从事志愿服务的个人，可以向青年志愿服务组织提出申请，
可选程序对象核对
-/
def check_5c67d4ab7ea2_15 : Rule := ⟨"自愿从事志愿服务的个人，", .permission, none, "青年志愿服务组织", "提出", "申请"⟩
theorem rule_5c67d4ab7ea2_15 (e : Evidence) (c : Claim) :
    review check_5c67d4ab7ea2_15 e c = .matched ↔ matchesRule check_5c67d4ab7ea2_15 e c :=
  matches_iff check_5c67d4ab7ea2_15 e c
example : tests check_5c67d4ab7ea2_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
