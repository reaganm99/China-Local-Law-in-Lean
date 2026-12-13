import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十条（节选）　劳动者患病或者非因工负伤治疗期间,在规定的医疗期内,用人单位应当按照不低于劳动合同约定的工资标准
明示依据与义务适用事项
-/
def check_0abbfd823baa_20 : Rule :=
  ⟨"劳动者患病或者非因工负伤治疗期间,在规定的医疗期内,用人单位", "不低于劳动合同约定的工资标准", "应当按照", .direct⟩
theorem rule_0abbfd823baa_20 (e : Evidence) :
    documented check_0abbfd823baa_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_0abbfd823baa_20.matter = .yes ∧
      e.identified check_0abbfd823baa_20.basis = .yes ∧ e.fits check_0abbfd823baa_20.matter check_0abbfd823baa_20.basis = .yes ∧
      condition check_0abbfd823baa_20.mode e = true ∧ e.performed check_0abbfd823baa_20.basis check_0abbfd823baa_20.action = .yes :=
  documented_iff check_0abbfd823baa_20 e
example : tests check_0abbfd823baa_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十三条（节选）　规模化畜禽养殖场、养殖小区、动物屠宰加工场所、动物和动物产品无害化处理场所，应当按照国家规定
明示依据与义务适用事项
-/
def check_6f3bf14badb0_23 : Rule :=
  ⟨"规模化畜禽养殖场、养殖小区、动物屠宰加工场所、动物和动物产品无害化处理场所，", "国家规定", "应当按照", .direct⟩
theorem rule_6f3bf14badb0_23 (e : Evidence) :
    documented check_6f3bf14badb0_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_6f3bf14badb0_23.matter = .yes ∧
      e.identified check_6f3bf14badb0_23.basis = .yes ∧ e.fits check_6f3bf14badb0_23.matter check_6f3bf14badb0_23.basis = .yes ∧
      condition check_6f3bf14badb0_23.mode e = true ∧ e.performed check_6f3bf14badb0_23.basis check_6f3bf14badb0_23.action = .yes :=
  documented_iff check_6f3bf14badb0_23 e
example : tests check_6f3bf14badb0_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第九条（节选）　省住房和城乡建设部门应当根据国家有关规定
明示依据与义务适用事项
-/
def check_0dc05f45e9b9_9 : Rule :=
  ⟨"省住房和城乡建设部门", "国家有关规定", "应当根据", .direct⟩
theorem rule_0dc05f45e9b9_9 (e : Evidence) :
    documented check_0dc05f45e9b9_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_0dc05f45e9b9_9.matter = .yes ∧
      e.identified check_0dc05f45e9b9_9.basis = .yes ∧ e.fits check_0dc05f45e9b9_9.matter check_0dc05f45e9b9_9.basis = .yes ∧
      condition check_0dc05f45e9b9_9.mode e = true ∧ e.performed check_0dc05f45e9b9_9.basis check_0dc05f45e9b9_9.action = .yes :=
  documented_iff check_0dc05f45e9b9_9 e
example : tests check_0dc05f45e9b9_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十五条（节选）　储存、装卸、运输危险货物，应当按照国家有关危险货物运输管理的规定
明示依据与义务适用事项
-/
def check_6a6d80b280cc_35 : Rule :=
  ⟨"储存、装卸、运输危险货物，", "国家有关危险货物运输管理的规定", "应当按照", .direct⟩
theorem rule_6a6d80b280cc_35 (e : Evidence) :
    documented check_6a6d80b280cc_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_6a6d80b280cc_35.matter = .yes ∧
      e.identified check_6a6d80b280cc_35.basis = .yes ∧ e.fits check_6a6d80b280cc_35.matter check_6a6d80b280cc_35.basis = .yes ∧
      condition check_6a6d80b280cc_35.mode e = true ∧ e.performed check_6a6d80b280cc_35.basis check_6a6d80b280cc_35.action = .yes :=
  documented_iff check_6a6d80b280cc_35 e
