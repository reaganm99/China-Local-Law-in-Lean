import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《忻州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
原文节选
第三条（节选）　本条例所称停车场，是指供机动车停放的场所及相关停车配套设施，包括公共停车场、专用停车场和道路路内停车泊位等。
本法规术语与完整定义的双向比对
-/
def check_e15bc0ea569d_3 : Rule :=
  ⟨"停车场", "供机动车停放的场所及相关停车配套设施，包括公共停车场、专用停车场和道路路内停车泊位等"⟩
theorem rule_e15bc0ea569d_3 (e : Review) :
    assess check_e15bc0ea569d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e15bc0ea569d_3.term = .yes ∧
      ((e.description check_e15bc0ea569d_3.meaning = .yes ∧ e.usage check_e15bc0ea569d_3.term = .no) ∨
       (e.description check_e15bc0ea569d_3.meaning = .no ∧ e.usage check_e15bc0ea569d_3.term = .yes)) :=
  conflict_iff check_e15bc0ea569d_3 e
example : tests check_e15bc0ea569d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《忻州市黄酒产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5
原文节选
第三条（节选）　本条例所称黄酒，是指始创并根植于忻州，经历史传承和发展，以黍米等为主要原料，采用传统酿制工艺，在本市行政区域内生产的黄酒。
本法规术语与完整定义的双向比对
-/
def check_c7661b942355_3 : Rule :=
  ⟨"黄酒", "始创并根植于忻州，经历史传承和发展，以黍米等为主要原料，采用传统酿制工艺，在本市行政区域内生产的黄酒"⟩
theorem rule_c7661b942355_3 (e : Review) :
    assess check_c7661b942355_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7661b942355_3.term = .yes ∧
      ((e.description check_c7661b942355_3.meaning = .yes ∧ e.usage check_c7661b942355_3.term = .no) ∨
       (e.description check_c7661b942355_3.meaning = .no ∧ e.usage check_c7661b942355_3.term = .yes)) :=
  conflict_iff check_c7661b942355_3 e
example : tests check_c7661b942355_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
