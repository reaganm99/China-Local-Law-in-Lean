import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e7a6107746f6_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e7a6107746f6_12 (e : Evidence) (c : Claim) :
    review check_e7a6107746f6_12 e c = .supported ↔ supported check_e7a6107746f6_12 e c :=
  supported_iff check_e7a6107746f6_12 e c
example : tests check_e7a6107746f6_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e7a6107746f6_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e7a6107746f6_14 (e : Evidence) (c : Claim) :
    review check_e7a6107746f6_14 e c = .supported ↔ supported check_e7a6107746f6_14 e c :=
  supported_iff check_e7a6107746f6_14 e c
example : tests check_e7a6107746f6_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十条（节选）　物业服务收费可以实行包干制或者酬金制，
可选办理方式
-/
def check_fc821af5943a_20 : Rule := ⟨"物业服务收费", none, none, .method, "实行", "包干制或者酬金制"⟩
theorem rule_fc821af5943a_20 (e : Evidence) (c : Claim) :
    review check_fc821af5943a_20 e c = .supported ↔ supported check_fc821af5943a_20 e c :=
  supported_iff check_fc821af5943a_20 e c
example : tests check_fc821af5943a_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十九条（节选）　政府及其部门作为绿化养护主体的，可以采取政府购买服务的方式实施绿化养护。
可选办理方式
-/
def check_cf94f0279985_19 : Rule := ⟨"政府及其部门作为绿化养护主体的，", none, none, .method, "采取", "政府购买服务的方式实施绿化养护"⟩
theorem rule_cf94f0279985_19 (e : Evidence) (c : Claim) :
    review check_cf94f0279985_19 e c = .supported ↔ supported check_cf94f0279985_19 e c :=
  supported_iff check_cf94f0279985_19 e c
example : tests check_cf94f0279985_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
