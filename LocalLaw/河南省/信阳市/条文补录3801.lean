import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三条（节选）　传统村落保护应当遵循规划先行、整体保护、兼顾发展、政府引导、社会参与、村民自愿、因地制宜、活态传承的原则。
原则适用核对
-/
def check_ef7065c37e97_3 : Rule := ⟨"传统村落保护", none, .principle, "规划先行、整体保护、兼顾发展、政府引导、社会参与、村民自愿、因地制宜、活态传承的原则",
    "规划先行、整体保护、兼顾发展、政府引导、社会参与、村民自愿、因地制宜、活态传承的原则", [], none⟩
theorem rule_ef7065c37e97_3 (e : Evidence) :
    review check_ef7065c37e97_3 e = .unmet ↔ gap check_ef7065c37e97_3 e :=
  gap_iff check_ef7065c37e97_3 e
example : tests check_ef7065c37e97_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三条（节选）　住宅小区物业管理应当坚持党建引领、政府监管、业主自治、多方参与、专业服务、行业自律的原则。
原则适用核对
-/
def check_f56bef3f9b7c_3 : Rule := ⟨"住宅小区物业管理", none, .principle, "党建引领、政府监管、业主自治、多方参与、专业服务、行业自律的原则",
    "党建引领、政府监管、业主自治、多方参与、专业服务、行业自律的原则", [], none⟩
theorem rule_f56bef3f9b7c_3 (e : Evidence) :
    review check_f56bef3f9b7c_3 e = .unmet ↔ gap check_f56bef3f9b7c_3 e :=
  gap_iff check_f56bef3f9b7c_3 e
example : tests check_f56bef3f9b7c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第四条（节选）　信阳毛尖茶保护工作应当遵循绿色发展、品牌保护、政府主导、行业自律、公众参与的原则。
原则适用核对
-/
def check_c7aa218003b2_4 : Rule := ⟨"信阳毛尖茶保护工作", none, .principle, "绿色发展、品牌保护、政府主导、行业自律、公众参与的原则",
    "绿色发展、品牌保护、政府主导、行业自律、公众参与的原则", [], none⟩
theorem rule_c7aa218003b2_4 (e : Evidence) :
    review check_c7aa218003b2_4 e = .unmet ↔ gap check_c7aa218003b2_4 e :=
  gap_iff check_c7aa218003b2_4 e
example : tests check_c7aa218003b2_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十条（节选）　储油库、加油站（点）、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用。
依规办理核对
-/
def check_ea33ca1693db_20 : Rule := ⟨"储油库、加油站（点）、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", none, .applyRule, "国家规定",
    "国家规定", [], some "安装油气回收装置并保持正常使用"⟩
theorem rule_ea33ca1693db_20 (e : Evidence) :
    review check_ea33ca1693db_20 e = .unmet ↔ gap check_ea33ca1693db_20 e :=
  gap_iff check_ea33ca1693db_20 e
example : tests check_ea33ca1693db_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
