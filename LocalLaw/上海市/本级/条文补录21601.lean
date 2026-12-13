import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第十二条（节选）　本市对在中医药发展中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_081afdb5775d_12 : Rule :=
  ⟨"本市对在中医药发展中做出突出贡献的组织和个人，", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_081afdb5775d_12 (e : Evidence) :
    documented check_081afdb5775d_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_081afdb5775d_12.matter = .yes ∧
      e.identified check_081afdb5775d_12.basis = .yes ∧ e.fits check_081afdb5775d_12.matter check_081afdb5775d_12.basis = .yes ∧
      condition check_081afdb5775d_12.mode e = true ∧ e.performed check_081afdb5775d_12.basis check_081afdb5775d_12.action = .yes :=
  documented_iff check_081afdb5775d_12 e
example : tests check_081afdb5775d_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十条（节选）　医疗救助基金通过一般公共预算收入、福利彩票公益收入、社会捐赠等多渠道筹资，按照专款专用、收支平衡的原则进行管理和使用。
明确转引的办理依据及事项
-/
def check_ce5b2d44e722_30 : Rule :=
  ⟨"医疗救助基金通过一般公共预算收入、福利彩票公益收入、社会捐赠等多渠道筹资，", "专款专用、收支平衡的原则", "进行管理和使用", .direct⟩
theorem rule_ce5b2d44e722_30 (e : Evidence) :
    documented check_ce5b2d44e722_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce5b2d44e722_30.matter = .yes ∧
      e.identified check_ce5b2d44e722_30.basis = .yes ∧ e.fits check_ce5b2d44e722_30.matter check_ce5b2d44e722_30.basis = .yes ∧
      condition check_ce5b2d44e722_30.mode e = true ∧ e.performed check_ce5b2d44e722_30.basis check_ce5b2d44e722_30.action = .yes :=
  documented_iff check_ce5b2d44e722_30 e
example : tests check_ce5b2d44e722_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十七条（节选）　医疗保障经办机构对定点医药机构涉及医疗保障基金使用的相关工作人员违反服务协议、违背服务承诺的行为，按照国家和本市规定实施记分管理。
明确转引的办理依据及事项
-/
def check_ce5b2d44e722_57 : Rule :=
  ⟨"医疗保障经办机构对定点医药机构涉及医疗保障基金使用的相关工作人员违反服务协议、违背服务承诺的行为，", "国家和本市规定", "实施记分管理", .direct⟩
theorem rule_ce5b2d44e722_57 (e : Evidence) :
    documented check_ce5b2d44e722_57 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce5b2d44e722_57.matter = .yes ∧
      e.identified check_ce5b2d44e722_57.basis = .yes ∧ e.fits check_ce5b2d44e722_57.matter check_ce5b2d44e722_57.basis = .yes ∧
      condition check_ce5b2d44e722_57.mode e = true ∧ e.performed check_ce5b2d44e722_57.basis check_ce5b2d44e722_57.action = .yes :=
  documented_iff check_ce5b2d44e722_57 e
example : tests check_ce5b2d44e722_57 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十七条（节选）　婚前医学检查的具体项目，按照国务院卫生行政部门的规定执行。
明确转引的办理依据及事项
-/
def check_014077948906_17 : Rule :=
  ⟨"婚前医学检查的具体项目，", "国务院卫生行政部门的规定", "执行", .direct⟩
theorem rule_014077948906_17 (e : Evidence) :
    documented check_014077948906_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_014077948906_17.matter = .yes ∧
      e.identified check_014077948906_17.basis = .yes ∧ e.fits check_014077948906_17.matter check_014077948906_17.basis = .yes ∧
      condition check_014077948906_17.mode e = true ∧ e.performed check_014077948906_17.basis check_014077948906_17.action = .yes :=
  documented_iff check_014077948906_17 e
example : tests check_014077948906_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第二十八条（节选）　开发区对外国领事机构及有关国际组织提供用地用房，另按中华人民共和国外交部和上海市人民政府外事办公室的有关规定办理。
明确转引的办理依据及事项
-/
def check_7e9c7fa3b794_28 : Rule :=
  ⟨"开发区对外国领事机构及有关国际组织提供用地用房，另", "中华人民共和国外交部和上海市人民政府外事办公室的有关规定", "办理", .direct⟩
theorem rule_7e9c7fa3b794_28 (e : Evidence) :
    documented check_7e9c7fa3b794_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_7e9c7fa3b794_28.matter = .yes ∧
      e.identified check_7e9c7fa3b794_28.basis = .yes ∧ e.fits check_7e9c7fa3b794_28.matter check_7e9c7fa3b794_28.basis = .yes ∧
      condition check_7e9c7fa3b794_28.mode e = true ∧ e.performed check_7e9c7fa3b794_28.basis check_7e9c7fa3b794_28.action = .yes :=
  documented_iff check_7e9c7fa3b794_28 e
example : tests check_7e9c7fa3b794_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第九条（节选）　本市对预防未成年人犯罪工作有显著成绩的组织和个人，按照国家和本市有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_861079669184_9 : Rule :=
  ⟨"本市对预防未成年人犯罪工作有显著成绩的组织和个人，", "国家和本市有关规定", "给予表彰和奖励", .direct⟩
theorem rule_861079669184_9 (e : Evidence) :
    documented check_861079669184_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_861079669184_9.matter = .yes ∧
      e.identified check_861079669184_9.basis = .yes ∧ e.fits check_861079669184_9.matter check_861079669184_9.basis = .yes ∧
      condition check_861079669184_9.mode e = true ∧ e.performed check_861079669184_9.basis check_861079669184_9.action = .yes :=
  documented_iff check_861079669184_9 e
example : tests check_861079669184_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十八条（节选）　负面清单以外的领域，按照境内外服务及服务提供者待遇一致原则实施管理。
明确转引的办理依据及事项
-/
def check_61edc11408c6_18 : Rule :=
  ⟨"负面清单以外的领域，", "境内外服务及服务提供者待遇一致原则", "实施管理", .direct⟩
theorem rule_61edc11408c6_18 (e : Evidence) :
    documented check_61edc11408c6_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_61edc11408c6_18.matter = .yes ∧
      e.identified check_61edc11408c6_18.basis = .yes ∧ e.fits check_61edc11408c6_18.matter check_61edc11408c6_18.basis = .yes ∧
      condition check_61edc11408c6_18.mode e = true ∧ e.performed check_61edc11408c6_18.basis check_61edc11408c6_18.action = .yes :=
  documented_iff check_61edc11408c6_18 e
example : tests check_61edc11408c6_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
