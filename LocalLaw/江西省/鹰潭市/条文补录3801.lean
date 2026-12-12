import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第十八条（节选）　鹰潭高新技术产业开发区管委会、龙虎山风景名胜区管委会、信江新区管委会应当按照市人民政府规定负责本辖区内的优化营商环境工作。
依规办理核对
-/
def check_cb71a0211777_18 : Rule := ⟨"鹰潭高新技术产业开发区管委会、龙虎山风景名胜区管委会、信江新区管委会", none, .applyRule, "市人民政府规定",
    "市人民政府规定", [], some "负责本辖区内的优化营商环境工作"⟩
theorem rule_cb71a0211777_18 (e : Evidence) :
    review check_cb71a0211777_18 e = .unmet ↔ gap check_cb71a0211777_18 e :=
  gap_iff check_cb71a0211777_18 e
example : tests check_cb71a0211777_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第三条（节选）　信江饮用水水源保护应当遵循科学规划、预防为主、保护优先、综合治理、依法监管、确保安全的原则。
原则适用核对
-/
def check_b61346a612a5_3 : Rule := ⟨"信江饮用水水源保护", none, .principle, "科学规划、预防为主、保护优先、综合治理、依法监管、确保安全的原则",
    "科学规划、预防为主、保护优先、综合治理、依法监管、确保安全的原则", [], none⟩
theorem rule_b61346a612a5_3 (e : Evidence) :
    review check_b61346a612a5_3 e = .unmet ↔ gap check_b61346a612a5_3 e :=
  gap_iff check_b61346a612a5_3 e
example : tests check_b61346a612a5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第三条（节选）　文明行为促进工作应当遵循党委领导、政府实施、社会协同、公众参与的原则。
原则适用核对
-/
def check_5847a1d72e0f_3 : Rule := ⟨"文明行为促进工作", none, .principle, "党委领导、政府实施、社会协同、公众参与的原则",
    "党委领导、政府实施、社会协同、公众参与的原则", [], none⟩
theorem rule_5847a1d72e0f_3 (e : Evidence) :
    review check_5847a1d72e0f_3 e = .unmet ↔ gap check_5847a1d72e0f_3 e :=
  gap_iff check_5847a1d72e0f_3 e
example : tests check_5847a1d72e0f_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第五十八条（节选）　市人民代表大会常务委员会通过的法规解释，应当依照本条例第六章的规定报批并公布。
依规办理核对
-/
def check_ac889c8e4b5b_58 : Rule := ⟨"市人民代表大会常务委员会通过的法规解释，", none, .applyRule, "本条例第六章的规定",
    "本条例第六章的规定", [], some "报批并公布"⟩
theorem rule_ac889c8e4b5b_58 (e : Evidence) :
    review check_ac889c8e4b5b_58 e = .unmet ↔ gap check_ac889c8e4b5b_58 e :=
  gap_iff check_ac889c8e4b5b_58 e
example : tests check_ac889c8e4b5b_58 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《鹰潭市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e
原文节选
第二十二条（节选）　鹰潭高新技术产业开发区管理委员会、龙虎山风景名胜区管理委员会、信江新区管理委员会应当按照市人民政府规定负责本辖区内耕地污染防治工作。
依规办理核对
-/
def check_b9c1d544fdb0_22 : Rule := ⟨"鹰潭高新技术产业开发区管理委员会、龙虎山风景名胜区管理委员会、信江新区管理委员会", none, .applyRule, "市人民政府规定",
    "市人民政府规定", [], some "负责本辖区内耕地污染防治工作"⟩
theorem rule_b9c1d544fdb0_22 (e : Evidence) :
    review check_b9c1d544fdb0_22 e = .unmet ↔ gap check_b9c1d544fdb0_22 e :=
  gap_iff check_b9c1d544fdb0_22 e
example : tests check_b9c1d544fdb0_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
