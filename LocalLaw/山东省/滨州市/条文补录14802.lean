import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二条（节选）　本条例所称城区道路，是指城市规划区内供车辆、行人通行的道路、桥梁、隧道、涵洞及相关附属设施。
本法规术语与完整定义的双向比对
-/
def check_ab4a4b09ee0a_2 : Rule :=
  ⟨"城区道路", "城市规划区内供车辆、行人通行的道路、桥梁、隧道、涵洞及相关附属设施"⟩
theorem rule_ab4a4b09ee0a_2 (e : Review) :
    assess check_ab4a4b09ee0a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ab4a4b09ee0a_2.term = .yes ∧
      ((e.description check_ab4a4b09ee0a_2.meaning = .yes ∧ e.usage check_ab4a4b09ee0a_2.term = .no) ∨
       (e.description check_ab4a4b09ee0a_2.meaning = .no ∧ e.usage check_ab4a4b09ee0a_2.term = .yes)) :=
  conflict_iff check_ab4a4b09ee0a_2 e
example : tests check_ab4a4b09ee0a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第三条（节选）　本条例所称社会心理服务工作，是指运用心理学、社会学等学科的理论和方法，结合中国社会和文化的特点，通过心理健康宣传教育、心理测评、心理咨询、心理辅导、心理危机干预等方式化解各类社会心理问题，促进社会心态健康发展的活动。
本法规术语与完整定义的双向比对
-/
def check_c22166a9042d_3 : Rule :=
  ⟨"社会心理服务工作", "运用心理学、社会学等学科的理论和方法，结合中国社会和文化的特点，通过心理健康宣传教育、心理测评、心理咨询、心理辅导、心理危机干预等方式化解各类社会心理问题，促进社会心态健康发展的活动"⟩
theorem rule_c22166a9042d_3 (e : Review) :
    assess check_c22166a9042d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c22166a9042d_3.term = .yes ∧
      ((e.description check_c22166a9042d_3.meaning = .yes ∧ e.usage check_c22166a9042d_3.term = .no) ∨
       (e.description check_c22166a9042d_3.meaning = .no ∧ e.usage check_c22166a9042d_3.term = .yes)) :=
  conflict_iff check_c22166a9042d_3 e
example : tests check_c22166a9042d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
