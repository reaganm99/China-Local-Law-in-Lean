import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第十六条（节选）　待建工地、空闲厂区、边角空地等闲置场所，城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，可以设置临时停车场。
可选组织及规划
-/
def check_e7e4a3396f0b_16 : Rule := ⟨"待建工地、空闲厂区、边角空地等闲置场所，城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，", none, none, .organization, "设置", "临时停车场"⟩
theorem rule_e7e4a3396f0b_16 (e : Evidence) (c : Claim) :
    review check_e7e4a3396f0b_16 e c = .supported ↔ supported check_e7e4a3396f0b_16 e c :=
  supported_iff check_e7e4a3396f0b_16 e c
example : tests check_e7e4a3396f0b_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_76a43f957cc2_24 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_76a43f957cc2_24 (e : Evidence) (c : Claim) :
    review check_76a43f957cc2_24 e c = .supported ↔ supported check_76a43f957cc2_24 e c :=
  supported_iff check_76a43f957cc2_24 e c
example : tests check_76a43f957cc2_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_76a43f957cc2_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_76a43f957cc2_26 (e : Evidence) (c : Claim) :
    review check_76a43f957cc2_26 e c = .supported ↔ supported check_76a43f957cc2_26 e c :=
  supported_iff check_76a43f957cc2_26 e c
example : tests check_76a43f957cc2_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第四十七条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_76a43f957cc2_47 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_76a43f957cc2_47 (e : Evidence) (c : Claim) :
    review check_76a43f957cc2_47 e c = .supported ↔ supported check_76a43f957cc2_47 e c :=
  supported_iff check_76a43f957cc2_47 e c
example : tests check_76a43f957cc2_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
