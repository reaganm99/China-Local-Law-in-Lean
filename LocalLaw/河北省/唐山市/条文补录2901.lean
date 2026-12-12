import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第二十五条（节选）　确需延长办理时限的，应当向12345热线工作机构提出申请，
义务接收对象核对
-/
def check_1880feb9a82f_25 : Rule := ⟨"确需延长办理时限的，", .obligation, none, "12345热线工作机构", "提出", "申请"⟩
theorem rule_1880feb9a82f_25 (e : Evidence) (c : Claim) :
    review check_1880feb9a82f_25 e c = .matched ↔ matchesRule check_1880feb9a82f_25 e c :=
  matches_iff check_1880feb9a82f_25 e c
example : tests check_1880feb9a82f_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第六条（节选）　个体工商户转型为企业的，在结清依法应缴纳的税款等、对原有债权债务作出妥善处理、不损害他人合法权益的前提下，可以直接向登记机关申请办理变更登记，
可选程序对象核对
-/
def check_e0e297951f33_6 : Rule := ⟨"个体工商户转型为企业的，在结清依法应缴纳的税款等、对原有债权债务作出妥善处理、不损害他人合法权益的前提下，", .permission, some "直接", "登记机关", "申请", "办理变更登记"⟩
theorem rule_e0e297951f33_6 (e : Evidence) (c : Claim) :
    review check_e0e297951f33_6 e c = .matched ↔ matchesRule check_e0e297951f33_6 e c :=
  matches_iff check_e0e297951f33_6 e c
example : tests check_e0e297951f33_6 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十条（节选）　主任会议可以向常委会提出法规议案，
可选程序对象核对
-/
def check_f42f8f9dbd44_30 : Rule := ⟨"主任会议", .permission, none, "常委会", "提出", "法规议案"⟩
theorem rule_f42f8f9dbd44_30 (e : Evidence) (c : Claim) :
    review check_f42f8f9dbd44_30 e c = .matched ↔ matchesRule check_f42f8f9dbd44_30 e c :=
  matches_iff check_f42f8f9dbd44_30 e c
example : tests check_f42f8f9dbd44_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第十二条（节选）　存量房转让双方当事人可以向房地产交易资金监管机构申请交易资金托管，
可选程序对象核对
-/
def check_988c0010ec3c_12 : Rule := ⟨"存量房转让双方当事人", .permission, none, "房地产交易资金监管机构", "申请", "交易资金托管"⟩
theorem rule_988c0010ec3c_12 (e : Evidence) (c : Claim) :
    review check_988c0010ec3c_12 e c = .matched ↔ matchesRule check_988c0010ec3c_12 e c :=
  matches_iff check_988c0010ec3c_12 e c
example : tests check_988c0010ec3c_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
