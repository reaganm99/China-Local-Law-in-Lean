import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十九条（节选）　车辆维修、装饰清洗场所设置，应当符合市容和环境卫生、环境保护、城市供排水等要求。
符合要求核对
-/
def check_76ff025e8a28_19 : Rule := ⟨"车辆维修、装饰清洗场所设置，", none, .matchRule, "市容和环境卫生、环境保护、城市供排水等要求",
    "市容和环境卫生、环境保护、城市供排水等要求", [], none⟩
theorem rule_76ff025e8a28_19 (e : Evidence) :
    review check_76ff025e8a28_19 e = .unmet ↔ gap check_76ff025e8a28_19 e :=
  gap_iff check_76ff025e8a28_19 e
example : tests check_76ff025e8a28_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第四条（节选）　海绵城市建设管理应当遵循规划引领、生态优先、因地制宜、统筹建设、政府引导、社会参与的原则。
原则适用核对
-/
def check_f0810309e45a_4 : Rule := ⟨"海绵城市建设管理", none, .principle, "规划引领、生态优先、因地制宜、统筹建设、政府引导、社会参与的原则",
    "规划引领、生态优先、因地制宜、统筹建设、政府引导、社会参与的原则", [], none⟩
theorem rule_f0810309e45a_4 (e : Evidence) :
    review check_f0810309e45a_4 e = .unmet ↔ gap check_f0810309e45a_4 e :=
  gap_iff check_f0810309e45a_4 e
example : tests check_f0810309e45a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二条（节选）　在湖区从事规划、建设、保护、利用和管理，应当遵守本条例。
遵守执行核对
-/
def check_4ee2f5f66ba0_2 : Rule := ⟨"在湖区从事规划、建设、保护、利用和管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4ee2f5f66ba0_2 (e : Evidence) :
    review check_4ee2f5f66ba0_2 e = .unmet ↔ gap check_4ee2f5f66ba0_2 e :=
  gap_iff check_4ee2f5f66ba0_2 e
example : tests check_4ee2f5f66ba0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第三条（节选）　皇泽寺和千佛崖摩崖造像保护工作应当坚持保护第一、加强管理、挖掘价值、有效利用的原则。
原则适用核对
-/
def check_c754e6bd564d_3 : Rule := ⟨"皇泽寺和千佛崖摩崖造像保护工作", none, .principle, "保护第一、加强管理、挖掘价值、有效利用的原则",
    "保护第一", ["加强管理", "挖掘价值", "有效利用"], none⟩
theorem rule_c754e6bd564d_3 (e : Evidence) :
    review check_c754e6bd564d_3 e = .unmet ↔ gap check_c754e6bd564d_3 e :=
  gap_iff check_c754e6bd564d_3 e
example : tests check_c754e6bd564d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第四条（节选）　饮用水水源地保护应当遵循政府主导、科学规划、预防为主、保护优先、综合治理、强化监管、确保安全的原则。
原则适用核对
-/
def check_8c227f46cd81_4 : Rule := ⟨"饮用水水源地保护", none, .principle, "政府主导、科学规划、预防为主、保护优先、综合治理、强化监管、确保安全的原则",
    "政府主导、科学规划、预防为主、保护优先、综合治理、强化监管、确保安全的原则", [], none⟩
theorem rule_8c227f46cd81_4 (e : Evidence) :
    review check_8c227f46cd81_4 e = .unmet ↔ gap check_8c227f46cd81_4 e :=
  gap_iff check_8c227f46cd81_4 e
example : tests check_8c227f46cd81_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
