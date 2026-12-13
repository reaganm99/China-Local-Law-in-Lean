import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十八条（节选）　陈述人应当回答听证人的询问，但与听证事项无关的问题除外。
义务事项明示除外核对
-/
def check_71a1000ee845_18 : Rule :=
  ⟨"陈述人", .duty, "回答听证人的询问", "与听证事项无关的问题"⟩
theorem rule_71a1000ee845_18 (e : Evidence) :
    (review check_71a1000ee845_18 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_71a1000ee845_18.exception = .yes) ∧
    (review check_71a1000ee845_18 e = ordinary check_71a1000ee845_18.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_71a1000ee845_18.exception = .no ∧ e.happened check_71a1000ee845_18.action = .yes) :=
  ⟨exception_iff check_71a1000ee845_18 e, main_iff check_71a1000ee845_18 e⟩
example : tests check_71a1000ee845_18 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第七条（节选）　开发区内的土地属国家所有，实行有偿使用制度，土地使用权可以按国家有关规定出让、转让、出租、抵押，但地下资源、埋藏物和市政公用设施除外。
可选事项明示除外核对
-/
def check_de5e858c9b1f_7 : Rule :=
  ⟨"开发区内的土地属国家所有，实行有偿使用制度，土地使用权", .option, "按国家有关规定出让、转让、出租、抵押", "地下资源、埋藏物和市政公用设施"⟩
theorem rule_de5e858c9b1f_7 (e : Evidence) :
    (review check_de5e858c9b1f_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_de5e858c9b1f_7.exception = .yes) ∧
    (review check_de5e858c9b1f_7 e = ordinary check_de5e858c9b1f_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_de5e858c9b1f_7.exception = .no ∧ e.happened check_de5e858c9b1f_7.action = .yes) :=
  ⟨exception_iff check_de5e858c9b1f_7 e, main_iff check_de5e858c9b1f_7 e⟩
example : tests check_de5e858c9b1f_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
