import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《沈阳市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800b6c2421b
原文节选
第二条（节选）　本市促进中小企业发展工作适用本条例。
直接适用与事项核对
-/
def check_47043b4c55d2_2 : Rule :=
  ⟨none, "本市促进中小企业发展工作", .direct, "本条例", false⟩
theorem rule_47043b4c55d2_2 (e : Evidence) :
    review check_47043b4c55d2_2 e = expected check_47043b4c55d2_2 ↔ applies check_47043b4c55d2_2 e :=
  conclusion_iff check_47043b4c55d2_2 e
example : tests check_47043b4c55d2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第二条（节选）　本条例适用于本行政区的年度、中期及长期国民经济和社会发展计划的审查、批准和计划执行的监督。
直接适用与事项核对
-/
def check_aec289d514b4_2 : Rule :=
  ⟨none, "本行政区的年度、中期及长期国民经济和社会发展计划的审查、批准和计划执行的监督", .direct, "本条例", false⟩
theorem rule_aec289d514b4_2 (e : Evidence) :
    review check_aec289d514b4_2 e = expected check_aec289d514b4_2 ↔ applies check_aec289d514b4_2 e :=
  conclusion_iff check_aec289d514b4_2 e
example : tests check_aec289d514b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第二十条（节选）　县（市）、区国民经济和社会发展计划的审批监督，可参照本条例执行。
可选参照与事项核对
-/
def check_aec289d514b4_20 : Rule :=
  ⟨none, "县（市）、区国民经济和社会发展计划的审批监督", .optional, "本条例执行", false⟩
theorem rule_aec289d514b4_20 (e : Evidence) :
    review check_aec289d514b4_20 e = expected check_aec289d514b4_20 ↔ applies check_aec289d514b4_20 e :=
  conclusion_iff check_aec289d514b4_20 e
example : tests check_aec289d514b4_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第五十条（节选）　购物类场所免费公交、城市旅游公交、定制公交、通勤公交等特殊公共汽车客运形式，其线路、运营、服务和设施管理参照本条例执行。
参照执行与事项核对
-/
def check_d2495461dbe2_50 : Rule :=
  ⟨none, "购物类场所免费公交、城市旅游公交、定制公交、通勤公交等特殊公共汽车客运形式，其线路、运营、服务和设施管理", .byReference, "本条例执行", false⟩
theorem rule_d2495461dbe2_50 (e : Evidence) :
    review check_d2495461dbe2_50 e = expected check_d2495461dbe2_50 ↔ applies check_d2495461dbe2_50 e :=
  conclusion_iff check_d2495461dbe2_50 e
example : tests check_d2495461dbe2_50 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二条（节选）　本条例适用于本市城市内和其他实行城市化管理地区的市容和环境卫生管理。
直接适用与事项核对
-/
def check_2f130a0cf90e_2 : Rule :=
  ⟨none, "本市城市内和其他实行城市化管理地区的市容和环境卫生管理", .direct, "本条例", false⟩
theorem rule_2f130a0cf90e_2 (e : Evidence) :
    review check_2f130a0cf90e_2 e = expected check_2f130a0cf90e_2 ↔ applies check_2f130a0cf90e_2 e :=
  conclusion_iff check_2f130a0cf90e_2 e
example : tests check_2f130a0cf90e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第四十一条（节选）　乡村建设工程档案的管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_0567c9cbefc0_41 : Rule :=
  ⟨none, "乡村建设工程档案的管理", .optional, "本条例执行", false⟩
theorem rule_0567c9cbefc0_41 (e : Evidence) :
    review check_0567c9cbefc0_41 e = expected check_0567c9cbefc0_41 ↔ applies check_0567c9cbefc0_41 e :=
  conclusion_iff check_0567c9cbefc0_41 e
example : tests check_0567c9cbefc0_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第二条（节选）　本条例适用于本市城市国有土地上的房屋租赁管理。
直接适用与事项核对
-/
def check_60221131462e_2 : Rule :=
  ⟨none, "本市城市国有土地上的房屋租赁管理", .direct, "本条例", false⟩
theorem rule_60221131462e_2 (e : Evidence) :
    review check_60221131462e_2 e = expected check_60221131462e_2 ↔ applies check_60221131462e_2 e :=
  conclusion_iff check_60221131462e_2 e
example : tests check_60221131462e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9025239aa
原文节选
第二十六条（节选）　本市集体土地上的房屋租赁，参照本条例执行。
参照执行与事项核对
-/
def check_60221131462e_26 : Rule :=
  ⟨none, "本市集体土地上的房屋租赁", .byReference, "本条例执行", false⟩
theorem rule_60221131462e_26 (e : Evidence) :
    review check_60221131462e_26 e = expected check_60221131462e_26 ↔ applies check_60221131462e_26 e :=
  conclusion_iff check_60221131462e_26 e
example : tests check_60221131462e_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第四十四条（节选）　本市城市规划区域外的排水管理和监督，可以参照本条例执行。
可选参照与事项核对
-/
def check_e391dbe112de_44 : Rule :=
  ⟨none, "本市城市规划区域外的排水管理和监督", .optional, "本条例执行", false⟩
theorem rule_e391dbe112de_44 (e : Evidence) :
    review check_e391dbe112de_44 e = expected check_e391dbe112de_44 ↔ applies check_e391dbe112de_44 e :=
  conclusion_iff check_e391dbe112de_44 e
