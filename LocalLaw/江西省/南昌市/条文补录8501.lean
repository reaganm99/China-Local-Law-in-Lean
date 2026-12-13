import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二条（节选）　本市中心城区和县中心城区农贸市场的规划建设、经营规范及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_738bdd90df0a_2 : Rule :=
  ⟨none, "本市中心城区和县中心城区农贸市场的规划建设、经营规范及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_738bdd90df0a_2 (e : Evidence) :
    review check_738bdd90df0a_2 e = expected check_738bdd90df0a_2 ↔ applies check_738bdd90df0a_2 e :=
  conclusion_iff check_738bdd90df0a_2 e
example : tests check_738bdd90df0a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第六十一条（节选）　本市中心城区和县中心城区以外的农贸市场管理可以参照本条例执行。
可选参照与事项核对
-/
def check_738bdd90df0a_61 : Rule :=
  ⟨none, "本市中心城区和县中心城区以外的农贸市场管理", .optional, "本条例执行", false⟩
theorem rule_738bdd90df0a_61 (e : Evidence) :
    review check_738bdd90df0a_61 e = expected check_738bdd90df0a_61 ↔ applies check_738bdd90df0a_61 e :=
  conclusion_iff check_738bdd90df0a_61 e
example : tests check_738bdd90df0a_61 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第四十五条（节选）　城镇个体工商户、自由职业人员缴存、提取、使用住房公积金可以参照本条例执行。
可选参照与事项核对
-/
def check_f9e05c0efb2a_45 : Rule :=
  ⟨none, "城镇个体工商户、自由职业人员缴存、提取、使用住房公积金", .optional, "本条例执行", false⟩
theorem rule_f9e05c0efb2a_45 (e : Evidence) :
    review check_f9e05c0efb2a_45 e = expected check_f9e05c0efb2a_45 ↔ applies check_f9e05c0efb2a_45 e :=
  conclusion_iff check_f9e05c0efb2a_45 e
example : tests check_f9e05c0efb2a_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三条（节选）　军山湖的规划、保护、利用和管理适用本条例。
直接适用与事项核对
-/
def check_ec0337586ab5_3 : Rule :=
  ⟨none, "军山湖的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_ec0337586ab5_3 (e : Evidence) :
    review check_ec0337586ab5_3 e = expected check_ec0337586ab5_3 ↔ applies check_ec0337586ab5_3 e :=
  conclusion_iff check_ec0337586ab5_3 e
example : tests check_ec0337586ab5_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第二条（节选）　本条例适用于计划草案的初步审查、计划执行情况的监督、计划调整方案的审查和批准。
直接适用与事项核对
-/
def check_16199372f0d1_2 : Rule :=
  ⟨none, "计划草案的初步审查、计划执行情况的监督、计划调整方案的审查和批准", .direct, "本条例", false⟩
theorem rule_16199372f0d1_2 (e : Evidence) :
    review check_16199372f0d1_2 e = expected check_16199372f0d1_2 ↔ applies check_16199372f0d1_2 e :=
  conclusion_iff check_16199372f0d1_2 e
example : tests check_16199372f0d1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第二十二条（节选）　本市各县区国民经济和社会发展年度计划和五年规划的审查、监督参照本条例执行。
参照执行与事项核对
-/
def check_16199372f0d1_22 : Rule :=
  ⟨none, "本市各县区国民经济和社会发展年度计划和五年规划的审查、监督", .byReference, "本条例执行", false⟩
theorem rule_16199372f0d1_22 (e : Evidence) :
    review check_16199372f0d1_22 e = expected check_16199372f0d1_22 ↔ applies check_16199372f0d1_22 e :=
  conclusion_iff check_16199372f0d1_22 e
example : tests check_16199372f0d1_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第二十条（节选）　社会力量举办的中小学校用地的保护，可以参照本规定执行。
可选参照与事项核对
-/
def check_df496f307854_20 : Rule :=
  ⟨none, "社会力量举办的中小学校用地的保护", .optional, "本规定执行", false⟩
theorem rule_df496f307854_20 (e : Evidence) :
    review check_df496f307854_20 e = expected check_df496f307854_20 ↔ applies check_df496f307854_20 e :=
  conclusion_iff check_df496f307854_20 e
example : tests check_df496f307854_20 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第四十九条（节选）　本市行政区域内建制镇的市容和环境卫生管理参照本条例执行。
参照执行与事项核对
-/
def check_839286ba6fc9_49 : Rule :=
  ⟨some "本市行政区域内", "建制镇的市容和环境卫生管理", .byReference, "本条例执行", false⟩
theorem rule_839286ba6fc9_49 (e : Evidence) :
    review check_839286ba6fc9_49 e = expected check_839286ba6fc9_49 ↔ applies check_839286ba6fc9_49 e :=
  conclusion_iff check_839286ba6fc9_49 e
example : tests check_839286ba6fc9_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二条（节选）　本条例适用于本市城市规划区内建筑垃圾处置活动及其监督管理。
直接适用与事项核对
-/
def check_d6e0ab594e11_2 : Rule :=
  ⟨some "本市城市规划区内", "建筑垃圾处置活动及其监督管理", .direct, "本条例", false⟩
theorem rule_d6e0ab594e11_2 (e : Evidence) :
    review check_d6e0ab594e11_2 e = expected check_d6e0ab594e11_2 ↔ applies check_d6e0ab594e11_2 e :=
  conclusion_iff check_d6e0ab594e11_2 e
example : tests check_d6e0ab594e11_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第四十四条（节选）　各县建制镇的建筑垃圾处置管理参照本条例执行。
参照执行与事项核对
-/
def check_d6e0ab594e11_44 : Rule :=
  ⟨none, "各县建制镇的建筑垃圾处置管理", .byReference, "本条例执行", false⟩
