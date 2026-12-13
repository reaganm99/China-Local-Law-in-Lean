import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十四条（节选）　起草法规草案一般应当对法规草案制定的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，并符合立法技术规范的要求。
义务中的两项关联记录
-/
def check_69034bfeb53f_14 : Rule :=
  ⟨"起草法规草案一般应当对法规草案制定的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，并符合立法技术规范的要求。", .duty, "对法规草案制定的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定", "符合立法技术规范的要求"⟩
theorem rule_69034bfeb53f_14 (e : Evidence)
    (hs : e.scope check_69034bfeb53f_14.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_69034bfeb53f_14 e = .both ↔
      e.recorded check_69034bfeb53f_14.first = .yes ∧ e.recorded check_69034bfeb53f_14.second = .yes :=
  complete_iff check_69034bfeb53f_14 e hs hm
example : tests check_69034bfeb53f_14 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
