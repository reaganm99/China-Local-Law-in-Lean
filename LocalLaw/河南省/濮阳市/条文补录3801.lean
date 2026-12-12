import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第三条（节选）　公共资源交易应当遵循公开、公平、公正和诚实信用原则。
原则适用核对
-/
def check_93f837e9c1b0_3 : Rule := ⟨"公共资源交易", none, .principle, "公开、公平、公正和诚实信用原则",
    "公开、公平、公正和诚实信用原则", [], none⟩
theorem rule_93f837e9c1b0_3 (e : Evidence) :
    review check_93f837e9c1b0_3 e = .unmet ↔ gap check_93f837e9c1b0_3 e :=
  gap_iff check_93f837e9c1b0_3 e
example : tests check_93f837e9c1b0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三条（节选）　卫河保护应当坚持统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则。
原则适用核对
-/
def check_ade3587b5d82_3 : Rule := ⟨"卫河保护", none, .principle, "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则",
    "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则", [], none⟩
theorem rule_ade3587b5d82_3 (e : Evidence) :
    review check_ade3587b5d82_3 e = .unmet ↔ gap check_ade3587b5d82_3 e :=
  gap_iff check_ade3587b5d82_3 e
example : tests check_ade3587b5d82_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第二条（节选）　在戚城遗址内从事文物保护、生产生活、参观游览等活动的任何单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_282153c93621_2 : Rule := ⟨"在戚城遗址内从事文物保护、生产生活、参观游览等活动的任何单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_282153c93621_2 (e : Evidence) :
    review check_282153c93621_2 e = .unmet ↔ gap check_282153c93621_2 e :=
  gap_iff check_282153c93621_2 e
example : tests check_282153c93621_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
