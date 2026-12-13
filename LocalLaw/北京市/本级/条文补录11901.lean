import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第四十一条（节选）　（五）公园、旅游景点、图书馆、美术馆、展览馆、博物馆、纪念馆、文化馆、体育场馆等公共文化体育场所，应当按照规定免费向残疾人开放，并提供辅助性服务。
义务中的两项关联记录
-/
def check_d4c0b22ca88a_41 : Rule :=
  ⟨"（五）公园、旅游景点、图书馆、美术馆、展览馆、博物馆、纪念馆、文化馆、体育场馆等公共文化体育场所，应当按照规定免费向残疾人开放，并提供辅助性服务。", .duty, "按照规定免费向残疾人开放", "提供辅助性服务"⟩
theorem rule_d4c0b22ca88a_41 (e : Evidence)
    (hs : e.scope check_d4c0b22ca88a_41.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d4c0b22ca88a_41 e = .both ↔
      e.recorded check_d4c0b22ca88a_41.first = .yes ∧ e.recorded check_d4c0b22ca88a_41.second = .yes :=
  complete_iff check_d4c0b22ca88a_41 e hs hm
example : tests check_d4c0b22ca88a_41 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
