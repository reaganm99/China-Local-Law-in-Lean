import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第三条（节选）　本条例所称机动车公共停车场是指为社会公众提供机动车停放服务的场所，包括独立公共停车场、配建公共停车场、临时公共停车场和道路停车泊位等。
本法规术语与完整定义的双向比对
-/
def check_fe72df39421f_3 : Rule :=
  ⟨"机动车公共停车场", "为社会公众提供机动车停放服务的场所，包括独立公共停车场、配建公共停车场、临时公共停车场和道路停车泊位等"⟩
theorem rule_fe72df39421f_3 (e : Review) :
    assess check_fe72df39421f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fe72df39421f_3.term = .yes ∧
      ((e.description check_fe72df39421f_3.meaning = .yes ∧ e.usage check_fe72df39421f_3.term = .no) ∨
       (e.description check_fe72df39421f_3.meaning = .no ∧ e.usage check_fe72df39421f_3.term = .yes)) :=
  conflict_iff check_fe72df39421f_3 e
example : tests check_fe72df39421f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
