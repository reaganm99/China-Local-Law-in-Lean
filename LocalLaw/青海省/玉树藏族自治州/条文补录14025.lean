import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十三条（节选）　申报省级、国家级传统村落，按照国家和省规定的条件和程序执行，从已批准公布的州级传统村落名录中推荐。
转引依据与办理记录
-/
def check_2523b0ec3d4b_13 : Rule :=
  ⟨"申报省级、国家级传统村落，", "国家和省规定的条件和程序", "执行，从已批准公布的州级传统村落名录中推荐", .direct⟩
theorem rule_2523b0ec3d4b_13 (e : Evidence) :
    documented check_2523b0ec3d4b_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_2523b0ec3d4b_13.matter = .yes ∧
      e.identified check_2523b0ec3d4b_13.basis = .yes ∧ e.fits check_2523b0ec3d4b_13.matter check_2523b0ec3d4b_13.basis = .yes ∧
      condition check_2523b0ec3d4b_13.mode e = true ∧ e.performed check_2523b0ec3d4b_13.basis check_2523b0ec3d4b_13.action = .yes :=
  documented_iff check_2523b0ec3d4b_13 e
example : tests check_2523b0ec3d4b_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二条（节选）　乡人民政府所在地建成区的管理活动，可以参照本条例执行。
参照依据与可比性记录
-/
def check_925c3ed63582_2 : Rule :=
  ⟨"乡人民政府所在地建成区的管理活动，可以", "本条例", "执行", .reference⟩
theorem rule_925c3ed63582_2 (e : Evidence) :
    documented check_925c3ed63582_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_925c3ed63582_2.matter = .yes ∧
      e.identified check_925c3ed63582_2.basis = .yes ∧ e.fits check_925c3ed63582_2.matter check_925c3ed63582_2.basis = .yes ∧
      condition check_925c3ed63582_2.mode e = true ∧ e.performed check_925c3ed63582_2.basis check_925c3ed63582_2.action = .yes :=
  documented_iff check_925c3ed63582_2 e
example : tests check_925c3ed63582_2 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十五条（节选）　供水、供电、供气、供热、邮政、通讯、有线网络和公共交通客运、出租客运、物业服务等单位，应当在经营范围内按照服务合同约定提供公共服务，承担管线网线等设施设备的规范运行、维修、养护和使用安全责任，配合政府相关部门开展城镇管理工作。
转引依据与办理记录
-/
def check_925c3ed63582_15 : Rule :=
  ⟨"供水、供电、供气、供热、邮政、通讯、有线网络和公共交通客运、出租客运、物业服务等单位，应当在经营范围内", "服务合同约定", "提供公共服务，承担管线网线等设施设备的规范运行、维修、养护和使用安全责任，配合政府相关部门开展城镇管理工作", .direct⟩
theorem rule_925c3ed63582_15 (e : Evidence) :
    documented check_925c3ed63582_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_925c3ed63582_15.matter = .yes ∧
      e.identified check_925c3ed63582_15.basis = .yes ∧ e.fits check_925c3ed63582_15.matter check_925c3ed63582_15.basis = .yes ∧
      condition check_925c3ed63582_15.mode e = true ∧ e.performed check_925c3ed63582_15.basis check_925c3ed63582_15.action = .yes :=
  documented_iff check_925c3ed63582_15 e
example : tests check_925c3ed63582_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第二十条（节选）　设置大型户外广告的，应当征得城镇管理主管部门同意后，按照有关规定办理审批手续。
转引依据与办理记录
-/
def check_925c3ed63582_20 : Rule :=
  ⟨"设置大型户外广告的，应当征得城镇管理主管部门同意后，", "有关规定", "办理审批手续", .direct⟩
theorem rule_925c3ed63582_20 (e : Evidence) :
    documented check_925c3ed63582_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_925c3ed63582_20.matter = .yes ∧
      e.identified check_925c3ed63582_20.basis = .yes ∧ e.fits check_925c3ed63582_20.matter check_925c3ed63582_20.basis = .yes ∧
      condition check_925c3ed63582_20.mode e = true ∧ e.performed check_925c3ed63582_20.basis check_925c3ed63582_20.action = .yes :=
  documented_iff check_925c3ed63582_20 e
