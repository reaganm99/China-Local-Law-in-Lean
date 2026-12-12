import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第十八条（节选）　市人民代表大会举行会议的时候，主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_739ad2d3b121_18 : Rule := ⟨"市人民代表大会举行会议的时候，主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_739ad2d3b121_18 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_18 e c = .matched ↔ matchesRule check_739ad2d3b121_18 e c :=
  matches_iff check_739ad2d3b121_18 e c
example : tests check_739ad2d3b121_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十条（节选）　市人大常委会报请批准地方性法规，应当向省人大常委会提交书面报告、法规文本及其说明和必要的参阅资料。
义务接收对象核对
-/
def check_739ad2d3b121_50 : Rule := ⟨"市人大常委会报请批准地方性法规，", .obligation, none, "省人大常委会", "提交", "书面报告、法规文本及其说明和必要的参阅资料"⟩
theorem rule_739ad2d3b121_50 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_50 e c = .matched ↔ matchesRule check_739ad2d3b121_50 e c :=
  matches_iff check_739ad2d3b121_50 e c
example : tests check_739ad2d3b121_50 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
