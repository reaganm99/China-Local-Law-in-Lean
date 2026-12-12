import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第四十四条（节选）　利用业主共有的道路或者其他场地设置机动车车位、停车场的，应当经业主大会同意，
必经手续要求
-/
def check_09efb66b2d87_44 : Rule := ⟨"利用业主共有的道路或者其他场地设置机动车车位、停车场的，", .duty, "业主大会同意", .consent, ""⟩
theorem rule_09efb66b2d87_44 (e : Evidence) :
    review check_09efb66b2d87_44 e = .satisfied ↔ completed check_09efb66b2d87_44 e :=
  completed_iff check_09efb66b2d87_44 e
example : tests check_09efb66b2d87_44 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第十四条（节选）　在公路上设置平面交叉道口、立体交叉或者与公路搭接的，应当经交通运输主管部门批准，并按照工程技术标准设计、修建，经交通运输主管部门验收合格后方可投入使用。
事前手续条件分支
-/
def check_36fb88c595ba_14 : Rule := ⟨"在公路上设置平面交叉道口、立体交叉或者与公路搭接的，应当经交通运输主管部门批准，并按照工程技术标准设计、修建，", .prerequisite, "交通运输主管部门验收合格", .acceptance, "投入使用"⟩
theorem rule_36fb88c595ba_14 (e : Evidence) :
    review check_36fb88c595ba_14 e = .satisfied ↔ completed check_36fb88c595ba_14 e :=
  completed_iff check_36fb88c595ba_14 e
example : tests check_36fb88c595ba_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第十二条（节选）　控制性详细规划中预留的城市公共汽车客运设施建设用地，确需变更用途的，应当经规划、土地和建设行政主管部门同意，
必经手续要求
-/
def check_207b63113ee8_12 : Rule := ⟨"控制性详细规划中预留的城市公共汽车客运设施建设用地，确需变更用途的，", .duty, "规划、土地和建设行政主管部门同意", .consent, ""⟩
theorem rule_207b63113ee8_12 (e : Evidence) :
    review check_207b63113ee8_12 e = .satisfied ↔ completed check_207b63113ee8_12 e :=
  completed_iff check_207b63113ee8_12 e
example : tests check_207b63113ee8_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第二十六条（节选）　村庄、集镇规划区内的各类建设工程，由批准单位进行工程质量监督，负责施工现场的清理监督、工程竣工和规划验收，经验收合格后方可交付使用。
事前手续条件分支
-/
def check_5da3b8f500b4_26 : Rule := ⟨"村庄、集镇规划区内的各类建设工程，由批准单位进行工程质量监督，负责施工现场的清理监督、工程竣工和规划验收，", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_5da3b8f500b4_26 (e : Evidence) :
    review check_5da3b8f500b4_26 e = .satisfied ↔ completed check_5da3b8f500b4_26 e :=
  completed_iff check_5da3b8f500b4_26 e
example : tests check_5da3b8f500b4_26 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
