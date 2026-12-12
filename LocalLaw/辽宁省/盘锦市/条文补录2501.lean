import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第七条（节选）　国家机关、人民团体、企事业单位、其他社会组织（以下简称单位）和个人，应当积极参与文明行为促进工作。
办理程度核对
-/
def check_94ed7415319b_7 : Rule := ⟨"国家机关、人民团体、企事业单位、其他社会组织（以下简称单位）和个人，", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_94ed7415319b_7 (e : Evidence) :
    review check_94ed7415319b_7 e = .met ↔ fulfilled check_94ed7415319b_7 e :=
  met_iff check_94ed7415319b_7 e
example : tests check_94ed7415319b_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第四条（节选）　市、县（区）人民政府应当按照规定实行节约用水目标考核和绩效评价制度。
行动与明示依据核对
-/
def check_53638b5fc022_4 : Rule := ⟨"市、县（区）人民政府", .reference, "按照规定", "实行节约用水目标考核和绩效评价制度"⟩
theorem rule_53638b5fc022_4 (e : Evidence) :
    review check_53638b5fc022_4 e = .met ↔ fulfilled check_53638b5fc022_4 e :=
  met_iff check_53638b5fc022_4 e
example : tests check_53638b5fc022_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十一条（节选）　市政用水和观赏性景观、生态湿地等环境用水，洗车业、建筑业等特业用水以及高耗水企业用水，应当优先使用非常规水。
行动优先性核对
-/
def check_53638b5fc022_21 : Rule := ⟨"市政用水和观赏性景观、生态湿地等环境用水，洗车业、建筑业等特业用水以及高耗水企业用水，", .priority, "优先", "使用非常规水"⟩
theorem rule_53638b5fc022_21 (e : Evidence) :
    review check_53638b5fc022_21 e = .met ↔ fulfilled check_53638b5fc022_21 e :=
  met_iff check_53638b5fc022_21 e
example : tests check_53638b5fc022_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十四条（节选）　房屋所有人、房屋管理人、房屋使用人等应当按照规定对用水设施、设备和器具进行维护，
行动与明示依据核对
-/
def check_53638b5fc022_24 : Rule := ⟨"房屋所有人、房屋管理人、房屋使用人等", .reference, "按照规定", "对用水设施、设备和器具进行维护"⟩
theorem rule_53638b5fc022_24 (e : Evidence) :
    review check_53638b5fc022_24 e = .met ↔ fulfilled check_53638b5fc022_24 e :=
  met_iff check_53638b5fc022_24 e
example : tests check_53638b5fc022_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
