import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十六条（节选）　宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，按照法律和国家有关规定管理和使用；
明确转引的办理依据及事项
-/
def check_eb60720ae008_46 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，", "法律和国家有关规定", "管理和使用", .direct⟩
theorem rule_eb60720ae008_46 (e : Evidence) :
    documented check_eb60720ae008_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb60720ae008_46.matter = .yes ∧
      e.identified check_eb60720ae008_46.basis = .yes ∧ e.fits check_eb60720ae008_46.matter check_eb60720ae008_46.basis = .yes ∧
      condition check_eb60720ae008_46.mode e = true ∧ e.performed check_eb60720ae008_46.basis check_eb60720ae008_46.action = .yes :=
  documented_iff check_eb60720ae008_46 e
example : tests check_eb60720ae008_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十七条（节选）　各级人民政府要切实加强对教师住房建设的领导，要把教师住房建设纳入社会发展规划、年度计划、基本建设投资计划，对教职工住房建设的用地、资金等优先安排，给予优惠，并按有关规定减免税费。
明确转引的办理依据及事项
-/
def check_db3efb96d407_27 : Rule :=
  ⟨"各级人民政府要切实加强对教师住房建设的领导，要把教师住房建设纳入社会发展规划、年度计划、基本建设投资计划，对教职工住房建设的用地、资金等优先安排，给予优惠，并", "有关规定", "减免税费", .direct⟩
theorem rule_db3efb96d407_27 (e : Evidence) :
    documented check_db3efb96d407_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_db3efb96d407_27.matter = .yes ∧
      e.identified check_db3efb96d407_27.basis = .yes ∧ e.fits check_db3efb96d407_27.matter check_db3efb96d407_27.basis = .yes ∧
      condition check_db3efb96d407_27.mode e = true ∧ e.performed check_db3efb96d407_27.basis check_db3efb96d407_27.action = .yes :=
  documented_iff check_db3efb96d407_27 e
example : tests check_db3efb96d407_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十二条（节选）　换领许可证的单位和个人，应当在有效期届满三十日内，向省科学技术行政部门提出申请，由省科学技术行政部门按照规定审核办理。
明确转引的办理依据及事项
-/
def check_2128ffcf33db_32 : Rule :=
  ⟨"换领许可证的单位和个人，应当在有效期届满三十日内，向省科学技术行政部门提出申请，由省科学技术行政部门", "照规定", "审核办理", .direct⟩
theorem rule_2128ffcf33db_32 (e : Evidence) :
    documented check_2128ffcf33db_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_2128ffcf33db_32.matter = .yes ∧
      e.identified check_2128ffcf33db_32.basis = .yes ∧ e.fits check_2128ffcf33db_32.matter check_2128ffcf33db_32.basis = .yes ∧
      condition check_2128ffcf33db_32.mode e = true ∧ e.performed check_2128ffcf33db_32.basis check_2128ffcf33db_32.action = .yes :=
  documented_iff check_2128ffcf33db_32 e
example : tests check_2128ffcf33db_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f80d4b389c
原文节选
第十七条（节选）　因扑救森林火灾负伤、致残或者牺牲人员的医疗、抚恤等，按照国家有关规定办理。
明确转引的办理依据及事项
-/
def check_92b41408f060_17 : Rule :=
  ⟨"因扑救森林火灾负伤、致残或者牺牲人员的医疗、抚恤等，", "国家有关规定", "办理", .direct⟩
theorem rule_92b41408f060_17 (e : Evidence) :
    documented check_92b41408f060_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_92b41408f060_17.matter = .yes ∧
      e.identified check_92b41408f060_17.basis = .yes ∧ e.fits check_92b41408f060_17.matter check_92b41408f060_17.basis = .yes ∧
      condition check_92b41408f060_17.mode e = true ∧ e.performed check_92b41408f060_17.basis check_92b41408f060_17.action = .yes :=
  documented_iff check_92b41408f060_17 e
example : tests check_92b41408f060_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第二十五条（节选）　相对集中实施行政许可和行政处罚，调整设立综合执法机构，按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_5c25e84629db_25 : Rule :=
  ⟨"相对集中实施行政许可和行政处罚，调整设立综合执法机构，", "国家有关规定", "执行", .direct⟩
theorem rule_5c25e84629db_25 (e : Evidence) :
    documented check_5c25e84629db_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_5c25e84629db_25.matter = .yes ∧
      e.identified check_5c25e84629db_25.basis = .yes ∧ e.fits check_5c25e84629db_25.matter check_5c25e84629db_25.basis = .yes ∧
      condition check_5c25e84629db_25.mode e = true ∧ e.performed check_5c25e84629db_25.basis check_5c25e84629db_25.action = .yes :=
  documented_iff check_5c25e84629db_25 e
example : tests check_5c25e84629db_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第十一条（节选）　对在预防未成年人犯罪工作中作出突出贡献的组织和个人，按照国家和省有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_cfc90dae5a2f_11 : Rule :=
  ⟨"对在预防未成年人犯罪工作中作出突出贡献的组织和个人，", "国家和省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_cfc90dae5a2f_11 (e : Evidence) :
    documented check_cfc90dae5a2f_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_cfc90dae5a2f_11.matter = .yes ∧
      e.identified check_cfc90dae5a2f_11.basis = .yes ∧ e.fits check_cfc90dae5a2f_11.matter check_cfc90dae5a2f_11.basis = .yes ∧
      condition check_cfc90dae5a2f_11.mode e = true ∧ e.performed check_cfc90dae5a2f_11.basis check_cfc90dae5a2f_11.action = .yes :=
  documented_iff check_cfc90dae5a2f_11 e
example : tests check_cfc90dae5a2f_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
