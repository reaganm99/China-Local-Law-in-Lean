import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_465b776b4f52_8 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_465b776b4f52_8 (e : Evidence) (c : Claim) :
    review check_465b776b4f52_8 e c = .supported ↔ supported check_465b776b4f52_8 e c :=
  supported_iff check_465b776b4f52_8 e c
example : tests check_465b776b4f52_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_465b776b4f52_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_465b776b4f52_13 (e : Evidence) (c : Claim) :
    review check_465b776b4f52_13 e c = .supported ↔ supported check_465b776b4f52_13 e c :=
  supported_iff check_465b776b4f52_13 e c
example : tests check_465b776b4f52_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_465b776b4f52_15 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_465b776b4f52_15 (e : Evidence) (c : Claim) :
    review check_465b776b4f52_15 e c = .supported ↔ supported check_465b776b4f52_15 e c :=
  supported_iff check_465b776b4f52_15 e c
example : tests check_465b776b4f52_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十七条（节选）　市、县（市、区）平安建设领导小组根据平安建设工作的需要，可以制定平安建设指数发布制度和平安建设积分制度，
可选组织及规划
-/
def check_12f1d109c61f_47 : Rule := ⟨"市、县（市、区）平安建设领导小组根据平安建设工作的需要，", none, none, .organization, "制定", "平安建设指数发布制度和平安建设积分制度"⟩
theorem rule_12f1d109c61f_47 (e : Evidence) (c : Claim) :
    review check_12f1d109c61f_47 e c = .supported ↔ supported check_12f1d109c61f_47 e c :=
  supported_iff check_12f1d109c61f_47 e c
example : tests check_12f1d109c61f_47 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十三条（节选）　根据文明行为促进工作的需要，可以制定文明行为和文明积分记录制度，
可选组织及规划
-/
def check_d06fbeb054ee_23 : Rule := ⟨"根据文明行为促进工作的需要，", none, none, .organization, "制定", "文明行为和文明积分记录制度"⟩
theorem rule_d06fbeb054ee_23 (e : Evidence) (c : Claim) :
    review check_d06fbeb054ee_23 e c = .supported ↔ supported check_d06fbeb054ee_23 e c :=
  supported_iff check_d06fbeb054ee_23 e c
example : tests check_d06fbeb054ee_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
