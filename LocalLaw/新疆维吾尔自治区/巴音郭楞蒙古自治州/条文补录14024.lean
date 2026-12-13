import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2
原文节选
第三十四条（节选）　违反本条例规定应当承担法律责任的其他行为，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_07393a494025_34 : Rule :=
  ⟨"违反本条例规定应当承担法律责任的其他行为，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_07393a494025_34 (e : Evidence) :
    documented check_07393a494025_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_07393a494025_34.matter = .yes ∧
      e.identified check_07393a494025_34.basis = .yes ∧ e.fits check_07393a494025_34.matter check_07393a494025_34.basis = .yes ∧
      condition check_07393a494025_34.mode e = true ∧ e.performed check_07393a494025_34.basis check_07393a494025_34.action = .yes :=
  documented_iff check_07393a494025_34 e
example : tests check_07393a494025_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第十二条（节选）　配套建设的燃气设施工程应当与建设项目主体工程同步设计、同步施工、同步竣工验收，工程费用按照相关规定执行。
转引依据与办理记录
-/
def check_c0fb7ef6d5ce_12 : Rule :=
  ⟨"配套建设的燃气设施工程应当与建设项目主体工程同步设计、同步施工、同步竣工验收，工程费用", "相关规定", "执行", .direct⟩
theorem rule_c0fb7ef6d5ce_12 (e : Evidence) :
    documented check_c0fb7ef6d5ce_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_c0fb7ef6d5ce_12.matter = .yes ∧
      e.identified check_c0fb7ef6d5ce_12.basis = .yes ∧ e.fits check_c0fb7ef6d5ce_12.matter check_c0fb7ef6d5ce_12.basis = .yes ∧
      condition check_c0fb7ef6d5ce_12.mode e = true ∧ e.performed check_c0fb7ef6d5ce_12.basis check_c0fb7ef6d5ce_12.action = .yes :=
  documented_iff check_c0fb7ef6d5ce_12 e
example : tests check_c0fb7ef6d5ce_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十条（节选）　安装、改装、拆除户内燃气设施的，应当按照国家、自治区有关工程建设标准实施。
转引依据与办理记录
-/
def check_c0fb7ef6d5ce_30 : Rule :=
  ⟨"安装、改装、拆除户内燃气设施的，应当", "国家、自治区有关工程建设标准", "实施", .direct⟩
theorem rule_c0fb7ef6d5ce_30 (e : Evidence) :
    documented check_c0fb7ef6d5ce_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_c0fb7ef6d5ce_30.matter = .yes ∧
      e.identified check_c0fb7ef6d5ce_30.basis = .yes ∧ e.fits check_c0fb7ef6d5ce_30.matter check_c0fb7ef6d5ce_30.basis = .yes ∧
      condition check_c0fb7ef6d5ce_30.mode e = true ∧ e.performed check_c0fb7ef6d5ce_30.basis check_c0fb7ef6d5ce_30.action = .yes :=
  documented_iff check_c0fb7ef6d5ce_30 e
example : tests check_c0fb7ef6d5ce_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三十一条（节选）　专项维修资金的交存、续交、使用、管理，按照国家和自治区有关规定执行。
转引依据与办理记录
-/
def check_7544b42e8e33_31 : Rule :=
  ⟨"专项维修资金的交存、续交、使用、管理，", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_7544b42e8e33_31 (e : Evidence) :
    documented check_7544b42e8e33_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_7544b42e8e33_31.matter = .yes ∧
      e.identified check_7544b42e8e33_31.basis = .yes ∧ e.fits check_7544b42e8e33_31.matter check_7544b42e8e33_31.basis = .yes ∧
      condition check_7544b42e8e33_31.mode e = true ∧ e.performed check_7544b42e8e33_31.basis check_7544b42e8e33_31.action = .yes :=
  documented_iff check_7544b42e8e33_31 e
example : tests check_7544b42e8e33_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第三条（节选）　流域内涉及自然保护区、湿地、草原、饮用水源等保护和管理的，依照国家有关法律、法规执行。
转引依据与办理记录
-/
def check_573fad5025a7_3 : Rule :=
  ⟨"流域内涉及自然保护区、湿地、草原、饮用水源等保护和管理的，", "国家有关法律、法规", "执行", .direct⟩
theorem rule_573fad5025a7_3 (e : Evidence) :
    documented check_573fad5025a7_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_573fad5025a7_3.matter = .yes ∧
      e.identified check_573fad5025a7_3.basis = .yes ∧ e.fits check_573fad5025a7_3.matter check_573fad5025a7_3.basis = .yes ∧
      condition check_573fad5025a7_3.mode e = true ∧ e.performed check_573fad5025a7_3.basis check_573fad5025a7_3.action = .yes :=
  documented_iff check_573fad5025a7_3 e
example : tests check_573fad5025a7_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十八条（节选）　流域内新建、扩建、改建项目，必须遵守建设项目环境保护管理的法律、法规及流域生态环境保护规划，编制建设项目环境影响报告书（表），按照规定程序报经生态环境保护行政主管部门批准。
转引依据与办理记录
-/
def check_573fad5025a7_28 : Rule :=
  ⟨"流域内新建、扩建、改建项目，必须遵守建设项目环境保护管理的法律、法规及流域生态环境保护规划，编制建设项目环境影响报告书（表），", "规定程序", "报经生态环境保护行政主管部门批准", .direct⟩
theorem rule_573fad5025a7_28 (e : Evidence) :
    documented check_573fad5025a7_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_573fad5025a7_28.matter = .yes ∧
      e.identified check_573fad5025a7_28.basis = .yes ∧ e.fits check_573fad5025a7_28.matter check_573fad5025a7_28.basis = .yes ∧
      condition check_573fad5025a7_28.mode e = true ∧ e.performed check_573fad5025a7_28.basis check_573fad5025a7_28.action = .yes :=
  documented_iff check_573fad5025a7_28 e
example : tests check_573fad5025a7_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
