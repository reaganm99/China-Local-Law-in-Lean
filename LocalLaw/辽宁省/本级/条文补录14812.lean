import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第十九条（节选）　社区卫生服务中心、乡镇卫生院按照有关规定提供中医康复服务。
转引依据与办理记录
-/
def check_83c1cf6cfbdb_19 : Rule :=
  ⟨"社区卫生服务中心、乡镇卫生院", "有关规定", "提供中医康复服务", .direct⟩
theorem rule_83c1cf6cfbdb_19 (e : Evidence) :
    documented check_83c1cf6cfbdb_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_83c1cf6cfbdb_19.matter = .yes ∧
      e.identified check_83c1cf6cfbdb_19.basis = .yes ∧ e.fits check_83c1cf6cfbdb_19.matter check_83c1cf6cfbdb_19.basis = .yes ∧
      condition check_83c1cf6cfbdb_19.mode e = true ∧ e.performed check_83c1cf6cfbdb_19.basis check_83c1cf6cfbdb_19.action = .yes :=
  documented_iff check_83c1cf6cfbdb_19 e
example : tests check_83c1cf6cfbdb_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第十条（节选）　重大事项议案、报告的提出和审议程序按照《辽宁省人民代表大会常务委员会议事规则》执行。
转引依据与办理记录
-/
def check_0912efa70dc0_10 : Rule :=
  ⟨"重大事项议案、报告的提出和审议程序", "《辽宁省人民代表大会常务委员会议事规则》", "执行", .direct⟩
theorem rule_0912efa70dc0_10 (e : Evidence) :
    documented check_0912efa70dc0_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_0912efa70dc0_10.matter = .yes ∧
      e.identified check_0912efa70dc0_10.basis = .yes ∧ e.fits check_0912efa70dc0_10.matter check_0912efa70dc0_10.basis = .yes ∧
      condition check_0912efa70dc0_10.mode e = true ∧ e.performed check_0912efa70dc0_10.basis check_0912efa70dc0_10.action = .yes :=
  documented_iff check_0912efa70dc0_10 e
example : tests check_0912efa70dc0_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十五条（节选）　地方性法规案的提出和审议，依照《辽宁省人民代表大会及其常务委员会立法条例》有关规定执行。
转引依据与办理记录
-/
def check_43e1d2b81e64_35 : Rule :=
  ⟨"地方性法规案的提出和审议，", "《辽宁省人民代表大会及其常务委员会立法条例》有关规定", "执行", .direct⟩
theorem rule_43e1d2b81e64_35 (e : Evidence) :
    documented check_43e1d2b81e64_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_43e1d2b81e64_35.matter = .yes ∧
      e.identified check_43e1d2b81e64_35.basis = .yes ∧ e.fits check_43e1d2b81e64_35.matter check_43e1d2b81e64_35.basis = .yes ∧
      condition check_43e1d2b81e64_35.mode e = true ∧ e.performed check_43e1d2b81e64_35.basis check_43e1d2b81e64_35.action = .yes :=
  documented_iff check_43e1d2b81e64_35 e
example : tests check_43e1d2b81e64_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
参照依据与可比性记录
-/
def check_43e1d2b81e64_42 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "本章有关规定", "执行", .reference⟩
theorem rule_43e1d2b81e64_42 (e : Evidence) :
    documented check_43e1d2b81e64_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_43e1d2b81e64_42.matter = .yes ∧
      e.identified check_43e1d2b81e64_42.basis = .yes ∧ e.fits check_43e1d2b81e64_42.matter check_43e1d2b81e64_42.basis = .yes ∧
      condition check_43e1d2b81e64_42.mode e = true ∧ e.performed check_43e1d2b81e64_42.basis check_43e1d2b81e64_42.action = .yes :=
  documented_iff check_43e1d2b81e64_42 e
example : tests check_43e1d2b81e64_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第八条（节选）　省、市、县人民政府或者体育行政部门按照国家有关规定，对在全民健身事业中做出突出贡献的组织和个人给予表彰和奖励。
转引依据与办理记录
-/
def check_8524f5f043c9_8 : Rule :=
  ⟨"省、市、县人民政府或者体育行政部门", "国家有关规定", "对在全民健身事业中做出突出贡献的组织和个人给予表彰和奖励", .direct⟩
theorem rule_8524f5f043c9_8 (e : Evidence) :
    documented check_8524f5f043c9_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_8524f5f043c9_8.matter = .yes ∧
      e.identified check_8524f5f043c9_8.basis = .yes ∧ e.fits check_8524f5f043c9_8.matter check_8524f5f043c9_8.basis = .yes ∧
      condition check_8524f5f043c9_8.mode e = true ∧ e.performed check_8524f5f043c9_8.basis check_8524f5f043c9_8.action = .yes :=
  documented_iff check_8524f5f043c9_8 e
example : tests check_8524f5f043c9_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
