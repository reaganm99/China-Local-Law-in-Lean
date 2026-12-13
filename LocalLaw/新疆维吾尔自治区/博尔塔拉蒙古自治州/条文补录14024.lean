import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第二十三条（节选）　常务委员会审议、决定人事任免案、撤职案和辞职请求，依照自治州人民代表大会常务委员会人事任免办法办理。
转引依据与办理记录
-/
def check_f49b044c4245_23 : Rule :=
  ⟨"常务委员会审议、决定人事任免案、撤职案和辞职请求，", "自治州人民代表大会常务委员会人事任免办法", "办理", .direct⟩
theorem rule_f49b044c4245_23 (e : Evidence) :
    documented check_f49b044c4245_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_f49b044c4245_23.matter = .yes ∧
      e.identified check_f49b044c4245_23.basis = .yes ∧ e.fits check_f49b044c4245_23.matter check_f49b044c4245_23.basis = .yes ∧
      condition check_f49b044c4245_23.mode e = true ∧ e.performed check_f49b044c4245_23.basis check_f49b044c4245_23.action = .yes :=
  documented_iff check_f49b044c4245_23 e
example : tests check_f49b044c4245_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十五条（节选）　县（市）人民政府提出饮用水水源保护区和准保护区的划定方案，科学划定一级保护区、二级保护区，按照规定程序报经自治区人民政府批准后组织实施，并向社会公布。
转引依据与办理记录
-/
def check_eb6ce32262eb_25 : Rule :=
  ⟨"县（市）人民政府提出饮用水水源保护区和准保护区的划定方案，科学划定一级保护区、二级保护区，", "规定程序", "报经自治区人民政府批准后组织实施，并向社会公布", .direct⟩
theorem rule_eb6ce32262eb_25 (e : Evidence) :
    documented check_eb6ce32262eb_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb6ce32262eb_25.matter = .yes ∧
      e.identified check_eb6ce32262eb_25.basis = .yes ∧ e.fits check_eb6ce32262eb_25.matter check_eb6ce32262eb_25.basis = .yes ∧
      condition check_eb6ce32262eb_25.mode e = true ∧ e.performed check_eb6ce32262eb_25.basis check_eb6ce32262eb_25.action = .yes :=
  documented_iff check_eb6ce32262eb_25 e
example : tests check_eb6ce32262eb_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第二十九条（节选）　自治州和有关县（市）人民政府农业农村、市场监督管理等部门应当依法建立精河枸杞产品质量安全追溯体系，指导生产经营主体按照有关规定将产品质量安全相关信息录入国家农产品质量安全追溯管理信息平台，实现种植、加工、贮存、运输、销售全产业链信息可追溯。
转引依据与办理记录
-/
def check_f9c3cbbd5bd4_29 : Rule :=
  ⟨"自治州和有关县（市）人民政府农业农村、市场监督管理等部门应当依法建立精河枸杞产品质量安全追溯体系，指导生产经营主体", "有关规定", "将产品质量安全相关信息录入国家农产品质量安全追溯管理信息平台，实现种植、加工、贮存、运输、销售全产业链信息可追溯", .direct⟩
theorem rule_f9c3cbbd5bd4_29 (e : Evidence) :
    documented check_f9c3cbbd5bd4_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9c3cbbd5bd4_29.matter = .yes ∧
      e.identified check_f9c3cbbd5bd4_29.basis = .yes ∧ e.fits check_f9c3cbbd5bd4_29.matter check_f9c3cbbd5bd4_29.basis = .yes ∧
      condition check_f9c3cbbd5bd4_29.mode e = true ∧ e.performed check_f9c3cbbd5bd4_29.basis check_f9c3cbbd5bd4_29.action = .yes :=
  documented_iff check_f9c3cbbd5bd4_29 e
example : tests check_f9c3cbbd5bd4_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第三十七条（节选）　获准使用精河枸杞地理标志专用标志的生产经营主体，应当严格按照相关标准、管理规范和使用管理规则等的要求进行生产、加工，保证产品质量。
转引依据与办理记录
-/
def check_f9c3cbbd5bd4_37 : Rule :=
  ⟨"获准使用精河枸杞地理标志专用标志的生产经营主体，应当严格", "相关标准、管理规范和使用管理规则等的要求", "进行生产、加工，保证产品质量", .direct⟩