example : tests check_6a6d80b280cc_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第八条（节选）　生态环境运维机构应当按照法律法规
明示依据与义务适用事项
-/
def check_459b02bc5b9d_8 : Rule :=
  ⟨"生态环境运维机构", "法律法规", "应当按照", .direct⟩
theorem rule_459b02bc5b9d_8 (e : Evidence) :
    documented check_459b02bc5b9d_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_459b02bc5b9d_8.matter = .yes ∧
      e.identified check_459b02bc5b9d_8.basis = .yes ∧ e.fits check_459b02bc5b9d_8.matter check_459b02bc5b9d_8.basis = .yes ∧
      condition check_459b02bc5b9d_8.mode e = true ∧ e.performed check_459b02bc5b9d_8.basis check_459b02bc5b9d_8.action = .yes :=
  documented_iff check_459b02bc5b9d_8 e
example : tests check_459b02bc5b9d_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第二十二条（节选）　畜禽定点屠宰厂（场）应当遵守国家规定
明示的遵守事项与依据
-/
def check_68a00af2e0b4_22 : Rule :=
  ⟨"畜禽定点屠宰厂（场）", "国家规定", "应当遵守", .direct⟩
theorem rule_68a00af2e0b4_22 (e : Evidence) :
    documented check_68a00af2e0b4_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_68a00af2e0b4_22.matter = .yes ∧
      e.identified check_68a00af2e0b4_22.basis = .yes ∧ e.fits check_68a00af2e0b4_22.matter check_68a00af2e0b4_22.basis = .yes ∧
      condition check_68a00af2e0b4_22.mode e = true ∧ e.performed check_68a00af2e0b4_22.basis check_68a00af2e0b4_22.action = .yes :=
  documented_iff check_68a00af2e0b4_22 e
example : tests check_68a00af2e0b4_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第三十六条（节选）　宾馆、洗浴、美容美发等经营场所的经营者应当按照国家卫生标准
明示依据与义务适用事项
-/
def check_cd25b39cb4e5_36 : Rule :=
  ⟨"宾馆、洗浴、美容美发等经营场所的经营者", "国家卫生标准", "应当按照", .direct⟩
theorem rule_cd25b39cb4e5_36 (e : Evidence) :
    documented check_cd25b39cb4e5_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd25b39cb4e5_36.matter = .yes ∧
      e.identified check_cd25b39cb4e5_36.basis = .yes ∧ e.fits check_cd25b39cb4e5_36.matter check_cd25b39cb4e5_36.basis = .yes ∧
      condition check_cd25b39cb4e5_36.mode e = true ∧ e.performed check_cd25b39cb4e5_36.basis check_cd25b39cb4e5_36.action = .yes :=
  documented_iff check_cd25b39cb4e5_36 e
example : tests check_cd25b39cb4e5_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十条（节选）　艾滋病检测单位应当执行国务院卫生和计划生育行政部门规定
明示依据与义务适用事项
-/
def check_cd25b39cb4e5_40 : Rule :=
  ⟨"艾滋病检测单位", "国务院卫生和计划生育行政部门规定", "应当执行", .direct⟩
theorem rule_cd25b39cb4e5_40 (e : Evidence) :
    documented check_cd25b39cb4e5_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_cd25b39cb4e5_40.matter = .yes ∧
      e.identified check_cd25b39cb4e5_40.basis = .yes ∧ e.fits check_cd25b39cb4e5_40.matter check_cd25b39cb4e5_40.basis = .yes ∧
      condition check_cd25b39cb4e5_40.mode e = true ∧ e.performed check_cd25b39cb4e5_40.basis check_cd25b39cb4e5_40.action = .yes :=
  documented_iff check_cd25b39cb4e5_40 e
example : tests check_cd25b39cb4e5_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
