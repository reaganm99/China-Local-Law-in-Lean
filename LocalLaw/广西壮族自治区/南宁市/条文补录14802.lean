import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第八条（节选）　无加害人、责任人或者加害人、责任人不明、逃逸或者无力承担的，按照自治区见义勇为人员奖励和保护有关规定支付。
转引依据与办理记录
-/
def check_d3a0b07802f0_8 : Rule :=
  ⟨"无加害人、责任人或者加害人、责任人不明、逃逸或者无力承担的，", "自治区见义勇为人员奖励和保护有关规定", "支付", .direct⟩
theorem rule_d3a0b07802f0_8 (e : Evidence) :
    documented check_d3a0b07802f0_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_d3a0b07802f0_8.matter = .yes ∧
      e.identified check_d3a0b07802f0_8.basis = .yes ∧ e.fits check_d3a0b07802f0_8.matter check_d3a0b07802f0_8.basis = .yes ∧
      condition check_d3a0b07802f0_8.mode e = true ∧ e.performed check_d3a0b07802f0_8.basis check_d3a0b07802f0_8.action = .yes :=
  documented_iff check_d3a0b07802f0_8 e
example : tests check_d3a0b07802f0_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第四十一条（节选）　改装后达到国家机动车运行条件的电动自行车，按照法律、法规关于驾驶拼装机动车上道路行驶的规定进行处理。
转引依据与办理记录
-/
def check_35a80e532b79_41 : Rule :=
  ⟨"改装后达到国家机动车运行条件的电动自行车，", "法律、法规关于驾驶拼装机动车上道路行驶的规定", "进行处理", .direct⟩
theorem rule_35a80e532b79_41 (e : Evidence) :
    documented check_35a80e532b79_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_35a80e532b79_41.matter = .yes ∧
      e.identified check_35a80e532b79_41.basis = .yes ∧ e.fits check_35a80e532b79_41.matter check_35a80e532b79_41.basis = .yes ∧
      condition check_35a80e532b79_41.mode e = true ∧ e.performed check_35a80e532b79_41.basis check_35a80e532b79_41.action = .yes :=
  documented_iff check_35a80e532b79_41 e
example : tests check_35a80e532b79_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
