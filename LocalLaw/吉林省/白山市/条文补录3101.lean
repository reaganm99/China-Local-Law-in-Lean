import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_443cceb2e3e1_10 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_443cceb2e3e1_10 (e : Evidence) (c : Claim) :
    review check_443cceb2e3e1_10 e c = .supported ↔ supported check_443cceb2e3e1_10 e c :=
  supported_iff check_443cceb2e3e1_10 e c
example : tests check_443cceb2e3e1_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二十条（节选）　市、区人民政府在环境卫生管理工作中，可以通过法定程序购买社会服务。
可选办理方式
-/
def check_042c20f82110_20 : Rule := ⟨"市、区人民政府在环境卫生管理工作中，", none, none, .method, "通过", "法定程序购买社会服务"⟩
theorem rule_042c20f82110_20 (e : Evidence) (c : Claim) :
    review check_042c20f82110_20 e c = .supported ↔ supported check_042c20f82110_20 e c :=
  supported_iff check_042c20f82110_20 e c
example : tests check_042c20f82110_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第二十六条（节选）　对城市管理领域的重大案件或者专项执法行动，市、县（市、区）人民政府可以组织联合执法。
可选组织及规划
-/
def check_081176c8c6fd_26 : Rule := ⟨"对城市管理领域的重大案件或者专项执法行动，市、县（市、区）人民政府", none, none, .organization, "组织", "联合执法"⟩
theorem rule_081176c8c6fd_26 (e : Evidence) (c : Claim) :
    review check_081176c8c6fd_26 e c = .supported ↔ supported check_081176c8c6fd_26 e c :=
  supported_iff check_081176c8c6fd_26 e c
example : tests check_081176c8c6fd_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十八条（节选）　对污染环境、破坏生态、损害社会公共利益的行为，法律规定的机关和有关组织可以依法提起公益诉讼，
可选申请及提议
-/
def check_d69535dbb2d1_18 : Rule := ⟨"对污染环境、破坏生态、损害社会公共利益的行为，法律规定的机关和有关组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_d69535dbb2d1_18 (e : Evidence) (c : Claim) :
    review check_d69535dbb2d1_18 e c = .supported ↔ supported check_d69535dbb2d1_18 e c :=
  supported_iff check_d69535dbb2d1_18 e c
example : tests check_d69535dbb2d1_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
