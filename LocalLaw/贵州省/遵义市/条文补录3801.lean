import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第三条（节选）　制止餐饮浪费行为应当遵循政府主导、部门监管、行业自律、公众参与的原则。
原则适用核对
-/
def check_ae4a7c487d4c_3 : Rule := ⟨"制止餐饮浪费行为", none, .principle, "政府主导、部门监管、行业自律、公众参与的原则",
    "政府主导、部门监管、行业自律、公众参与的原则", [], none⟩
theorem rule_ae4a7c487d4c_3 (e : Evidence) :
    review check_ae4a7c487d4c_3 e = .unmet ↔ gap check_ae4a7c487d4c_3 e :=
  gap_iff check_ae4a7c487d4c_3 e
example : tests check_ae4a7c487d4c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第二十一条（节选）　行道树的种植应当符合行车视线、行车净空、道路照明和行人通行的要求。
符合要求核对
-/
def check_1ee5a8e4eebe_21 : Rule := ⟨"行道树的种植", none, .matchRule, "行车视线、行车净空、道路照明和行人通行的要求",
    "行车视线、行车净空、道路照明和行人通行的要求", [], none⟩
theorem rule_1ee5a8e4eebe_21 (e : Evidence) :
    review check_1ee5a8e4eebe_21 e = .unmet ↔ gap check_1ee5a8e4eebe_21 e :=
  gap_iff check_1ee5a8e4eebe_21 e
example : tests check_1ee5a8e4eebe_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第三条（节选）　居家养老服务应当坚持党委领导、政府主导、家庭尽责、社会参与、保障基本、城乡统筹、自愿选择的原则。
原则适用核对
-/
def check_512b1c21eed5_3 : Rule := ⟨"居家养老服务", none, .principle, "党委领导、政府主导、家庭尽责、社会参与、保障基本、城乡统筹、自愿选择的原则",
    "党委领导、政府主导、家庭尽责、社会参与、保障基本、城乡统筹、自愿选择的原则", [], none⟩
theorem rule_512b1c21eed5_3 (e : Evidence) :
    review check_512b1c21eed5_3 e = .unmet ↔ gap check_512b1c21eed5_3 e :=
  gap_iff check_512b1c21eed5_3 e
example : tests check_512b1c21eed5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
