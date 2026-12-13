import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第五十四条（节选）　本条例所称开发权益是指土地开发中的相关指标，主要包括绿地率、建筑限高、建筑间距、建筑退让等指标。
本法规术语与完整定义的双向比对
-/
def check_998ca2410280_54 : Rule :=
  ⟨"开发权益", "土地开发中的相关指标，主要包括绿地率、建筑限高、建筑间距、建筑退让等指标"⟩
theorem rule_998ca2410280_54 (e : Review) :
    assess check_998ca2410280_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_998ca2410280_54.term = .yes ∧
      ((e.description check_998ca2410280_54.meaning = .yes ∧ e.usage check_998ca2410280_54.term = .no) ∨
       (e.description check_998ca2410280_54.meaning = .no ∧ e.usage check_998ca2410280_54.term = .yes)) :=
  conflict_iff check_998ca2410280_54 e
example : tests check_998ca2410280_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第三十五条（节选）　本条例所称建设工程，是指房屋建筑及其附属设施建设、道路与管线铺设、市政公用设施建设、轨道交通建设、水利设施建设、港口建设等工程。
本法规术语与完整定义的双向比对
-/
def check_c1a3000fc9b2_35 : Rule :=
  ⟨"建设工程", "房屋建筑及其附属设施建设、道路与管线铺设、市政公用设施建设、轨道交通建设、水利设施建设、港口建设等工程"⟩
theorem rule_c1a3000fc9b2_35 (e : Review) :
    assess check_c1a3000fc9b2_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c1a3000fc9b2_35.term = .yes ∧
      ((e.description check_c1a3000fc9b2_35.meaning = .yes ∧ e.usage check_c1a3000fc9b2_35.term = .no) ∨
       (e.description check_c1a3000fc9b2_35.meaning = .no ∧ e.usage check_c1a3000fc9b2_35.term = .yes)) :=
  conflict_iff check_c1a3000fc9b2_35 e
example : tests check_c1a3000fc9b2_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
