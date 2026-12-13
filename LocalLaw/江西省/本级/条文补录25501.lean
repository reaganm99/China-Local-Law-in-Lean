import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第七条（节选）　负责公路建设、养护、管理的单位应当按照国务院交通运输主管部门规定
明示依据与义务适用事项
-/
def check_ce5dd1c93fb7_7 : Rule :=
  ⟨"负责公路建设、养护、管理的单位", "国务院交通运输主管部门规定", "应当按照", .direct⟩
theorem rule_ce5dd1c93fb7_7 (e : Evidence) :
    documented check_ce5dd1c93fb7_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce5dd1c93fb7_7.matter = .yes ∧
      e.identified check_ce5dd1c93fb7_7.basis = .yes ∧ e.fits check_ce5dd1c93fb7_7.matter check_ce5dd1c93fb7_7.basis = .yes ∧
      condition check_ce5dd1c93fb7_7.mode e = true ∧ e.performed check_ce5dd1c93fb7_7.basis check_ce5dd1c93fb7_7.action = .yes :=
  documented_iff check_ce5dd1c93fb7_7 e
example : tests check_ce5dd1c93fb7_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第七条（节选）　从事动物饲养、屠宰、经营、隔离、运输、诊疗、无害化处理和动物产品生产、经营、加工、贮藏以及动物教学科研等活动的单位和个人，应当按照国家及省有关规定
明示依据与义务适用事项
-/
def check_e318118f0e45_7 : Rule :=
  ⟨"从事动物饲养、屠宰、经营、隔离、运输、诊疗、无害化处理和动物产品生产、经营、加工、贮藏以及动物教学科研等活动的单位和个人，", "国家及省有关规定", "应当按照", .direct⟩
theorem rule_e318118f0e45_7 (e : Evidence) :
    documented check_e318118f0e45_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_e318118f0e45_7.matter = .yes ∧
      e.identified check_e318118f0e45_7.basis = .yes ∧ e.fits check_e318118f0e45_7.matter check_e318118f0e45_7.basis = .yes ∧
      condition check_e318118f0e45_7.mode e = true ∧ e.performed check_e318118f0e45_7.basis check_e318118f0e45_7.action = .yes :=
  documented_iff check_e318118f0e45_7 e
example : tests check_e318118f0e45_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十三条（节选）　从事动物收购、运输的单位、个人以及车辆，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_e318118f0e45_33 : Rule :=
  ⟨"从事动物收购、运输的单位、个人以及车辆，", "国家有关规定", "应当按照", .direct⟩
theorem rule_e318118f0e45_33 (e : Evidence) :
    documented check_e318118f0e45_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_e318118f0e45_33.matter = .yes ∧
      e.identified check_e318118f0e45_33.basis = .yes ∧ e.fits check_e318118f0e45_33.matter check_e318118f0e45_33.basis = .yes ∧
      condition check_e318118f0e45_33.mode e = true ∧ e.performed check_e318118f0e45_33.basis check_e318118f0e45_33.action = .yes :=
  documented_iff check_e318118f0e45_33 e
example : tests check_e318118f0e45_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十四条（节选）　在商场等公共场所开设提供观赏、接触、投喂动物等经营服务的动物展示及互动体验场馆，应当按照国家规定
明示依据与义务适用事项
-/
def check_e318118f0e45_34 : Rule :=
  ⟨"在商场等公共场所开设提供观赏、接触、投喂动物等经营服务的动物展示及互动体验场馆，", "国家规定", "应当按照", .direct⟩
theorem rule_e318118f0e45_34 (e : Evidence) :
    documented check_e318118f0e45_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_e318118f0e45_34.matter = .yes ∧
      e.identified check_e318118f0e45_34.basis = .yes ∧ e.fits check_e318118f0e45_34.matter check_e318118f0e45_34.basis = .yes ∧
      condition check_e318118f0e45_34.mode e = true ∧ e.performed check_e318118f0e45_34.basis check_e318118f0e45_34.action = .yes :=
  documented_iff check_e318118f0e45_34 e
example : tests check_e318118f0e45_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第八条（节选）　各级人民政府或者野生动物主管部门，对在野生动物资源保护、科学研究和驯养繁殖方面成绩显著的单位和个人，应当依照陆生、水生野生动物保护行政法规的有关规定
明示依据与义务适用事项
-/
def check_ef334dbfde52_8 : Rule :=
  ⟨"各级人民政府或者野生动物主管部门，对在野生动物资源保护、科学研究和驯养繁殖方面成绩显著的单位和个人，", "陆生、水生野生动物保护行政法规的有关规定", "应当依照", .direct⟩
theorem rule_ef334dbfde52_8 (e : Evidence) :
    documented check_ef334dbfde52_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_ef334dbfde52_8.matter = .yes ∧
      e.identified check_ef334dbfde52_8.basis = .yes ∧ e.fits check_ef334dbfde52_8.matter check_ef334dbfde52_8.basis = .yes ∧
      condition check_ef334dbfde52_8.mode e = true ∧ e.performed check_ef334dbfde52_8.basis check_ef334dbfde52_8.action = .yes :=
  documented_iff check_ef334dbfde52_8 e
