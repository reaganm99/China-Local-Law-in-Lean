import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十六条（节选）　自治州人民代表大会有关专门委员会、常务委员会法制工作机构，应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_73c48b1aaf1b_16 : Rule := ⟨"自治州人民代表大会有关专门委员会、常务委员会法制工作机构，", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_73c48b1aaf1b_16 (e : Evidence) :
    review check_73c48b1aaf1b_16 e = .met ↔ fulfilled check_73c48b1aaf1b_16 e :=
  met_iff check_73c48b1aaf1b_16 e
example : tests check_73c48b1aaf1b_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第十七条（节选）　涉及经济社会发展重大问题、行政管理部门与行政管理相对人之间重大利害关系等方面的问题，应当依法组织听证。
行动合法性核对
-/
def check_73c48b1aaf1b_17 : Rule := ⟨"涉及经济社会发展重大问题、行政管理部门与行政管理相对人之间重大利害关系等方面的问题，", .lawful, "依法", "组织听证"⟩
theorem rule_73c48b1aaf1b_17 (e : Evidence) :
    review check_73c48b1aaf1b_17 e = .met ↔ fulfilled check_73c48b1aaf1b_17 e :=
  met_iff check_73c48b1aaf1b_17 e
example : tests check_73c48b1aaf1b_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三条（节选）　自治州各级地方国家机关应当依法保障藏语言文字的使用和发展，
行动合法性核对
-/
def check_13bff76714e9_3 : Rule := ⟨"自治州各级地方国家机关", .lawful, "依法", "保障藏语言文字的使用和发展"⟩
theorem rule_13bff76714e9_3 (e : Evidence) :
    review check_13bff76714e9_3 e = .met ↔ fulfilled check_13bff76714e9_3 e :=
  met_iff check_13bff76714e9_3 e
example : tests check_13bff76714e9_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十条（节选）　自治州应当科学保护辖区内藏语濒危方言古语，
办理程度核对
-/
def check_13bff76714e9_30 : Rule := ⟨"自治州", .quality, "科学", "保护辖区内藏语濒危方言古语"⟩
theorem rule_13bff76714e9_30 (e : Evidence) :
    review check_13bff76714e9_30 e = .met ↔ fulfilled check_13bff76714e9_30 e :=
  met_iff check_13bff76714e9_30 e
example : tests check_13bff76714e9_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
