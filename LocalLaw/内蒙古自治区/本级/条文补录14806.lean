import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第十一条（节选）　自治区人民政府根据本地区农牧民年人均纯收入、经济社会发展水平等，可以制定高于国家扶贫标准的自治区扶贫标准，并按照经济社会发展状况适时调整。
选项中的两项关联记录
-/
def check_c79355125bd7_11 : Rule :=
  ⟨"自治区人民政府根据本地区农牧民年人均纯收入、经济社会发展水平等，可以制定高于国家扶贫标准的自治区扶贫标准，并按照经济社会发展状况适时调整。", .option, "制定高于国家扶贫标准的自治区扶贫标准", "按照经济社会发展状况适时调整"⟩
theorem rule_c79355125bd7_11 (e : Evidence)
    (hs : e.scope check_c79355125bd7_11.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_c79355125bd7_11 e = .optionTaken ↔
      e.recorded check_c79355125bd7_11.first = .yes ∧ e.recorded check_c79355125bd7_11.second = .yes :=
  complete_iff check_c79355125bd7_11 e hs hm
example : tests check_c79355125bd7_11 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
