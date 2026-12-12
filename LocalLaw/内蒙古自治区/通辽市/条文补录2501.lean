import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第八条（节选）　编制立法规划和立法计划时，应当认真研究代表议案和建议，
办理程度核对
-/
def check_a8ecf7dec67f_8 : Rule := ⟨"编制立法规划和立法计划时，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_a8ecf7dec67f_8 (e : Evidence) :
    review check_a8ecf7dec67f_8 e = .met ↔ fulfilled check_a8ecf7dec67f_8 e :=
  met_iff check_a8ecf7dec67f_8 e
example : tests check_a8ecf7dec67f_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第二十条（节选）　园林绿化、环境卫生、道路清扫、消防、工业生产、车辆冲洗和建筑施工等行业，应当优先使用再生水。
行动优先性核对
-/
def check_4b196dc35cd1_20 : Rule := ⟨"园林绿化、环境卫生、道路清扫、消防、工业生产、车辆冲洗和建筑施工等行业，", .priority, "优先", "使用再生水"⟩
theorem rule_4b196dc35cd1_20 (e : Evidence) :
    review check_4b196dc35cd1_20 e = .met ↔ fulfilled check_4b196dc35cd1_20 e :=
  met_iff check_4b196dc35cd1_20 e
example : tests check_4b196dc35cd1_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三十一条（节选）　市、旗县级人民政府应当依法组织有关部门和单位编制排水防涝应急预案，
行动合法性核对
-/
def check_b81ffa0b4bf9_31 : Rule := ⟨"市、旗县级人民政府", .lawful, "依法", "组织有关部门和单位编制排水防涝应急预案"⟩
theorem rule_b81ffa0b4bf9_31 (e : Evidence) :
    review check_b81ffa0b4bf9_31 e = .met ↔ fulfilled check_b81ffa0b4bf9_31 e :=
  met_iff check_b81ffa0b4bf9_31 e
example : tests check_b81ffa0b4bf9_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
