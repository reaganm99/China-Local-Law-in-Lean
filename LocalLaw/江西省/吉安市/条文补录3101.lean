import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第十四条（节选）　业主大会会议表决通过的管理规约可以授权物业服务企业在物业服务区域内限制违规装饰装修施工人员和施工机具、车辆进入，
可选委托、授权及邀请
-/
def check_a557d4ea7abe_14 : Rule := ⟨"业主大会会议表决通过的管理规约", none, none, .entrust, "授权", "物业服务企业在物业服务区域内限制违规装饰装修施工人员和施工机具、车辆进入"⟩
theorem rule_a557d4ea7abe_14 (e : Evidence) (c : Claim) :
    review check_a557d4ea7abe_14 e c = .supported ↔ supported check_a557d4ea7abe_14 e c :=
  supported_iff check_a557d4ea7abe_14 e c
example : tests check_a557d4ea7abe_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_66c67b599b06_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_66c67b599b06_22 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_22 e c = .supported ↔ supported check_66c67b599b06_22 e c :=
  supported_iff check_66c67b599b06_22 e c
example : tests check_66c67b599b06_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_66c67b599b06_27 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_66c67b599b06_27 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_27 e c = .supported ↔ supported check_66c67b599b06_27 e c :=
  supported_iff check_66c67b599b06_27 e c
example : tests check_66c67b599b06_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第二十九条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_66c67b599b06_29 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_66c67b599b06_29 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_29 e c = .supported ↔ supported check_66c67b599b06_29 e c :=
  supported_iff check_66c67b599b06_29 e c
example : tests check_66c67b599b06_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十六条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_66c67b599b06_36 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_66c67b599b06_36 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_36 e c = .supported ↔ supported check_66c67b599b06_36 e c :=
  supported_iff check_66c67b599b06_36 e c
example : tests check_66c67b599b06_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_66c67b599b06_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_66c67b599b06_48 (e : Evidence) (c : Claim) :
    review check_66c67b599b06_48 e c = .supported ↔ supported check_66c67b599b06_48 e c :=
  supported_iff check_66c67b599b06_48 e c
example : tests check_66c67b599b06_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
