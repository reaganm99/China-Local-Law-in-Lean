import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第三条（节选）　本条例所称招牌设置，是指个体工商户、法人和非法人组织在拥有合法权属的经营地、办公地或者建（构）筑物，设置表明单位名称、字号、标志或者建（构）筑物名称等内容的标牌、灯箱、霓虹灯、文字符号等的行为。
本法规术语与完整定义的双向比对
-/
def check_4e484efeb2e1_3 : Rule :=
  ⟨"招牌设置", "个体工商户、法人和非法人组织在拥有合法权属的经营地、办公地或者建（构）筑物，设置表明单位名称、字号、标志或者建（构）筑物名称等内容的标牌、灯箱、霓虹灯、文字符号等的行为"⟩
theorem rule_4e484efeb2e1_3 (e : Review) :
    assess check_4e484efeb2e1_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4e484efeb2e1_3.term = .yes ∧
      ((e.description check_4e484efeb2e1_3.meaning = .yes ∧ e.usage check_4e484efeb2e1_3.term = .no) ∨
       (e.description check_4e484efeb2e1_3.meaning = .no ∧ e.usage check_4e484efeb2e1_3.term = .yes)) :=
  conflict_iff check_4e484efeb2e1_3 e
example : tests check_4e484efeb2e1_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第五十一条（节选）　本条例所称的电动自行车现行国家标准是指《电动自行车安全技术规范》（GB17761-2018）。
本法规术语与完整定义的双向比对
-/
def check_005da758baf8_51 : Rule :=
  ⟨"电动自行车现行国家标准", "《电动自行车安全技术规范》（GB17761-2018）"⟩
theorem rule_005da758baf8_51 (e : Review) :
    assess check_005da758baf8_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_005da758baf8_51.term = .yes ∧
      ((e.description check_005da758baf8_51.meaning = .yes ∧ e.usage check_005da758baf8_51.term = .no) ∨
       (e.description check_005da758baf8_51.meaning = .no ∧ e.usage check_005da758baf8_51.term = .yes)) :=
  conflict_iff check_005da758baf8_51 e
example : tests check_005da758baf8_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
