import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表会议，
可选议事与提交程序
-/
def check_94b268257578_22 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表会议"⟩
theorem rule_94b268257578_22 (e : Evidence) (c : Claim) :
    review check_94b268257578_22 e c = .supported ↔ supported check_94b268257578_22 e c :=
  supported_iff check_94b268257578_22 e c
example : tests check_94b268257578_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第二十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_94b268257578_24 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_94b268257578_24 (e : Evidence) (c : Claim) :
    review check_94b268257578_24 e c = .supported ↔ supported check_94b268257578_24 e c :=
  supported_iff check_94b268257578_24 e c
example : tests check_94b268257578_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十五条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_94b268257578_45 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_94b268257578_45 (e : Evidence) (c : Claim) :
    review check_94b268257578_45 e c = .supported ↔ supported check_94b268257578_45 e c :=
  supported_iff check_94b268257578_45 e c
example : tests check_94b268257578_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第十四条（节选）　业主委员会成员可以按照业主大会决定领取一定的津贴，
可选办理方式
-/
def check_da7643d3e17b_14 : Rule := ⟨"业主委员会成员", none, some "按照业主大会决定", .method, "领取", "一定的津贴"⟩
theorem rule_da7643d3e17b_14 (e : Evidence) (c : Claim) :
    review check_da7643d3e17b_14 e c = .supported ↔ supported check_da7643d3e17b_14 e c :=
  supported_iff check_da7643d3e17b_14 e c
example : tests check_da7643d3e17b_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第二十二条（节选）　物业承接查验可以邀请业主代表以及物业所在地房屋行政主管部门、街道办事处（乡镇人民政府）、社区居民委员会派员参加，
可选委托、授权及邀请
-/
def check_da7643d3e17b_22 : Rule := ⟨"物业承接查验", none, none, .entrust, "邀请", "业主代表以及物业所在地房屋行政主管部门、街道办事处（乡镇人民政府）、社区居民委员会派员参加"⟩
theorem rule_da7643d3e17b_22 (e : Evidence) (c : Claim) :
    review check_da7643d3e17b_22 e c = .supported ↔ supported check_da7643d3e17b_22 e c :=
  supported_iff check_da7643d3e17b_22 e c
example : tests check_da7643d3e17b_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四十三条（节选）　常规、可预见的小额维修，可以采取业主大会一次投票集中表决多个维修项目的方式安排住宅专项维修资金的使用。
可选办理方式
-/
def check_da7643d3e17b_43 : Rule := ⟨"常规、可预见的小额维修，", none, none, .method, "采取", "业主大会一次投票集中表决多个维修项目的方式安排住宅专项维修资金的使用"⟩
theorem rule_da7643d3e17b_43 (e : Evidence) (c : Claim) :
    review check_da7643d3e17b_43 e c = .supported ↔ supported check_da7643d3e17b_43 e c :=
  supported_iff check_da7643d3e17b_43 e c
example : tests check_da7643d3e17b_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