example : tests check_925c3ed63582_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第四十八条（节选）　机关、团体、企事业单位和个人在城镇公共场所举办大型群众性活动时，应当制定活动方案，按照有关规定办理审批手续，并接受城镇管理主管部门的监督。
转引依据与办理记录
-/
def check_925c3ed63582_48 : Rule :=
  ⟨"机关、团体、企事业单位和个人在城镇公共场所举办大型群众性活动时，应当制定活动方案，", "有关规定", "办理审批手续，并接受城镇管理主管部门的监督", .direct⟩
theorem rule_925c3ed63582_48 (e : Evidence) :
    documented check_925c3ed63582_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_925c3ed63582_48.matter = .yes ∧
      e.identified check_925c3ed63582_48.basis = .yes ∧ e.fits check_925c3ed63582_48.matter check_925c3ed63582_48.basis = .yes ∧
      condition check_925c3ed63582_48.mode e = true ∧ e.performed check_925c3ed63582_48.basis check_925c3ed63582_48.action = .yes :=
  documented_iff check_925c3ed63582_48 e
example : tests check_925c3ed63582_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第十条（节选）　州、县（市）人民政府对在无废城市建设工作中做出显著成绩的单位和个人，应当按照有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_6fea64d53765_10 : Rule :=
  ⟨"州、县（市）人民政府对在无废城市建设工作中做出显著成绩的单位和个人，应当", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_6fea64d53765_10 (e : Evidence) :
    documented check_6fea64d53765_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_6fea64d53765_10.matter = .yes ∧
      e.identified check_6fea64d53765_10.basis = .yes ∧ e.fits check_6fea64d53765_10.matter check_6fea64d53765_10.basis = .yes ∧
      condition check_6fea64d53765_10.mode e = true ∧ e.performed check_6fea64d53765_10.basis check_6fea64d53765_10.action = .yes :=
  documented_iff check_6fea64d53765_10 e
example : tests check_6fea64d53765_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十一条（节选）　本行政区域水资源综合规划、专业规划的编制、批准以及备案，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_5548bee23828_11 : Rule :=
  ⟨"本行政区域水资源综合规划、专业规划的编制、批准以及备案，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_5548bee23828_11 (e : Evidence) :
    documented check_5548bee23828_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_5548bee23828_11.matter = .yes ∧
      e.identified check_5548bee23828_11.basis = .yes ∧ e.fits check_5548bee23828_11.matter check_5548bee23828_11.basis = .yes ∧
      condition check_5548bee23828_11.mode e = true ∧ e.performed check_5548bee23828_11.basis check_5548bee23828_11.action = .yes :=
  documented_iff check_5548bee23828_11 e
example : tests check_5548bee23828_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace
原文节选
第十六条（节选）　本行政区域内江河、湖泊水功能区划的拟定、备案，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_5548bee23828_16 : Rule :=
  ⟨"本行政区域内江河、湖泊水功能区划的拟定、备案，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_5548bee23828_16 (e : Evidence) :
    documented check_5548bee23828_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_5548bee23828_16.matter = .yes ∧
      e.identified check_5548bee23828_16.basis = .yes ∧ e.fits check_5548bee23828_16.matter check_5548bee23828_16.basis = .yes ∧
      condition check_5548bee23828_16.mode e = true ∧ e.performed check_5548bee23828_16.basis check_5548bee23828_16.action = .yes :=
  documented_iff check_5548bee23828_16 e
example : tests check_5548bee23828_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第十五条（节选）　在重点石刻文物保护范围内举办大型群众性宗教活动或大型民俗、节庆等活动的，举办者应当制定活动方案，按照有关规定报请批准，落实安全工作措施，确保石刻文物安全。
转引依据与办理记录
-/
def check_1d3a9db63382_15 : Rule :=
  ⟨"在重点石刻文物保护范围内举办大型群众性宗教活动或大型民俗、节庆等活动的，举办者应当制定活动方案，", "有关规定", "报请批准，落实安全工作措施，确保石刻文物安全", .direct⟩
theorem rule_1d3a9db63382_15 (e : Evidence) :
    documented check_1d3a9db63382_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_1d3a9db63382_15.matter = .yes ∧
      e.identified check_1d3a9db63382_15.basis = .yes ∧ e.fits check_1d3a9db63382_15.matter check_1d3a9db63382_15.basis = .yes ∧
      condition check_1d3a9db63382_15.mode e = true ∧ e.performed check_1d3a9db63382_15.basis check_1d3a9db63382_15.action = .yes :=
  documented_iff check_1d3a9db63382_15 e
example : tests check_1d3a9db63382_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
