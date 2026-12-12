import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三条（节选）　城市市容和环境卫生管理应当遵循统一领导、分级负责、属地管理、专业人员管理和群众管理相结合的原则。
原则适用核对
-/
def check_833ce8ac83b0_3 : Rule := ⟨"城市市容和环境卫生管理", none, .principle, "统一领导、分级负责、属地管理、专业人员管理和群众管理相结合的原则",
    "统一领导、分级负责、属地管理、专业人员管理和群众管理相结合的原则", [], none⟩
theorem rule_833ce8ac83b0_3 (e : Evidence) :
    review check_833ce8ac83b0_3 e = .unmet ↔ gap check_833ce8ac83b0_3 e :=
  gap_iff check_833ce8ac83b0_3 e
example : tests check_833ce8ac83b0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第二条（节选）　在湿地公园及其外围保护地带、周边景观控制区内从事相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_09a088c37066_2 : Rule := ⟨"在湿地公园及其外围保护地带、周边景观控制区内从事相关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_09a088c37066_2 (e : Evidence) :
    review check_09a088c37066_2 e = .unmet ↔ gap check_09a088c37066_2 e :=
  gap_iff check_09a088c37066_2 e
example : tests check_09a088c37066_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第三条（节选）　湿地公园的保护和管理，应当遵循全面保护、科学修复、合理利用、持续发展原则。
原则适用核对
-/
def check_09a088c37066_3 : Rule := ⟨"湿地公园的保护和管理，", none, .principle, "全面保护、科学修复、合理利用、持续发展原则",
    "全面保护、科学修复、合理利用、持续发展原则", [], none⟩
theorem rule_09a088c37066_3 (e : Evidence) :
    review check_09a088c37066_3 e = .unmet ↔ gap check_09a088c37066_3 e :=
  gap_iff check_09a088c37066_3 e
example : tests check_09a088c37066_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
