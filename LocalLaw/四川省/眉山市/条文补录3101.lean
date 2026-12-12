import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十四条（节选）　符合国家规定条件的市场主体可以按照简易程序办理注销登记。
可选组织及规划
-/
def check_3d593e3ad18e_14 : Rule := ⟨"符合国家规定条件的市场主体", none, some "按照简易程序", .organization, "办理", "注销登记"⟩
theorem rule_3d593e3ad18e_14 (e : Evidence) (c : Claim) :
    review check_3d593e3ad18e_14 e c = .supported ↔ supported check_3d593e3ad18e_14 e c :=
  supported_iff check_3d593e3ad18e_14 e c
example : tests check_3d593e3ad18e_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_6fd0924362eb_21 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_6fd0924362eb_21 (e : Evidence) (c : Claim) :
    review check_6fd0924362eb_21 e c = .supported ↔ supported check_6fd0924362eb_21 e c :=
  supported_iff check_6fd0924362eb_21 e c
example : tests check_6fd0924362eb_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6fd0924362eb_25 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6fd0924362eb_25 (e : Evidence) (c : Claim) :
    review check_6fd0924362eb_25 e c = .supported ↔ supported check_6fd0924362eb_25 e c :=
  supported_iff check_6fd0924362eb_25 e c
example : tests check_6fd0924362eb_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进行审议，
可选委托、授权及邀请
-/
def check_6fd0924362eb_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进行审议"⟩
theorem rule_6fd0924362eb_27 (e : Evidence) (c : Claim) :
    review check_6fd0924362eb_27 e c = .supported ↔ supported check_6fd0924362eb_27 e c :=
  supported_iff check_6fd0924362eb_27 e c
example : tests check_6fd0924362eb_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
