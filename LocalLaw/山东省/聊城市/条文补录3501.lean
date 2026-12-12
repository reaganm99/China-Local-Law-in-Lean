import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第四十八条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经所在地市（县）住房城乡建设主管部门会同同级文物主管部门批准，
必经手续要求
-/
def check_3fcc33cad437_48 : Rule := ⟨"对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，", .duty, "所在地市（县）住房城乡建设主管部门会同同级文物主管部门批准", .approval, ""⟩
theorem rule_3fcc33cad437_48 (e : Evidence) :
    review check_3fcc33cad437_48 e = .satisfied ↔ completed check_3fcc33cad437_48 e :=
  completed_iff check_3fcc33cad437_48 e
example : tests check_3fcc33cad437_48 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
