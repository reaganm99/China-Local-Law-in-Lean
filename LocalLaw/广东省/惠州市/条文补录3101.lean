import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_7ec086671e9d_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_7ec086671e9d_25 (e : Evidence) (c : Claim) :
    review check_7ec086671e9d_25 e c = .supported ↔ supported check_7ec086671e9d_25 e c :=
  supported_iff check_7ec086671e9d_25 e c
example : tests check_7ec086671e9d_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_7ec086671e9d_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_7ec086671e9d_26 (e : Evidence) (c : Claim) :
    review check_7ec086671e9d_26 e c = .supported ↔ supported check_7ec086671e9d_26 e c :=
  supported_iff check_7ec086671e9d_26 e c
example : tests check_7ec086671e9d_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十七条（节选）　专门委员会审议或者常务委员会工作机构审查法规案时，可以邀请其他专门委员会或者常务委员会工作机构成员和提案人列席会议，
可选委托、授权及邀请
-/
def check_7ec086671e9d_37 : Rule := ⟨"专门委员会审议或者常务委员会工作机构审查法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会工作机构成员和提案人列席会议"⟩
theorem rule_7ec086671e9d_37 (e : Evidence) (c : Claim) :
    review check_7ec086671e9d_37 e c = .supported ↔ supported check_7ec086671e9d_37 e c :=
  supported_iff check_7ec086671e9d_37 e c
example : tests check_7ec086671e9d_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第四十二条（节选）　地方性法规案经常务委员会会议审议后，因各方面对法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧，搁置审议满两年或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_7ec086671e9d_42 : Rule := ⟨"地方性法规案经常务委员会会议审议后，因各方面对法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧，搁置审议满两年或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_7ec086671e9d_42 (e : Evidence) (c : Claim) :
    review check_7ec086671e9d_42 e c = .supported ↔ supported check_7ec086671e9d_42 e c :=
  supported_iff check_7ec086671e9d_42 e c
example : tests check_7ec086671e9d_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第十二条（节选）　生态环境主管部门及其他负有生态环境监督管理职责的部门可以邀请公民、法人或者其他组织参与西枝江水系水质保护重要执法行动和重大事件调查，
可选委托、授权及邀请
-/
def check_0faa1de155e8_12 : Rule := ⟨"生态环境主管部门及其他负有生态环境监督管理职责的部门", none, none, .entrust, "邀请", "公民、法人或者其他组织参与西枝江水系水质保护重要执法行动和重大事件调查"⟩
theorem rule_0faa1de155e8_12 (e : Evidence) (c : Claim) :
    review check_0faa1de155e8_12 e c = .supported ↔ supported check_0faa1de155e8_12 e c :=
  supported_iff check_0faa1de155e8_12 e c
example : tests check_0faa1de155e8_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第十四条（节选）　负有生态环境监督管理职责的部门及其他机关、社会组织、企业事业单位，可以通过提供法律咨询、法律援助、提交书面意见、协助调查取证等方式协助有关组织依法提起生态环境民事公益诉讼。
可选办理方式
-/
def check_0faa1de155e8_14 : Rule := ⟨"负有生态环境监督管理职责的部门及其他机关、社会组织、企业事业单位，", none, none, .method, "通过", "提供法律咨询、法律援助、提交书面意见、协助调查取证等方式协助有关组织依法提起生态环境民事公益诉讼"⟩
theorem rule_0faa1de155e8_14 (e : Evidence) (c : Claim) :
    review check_0faa1de155e8_14 e c = .supported ↔ supported check_0faa1de155e8_14 e c :=
  supported_iff check_0faa1de155e8_14 e c
example : tests check_0faa1de155e8_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