theorem rule_d6e0ab594e11_44 (e : Evidence) :
    review check_d6e0ab594e11_44 e = expected check_d6e0ab594e11_44 ↔ applies check_d6e0ab594e11_44 e :=
  conclusion_iff check_d6e0ab594e11_44 e
example : tests check_d6e0ab594e11_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第二条（节选）　城市公有房屋、公共租赁住房的租赁不适用本条例。
排除适用与事项核对
-/
def check_b73e223be60e_2 : Rule :=
  ⟨none, "城市公有房屋、公共租赁住房的租赁", .exclude, "本条例", false⟩
theorem rule_b73e223be60e_2 (e : Evidence) :
    review check_b73e223be60e_2 e = expected check_b73e223be60e_2 ↔ applies check_b73e223be60e_2 e :=
  conclusion_iff check_b73e223be60e_2 e
example : tests check_b73e223be60e_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第十五条（节选）　在本市城市规划区外的国有土地范围内进行房屋租赁，实施房屋租赁管理，参照本条例施行。
参照执行与事项核对
-/
def check_b73e223be60e_15 : Rule :=
  ⟨none, "在本市城市规划区外的国有土地范围内进行房屋租赁，实施房屋租赁管理", .byReference, "本条例施行", false⟩
theorem rule_b73e223be60e_15 (e : Evidence) :
    review check_b73e223be60e_15 e = expected check_b73e223be60e_15 ↔ applies check_b73e223be60e_15 e :=
  conclusion_iff check_b73e223be60e_15 e
example : tests check_b73e223be60e_15 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六十八条（节选）　各县的城市管理参照本条例执行。
参照执行与事项核对
-/
def check_9618c25b6bd6_68 : Rule :=
  ⟨none, "各县的城市管理", .byReference, "本条例执行", false⟩
theorem rule_9618c25b6bd6_68 (e : Evidence) :
    review check_9618c25b6bd6_68 e = expected check_9618c25b6bd6_68 ↔ applies check_9618c25b6bd6_68 e :=
  conclusion_iff check_9618c25b6bd6_68 e
example : tests check_9618c25b6bd6_68 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第二条（节选）　本市城市规划区内城市道路的规划、建设、养护、维修和管理，适用本条例。
直接适用与事项核对
-/
def check_40c423ded152_2 : Rule :=
  ⟨some "本市城市规划区内", "城市道路的规划、建设、养护、维修和管理", .direct, "本条例", false⟩
theorem rule_40c423ded152_2 (e : Evidence) :
    review check_40c423ded152_2 e = expected check_40c423ded152_2 ↔ applies check_40c423ded152_2 e :=
  conclusion_iff check_40c423ded152_2 e
example : tests check_40c423ded152_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第五十五条（节选）　各县的城市道路管理参照本条例执行。
参照执行与事项核对
-/
def check_40c423ded152_55 : Rule :=
  ⟨none, "各县的城市道路管理", .byReference, "本条例执行", false⟩
theorem rule_40c423ded152_55 (e : Evidence) :
    review check_40c423ded152_55 e = expected check_40c423ded152_55 ↔ applies check_40c423ded152_55 e :=
  conclusion_iff check_40c423ded152_55 e
example : tests check_40c423ded152_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第三条（节选）　其他公共场所兼营歌舞游艺娱乐项目的，适用本条例。
直接适用与事项核对
-/
def check_5a1376be7a81_3 : Rule :=
  ⟨none, "其他公共场所兼营歌舞游艺娱乐项目的", .direct, "本条例", false⟩
theorem rule_5a1376be7a81_3 (e : Evidence) :
    review check_5a1376be7a81_3 e = expected check_5a1376be7a81_3 ↔ applies check_5a1376be7a81_3 e :=
  conclusion_iff check_5a1376be7a81_3 e
example : tests check_5a1376be7a81_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二条（节选）　本市城市规划区内市政工程设施的规划、建设、养护、维修、使用和管理，适用本条例。
直接适用与事项核对
-/
def check_626236e74fa5_2 : Rule :=
  ⟨some "本市城市规划区内", "市政工程设施的规划、建设、养护、维修、使用和管理", .direct, "本条例", false⟩
theorem rule_626236e74fa5_2 (e : Evidence) :
    review check_626236e74fa5_2 e = expected check_626236e74fa5_2 ↔ applies check_626236e74fa5_2 e :=
  conclusion_iff check_626236e74fa5_2 e
example : tests check_626236e74fa5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_0b990ed5de5e_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_0b990ed5de5e_2 (e : Evidence) :
    review check_0b990ed5de5e_2 e = expected check_0b990ed5de5e_2 ↔ applies check_0b990ed5de5e_2 e :=
  conclusion_iff check_0b990ed5de5e_2 e
example : tests check_0b990ed5de5e_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第三条（节选）　本条例适用于市以及县、区国家机关、社会团体及本行政区域内的企事业单位、其他组织和个人。
直接适用与事项核对
-/
def check_6314b74d9d4b_3 : Rule :=
  ⟨none, "市以及县、区国家机关、社会团体及本行政区域内的企事业单位、其他组织和个人", .direct, "本条例", false⟩
theorem rule_6314b74d9d4b_3 (e : Evidence) :
    review check_6314b74d9d4b_3 e = expected check_6314b74d9d4b_3 ↔ applies check_6314b74d9d4b_3 e :=
  conclusion_iff check_6314b74d9d4b_3 e
example : tests check_6314b74d9d4b_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
