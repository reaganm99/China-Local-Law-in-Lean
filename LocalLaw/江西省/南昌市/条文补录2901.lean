import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第四十二条（节选）　常务委员会组成人员和列席人员可以向常务委员会会议提交书面发言，
可选程序对象核对
-/
def check_07f4f70e32f7_42 : Rule := ⟨"常务委员会组成人员和列席人员", .permission, none, "常务委员会会议", "提交", "书面发言"⟩
theorem rule_07f4f70e32f7_42 (e : Evidence) (c : Claim) :
    review check_07f4f70e32f7_42 e c = .matched ↔ matchesRule check_07f4f70e32f7_42 e c :=
  matches_iff check_07f4f70e32f7_42 e c
example : tests check_07f4f70e32f7_42 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第二十三条（节选）　积极参加志愿服务活动的公民，在遇到困难时可以向志愿服务组织申请优先获得志愿服务。
可选程序对象核对
-/
def check_ba6bf778f9ca_23 : Rule := ⟨"积极参加志愿服务活动的公民，在遇到困难时", .permission, none, "志愿服务组织", "申请", "优先获得志愿服务"⟩
theorem rule_ba6bf778f9ca_23 (e : Evidence) (c : Claim) :
    review check_ba6bf778f9ca_23 e c = .matched ↔ matchesRule check_ba6bf778f9ca_23 e c :=
  matches_iff check_ba6bf778f9ca_23 e c
example : tests check_ba6bf778f9ca_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
