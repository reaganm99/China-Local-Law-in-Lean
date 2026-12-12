import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十条（节选）　国家机关、企业事业单位、国有林场、集体经济组织等单位，应当按照本条例规定对权属范围内的山体进行保护管理。
依规办理核对
-/
def check_7adbee12c46d_10 : Rule := ⟨"国家机关、企业事业单位、国有林场、集体经济组织等单位，", none, .applyRule, "本条例规定",
    "本条例规定", [], some "对权属范围内的山体进行保护管理"⟩
theorem rule_7adbee12c46d_10 (e : Evidence) :
    review check_7adbee12c46d_10 e = .unmet ↔ gap check_7adbee12c46d_10 e :=
  gap_iff check_7adbee12c46d_10 e
example : tests check_7adbee12c46d_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第四条（节选）　户外广告和招牌设置应当遵循统筹规划、安全规范、文明美观、节能环保原则。
原则适用核对
-/
def check_cc817380cd62_4 : Rule := ⟨"户外广告和招牌设置", none, .principle, "统筹规划、安全规范、文明美观、节能环保原则",
    "统筹规划、安全规范、文明美观、节能环保原则", [], none⟩
theorem rule_cc817380cd62_4 (e : Evidence) :
    review check_cc817380cd62_4 e = .unmet ↔ gap check_cc817380cd62_4 e :=
  gap_iff check_cc817380cd62_4 e
example : tests check_cc817380cd62_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第三十条（节选）　城市管理执法、经济和信息化、城乡建设、交通运输、文化和旅游等主管部门应当按照国家有关公益广告管理规定以及本条例所确定的职责，协同市场监督管理主管部门加强对公益广告的监督管理。
依规办理核对
-/
def check_cc817380cd62_30 : Rule := ⟨"城市管理执法、经济和信息化、城乡建设、交通运输、文化和旅游等主管部门", none, .applyRule, "国家有关公益广告管理规定以及本条例所确定的职责",
    "国家有关公益广告管理规定以及本条例所确定的职责", [], some "协同市场监督管理主管部门加强对公益广告的监督管理"⟩
theorem rule_cc817380cd62_30 (e : Evidence) :
    review check_cc817380cd62_30 e = .unmet ↔ gap check_cc817380cd62_30 e :=
  gap_iff check_cc817380cd62_30 e
example : tests check_cc817380cd62_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第三条（节选）　燃气安全管理工作应当坚持安全第一、预防为主、统筹协作、规范服务的原则。
原则适用核对
-/
def check_0a8b83b4af27_3 : Rule := ⟨"燃气安全管理工作", none, .principle, "安全第一、预防为主、统筹协作、规范服务的原则",
    "安全第一、预防为主、统筹协作、规范服务的原则", [], none⟩
theorem rule_0a8b83b4af27_3 (e : Evidence) :
    review check_0a8b83b4af27_3 e = .unmet ↔ gap check_0a8b83b4af27_3 e :=
  gap_iff check_0a8b83b4af27_3 e
example : tests check_0a8b83b4af27_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
