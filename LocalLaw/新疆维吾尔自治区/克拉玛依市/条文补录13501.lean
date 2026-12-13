import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第二条（节选）　市人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，依照宪法和法律行使职权。
转引依据与办理记录
-/
def check_7867c84ff0fc_2 : Rule :=
  ⟨"市人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，", "宪法和法律", "行使职权", .direct⟩
theorem rule_7867c84ff0fc_2 (e : Evidence) :
    documented check_7867c84ff0fc_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_7867c84ff0fc_2.matter = .yes ∧
      e.identified check_7867c84ff0fc_2.basis = .yes ∧ e.fits check_7867c84ff0fc_2.matter check_7867c84ff0fc_2.basis = .yes ∧
      condition check_7867c84ff0fc_2.mode e = true ∧ e.performed check_7867c84ff0fc_2.basis check_7867c84ff0fc_2.action = .yes :=
  documented_iff check_7867c84ff0fc_2 e
example : tests check_7867c84ff0fc_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十六条（节选）　财政经济委员会根据各代表团和有关的专门委员会的审查意见，对前款规定的事项进行审查，向主席团提出审查结果报告。
转引依据与办理记录
-/
def check_7867c84ff0fc_36 : Rule :=
  ⟨"财政经济委员会", "各代表团和有关的专门委员会的审查意见", "对前款规定的事项进行审查，向主席团提出审查结果报告", .direct⟩
theorem rule_7867c84ff0fc_36 (e : Evidence) :
    documented check_7867c84ff0fc_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_7867c84ff0fc_36.matter = .yes ∧
      e.identified check_7867c84ff0fc_36.basis = .yes ∧ e.fits check_7867c84ff0fc_36.matter check_7867c84ff0fc_36.basis = .yes ∧
      condition check_7867c84ff0fc_36.mode e = true ∧ e.performed check_7867c84ff0fc_36.basis check_7867c84ff0fc_36.action = .yes :=
  documented_iff check_7867c84ff0fc_36 e
example : tests check_7867c84ff0fc_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第二十九条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_04aa9fbc68e8_29 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_04aa9fbc68e8_29 (e : Evidence) :
    documented check_04aa9fbc68e8_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_04aa9fbc68e8_29.matter = .yes ∧
      e.identified check_04aa9fbc68e8_29.basis = .yes ∧ e.fits check_04aa9fbc68e8_29.matter check_04aa9fbc68e8_29.basis = .yes ∧
      condition check_04aa9fbc68e8_29.mode e = true ∧ e.performed check_04aa9fbc68e8_29.basis check_04aa9fbc68e8_29.action = .yes :=
  documented_iff check_04aa9fbc68e8_29 e
example : tests check_04aa9fbc68e8_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第三十一条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_bf6d1108ee5d_31 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_bf6d1108ee5d_31 (e : Evidence) :
    documented check_bf6d1108ee5d_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_bf6d1108ee5d_31.matter = .yes ∧
      e.identified check_bf6d1108ee5d_31.basis = .yes ∧ e.fits check_bf6d1108ee5d_31.matter check_bf6d1108ee5d_31.basis = .yes ∧
      condition check_bf6d1108ee5d_31.mode e = true ∧ e.performed check_bf6d1108ee5d_31.basis check_bf6d1108ee5d_31.action = .yes :=
  documented_iff check_bf6d1108ee5d_31 e
example : tests check_bf6d1108ee5d_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第三十二条（节选）　违反本条例规定的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_d3d6930a6fa9_32 : Rule :=
  ⟨"违反本条例规定的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_d3d6930a6fa9_32 (e : Evidence) :
    documented check_d3d6930a6fa9_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_d3d6930a6fa9_32.matter = .yes ∧
      e.identified check_d3d6930a6fa9_32.basis = .yes ∧ e.fits check_d3d6930a6fa9_32.matter check_d3d6930a6fa9_32.basis = .yes ∧
      condition check_d3d6930a6fa9_32.mode e = true ∧ e.performed check_d3d6930a6fa9_32.basis check_d3d6930a6fa9_32.action = .yes :=
  documented_iff check_d3d6930a6fa9_32 e
example : tests check_d3d6930a6fa9_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第三十九条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_7d8aeb5944ad_39 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_7d8aeb5944ad_39 (e : Evidence) :
    documented check_7d8aeb5944ad_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_7d8aeb5944ad_39.matter = .yes ∧
      e.identified check_7d8aeb5944ad_39.basis = .yes ∧ e.fits check_7d8aeb5944ad_39.matter check_7d8aeb5944ad_39.basis = .yes ∧
      condition check_7d8aeb5944ad_39.mode e = true ∧ e.performed check_7d8aeb5944ad_39.basis check_7d8aeb5944ad_39.action = .yes :=
  documented_iff check_7d8aeb5944ad_39 e
example : tests check_7d8aeb5944ad_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
