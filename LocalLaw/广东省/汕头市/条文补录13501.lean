import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律的规定行使职权。
转引依据与办理记录
-/
def check_bc010170df86_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律的规定", "行使职权", .direct⟩
theorem rule_bc010170df86_2 (e : Evidence) :
    documented check_bc010170df86_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc010170df86_2.matter = .yes ∧
      e.identified check_bc010170df86_2.basis = .yes ∧ e.fits check_bc010170df86_2.matter check_bc010170df86_2.basis = .yes ∧
      condition check_bc010170df86_2.mode e = true ∧ e.performed check_bc010170df86_2.basis check_bc010170df86_2.action = .yes :=
  documented_iff check_bc010170df86_2 e
example : tests check_bc010170df86_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第三十九条（节选）　澄海区、潮阳区、潮南区和南澳县尚未实行城市化管理区域的市容环境卫生管理，可以参照本条例执行。
参照依据与可比性记录
-/
def check_e05c9160648f_39 : Rule :=
  ⟨"澄海区、潮阳区、潮南区和南澳县尚未实行城市化管理区域的市容环境卫生管理，可以", "本条例", "执行", .reference⟩
theorem rule_e05c9160648f_39 (e : Evidence) :
    documented check_e05c9160648f_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_e05c9160648f_39.matter = .yes ∧
      e.identified check_e05c9160648f_39.basis = .yes ∧ e.fits check_e05c9160648f_39.matter check_e05c9160648f_39.basis = .yes ∧
      condition check_e05c9160648f_39.mode e = true ∧ e.performed check_e05c9160648f_39.basis check_e05c9160648f_39.action = .yes :=
  documented_iff check_e05c9160648f_39 e
example : tests check_e05c9160648f_39 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
