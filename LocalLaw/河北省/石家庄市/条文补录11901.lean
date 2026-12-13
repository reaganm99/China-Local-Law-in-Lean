import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十五条（节选）　热计量装置应当经法定计量检定机构检定合格后方可安装使用，并进行周期检定。
义务中的两项关联记录
-/
def check_9320edbd03ef_45 : Rule :=
  ⟨"热计量装置应当经法定计量检定机构检定合格后方可安装使用，并进行周期检定。", .duty, "经法定计量检定机构检定合格后方可安装使用", "进行周期检定"⟩
theorem rule_9320edbd03ef_45 (e : Evidence)
    (hs : e.scope check_9320edbd03ef_45.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_9320edbd03ef_45 e = .both ↔
      e.recorded check_9320edbd03ef_45.first = .yes ∧ e.recorded check_9320edbd03ef_45.second = .yes :=
  complete_iff check_9320edbd03ef_45 e hs hm
example : tests check_9320edbd03ef_45 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
