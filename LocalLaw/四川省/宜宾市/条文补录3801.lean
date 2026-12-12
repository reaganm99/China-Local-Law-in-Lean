import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第二十七条（节选）　分散式饮用水水源保护区域范围，应当根据水质保障工作的需要按照相关规范进行划定或者调整。
办理依据核对
-/
def check_b4f1c5c264b9_27 : Rule := ⟨"分散式饮用水水源保护区域范围，", none, .basedOn, "水质保障工作的需要按照相关规范",
    "水质保障工作的需要按照相关规范", [], some "进行划定或者调整"⟩
theorem rule_b4f1c5c264b9_27 (e : Evidence) :
    review check_b4f1c5c264b9_27 e = .unmet ↔ gap check_b4f1c5c264b9_27 e :=
  gap_iff check_b4f1c5c264b9_27 e
example : tests check_b4f1c5c264b9_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十七条（节选）　南广河流域的土地利用、城乡建设以及其他非防洪工程的规划与建设应当符合防洪要求。
符合要求核对
-/
def check_3e0cae0666fa_17 : Rule := ⟨"南广河流域的土地利用、城乡建设以及其他非防洪工程的规划与建设", none, .matchRule, "防洪要求",
    "防洪要求", [], none⟩
theorem rule_3e0cae0666fa_17 (e : Evidence) :
    review check_3e0cae0666fa_17 e = .unmet ↔ gap check_3e0cae0666fa_17 e :=
  gap_iff check_3e0cae0666fa_17 e
example : tests check_3e0cae0666fa_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四条（节选）　白酒历史文化保护应当坚持保护为主、统筹规划、合理利用和传承发展的原则。
原则适用核对
-/
def check_bfd71880517c_4 : Rule := ⟨"白酒历史文化保护", none, .principle, "保护为主、统筹规划、合理利用和传承发展的原则",
    "保护为主、统筹规划、合理利用和传承发展的原则", [], none⟩
theorem rule_bfd71880517c_4 (e : Evidence) :
    review check_bfd71880517c_4 e = .unmet ↔ gap check_bfd71880517c_4 e :=
  gap_iff check_bfd71880517c_4 e
example : tests check_bfd71880517c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
