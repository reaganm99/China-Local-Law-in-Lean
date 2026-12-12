import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_5da7cfe53458_30 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_5da7cfe53458_30 (e : Evidence) (c : Claim) :
    review check_5da7cfe53458_30 e c = .supported ↔ supported check_5da7cfe53458_30 e c :=
  supported_iff check_5da7cfe53458_30 e c
example : tests check_5da7cfe53458_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十六条（节选）　有关专门委员会审议或者常务委员会有关工作机构研究时，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_5da7cfe53458_36 : Rule := ⟨"有关专门委员会审议或者常务委员会有关工作机构研究时，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_5da7cfe53458_36 (e : Evidence) (c : Claim) :
    review check_5da7cfe53458_36 e c = .supported ↔ supported check_5da7cfe53458_36 e c :=
  supported_iff check_5da7cfe53458_36 e c
example : tests check_5da7cfe53458_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十八条（节选）　有关专门委员会审议或者常务委员会有关工作机构研究时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_5da7cfe53458_38 : Rule := ⟨"有关专门委员会审议或者常务委员会有关工作机构研究时，", none, none, .entrust, "邀请", "其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_5da7cfe53458_38 (e : Evidence) (c : Claim) :
    review check_5da7cfe53458_38 e c = .supported ↔ supported check_5da7cfe53458_38 e c :=
  supported_iff check_5da7cfe53458_38 e c
example : tests check_5da7cfe53458_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第四十七条（节选）　常务委员会在审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_5da7cfe53458_47 : Rule := ⟨"常务委员会在审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_5da7cfe53458_47 (e : Evidence) (c : Claim) :
    review check_5da7cfe53458_47 e c = .supported ↔ supported check_5da7cfe53458_47 e c :=
  supported_iff check_5da7cfe53458_47 e c
example : tests check_5da7cfe53458_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五十七条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_5da7cfe53458_57 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_5da7cfe53458_57 (e : Evidence) (c : Claim) :
    review check_5da7cfe53458_57 e c = .supported ↔ supported check_5da7cfe53458_57 e c :=
  supported_iff check_5da7cfe53458_57 e c
example : tests check_5da7cfe53458_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十七条（节选）　市、县（市、区）人民政府依据重污染天气的预警等级，启动应急预案时，可以采取限制机动车和非道路移动机械通行的类型、区域、时间等管制措施，
可选办理方式
-/
def check_d04c33921bfa_17 : Rule := ⟨"市、县（市、区）人民政府依据重污染天气的预警等级，启动应急预案时，", none, none, .method, "采取", "限制机动车和非道路移动机械通行的类型、区域、时间等管制措施"⟩
theorem rule_d04c33921bfa_17 (e : Evidence) (c : Claim) :
    review check_d04c33921bfa_17 e c = .supported ↔ supported check_d04c33921bfa_17 e c :=
  supported_iff check_d04c33921bfa_17 e c
example : tests check_d04c33921bfa_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
