import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第三条（节选）　本条例所称工业节约能源（以下称工业节能），是指加强工业用能管理，采取技术上可行、经济上合理以及社会可以承受的措施，减少从能源生产到工业消费各个环节的消耗，更加有效、合理地利用能源。
地方文件明列术语与完整释义
-/
def check_0939d49d0a2d_3 : Rule :=
  ⟨"工业节约能源（以下称工业节能）", "加强工业用能管理，采取技术上可行、经济上合理以及社会可以承受的措施，减少从能源生产到工业消费各个环节的消耗，更加有效、合理地利用能源"⟩
theorem rule_0939d49d0a2d_3 (e : Review) :
    assess check_0939d49d0a2d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0939d49d0a2d_3.term = .yes ∧
      ((e.description check_0939d49d0a2d_3.meaning = .yes ∧ e.usage check_0939d49d0a2d_3.term = .no) ∨
       (e.description check_0939d49d0a2d_3.meaning = .no ∧ e.usage check_0939d49d0a2d_3.term = .yes)) :=
  conflict_iff check_0939d49d0a2d_3 e
example : tests check_0939d49d0a2d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十八条（节选）　本条例所称共用设施设备，是指根据法律、法规的规定和房屋买卖合同的约定，由业主共有的附属设施设备，一般包括电梯、天线、照明、消防设施、绿地、道路、路灯、沟渠、池、井、非经营性停车场、车库、公益性文体设施和共用设施设备使用的房屋等。
地方文件明列术语与完整释义
-/
def check_eb7a7c354e0f_88 : Rule :=
  ⟨"共用设施设备", "根据法律、法规的规定和房屋买卖合同的约定，由业主共有的附属设施设备，一般包括电梯、天线、照明、消防设施、绿地、道路、路灯、沟渠、池、井、非经营性停车场、车库、公益性文体设施和共用设施设备使用的房屋等"⟩
theorem rule_eb7a7c354e0f_88 (e : Review) :
    assess check_eb7a7c354e0f_88 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb7a7c354e0f_88.term = .yes ∧
      ((e.description check_eb7a7c354e0f_88.meaning = .yes ∧ e.usage check_eb7a7c354e0f_88.term = .no) ∨
       (e.description check_eb7a7c354e0f_88.meaning = .no ∧ e.usage check_eb7a7c354e0f_88.term = .yes)) :=
  conflict_iff check_eb7a7c354e0f_88 e
example : tests check_eb7a7c354e0f_88 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
