import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十四条（节选）　工程竣工后，经供水单位参与验收合格后，方可与公共供水管网连接使用。
事前手续条件分支
-/
def check_447d787a3cf1_14 : Rule := ⟨"工程竣工后，", .prerequisite, "供水单位参与验收合格", .acceptance, "与公共供水管网连接使用"⟩
theorem rule_447d787a3cf1_14 (e : Evidence) :
    review check_447d787a3cf1_14 e = .satisfied ↔ completed check_447d787a3cf1_14 e :=
  completed_iff check_447d787a3cf1_14 e
example : tests check_447d787a3cf1_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第八条（节选）　交通运输主管部门利用贷款或者向企业、个人有偿集资建设的公路，国内外经济组织投资建设或者受让政府还贷公路收费权的公路，经依法批准后，方可收取车辆通行费。
事前手续条件分支
-/
def check_1fe930c4113d_8 : Rule := ⟨"交通运输主管部门利用贷款或者向企业、个人有偿集资建设的公路，国内外经济组织投资建设或者受让政府还贷公路收费权的公路，", .prerequisite, "依法批准", .approval, "收取车辆通行费"⟩
theorem rule_1fe930c4113d_8 (e : Evidence) :
    review check_1fe930c4113d_8 e = .satisfied ↔ completed check_1fe930c4113d_8 e :=
  completed_iff check_1fe930c4113d_8 e
example : tests check_1fe930c4113d_8 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十六条（节选）　利用业主共有部分从事广告等经营性活动的，还应当经有利害关系的业主同意。
必经手续要求
-/
def check_4ba1afce5484_66 : Rule := ⟨"利用业主共有部分从事广告等经营性活动的，还", .duty, "有利害关系的业主同意", .consent, ""⟩
theorem rule_4ba1afce5484_66 (e : Evidence) :
    review check_4ba1afce5484_66 e = .satisfied ↔ completed check_4ba1afce5484_66 e :=
  completed_iff check_4ba1afce5484_66 e
example : tests check_4ba1afce5484_66 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第三十条（节选）　动用地方政府储备粮应当经本级人民政府批准。
必经手续要求
-/
def check_41ab8e815aa6_30 : Rule := ⟨"动用地方政府储备粮", .duty, "本级人民政府批准", .approval, ""⟩
theorem rule_41ab8e815aa6_30 (e : Evidence) :
    review check_41ab8e815aa6_30 e = .satisfied ↔ completed check_41ab8e815aa6_30 e :=
  completed_iff check_41ab8e815aa6_30 e
example : tests check_41ab8e815aa6_30 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第七十四条（节选）　制定经济和社会发展等方面的重要行政规划，应当经该级行政区域人民政府审查通过；
必经手续要求
-/
def check_9058c6e11002_74 : Rule := ⟨"制定经济和社会发展等方面的重要行政规划，", .duty, "该级行政区域人民政府审查通过", .examination, ""⟩
theorem rule_9058c6e11002_74 (e : Evidence) :
    review check_9058c6e11002_74 e = .satisfied ↔ completed check_9058c6e11002_74 e :=
  completed_iff check_9058c6e11002_74 e
example : tests check_9058c6e11002_74 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
