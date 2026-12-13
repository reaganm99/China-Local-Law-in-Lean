import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第十七条（节选）　探矿权人依法申请将其探矿权转为采矿权的，应当在探矿权期限内向原矿业权出让部门提出申请，并提交矿产资源储量报告（以下简称储量报告）等材料。
义务中的两项关联记录
-/
def check_4b2c6d067d90_17 : Rule :=
  ⟨"探矿权人依法申请将其探矿权转为采矿权的，应当在探矿权期限内向原矿业权出让部门提出申请，并提交矿产资源储量报告（以下简称储量报告）等材料。", .duty, "在探矿权期限内向原矿业权出让部门提出申请", "提交矿产资源储量报告（以下简称储量报告）等材料"⟩
theorem rule_4b2c6d067d90_17 (e : Evidence)
    (hs : e.scope check_4b2c6d067d90_17.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_4b2c6d067d90_17 e = .both ↔
      e.recorded check_4b2c6d067d90_17.first = .yes ∧ e.recorded check_4b2c6d067d90_17.second = .yes :=
  complete_iff check_4b2c6d067d90_17 e hs hm
example : tests check_4b2c6d067d90_17 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
