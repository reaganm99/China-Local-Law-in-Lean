import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二十四条（节选）　（一）基础设施是指开发项目内道路、景观绿化、雨污水管线、路灯、公共健身设施、公共停车位（场）和环卫、雨水收集、智能化监控等设施设备；
地方文件明列术语与完整释义
-/
def check_40da93d32d88_24 : Rule :=
  ⟨"基础设施", "开发项目内道路、景观绿化、雨污水管线、路灯、公共健身设施、公共停车位（场）和环卫、雨水收集、智能化监控等设施设备"⟩
theorem rule_40da93d32d88_24 (e : Review) :
    assess check_40da93d32d88_24 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_40da93d32d88_24.term = .yes ∧
      ((e.description check_40da93d32d88_24.meaning = .yes ∧ e.usage check_40da93d32d88_24.term = .no) ∨
       (e.description check_40da93d32d88_24.meaning = .no ∧ e.usage check_40da93d32d88_24.term = .yes)) :=
  conflict_iff check_40da93d32d88_24 e
example : tests check_40da93d32d88_24 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
