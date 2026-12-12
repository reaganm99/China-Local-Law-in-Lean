import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第二十四条（节选）　设置建筑垃圾消纳场，应当向消纳场所在地城市管理主管部门申请建筑垃圾消纳许可。
义务接收对象核对
-/
def check_896600d8b3fc_24 : Rule := ⟨"设置建筑垃圾消纳场，", .obligation, none, "消纳场所在地城市管理主管部门", "申请", "建筑垃圾消纳许可"⟩
theorem rule_896600d8b3fc_24 (e : Evidence) (c : Claim) :
    review check_896600d8b3fc_24 e c = .matched ↔ matchesRule check_896600d8b3fc_24 e c :=
  matches_iff check_896600d8b3fc_24 e c
example : tests check_896600d8b3fc_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第二十一条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_738e59bdae18_21 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_738e59bdae18_21 (e : Evidence) (c : Claim) :
    review check_738e59bdae18_21 e c = .matched ↔ matchesRule check_738e59bdae18_21 e c :=
  matches_iff check_738e59bdae18_21 e c
example : tests check_738e59bdae18_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第三十二条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_738e59bdae18_32 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_738e59bdae18_32 (e : Evidence) (c : Claim) :
    review check_738e59bdae18_32 e c = .matched ↔ matchesRule check_738e59bdae18_32 e c :=
  matches_iff check_738e59bdae18_32 e c
example : tests check_738e59bdae18_32 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
