import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_e485c6895669_3 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持村民委员会行使职权", .direct⟩
theorem rule_e485c6895669_3 (e : Evidence) :
    documented check_e485c6895669_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_e485c6895669_3.matter = .yes ∧
      e.identified check_e485c6895669_3.basis = .yes ∧ e.fits check_e485c6895669_3.matter check_e485c6895669_3.basis = .yes ∧
      condition check_e485c6895669_3.mode e = true ∧ e.performed check_e485c6895669_3.basis check_e485c6895669_3.action = .yes :=
  documented_iff check_e485c6895669_3 e
example : tests check_e485c6895669_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十四条（节选）　具体办法按国家和省人民政府的规定执行。
明确转引的办理依据及事项
-/
def check_9fa4ccb2e777_14 : Rule :=
  ⟨"具体办法", "国家和省人民政府的规定", "执行", .direct⟩
theorem rule_9fa4ccb2e777_14 (e : Evidence) :
    documented check_9fa4ccb2e777_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_9fa4ccb2e777_14.matter = .yes ∧
      e.identified check_9fa4ccb2e777_14.basis = .yes ∧ e.fits check_9fa4ccb2e777_14.matter check_9fa4ccb2e777_14.basis = .yes ∧
      condition check_9fa4ccb2e777_14.mode e = true ∧ e.performed check_9fa4ccb2e777_14.basis check_9fa4ccb2e777_14.action = .yes :=
  documented_iff check_9fa4ccb2e777_14 e
example : tests check_9fa4ccb2e777_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第四十四条（节选）　经省人民政府批准开展的其他领域的相对集中行政处罚权工作，参照本条例执行。
参照办理的可比性及事项
-/
def check_4e3d0b87b23a_44 : Rule :=
  ⟨"经省人民政府批准开展的其他领域的相对集中行政处罚权工作，", "本条例", "执行", .reference⟩
theorem rule_4e3d0b87b23a_44 (e : Evidence) :
    documented check_4e3d0b87b23a_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_4e3d0b87b23a_44.matter = .yes ∧
      e.identified check_4e3d0b87b23a_44.basis = .yes ∧ e.fits check_4e3d0b87b23a_44.matter check_4e3d0b87b23a_44.basis = .yes ∧
      condition check_4e3d0b87b23a_44.mode e = true ∧ e.performed check_4e3d0b87b23a_44.basis check_4e3d0b87b23a_44.action = .yes :=
  documented_iff check_4e3d0b87b23a_44 e
example : tests check_4e3d0b87b23a_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十五条（节选）　罚没款的上缴，依照《中华人民共和国行政处罚法》执行。
明确转引的办理依据及事项
-/
def check_9ebfc8ee6000_35 : Rule :=
  ⟨"罚没款的上缴，", "《中华人民共和国行政处罚法》", "执行", .direct⟩
theorem rule_9ebfc8ee6000_35 (e : Evidence) :
    documented check_9ebfc8ee6000_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ebfc8ee6000_35.matter = .yes ∧
      e.identified check_9ebfc8ee6000_35.basis = .yes ∧ e.fits check_9ebfc8ee6000_35.matter check_9ebfc8ee6000_35.basis = .yes ∧
      condition check_9ebfc8ee6000_35.mode e = true ∧ e.performed check_9ebfc8ee6000_35.basis check_9ebfc8ee6000_35.action = .yes :=
  documented_iff check_9ebfc8ee6000_35 e
example : tests check_9ebfc8ee6000_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
