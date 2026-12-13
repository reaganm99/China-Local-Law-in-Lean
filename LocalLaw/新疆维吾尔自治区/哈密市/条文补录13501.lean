import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十六条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_cf8fad24ff9a_36 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_cf8fad24ff9a_36 (e : Evidence) :
    documented check_cf8fad24ff9a_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf8fad24ff9a_36.matter = .yes ∧
      e.identified check_cf8fad24ff9a_36.basis = .yes ∧ e.fits check_cf8fad24ff9a_36.matter check_cf8fad24ff9a_36.basis = .yes ∧
      condition check_cf8fad24ff9a_36.mode e = true ∧ e.performed check_cf8fad24ff9a_36.basis check_cf8fad24ff9a_36.action = .yes :=
  documented_iff check_cf8fad24ff9a_36 e
example : tests check_cf8fad24ff9a_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《哈密市戈壁生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
原文节选
第二十一条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_5fe796f193c5_21 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_5fe796f193c5_21 (e : Evidence) :
    documented check_5fe796f193c5_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_5fe796f193c5_21.matter = .yes ∧
      e.identified check_5fe796f193c5_21.basis = .yes ∧ e.fits check_5fe796f193c5_21.matter check_5fe796f193c5_21.basis = .yes ∧
      condition check_5fe796f193c5_21.mode e = true ∧ e.performed check_5fe796f193c5_21.basis check_5fe796f193c5_21.action = .yes :=
  documented_iff check_5fe796f193c5_21 e
example : tests check_5fe796f193c5_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《哈密市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6
原文节选
第十八条（节选）　违反本规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_e9ba955037ec_18 : Rule :=
  ⟨"违反本规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_e9ba955037ec_18 (e : Evidence) :
    documented check_e9ba955037ec_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_e9ba955037ec_18.matter = .yes ∧
      e.identified check_e9ba955037ec_18.basis = .yes ∧ e.fits check_e9ba955037ec_18.matter check_e9ba955037ec_18.basis = .yes ∧
      condition check_e9ba955037ec_18.mode e = true ∧ e.performed check_e9ba955037ec_18.basis check_e9ba955037ec_18.action = .yes :=
  documented_iff check_e9ba955037ec_18 e
example : tests check_e9ba955037ec_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第三十二条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规执行。
转引依据与办理记录
-/
def check_b0f68332bc60_32 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规", "执行", .direct⟩
theorem rule_b0f68332bc60_32 (e : Evidence) :
    documented check_b0f68332bc60_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_b0f68332bc60_32.matter = .yes ∧
      e.identified check_b0f68332bc60_32.basis = .yes ∧ e.fits check_b0f68332bc60_32.matter check_b0f68332bc60_32.basis = .yes ∧
      condition check_b0f68332bc60_32.mode e = true ∧ e.performed check_b0f68332bc60_32.basis check_b0f68332bc60_32.action = .yes :=
  documented_iff check_b0f68332bc60_32 e
example : tests check_b0f68332bc60_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《哈密河国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92
原文节选
第二十二条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_593cb5228a2f_22 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律法规", "执行", .direct⟩
theorem rule_593cb5228a2f_22 (e : Evidence) :
    documented check_593cb5228a2f_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_593cb5228a2f_22.matter = .yes ∧
      e.identified check_593cb5228a2f_22.basis = .yes ∧ e.fits check_593cb5228a2f_22.matter check_593cb5228a2f_22.basis = .yes ∧
      condition check_593cb5228a2f_22.mode e = true ∧ e.performed check_593cb5228a2f_22.basis check_593cb5228a2f_22.action = .yes :=
  documented_iff check_593cb5228a2f_22 e
example : tests check_593cb5228a2f_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
