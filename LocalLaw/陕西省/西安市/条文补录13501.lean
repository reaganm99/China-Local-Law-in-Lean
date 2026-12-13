import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第三十条（节选）　本市其他古城墙的保护和管理活动由其主管部门参照本条例执行。
参照依据与可比性记录
-/
def check_277ff1d04d15_30 : Rule :=
  ⟨"本市其他古城墙的保护和管理活动由其主管部门", "本条例", "执行", .reference⟩
theorem rule_277ff1d04d15_30 (e : Evidence) :
    documented check_277ff1d04d15_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_277ff1d04d15_30.matter = .yes ∧
      e.identified check_277ff1d04d15_30.basis = .yes ∧ e.fits check_277ff1d04d15_30.matter check_277ff1d04d15_30.basis = .yes ∧
      condition check_277ff1d04d15_30.mode e = true ∧ e.performed check_277ff1d04d15_30.basis check_277ff1d04d15_30.action = .yes :=
  documented_iff check_277ff1d04d15_30 e
example : tests check_277ff1d04d15_30 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十八条（节选）　职工月平均工资应按照国家统计局规定列入工资总额统计的项目计算。
转引依据与办理记录
-/
def check_aa3fb0c3dd9d_18 : Rule :=
  ⟨"职工月平均工资应", "国家统计局规定", "列入工资总额统计的项目计算", .direct⟩
theorem rule_aa3fb0c3dd9d_18 (e : Evidence) :
    documented check_aa3fb0c3dd9d_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa3fb0c3dd9d_18.matter = .yes ∧
      e.identified check_aa3fb0c3dd9d_18.basis = .yes ∧ e.fits check_aa3fb0c3dd9d_18.matter check_aa3fb0c3dd9d_18.basis = .yes ∧
      condition check_aa3fb0c3dd9d_18.mode e = true ∧ e.performed check_aa3fb0c3dd9d_18.basis check_aa3fb0c3dd9d_18.action = .yes :=
  documented_iff check_aa3fb0c3dd9d_18 e
example : tests check_aa3fb0c3dd9d_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十六条（节选）　列入常务委员会会议议程的法规解释草案，经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
转引依据与办理记录
-/
def check_3c64ec771c33_56 : Rule :=
  ⟨"列入常务委员会会议议程的法规解释草案，经常务委员会会议审议，由法制委员会", "常务委员会组成人员的审议意见", "进行审议、修改，提出法规解释草案表决稿", .direct⟩
theorem rule_3c64ec771c33_56 (e : Evidence) :
    documented check_3c64ec771c33_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c64ec771c33_56.matter = .yes ∧
      e.identified check_3c64ec771c33_56.basis = .yes ∧ e.fits check_3c64ec771c33_56.matter check_3c64ec771c33_56.basis = .yes ∧
      condition check_3c64ec771c33_56.mode e = true ∧ e.performed check_3c64ec771c33_56.basis check_3c64ec771c33_56.action = .yes :=
  documented_iff check_3c64ec771c33_56 e
example : tests check_3c64ec771c33_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第三十四条（节选）　企业工会经费按照中华全国总工会规定的经费管理办法使用，并接受本级工会经费审查委员会和上级工会的监督。
转引依据与办理记录
-/
def check_8c883f548e4a_34 : Rule :=
  ⟨"企业工会经费", "中华全国总工会规定的经费管理办法", "使用，并接受本级工会经费审查委员会和上级工会的监督", .direct⟩
theorem rule_8c883f548e4a_34 (e : Evidence) :
    documented check_8c883f548e4a_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_8c883f548e4a_34.matter = .yes ∧
      e.identified check_8c883f548e4a_34.basis = .yes ∧ e.fits check_8c883f548e4a_34.matter check_8c883f548e4a_34.basis = .yes ∧
      condition check_8c883f548e4a_34.mode e = true ∧ e.performed check_8c883f548e4a_34.basis check_8c883f548e4a_34.action = .yes :=
  documented_iff check_8c883f548e4a_34 e
example : tests check_8c883f548e4a_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十八条（节选）　市人民政府根据本条例制定有关具体管理规定。
转引依据与办理记录
-/
def check_55d766e71e23_28 : Rule :=
  ⟨"市人民政府", "本条例", "制定有关具体管理规定", .direct⟩
theorem rule_55d766e71e23_28 (e : Evidence) :
    documented check_55d766e71e23_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_55d766e71e23_28.matter = .yes ∧
      e.identified check_55d766e71e23_28.basis = .yes ∧ e.fits check_55d766e71e23_28.matter check_55d766e71e23_28.basis = .yes ∧
      condition check_55d766e71e23_28.mode e = true ∧ e.performed check_55d766e71e23_28.basis check_55d766e71e23_28.action = .yes :=
  documented_iff check_55d766e71e23_28 e
example : tests check_55d766e71e23_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三十五条（节选）　对违反计划生育法律、法规生育子女的流动人口社会抚养费的征收，按照国务院《社会抚养费征收管理办法》及有关规定执行。
转引依据与办理记录
-/
def check_4c967de3368c_35 : Rule :=
  ⟨"对违反计划生育法律、法规生育子女的流动人口社会抚养费的征收，", "国务院《社会抚养费征收管理办法》及有关规定", "执行", .direct⟩
theorem rule_4c967de3368c_35 (e : Evidence) :
    documented check_4c967de3368c_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_4c967de3368c_35.matter = .yes ∧
      e.identified check_4c967de3368c_35.basis = .yes ∧ e.fits check_4c967de3368c_35.matter check_4c967de3368c_35.basis = .yes ∧
      condition check_4c967de3368c_35.mode e = true ∧ e.performed check_4c967de3368c_35.basis check_4c967de3368c_35.action = .yes :=
  documented_iff check_4c967de3368c_35 e
example : tests check_4c967de3368c_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市灞河重点区域风貌管控条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
原文节选
第十四条（节选）　灞河重点区域内建筑色彩实行分区、分类管控，具体管控要求按照《西安浐灞生态区、国际港务区色彩详细规划》执行。
转引依据与办理记录
-/
def check_fb8aa0af7602_14 : Rule :=
  ⟨"灞河重点区域内建筑色彩实行分区、分类管控，具体管控要求", "《西安浐灞生态区、国际港务区色彩详细规划》", "执行", .direct⟩
theorem rule_fb8aa0af7602_14 (e : Evidence) :
    documented check_fb8aa0af7602_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_fb8aa0af7602_14.matter = .yes ∧
      e.identified check_fb8aa0af7602_14.basis = .yes ∧ e.fits check_fb8aa0af7602_14.matter check_fb8aa0af7602_14.basis = .yes ∧
      condition check_fb8aa0af7602_14.mode e = true ∧ e.performed check_fb8aa0af7602_14.basis check_fb8aa0af7602_14.action = .yes :=
  documented_iff check_fb8aa0af7602_14 e
example : tests check_fb8aa0af7602_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
