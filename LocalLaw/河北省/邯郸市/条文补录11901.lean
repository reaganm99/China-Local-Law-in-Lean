import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第十二条（节选）　直接从事供、管水的人员，必须取得体检合格证、经卫生知识培训后方可上岗工作，并每年进行一次健康检查。
义务中的两项关联记录
-/
def check_fa176c358cbc_12 : Rule :=
  ⟨"直接从事供、管水的人员，必须取得体检合格证、经卫生知识培训后方可上岗工作，并每年进行一次健康检查。", .duty, "取得体检合格证、经卫生知识培训后方可上岗工作", "每年进行一次健康检查"⟩
theorem rule_fa176c358cbc_12 (e : Evidence)
    (hs : e.scope check_fa176c358cbc_12.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_fa176c358cbc_12 e = .both ↔
      e.recorded check_fa176c358cbc_12.first = .yes ∧ e.recorded check_fa176c358cbc_12.second = .yes :=
  complete_iff check_fa176c358cbc_12 e hs hm
example : tests check_fa176c358cbc_12 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第二十六条（节选）　临街建筑物应当选用通透、美观的栅栏、绿篱、花坛（池）、草坪等作为分界，并保持整洁。
义务中的两项关联记录
-/
def check_2b7615f24642_26 : Rule :=
  ⟨"临街建筑物应当选用通透、美观的栅栏、绿篱、花坛（池）、草坪等作为分界，并保持整洁。", .duty, "选用通透、美观的栅栏、绿篱、花坛（池）、草坪等作为分界", "保持整洁"⟩
theorem rule_2b7615f24642_26 (e : Evidence)
    (hs : e.scope check_2b7615f24642_26.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_2b7615f24642_26 e = .both ↔
      e.recorded check_2b7615f24642_26.first = .yes ∧ e.recorded check_2b7615f24642_26.second = .yes :=
  complete_iff check_2b7615f24642_26 e hs hm
example : tests check_2b7615f24642_26 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