example : tests check_e391dbe112de_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第三条（节选）　本条例适用于本市城市道路规划、建设、养护、维修和路政管理。
直接适用与事项核对
-/
def check_986a460e49dd_3 : Rule :=
  ⟨none, "本市城市道路规划、建设、养护、维修和路政管理", .direct, "本条例", false⟩
theorem rule_986a460e49dd_3 (e : Evidence) :
    review check_986a460e49dd_3 e = expected check_986a460e49dd_3 ↔ applies check_986a460e49dd_3 e :=
  conclusion_iff check_986a460e49dd_3 e
example : tests check_986a460e49dd_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市多规合一条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882b325d1178d
原文节选
第三条（节选）　本市多规合一工作的开展、管理和监督，适用本条例。
直接适用与事项核对
-/
def check_0126f2501054_3 : Rule :=
  ⟨none, "本市多规合一工作的开展、管理和监督", .direct, "本条例", false⟩
theorem rule_0126f2501054_3 (e : Evidence) :
    review check_0126f2501054_3 e = expected check_0126f2501054_3 ↔ applies check_0126f2501054_3 e :=
  conclusion_iff check_0126f2501054_3 e
example : tests check_0126f2501054_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第二十三条（节选）　本市产业工会劳动法律监督工作参照本条例执行。
参照执行与事项核对
-/
def check_fe5935cf430c_23 : Rule :=
  ⟨none, "本市产业工会劳动法律监督工作", .byReference, "本条例执行", false⟩
theorem rule_fe5935cf430c_23 (e : Evidence) :
    review check_fe5935cf430c_23 e = expected check_fe5935cf430c_23 ↔ applies check_fe5935cf430c_23 e :=
  conclusion_iff check_fe5935cf430c_23 e
example : tests check_fe5935cf430c_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第二条（节选）　本条例适用于在本市行政区域内开展的志愿服务以及与志愿服务有关的活动。
直接适用与事项核对
-/
def check_f4a13763b3db_2 : Rule :=
  ⟨some "在本市行政区域内", "开展的志愿服务以及与志愿服务有关的活动", .direct, "本条例", false⟩
theorem rule_f4a13763b3db_2 (e : Evidence) :
    review check_f4a13763b3db_2 e = expected check_f4a13763b3db_2 ↔ applies check_f4a13763b3db_2 e :=
  conclusion_iff check_f4a13763b3db_2 e
example : tests check_f4a13763b3db_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第二条（节选）　本市政务数据资源的归集、共享、开放及其相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_b0fc2a046ba2_2 : Rule :=
  ⟨none, "本市政务数据资源的归集、共享、开放及其相关管理活动", .direct, "本条例", false⟩
theorem rule_b0fc2a046ba2_2 (e : Evidence) :
    review check_b0fc2a046ba2_2 e = expected check_b0fc2a046ba2_2 ↔ applies check_b0fc2a046ba2_2 e :=
  conclusion_iff check_b0fc2a046ba2_2 e
example : tests check_b0fc2a046ba2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第三十七条（节选）　供水、供电、供热、供气、通信、民航、铁路、道路客运等公共服务企业数据资源的共享和开放，可以参照本条例执行。
可选参照与事项核对
-/
def check_b0fc2a046ba2_37 : Rule :=
  ⟨none, "供水、供电、供热、供气、通信、民航、铁路、道路客运等公共服务企业数据资源的共享和开放", .optional, "本条例执行", false⟩
theorem rule_b0fc2a046ba2_37 (e : Evidence) :
    review check_b0fc2a046ba2_37 e = expected check_b0fc2a046ba2_37 ↔ applies check_b0fc2a046ba2_37 e :=
  conclusion_iff check_b0fc2a046ba2_37 e
example : tests check_b0fc2a046ba2_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第三条（节选）　本条例适用于市和区、县（市）人民政府对本级人民政府有关部门、下级人民政府及其有关部门、本级管辖及下级管辖的各级各类学校及其他教育机构教育工作的督导。
直接适用与事项核对
-/
def check_93e1e9685eff_3 : Rule :=
  ⟨none, "市和区、县（市）人民政府对本级人民政府有关部门、下级人民政府及其有关部门、本级管辖及下级管辖的各级各类学校及其他教育机构教育工作的督导", .direct, "本条例", false⟩
theorem rule_93e1e9685eff_3 (e : Evidence) :
    review check_93e1e9685eff_3 e = expected check_93e1e9685eff_3 ↔ applies check_93e1e9685eff_3 e :=
  conclusion_iff check_93e1e9685eff_3 e
example : tests check_93e1e9685eff_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二条（节选）　凡在本市行政区域内进行民用建筑的新建建筑节能、既有建筑节能、建筑用能系统运行节能和实施对民用建筑节能的监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_55810b30d087_2 : Rule :=
  ⟨some "凡在本市行政区域内", "进行民用建筑的新建建筑节能、既有建筑节能、建筑用能系统运行节能和实施对民用建筑节能的监督管理等活动", .direct, "本条例", false⟩
theorem rule_55810b30d087_2 (e : Evidence) :
    review check_55810b30d087_2 e = expected check_55810b30d087_2 ↔ applies check_55810b30d087_2 e :=
  conclusion_iff check_55810b30d087_2 e
example : tests check_55810b30d087_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
