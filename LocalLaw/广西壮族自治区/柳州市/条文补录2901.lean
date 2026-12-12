import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《柳州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949820e59746c
原文节选
第十一条（节选）　确需改变用途的，应当依法向自然资源和规划部门提出申请，
义务接收对象核对
-/
def check_6182c57cd7c0_11 : Rule := ⟨"确需改变用途的，", .obligation, some "依法", "自然资源和规划部门", "提出", "申请"⟩
theorem rule_6182c57cd7c0_11 (e : Evidence) (c : Claim) :
    review check_6182c57cd7c0_11 e c = .matched ↔ matchesRule check_6182c57cd7c0_11 e c :=
  matches_iff check_6182c57cd7c0_11 e c
example : tests check_6182c57cd7c0_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_625dff11d637_18 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_625dff11d637_18 (e : Evidence) (c : Claim) :
    review check_625dff11d637_18 e c = .matched ↔ matchesRule check_625dff11d637_18 e c :=
  matches_iff check_625dff11d637_18 e c
example : tests check_625dff11d637_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第三十条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_625dff11d637_30 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_625dff11d637_30 (e : Evidence) (c : Claim) :
    review check_625dff11d637_30 e c = .matched ↔ matchesRule check_625dff11d637_30 e c :=
  matches_iff check_625dff11d637_30 e c
example : tests check_625dff11d637_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第十四条（节选）　莲花山保护范围内的开发建设活动应当向有关主管部门提出申请，
义务接收对象核对
-/
def check_eea38aadb2d2_14 : Rule := ⟨"莲花山保护范围内的开发建设活动", .obligation, none, "有关主管部门", "提出", "申请"⟩
theorem rule_eea38aadb2d2_14 (e : Evidence) (c : Claim) :
    review check_eea38aadb2d2_14 e c = .matched ↔ matchesRule check_eea38aadb2d2_14 e c :=
  matches_iff check_eea38aadb2d2_14 e c
example : tests check_eea38aadb2d2_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
