import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第二十四条（节选）　经济开发区、工业园区、物流园区以内，应当按照本条例对城区和旗县人民政府所在地城镇的规定，采取有效措施防治扬尘污染。
依规办理核对
-/
def check_ae57c8ed8677_24 : Rule := ⟨"经济开发区、工业园区、物流园区以内，", none, .applyRule, "本条例对城区和旗县人民政府所在地城镇的规定",
    "本条例对城区和旗县人民政府所在地城镇的规定", [], some "采取有效措施防治扬尘污染"⟩
theorem rule_ae57c8ed8677_24 (e : Evidence) :
    review check_ae57c8ed8677_24 e = .unmet ↔ gap check_ae57c8ed8677_24 e :=
  gap_iff check_ae57c8ed8677_24 e
example : tests check_ae57c8ed8677_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第十六条（节选）　红山遗址群和魏家窝铺遗址保护范围和建设控制地带内的建设项目应当符合红山遗址群文物保护规划、魏家窝铺遗址文物保护规划和本条例的规定。
符合要求核对
-/
def check_5bf3dd6a2f04_16 : Rule := ⟨"红山遗址群和魏家窝铺遗址保护范围和建设控制地带内的建设项目", none, .matchRule, "红山遗址群文物保护规划、魏家窝铺遗址文物保护规划和本条例的规定",
    "红山遗址群文物保护规划、魏家窝铺遗址文物保护规划和本条例的规定", [], none⟩
theorem rule_5bf3dd6a2f04_16 (e : Evidence) :
    review check_5bf3dd6a2f04_16 e = .unmet ↔ gap check_5bf3dd6a2f04_16 e :=
  gap_iff check_5bf3dd6a2f04_16 e
example : tests check_5bf3dd6a2f04_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
