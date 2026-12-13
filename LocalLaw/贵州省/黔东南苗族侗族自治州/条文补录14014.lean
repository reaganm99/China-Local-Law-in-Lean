import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第三条（节选）　本条例所称的月亮山梯田，是指自治州月亮山地区从江县、榕江县行政区域内世代传承并具有重要保护价值的集中连片梯田，以及与梯田生产技术系统、生态系统等相关的灌溉设施、水源涵养林、村寨和原生态文化景观。
本法规术语与完整定义的双向比对
-/
def check_97375c274624_3 : Rule :=
  ⟨"月亮山梯田", "自治州月亮山地区从江县、榕江县行政区域内世代传承并具有重要保护价值的集中连片梯田，以及与梯田生产技术系统、生态系统等相关的灌溉设施、水源涵养林、村寨和原生态文化景观"⟩
theorem rule_97375c274624_3 (e : Review) :
    assess check_97375c274624_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_97375c274624_3.term = .yes ∧
      ((e.description check_97375c274624_3.meaning = .yes ∧ e.usage check_97375c274624_3.term = .no) ∨
       (e.description check_97375c274624_3.meaning = .no ∧ e.usage check_97375c274624_3.term = .yes)) :=
  conflict_iff check_97375c274624_3 e
example : tests check_97375c274624_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二条（节选）　本条例所称隆里古城，是指位于锦屏县隆里乡隆里所村辖区范围内的历史建筑群落、文物古迹、历史文化遗产、历史风貌格局，以及与之相关的自然生态环境等。
本法规术语与完整定义的双向比对
-/
def check_7f70057ee054_2 : Rule :=
  ⟨"隆里古城", "位于锦屏县隆里乡隆里所村辖区范围内的历史建筑群落、文物古迹、历史文化遗产、历史风貌格局，以及与之相关的自然生态环境等"⟩
theorem rule_7f70057ee054_2 (e : Review) :
    assess check_7f70057ee054_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7f70057ee054_2.term = .yes ∧
      ((e.description check_7f70057ee054_2.meaning = .yes ∧ e.usage check_7f70057ee054_2.term = .no) ∨
       (e.description check_7f70057ee054_2.meaning = .no ∧ e.usage check_7f70057ee054_2.term = .yes)) :=
  conflict_iff check_7f70057ee054_2 e
example : tests check_7f70057ee054_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
