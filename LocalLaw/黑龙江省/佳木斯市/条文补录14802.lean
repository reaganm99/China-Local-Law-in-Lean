import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第十七条（节选）　当公共停车场和专用停车场无法满足需求时，可以施划设置道路停车泊位，确定临时停车时段、停放范围等内容并向社会公布。
选项中的两项关联记录
-/
def check_8f469c6285a3_17 : Rule :=
  ⟨"当公共停车场和专用停车场无法满足需求时，可以施划设置道路停车泊位，确定临时停车时段、停放范围等内容并向社会公布。", .option, "施划设置道路停车泊位，确定临时停车时段、停放范围等内容", "向社会公布"⟩
theorem rule_8f469c6285a3_17 (e : Evidence)
    (hs : e.scope check_8f469c6285a3_17.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_8f469c6285a3_17 e = .optionTaken ↔
      e.recorded check_8f469c6285a3_17.first = .yes ∧ e.recorded check_8f469c6285a3_17.second = .yes :=
  complete_iff check_8f469c6285a3_17 e hs hm
example : tests check_8f469c6285a3_17 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
