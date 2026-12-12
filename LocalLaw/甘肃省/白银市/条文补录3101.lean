import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_e4ca6d605263_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_e4ca6d605263_22 (e : Evidence) (c : Claim) :
    review check_e4ca6d605263_22 e c = .supported ↔ supported check_e4ca6d605263_22 e c :=
  supported_iff check_e4ca6d605263_22 e c
example : tests check_e4ca6d605263_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第二十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_e4ca6d605263_29 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议后作出决定"⟩
theorem rule_e4ca6d605263_29 (e : Evidence) (c : Claim) :
    review check_e4ca6d605263_29 e c = .supported ↔ supported check_e4ca6d605263_29 e c :=
  supported_iff check_e4ca6d605263_29 e c
example : tests check_e4ca6d605263_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十一条（节选）　城市管理综合执法部门在证据可能灭失或者以后难以取得的情况下，可以先行登记保存或者依法办理证据保全。
可选办理方式
-/
def check_8915c30b0427_21 : Rule := ⟨"城市管理综合执法部门在证据可能灭失或者以后难以取得的情况下，", none, some "先行", .method, "登记", "保存或者依法办理证据保全"⟩
theorem rule_8915c30b0427_21 (e : Evidence) (c : Claim) :
    review check_8915c30b0427_21 e c = .supported ↔ supported check_8915c30b0427_21 e c :=
  supported_iff check_8915c30b0427_21 e c
example : tests check_8915c30b0427_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第九条（节选）　诉求人可以采用语音、文字、图片、视频等形式向平台提出诉求。
可选办理方式
-/
def check_6a8630801f77_9 : Rule := ⟨"诉求人", none, none, .method, "采用", "语音、文字、图片、视频等形式向平台提出诉求"⟩
theorem rule_6a8630801f77_9 (e : Evidence) (c : Claim) :
    review check_6a8630801f77_9 e c = .supported ↔ supported check_6a8630801f77_9 e c :=
  supported_iff check_6a8630801f77_9 e c
example : tests check_6a8630801f77_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