theorem rule_f9c3cbbd5bd4_37 (e : Evidence) :
    documented check_f9c3cbbd5bd4_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9c3cbbd5bd4_37.matter = .yes ∧
      e.identified check_f9c3cbbd5bd4_37.basis = .yes ∧ e.fits check_f9c3cbbd5bd4_37.matter check_f9c3cbbd5bd4_37.basis = .yes ∧
      condition check_f9c3cbbd5bd4_37.mode e = true ∧ e.performed check_f9c3cbbd5bd4_37.basis check_f9c3cbbd5bd4_37.action = .yes :=
  documented_iff check_f9c3cbbd5bd4_37 e
example : tests check_f9c3cbbd5bd4_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第十六条（节选）　古城遗址考古工作，应当依法履行报批手续，由具有资质的考古发掘单位按照国家有关考古规定实施。
转引依据与办理记录
-/
def check_3c7bcf4807aa_16 : Rule :=
  ⟨"古城遗址考古工作，应当依法履行报批手续，由具有资质的考古发掘单位", "国家有关考古规定", "实施", .direct⟩
theorem rule_3c7bcf4807aa_16 (e : Evidence) :
    documented check_3c7bcf4807aa_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c7bcf4807aa_16.matter = .yes ∧
      e.identified check_3c7bcf4807aa_16.basis = .yes ∧ e.fits check_3c7bcf4807aa_16.matter check_3c7bcf4807aa_16.basis = .yes ∧
      condition check_3c7bcf4807aa_16.mode e = true ∧ e.performed check_3c7bcf4807aa_16.basis check_3c7bcf4807aa_16.action = .yes :=
  documented_iff check_3c7bcf4807aa_16 e
example : tests check_3c7bcf4807aa_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第三十条（节选）　违反本条例规定，应当承担法律责任的其他行为，依照有关法律、法规规定执行。
转引依据与办理记录
-/
def check_3c7bcf4807aa_30 : Rule :=
  ⟨"违反本条例规定，应当承担法律责任的其他行为，", "有关法律、法规规定", "执行", .direct⟩
theorem rule_3c7bcf4807aa_30 (e : Evidence) :
    documented check_3c7bcf4807aa_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c7bcf4807aa_30.matter = .yes ∧
      e.identified check_3c7bcf4807aa_30.basis = .yes ∧ e.fits check_3c7bcf4807aa_30.matter check_3c7bcf4807aa_30.basis = .yes ∧
      condition check_3c7bcf4807aa_30.mode e = true ∧ e.performed check_3c7bcf4807aa_30.basis check_3c7bcf4807aa_30.action = .yes :=
  documented_iff check_3c7bcf4807aa_30 e
example : tests check_3c7bcf4807aa_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第六条（节选）　中央、自治区下达综保区的转移支付资金，以及自治州级财政下达的资金，由管委会按照有关规定执行，用于综保区的建设发展。
转引依据与办理记录
-/
def check_f42c88df1007_6 : Rule :=
  ⟨"中央、自治区下达综保区的转移支付资金，以及自治州级财政下达的资金，由管委会", "有关规定", "执行，用于综保区的建设发展", .direct⟩
theorem rule_f42c88df1007_6 (e : Evidence) :
    documented check_f42c88df1007_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_f42c88df1007_6.matter = .yes ∧
      e.identified check_f42c88df1007_6.basis = .yes ∧ e.fits check_f42c88df1007_6.matter check_f42c88df1007_6.basis = .yes ∧
      condition check_f42c88df1007_6.mode e = true ∧ e.performed check_f42c88df1007_6.basis check_f42c88df1007_6.action = .yes :=
  documented_iff check_f42c88df1007_6 e
example : tests check_f42c88df1007_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二十六条（节选）　自治州人民政府及其有关部门应当按照国家有关规定，依法及时公布、公示和共享市场主体的社会信用信息，并纳入自治州社会信用信息平台，实行守信联合激励和失信联合惩戒。
转引依据与办理记录
-/
def check_f42c88df1007_26 : Rule :=
  ⟨"自治州人民政府及其有关部门应当", "国家有关规定", "依法及时公布、公示和共享市场主体的社会信用信息，并纳入自治州社会信用信息平台，实行守信联合激励和失信联合惩戒", .direct⟩
theorem rule_f42c88df1007_26 (e : Evidence) :
    documented check_f42c88df1007_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_f42c88df1007_26.matter = .yes ∧
      e.identified check_f42c88df1007_26.basis = .yes ∧ e.fits check_f42c88df1007_26.matter check_f42c88df1007_26.basis = .yes ∧
      condition check_f42c88df1007_26.mode e = true ∧ e.performed check_f42c88df1007_26.basis check_f42c88df1007_26.action = .yes :=
  documented_iff check_f42c88df1007_26 e
example : tests check_f42c88df1007_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
