import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表会议，
可选议事与提交程序
-/
def check_97552dd6ac9a_13 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表会议"⟩
theorem rule_97552dd6ac9a_13 (e : Evidence) (c : Claim) :
    review check_97552dd6ac9a_13 e c = .supported ↔ supported check_97552dd6ac9a_13 e c :=
  supported_iff check_97552dd6ac9a_13 e c
example : tests check_97552dd6ac9a_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_97552dd6ac9a_15 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_97552dd6ac9a_15 (e : Evidence) (c : Claim) :
    review check_97552dd6ac9a_15 e c = .supported ↔ supported check_97552dd6ac9a_15 e c :=
  supported_iff check_97552dd6ac9a_15 e c
example : tests check_97552dd6ac9a_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第十五条（节选）　各级人民政府及其部门作为绿化养护主体的，可以采取政府购买服务的方式实施绿化养护。
可选办理方式
-/
def check_2a96f01a021d_15 : Rule := ⟨"各级人民政府及其部门作为绿化养护主体的，", none, none, .method, "采取", "政府购买服务的方式实施绿化养护"⟩
theorem rule_2a96f01a021d_15 (e : Evidence) (c : Claim) :
    review check_2a96f01a021d_15 e c = .supported ↔ supported check_2a96f01a021d_15 e c :=
  supported_iff check_2a96f01a021d_15 e c
example : tests check_2a96f01a021d_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第二条（节选）　残疾人、老年人之外有无障碍需求的社会成员，可以享受景区无障碍环境便利。
可选办理方式
-/
def check_50eba88030dc_2 : Rule := ⟨"残疾人、老年人之外有无障碍需求的社会成员，", none, none, .method, "享受", "景区无障碍环境便利"⟩
theorem rule_50eba88030dc_2 (e : Evidence) (c : Claim) :
    review check_50eba88030dc_2 e c = .supported ↔ supported check_50eba88030dc_2 e c :=
  supported_iff check_50eba88030dc_2 e c
example : tests check_50eba88030dc_2 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
