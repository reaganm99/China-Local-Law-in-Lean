import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第三条（节选）　养犬管理应当遵循政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则。
原则适用核对
-/
def check_c37eababe586_3 : Rule := ⟨"养犬管理", none, .principle, "政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则",
    "政府部门监管、养犬人自律、基层组织参与和社会公众监督相结合的原则", [], none⟩
theorem rule_c37eababe586_3 (e : Evidence) :
    review check_c37eababe586_3 e = .unmet ↔ gap check_c37eababe586_3 e :=
  gap_iff check_c37eababe586_3 e
example : tests check_c37eababe586_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三条（节选）　农村公路发展应当遵循统筹规划、因地制宜、安全适用、生态环保和建设、养护、运营、管理并重的原则。
原则适用核对
-/
def check_3fee6be7c462_3 : Rule := ⟨"农村公路发展", none, .principle, "统筹规划、因地制宜、安全适用、生态环保和建设、养护、运营、管理并重的原则",
    "统筹规划、因地制宜、安全适用、生态环保和建设、养护、运营、管理并重的原则", [], none⟩
theorem rule_3fee6be7c462_3 (e : Evidence) :
    review check_3fee6be7c462_3 e = .unmet ↔ gap check_3fee6be7c462_3 e :=
  gap_iff check_3fee6be7c462_3 e
example : tests check_3fee6be7c462_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十六条（节选）　行道树的种植，应当符合行车视线、行车净空、道路照明和行人通行的要求。
符合要求核对
-/
def check_ed712c418b8c_16 : Rule := ⟨"行道树的种植，", none, .matchRule, "行车视线、行车净空、道路照明和行人通行的要求",
    "行车视线、行车净空、道路照明和行人通行的要求", [], none⟩
theorem rule_ed712c418b8c_16 (e : Evidence) :
    review check_ed712c418b8c_16 e = .unmet ↔ gap check_ed712c418b8c_16 e :=
  gap_iff check_ed712c418b8c_16 e
example : tests check_ed712c418b8c_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
