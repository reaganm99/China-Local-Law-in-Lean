import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第四条（节选）　停车场的规划、建设、使用与管理等活动，应当遵循政府引导、公众参与、统筹规划、配套建设、智慧服务、方便群众的原则。
原则适用核对
-/
def check_7ffe1730425c_4 : Rule := ⟨"停车场的规划、建设、使用与管理等活动，", none, .principle, "政府引导、公众参与、统筹规划、配套建设、智慧服务、方便群众的原则",
    "政府引导、公众参与、统筹规划、配套建设、智慧服务、方便群众的原则", [], none⟩
theorem rule_7ffe1730425c_4 (e : Evidence) :
    review check_7ffe1730425c_4 e = .unmet ↔ gap check_7ffe1730425c_4 e :=
  gap_iff check_7ffe1730425c_4 e
example : tests check_7ffe1730425c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第三十九条（节选）　市、蔚县人民政府应当按照本条例规定制定具体实施细则或者相关管理办法。
依规办理核对
-/
def check_87f7cfd59687_39 : Rule := ⟨"市、蔚县人民政府", none, .applyRule, "本条例规定",
    "本条例规定", [], some "制定具体实施细则或者相关管理办法"⟩
theorem rule_87f7cfd59687_39 (e : Evidence) :
    review check_87f7cfd59687_39 e = .unmet ↔ gap check_87f7cfd59687_39 e :=
  gap_iff check_87f7cfd59687_39 e
example : tests check_87f7cfd59687_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
