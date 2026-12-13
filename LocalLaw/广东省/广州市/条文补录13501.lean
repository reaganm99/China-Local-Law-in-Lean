import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十七条（节选）　涉外海事纠纷或者在经国务院批准设立的自由贸易试验区、海南自由贸易港以及国家规定的其他区域内设立登记的企业之间发生的涉外纠纷，当事人可以约定以广州为仲裁地，由符合《中华人民共和国仲裁法》规定条件的人员组成仲裁庭，按照约定的仲裁规则进行临时仲裁，并依法进行备案。
转引依据与办理记录
-/
def check_30f6a0731878_27 : Rule :=
  ⟨"涉外海事纠纷或者在经国务院批准设立的自由贸易试验区、海南自由贸易港以及国家规定的其他区域内设立登记的企业之间发生的涉外纠纷，当事人可以约定以广州为仲裁地，由符合《中华人民共和国仲裁法》规定条件的人员组成仲裁庭，", "约定的仲裁规则", "进行临时仲裁，并依法进行备案", .direct⟩
theorem rule_30f6a0731878_27 (e : Evidence) :
    documented check_30f6a0731878_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_30f6a0731878_27.matter = .yes ∧
      e.identified check_30f6a0731878_27.basis = .yes ∧ e.fits check_30f6a0731878_27.matter check_30f6a0731878_27.basis = .yes ∧
      condition check_30f6a0731878_27.mode e = true ∧ e.performed check_30f6a0731878_27.basis check_30f6a0731878_27.action = .yes :=
  documented_iff check_30f6a0731878_27 e
example : tests check_30f6a0731878_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第四十四条（节选）　中央、省驻穗单位以及运行经费由本市各级财政保障的其他机关、事业单位、团体等单位参与本市公共数据采集、使用、管理等行为，参照本条例执行。
参照依据与可比性记录
-/
def check_97846c2bffa8_44 : Rule :=
  ⟨"中央、省驻穗单位以及运行经费由本市各级财政保障的其他机关、事业单位、团体等单位参与本市公共数据采集、使用、管理等行为，", "本条例", "执行", .reference⟩
theorem rule_97846c2bffa8_44 (e : Evidence) :
    documented check_97846c2bffa8_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_97846c2bffa8_44.matter = .yes ∧
      e.identified check_97846c2bffa8_44.basis = .yes ∧ e.fits check_97846c2bffa8_44.matter check_97846c2bffa8_44.basis = .yes ∧
      condition check_97846c2bffa8_44.mode e = true ∧ e.performed check_97846c2bffa8_44.basis check_97846c2bffa8_44.action = .yes :=
  documented_iff check_97846c2bffa8_44 e
example : tests check_97846c2bffa8_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
