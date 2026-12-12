import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第七条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_11f709295a9f_7 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_11f709295a9f_7 (e : Evidence) (c : Claim) :
    review check_11f709295a9f_7 e c = .supported ↔ supported check_11f709295a9f_7 e c :=
  supported_iff check_11f709295a9f_7 e c
example : tests check_11f709295a9f_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_11f709295a9f_12 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_11f709295a9f_12 (e : Evidence) (c : Claim) :
    review check_11f709295a9f_12 e c = .supported ↔ supported check_11f709295a9f_12 e c :=
  supported_iff check_11f709295a9f_12 e c
example : tests check_11f709295a9f_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_11f709295a9f_14 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_11f709295a9f_14 (e : Evidence) (c : Claim) :
    review check_11f709295a9f_14 e c = .supported ↔ supported check_11f709295a9f_14 e c :=
  supported_iff check_11f709295a9f_14 e c
example : tests check_11f709295a9f_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第十八条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开全体会议，
可选议事与提交程序
-/
def check_11f709295a9f_18 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "全体会议"⟩
theorem rule_11f709295a9f_18 (e : Evidence) (c : Claim) :
    review check_11f709295a9f_18 e c = .supported ↔ supported check_11f709295a9f_18 e c :=
  supported_iff check_11f709295a9f_18 e c
example : tests check_11f709295a9f_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第九条（节选）　村庄规划主要内容可以通过现代通讯方式发给村民或者村民代表征求意见。
可选办理方式
-/
def check_b4ed4de3f226_9 : Rule := ⟨"村庄规划主要内容", none, none, .method, "通过", "现代通讯方式发给村民或者村民代表征求意见"⟩
theorem rule_b4ed4de3f226_9 (e : Evidence) (c : Claim) :
    review check_b4ed4de3f226_9 e c = .supported ↔ supported check_b4ed4de3f226_9 e c :=
  supported_iff check_b4ed4de3f226_9 e c
example : tests check_b4ed4de3f226_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十一条（节选）　经教育培训考核达到中等医学专业水平的民族民间医药从业人员可以申请乡村医生执业注册。
可选申请及提议
-/
def check_64dc73caf45f_11 : Rule := ⟨"经教育培训考核达到中等医学专业水平的民族民间医药从业人员", none, none, .request, "申请", "乡村医生执业注册"⟩
theorem rule_64dc73caf45f_11 (e : Evidence) (c : Claim) :
    review check_64dc73caf45f_11 e c = .supported ↔ supported check_64dc73caf45f_11 e c :=
  supported_iff check_64dc73caf45f_11 e c
example : tests check_64dc73caf45f_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
