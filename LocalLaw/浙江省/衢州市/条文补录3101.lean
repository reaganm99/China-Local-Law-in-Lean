import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十条（节选）　农村建筑工匠可以依法成立行业协会。
可选组织及规划
-/
def check_b7005fb61a04_30 : Rule := ⟨"农村建筑工匠", none, some "依法", .organization, "成立", "行业协会"⟩
theorem rule_b7005fb61a04_30 (e : Evidence) (c : Claim) :
    review check_b7005fb61a04_30 e c = .supported ↔ supported check_b7005fb61a04_30 e c :=
  supported_iff check_b7005fb61a04_30 e c
example : tests check_b7005fb61a04_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d830d133f043_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d830d133f043_18 (e : Evidence) (c : Claim) :
    review check_d830d133f043_18 e c = .supported ↔ supported check_d830d133f043_18 e c :=
  supported_iff check_d830d133f043_18 e c
example : tests check_d830d133f043_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d830d133f043_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d830d133f043_20 (e : Evidence) (c : Claim) :
    review check_d830d133f043_20 e c = .supported ↔ supported check_d830d133f043_20 e c :=
  supported_iff check_d830d133f043_20 e c
example : tests check_d830d133f043_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_d830d133f043_31 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_d830d133f043_31 (e : Evidence) (c : Claim) :
    review check_d830d133f043_31 e c = .supported ↔ supported check_d830d133f043_31 e c :=
  supported_iff check_d830d133f043_31 e c
example : tests check_d830d133f043_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第四十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d830d133f043_42 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d830d133f043_42 (e : Evidence) (c : Claim) :
    review check_d830d133f043_42 e c = .supported ↔ supported check_d830d133f043_42 e c :=
  supported_iff check_d830d133f043_42 e c
example : tests check_d830d133f043_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第二十二条（节选）　经业主大会决定，业主委员会委员可以享有一定的工作津贴。
可选办理方式
-/
def check_40bd46e35bce_22 : Rule := ⟨"经业主大会决定，业主委员会委员", some "经业主大会决定", none, .method, "享有", "一定的工作津贴"⟩
theorem rule_40bd46e35bce_22 (e : Evidence) (c : Claim) :
    review check_40bd46e35bce_22 e c = .supported ↔ supported check_40bd46e35bce_22 e c :=
  supported_iff check_40bd46e35bce_22 e c
example : tests check_40bd46e35bce_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
