import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第五十一条（节选）　本市制定机关制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件，应当依照法定程序广泛征求市场主体、行业协会商会的意见，并在制定、实施、宣传等环节加强与德阳市、眉山市、资阳市的沟通协作。
义务中的两项关联记录
-/
def check_aafa900937ca_51 : Rule :=
  ⟨"本市制定机关制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件，应当依照法定程序广泛征求市场主体、行业协会商会的意见，并在制定、实施、宣传等环节加强与德阳市、眉山市、资阳市的沟通协作。", .duty, "依照法定程序广泛征求市场主体、行业协会商会的意见", "在制定、实施、宣传等环节加强与德阳市、眉山市、资阳市的沟通协作"⟩
theorem rule_aafa900937ca_51 (e : Evidence)
    (hs : e.scope check_aafa900937ca_51.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_aafa900937ca_51 e = .both ↔
      e.recorded check_aafa900937ca_51.first = .yes ∧ e.recorded check_aafa900937ca_51.second = .yes :=
  complete_iff check_aafa900937ca_51 e hs hm
example : tests check_aafa900937ca_51 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十二条（节选）　地下空间建设用地使用权以及地下建筑物、构筑物的权属登记，应当在登记簿及权利证书中注明“地下”字样，并按规划要求注明用途。
义务中的两项关联记录
-/
def check_0b453f2f8185_32 : Rule :=
  ⟨"地下空间建设用地使用权以及地下建筑物、构筑物的权属登记，应当在登记簿及权利证书中注明“地下”字样，并按规划要求注明用途。", .duty, "在登记簿及权利证书中注明“地下”字样", "按规划要求注明用途"⟩
theorem rule_0b453f2f8185_32 (e : Evidence)
    (hs : e.scope check_0b453f2f8185_32.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_0b453f2f8185_32 e = .both ↔
      e.recorded check_0b453f2f8185_32.first = .yes ∧ e.recorded check_0b453f2f8185_32.second = .yes :=
  complete_iff check_0b453f2f8185_32 e hs hm
example : tests check_0b453f2f8185_32 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
