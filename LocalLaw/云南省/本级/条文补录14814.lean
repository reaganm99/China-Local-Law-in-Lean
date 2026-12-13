import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十二条（节选）　《临时入城通行证》、《入城通行证》，应当随车携带，并按照规定的时间、路线通行。
义务中的两项关联记录
-/
def check_b9e686adc1df_32 : Rule :=
  ⟨"《临时入城通行证》、《入城通行证》，应当随车携带，并按照规定的时间、路线通行。", .duty, "随车携带", "按照规定的时间、路线通行"⟩
theorem rule_b9e686adc1df_32 (e : Evidence)
    (hs : e.scope check_b9e686adc1df_32.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_b9e686adc1df_32 e = .both ↔
      e.recorded check_b9e686adc1df_32.first = .yes ∧ e.recorded check_b9e686adc1df_32.second = .yes :=
  complete_iff check_b9e686adc1df_32 e hs hm
example : tests check_b9e686adc1df_32 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
