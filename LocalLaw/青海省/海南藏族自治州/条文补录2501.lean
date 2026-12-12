import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第十五条（节选）　编制立法规划和立法计划，应当认真研究代表提出的有关议案和建议，
办理程度核对
-/
def check_ce90999cf0a1_15 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表提出的有关议案和建议"⟩
theorem rule_ce90999cf0a1_15 (e : Evidence) :
    review check_ce90999cf0a1_15 e = .met ↔ fulfilled check_ce90999cf0a1_15 e :=
  met_iff check_ce90999cf0a1_15 e
example : tests check_ce90999cf0a1_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五十三条（节选）　有关专门委员会、常务委员会工作机构应当提前参与自治条例、单行条例、地方性法规草案的起草工作，
行动时效性核对
-/
def check_ce90999cf0a1_53 : Rule := ⟨"有关专门委员会、常务委员会工作机构", .timing, "提前", "参与自治条例、单行条例、地方性法规草案的起草工作"⟩
theorem rule_ce90999cf0a1_53 (e : Evidence) :
    review check_ce90999cf0a1_53 e = .met ↔ fulfilled check_ce90999cf0a1_53 e :=
  met_iff check_ce90999cf0a1_53 e
example : tests check_ce90999cf0a1_53 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第九条（节选）　自治州、县人民政府应当严格落实国家、省有关清洁能源发电基地化、规模化、一体化开发建设的规定。
办理程度核对
-/
def check_aa407425dced_9 : Rule := ⟨"自治州、县人民政府", .quality, "严格", "落实国家、省有关清洁能源发电基地化、规模化、一体化开发建设的规定"⟩
theorem rule_aa407425dced_9 (e : Evidence) :
    review check_aa407425dced_9 e = .met ↔ fulfilled check_aa407425dced_9 e :=
  met_iff check_aa407425dced_9 e
example : tests check_aa407425dced_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
