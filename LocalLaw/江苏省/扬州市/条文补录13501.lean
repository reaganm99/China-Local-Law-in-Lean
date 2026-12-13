import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第三十八条（节选）　扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会参照本条例中县（市、区）人民政府有关规定，开展产业科创促进的相关工作。
参照依据与可比性记录
-/
def check_a3dfeb309317_38 : Rule :=
  ⟨"扬州经济技术开发区管理委员会、扬州市生态科技新城管理委员会、扬州市蜀冈-瘦西湖风景名胜区管理委员会", "本条例中县（市、区）人民政府有关规定", "开展产业科创促进的相关工作", .reference⟩
theorem rule_a3dfeb309317_38 (e : Evidence) :
    documented check_a3dfeb309317_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_a3dfeb309317_38.matter = .yes ∧
      e.identified check_a3dfeb309317_38.basis = .yes ∧ e.fits check_a3dfeb309317_38.matter check_a3dfeb309317_38.basis = .yes ∧
      condition check_a3dfeb309317_38.mode e = true ∧ e.performed check_a3dfeb309317_38.basis check_a3dfeb309317_38.action = .yes :=
  documented_iff check_a3dfeb309317_38 e
example : tests check_a3dfeb309317_38 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第五十二条（节选）　电梯安装、改造、修理（含重大修理和一般修理）和维护保养的具体范围，参照国家电梯施工类别划分相关规定确定。
参照依据与可比性记录
-/
def check_a3a0b2eb69ac_52 : Rule :=
  ⟨"电梯安装、改造、修理（含重大修理和一般修理）和维护保养的具体范围，", "国家电梯施工类别划分相关规定", "确定", .reference⟩
theorem rule_a3a0b2eb69ac_52 (e : Evidence) :
    documented check_a3a0b2eb69ac_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_a3a0b2eb69ac_52.matter = .yes ∧
      e.identified check_a3a0b2eb69ac_52.basis = .yes ∧ e.fits check_a3a0b2eb69ac_52.matter check_a3a0b2eb69ac_52.basis = .yes ∧
      condition check_a3a0b2eb69ac_52.mode e = true ∧ e.performed check_a3a0b2eb69ac_52.basis check_a3a0b2eb69ac_52.action = .yes :=
  documented_iff check_a3a0b2eb69ac_52 e
example : tests check_a3a0b2eb69ac_52 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
