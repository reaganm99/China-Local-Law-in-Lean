import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第三十条（节选）　本条例所称排水户，是指从事工业、建筑、餐饮、医疗等活动向城市排水设施排放污水的企业事业单位和个体工商户。
地方用语在完整释义下的个案归类
-/
def check_b6fa0ff1c522_30 : Rule :=
  ⟨"排水户", "从事工业、建筑、餐饮、医疗等活动向城市排水设施排放污水的企业事业单位和个体工商户"⟩
theorem rule_b6fa0ff1c522_30 (e : Review) :
    assess check_b6fa0ff1c522_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b6fa0ff1c522_30.term = .yes ∧
      ((e.description check_b6fa0ff1c522_30.meaning = .yes ∧ e.usage check_b6fa0ff1c522_30.term = .no) ∨
       (e.description check_b6fa0ff1c522_30.meaning = .no ∧ e.usage check_b6fa0ff1c522_30.term = .yes)) :=
  conflict_iff check_b6fa0ff1c522_30 e
example : tests check_b6fa0ff1c522_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第三条（节选）　本条例所称职务犯罪，是指国家工作人员的贪污贿赂犯罪，国家机关工作人员的该职犯罪、利用职权实施的侵犯公民人身权利和民主权利的犯罪，以及国家机关工作人员利用职权实施的其他犯罪。
地方用语在完整释义下的个案归类
-/
def check_a6cfcb8bb40d_3 : Rule :=
  ⟨"职务犯罪", "国家工作人员的贪污贿赂犯罪，国家机关工作人员的该职犯罪、利用职权实施的侵犯公民人身权利和民主权利的犯罪，以及国家机关工作人员利用职权实施的其他犯罪"⟩
theorem rule_a6cfcb8bb40d_3 (e : Review) :
    assess check_a6cfcb8bb40d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a6cfcb8bb40d_3.term = .yes ∧
      ((e.description check_a6cfcb8bb40d_3.meaning = .yes ∧ e.usage check_a6cfcb8bb40d_3.term = .no) ∨
       (e.description check_a6cfcb8bb40d_3.meaning = .no ∧ e.usage check_a6cfcb8bb40d_3.term = .yes)) :=
  conflict_iff check_a6cfcb8bb40d_3 e
example : tests check_a6cfcb8bb40d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