example : tests check_ef334dbfde52_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第十九条（节选）　家畜定点屠宰企业屠宰家畜，应当遵守国家规定
明示的遵守事项与依据
-/
def check_8049c53ef6ec_19 : Rule :=
  ⟨"家畜定点屠宰企业屠宰家畜，", "国家规定", "应当遵守", .direct⟩
theorem rule_8049c53ef6ec_19 (e : Evidence) :
    documented check_8049c53ef6ec_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_8049c53ef6ec_19.matter = .yes ∧
      e.identified check_8049c53ef6ec_19.basis = .yes ∧ e.fits check_8049c53ef6ec_19.matter check_8049c53ef6ec_19.basis = .yes ∧
      condition check_8049c53ef6ec_19.mode e = true ∧ e.performed check_8049c53ef6ec_19.basis check_8049c53ef6ec_19.action = .yes :=
  documented_iff check_8049c53ef6ec_19 e
example : tests check_8049c53ef6ec_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第二十二条（节选）　官方兽医应当按照国家规定
明示依据与义务适用事项
-/
def check_8049c53ef6ec_22 : Rule :=
  ⟨"官方兽医", "国家规定", "应当按照", .direct⟩
theorem rule_8049c53ef6ec_22 (e : Evidence) :
    documented check_8049c53ef6ec_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_8049c53ef6ec_22.matter = .yes ∧
      e.identified check_8049c53ef6ec_22.basis = .yes ∧ e.fits check_8049c53ef6ec_22.matter check_8049c53ef6ec_22.basis = .yes ∧
      condition check_8049c53ef6ec_22.mode e = true ∧ e.performed check_8049c53ef6ec_22.basis check_8049c53ef6ec_22.action = .yes :=
  documented_iff check_8049c53ef6ec_22 e
example : tests check_8049c53ef6ec_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第二十二条（节选）　从省外调入水产种苗的，当事人应当按照国家或者本省有关规定
明示依据与义务适用事项
-/
def check_e4d6dc9cb056_22 : Rule :=
  ⟨"从省外调入水产种苗的，当事人", "国家或者本省有关规定", "应当按照", .direct⟩
theorem rule_e4d6dc9cb056_22 (e : Evidence) :
    documented check_e4d6dc9cb056_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_e4d6dc9cb056_22.matter = .yes ∧
      e.identified check_e4d6dc9cb056_22.basis = .yes ∧ e.fits check_e4d6dc9cb056_22.matter check_e4d6dc9cb056_22.basis = .yes ∧
      condition check_e4d6dc9cb056_22.mode e = true ∧ e.performed check_e4d6dc9cb056_22.basis check_e4d6dc9cb056_22.action = .yes :=
  documented_iff check_e4d6dc9cb056_22 e
example : tests check_e4d6dc9cb056_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二十五条（节选）　血站应当按照国家规定
明示依据与义务适用事项
-/
def check_4cf6228e3d8f_25 : Rule :=
  ⟨"血站", "国家规定", "应当按照", .direct⟩
theorem rule_4cf6228e3d8f_25 (e : Evidence) :
    documented check_4cf6228e3d8f_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_4cf6228e3d8f_25.matter = .yes ∧
      e.identified check_4cf6228e3d8f_25.basis = .yes ∧ e.fits check_4cf6228e3d8f_25.matter check_4cf6228e3d8f_25.basis = .yes ∧
      condition check_4cf6228e3d8f_25.mode e = true ∧ e.performed check_4cf6228e3d8f_25.basis check_4cf6228e3d8f_25.action = .yes :=
  documented_iff check_4cf6228e3d8f_25 e
example : tests check_4cf6228e3d8f_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四十九条（节选）　自愿戒毒人员、社区戒毒人员、社区康复人员可以到戒毒康复场所进行戒毒康复,戒毒康复人员应当遵守戒毒康复场所的有关规定
明示的遵守事项与依据
-/
def check_e7b1b9dea823_49 : Rule :=
  ⟨"自愿戒毒人员、社区戒毒人员、社区康复人员可以到戒毒康复场所进行戒毒康复,戒毒康复人员", "戒毒康复场所的有关规定", "应当遵守", .direct⟩
theorem rule_e7b1b9dea823_49 (e : Evidence) :
    documented check_e7b1b9dea823_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_e7b1b9dea823_49.matter = .yes ∧
      e.identified check_e7b1b9dea823_49.basis = .yes ∧ e.fits check_e7b1b9dea823_49.matter check_e7b1b9dea823_49.basis = .yes ∧
      condition check_e7b1b9dea823_49.mode e = true ∧ e.performed check_e7b1b9dea823_49.basis check_e7b1b9dea823_49.action = .yes :=
  documented_iff check_e7b1b9dea823_49 e
example : tests check_e7b1b9dea823_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
