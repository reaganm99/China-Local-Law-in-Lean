import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十八条（节选）　人工影响天气作业应当严格按照国务院气象主管机构规定
明示依据与义务适用事项
-/
def check_f6cb13ad1e55_18 : Rule :=
  ⟨"人工影响天气作业", "国务院气象主管机构规定", "应当严格按照", .direct⟩
theorem rule_f6cb13ad1e55_18 (e : Evidence) :
    documented check_f6cb13ad1e55_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_f6cb13ad1e55_18.matter = .yes ∧
      e.identified check_f6cb13ad1e55_18.basis = .yes ∧ e.fits check_f6cb13ad1e55_18.matter check_f6cb13ad1e55_18.basis = .yes ∧
      condition check_f6cb13ad1e55_18.mode e = true ∧ e.performed check_f6cb13ad1e55_18.basis check_f6cb13ad1e55_18.action = .yes :=
  documented_iff check_f6cb13ad1e55_18 e
example : tests check_f6cb13ad1e55_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十条（节选）　单位和个人燃放烟花爆竹，应当遵守国家和本市的有关规定
明示的遵守事项与依据
-/
def check_9a0d228dba15_60 : Rule :=
  ⟨"单位和个人燃放烟花爆竹，", "国家和本市的有关规定", "应当遵守", .direct⟩
theorem rule_9a0d228dba15_60 (e : Evidence) :
    documented check_9a0d228dba15_60 e = true ↔ e.sameVersion = true ∧ e.inScope check_9a0d228dba15_60.matter = .yes ∧
      e.identified check_9a0d228dba15_60.basis = .yes ∧ e.fits check_9a0d228dba15_60.matter check_9a0d228dba15_60.basis = .yes ∧
      condition check_9a0d228dba15_60.mode e = true ∧ e.performed check_9a0d228dba15_60.basis check_9a0d228dba15_60.action = .yes :=
  documented_iff check_9a0d228dba15_60 e
example : tests check_9a0d228dba15_60 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第五十六条（节选）　应急管理、市场监管、公安等部门应当根据各自职责
明示依据与义务适用事项
-/
def check_28bde0b0a6f8_56 : Rule :=
  ⟨"应急管理、市场监管、公安等部门", "各自职责", "应当根据", .direct⟩
theorem rule_28bde0b0a6f8_56 (e : Evidence) :
    documented check_28bde0b0a6f8_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_28bde0b0a6f8_56.matter = .yes ∧
      e.identified check_28bde0b0a6f8_56.basis = .yes ∧ e.fits check_28bde0b0a6f8_56.matter check_28bde0b0a6f8_56.basis = .yes ∧
      condition check_28bde0b0a6f8_56.mode e = true ∧ e.performed check_28bde0b0a6f8_56.basis check_28bde0b0a6f8_56.action = .yes :=
  documented_iff check_28bde0b0a6f8_56 e
example : tests check_28bde0b0a6f8_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第十六条（节选）　实施人工影响天气作业，应当严格遵守国家规定
明示的遵守事项与依据
-/
def check_791c271d9640_16 : Rule :=
  ⟨"实施人工影响天气作业，", "国家规定", "应当严格遵守", .direct⟩
theorem rule_791c271d9640_16 (e : Evidence) :
    documented check_791c271d9640_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_791c271d9640_16.matter = .yes ∧
      e.identified check_791c271d9640_16.basis = .yes ∧ e.fits check_791c271d9640_16.matter check_791c271d9640_16.basis = .yes ∧
      condition check_791c271d9640_16.mode e = true ∧ e.performed check_791c271d9640_16.basis check_791c271d9640_16.action = .yes :=
  documented_iff check_791c271d9640_16 e
example : tests check_791c271d9640_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第九条（节选）　向市畜牧兽医行政主管部门申请种畜禽生产经营许可，应当符合法律、行政法规
明确适用的标准或规范
-/
def check_51f6bbf57ecc_9 : Rule :=
  ⟨"向市畜牧兽医行政主管部门申请种畜禽生产经营许可，", "法律、行政法规", "应当符合", .direct⟩
theorem rule_51f6bbf57ecc_9 (e : Evidence) :
    documented check_51f6bbf57ecc_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_51f6bbf57ecc_9.matter = .yes ∧
      e.identified check_51f6bbf57ecc_9.basis = .yes ∧ e.fits check_51f6bbf57ecc_9.matter check_51f6bbf57ecc_9.basis = .yes ∧
      condition check_51f6bbf57ecc_9.mode e = true ∧ e.performed check_51f6bbf57ecc_9.basis check_51f6bbf57ecc_9.action = .yes :=
  documented_iff check_51f6bbf57ecc_9 e
example : tests check_51f6bbf57ecc_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十五条（节选）　农业农村、规划资源、城市管理等相关部门应当按照职责分工
明示依据与义务适用事项
-/
def check_61ba3e15cbbf_15 : Rule :=
  ⟨"农业农村、规划资源、城市管理等相关部门", "职责分工", "应当按照", .direct⟩
theorem rule_61ba3e15cbbf_15 (e : Evidence) :
    documented check_61ba3e15cbbf_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_61ba3e15cbbf_15.matter = .yes ∧
      e.identified check_61ba3e15cbbf_15.basis = .yes ∧ e.fits check_61ba3e15cbbf_15.matter check_61ba3e15cbbf_15.basis = .yes ∧
      condition check_61ba3e15cbbf_15.mode e = true ∧ e.performed check_61ba3e15cbbf_15.basis check_61ba3e15cbbf_15.action = .yes :=
  documented_iff check_61ba3e15cbbf_15 e
example : tests check_61ba3e15cbbf_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十条（节选）　轨道交通车辆、通信、信号、供电、机电、自动售检票、站台门等设施设备和综合监控系统应当符合国家规定
明确适用的标准或规范
-/
def check_c1d7edb43805_10 : Rule :=
  ⟨"轨道交通车辆、通信、信号、供电、机电、自动售检票、站台门等设施设备和综合监控系统", "国家规定", "应当符合", .direct⟩
theorem rule_c1d7edb43805_10 (e : Evidence) :
    documented check_c1d7edb43805_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_c1d7edb43805_10.matter = .yes ∧
      e.identified check_c1d7edb43805_10.basis = .yes ∧ e.fits check_c1d7edb43805_10.matter check_c1d7edb43805_10.basis = .yes ∧
      condition check_c1d7edb43805_10.mode e = true ∧ e.performed check_c1d7edb43805_10.basis check_c1d7edb43805_10.action = .yes :=
  documented_iff check_c1d7edb43805_10 e
example : tests check_c1d7edb43805_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
