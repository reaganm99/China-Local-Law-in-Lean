import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第三条（节选）　本条例所称农业生态环境，是指农业生物赖以生存和繁衍的各种天然的和人工改造的自然因素总体，包括土壤、水、大气、生物等。
地方用语在完整释义下的个案归类
-/
def check_9daca2d18a89_3 : Rule :=
  ⟨"农业生态环境", "农业生物赖以生存和繁衍的各种天然的和人工改造的自然因素总体，包括土壤、水、大气、生物等"⟩
theorem rule_9daca2d18a89_3 (e : Review) :
    assess check_9daca2d18a89_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9daca2d18a89_3.term = .yes ∧
      ((e.description check_9daca2d18a89_3.meaning = .yes ∧ e.usage check_9daca2d18a89_3.term = .no) ∨
       (e.description check_9daca2d18a89_3.meaning = .no ∧ e.usage check_9daca2d18a89_3.term = .yes)) :=
  conflict_iff check_9daca2d18a89_3 e
example : tests check_9daca2d18a89_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第六十四条（节选）　本条例所称医疗机构，是指依照国务院《医疗机构管理条例》规定取得医疗机构执业许可证的机构。
地方用语在完整释义下的个案归类
-/
def check_6bc161365c4e_64 : Rule :=
  ⟨"医疗机构", "依照国务院《医疗机构管理条例》规定取得医疗机构执业许可证的机构"⟩
theorem rule_6bc161365c4e_64 (e : Review) :
    assess check_6bc161365c4e_64 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6bc161365c4e_64.term = .yes ∧
      ((e.description check_6bc161365c4e_64.meaning = .yes ∧ e.usage check_6bc161365c4e_64.term = .no) ∨
       (e.description check_6bc161365c4e_64.meaning = .no ∧ e.usage check_6bc161365c4e_64.term = .yes)) :=
  conflict_iff check_6bc161365c4e_64 e
example : tests check_6bc161365c4e_64 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第三条（节选）　本条例所称家畜定点屠宰企业，是指家畜定点屠宰厂和小型生猪屠宰点。
地方用语在完整释义下的个案归类
-/
def check_8049c53ef6ec_3 : Rule :=
  ⟨"家畜定点屠宰企业", "家畜定点屠宰厂和小型生猪屠宰点"⟩
theorem rule_8049c53ef6ec_3 (e : Review) :
    assess check_8049c53ef6ec_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8049c53ef6ec_3.term = .yes ∧
      ((e.description check_8049c53ef6ec_3.meaning = .yes ∧ e.usage check_8049c53ef6ec_3.term = .no) ∨
       (e.description check_8049c53ef6ec_3.meaning = .no ∧ e.usage check_8049c53ef6ec_3.term = .yes)) :=
  conflict_iff check_8049c53ef6ec_3 e
example : tests check_8049c53ef6ec_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第三条（节选）　本条例所称林产品质量安全，是指林产品质量符合保障人的健康、安全的要求。
地方用语在完整释义下的个案归类
-/
def check_cf7acbb8e847_3 : Rule :=
  ⟨"林产品质量安全", "林产品质量符合保障人的健康、安全的要求"⟩
theorem rule_cf7acbb8e847_3 (e : Review) :
    assess check_cf7acbb8e847_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cf7acbb8e847_3.term = .yes ∧
      ((e.description check_cf7acbb8e847_3.meaning = .yes ∧ e.usage check_cf7acbb8e847_3.term = .no) ∨
       (e.description check_cf7acbb8e847_3.meaning = .no ∧ e.usage check_cf7acbb8e847_3.term = .yes)) :=
  conflict_iff check_cf7acbb8e847_3 e
example : tests check_cf7acbb8e847_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
