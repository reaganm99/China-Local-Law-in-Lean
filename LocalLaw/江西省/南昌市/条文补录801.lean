import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第六条（节选）　市、县（区）人民政府其他有关部门按照各自职责，做好农贸市场监督管理的相关工作。
职责分工事项
-/
def check_738bdd90df0a_6 : Rule := ⟨.allocated, "市、县（区）人民政府其他有关部门", "做好农贸市场监督管理的相关工作"⟩
theorem rule_738bdd90df0a_6 (x : Record) :
    assess check_738bdd90df0a_6 x = .missing ↔
      x.inScope check_738bdd90df0a_6.office check_738bdd90df0a_6.matter = .yes ∧
      allocation check_738bdd90df0a_6 x = .yes ∧ x.performed check_738bdd90df0a_6.office check_738bdd90df0a_6.matter = .no :=
  missing_iff _ _
example : tests check_738bdd90df0a_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第六条（节选）　市、县（区）生态环境主管部门负责低碳发展促进的监督管理工作。
直接负责事项
-/
def check_ee196aaff2f9_6 : Rule := ⟨.direct, "市、县（区）生态环境主管部门", "低碳发展促进的监督管理工作"⟩
theorem rule_ee196aaff2f9_6 (x : Record) :
    assess check_ee196aaff2f9_6 x = .missing ↔
      x.inScope check_ee196aaff2f9_6.office check_ee196aaff2f9_6.matter = .yes ∧
      allocation check_ee196aaff2f9_6 x = .yes ∧ x.performed check_ee196aaff2f9_6.office check_ee196aaff2f9_6.matter = .no :=
  missing_iff _ _
example : tests check_ee196aaff2f9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
原文节选
第五条（节选）　市、县人民政府发展改革、财政、建设、科学技术、自然资源、水利、生态环境、市场监督管理、税务等部门按照各自职责，做好促进发展新型墙体材料的有关工作。
职责分工事项
-/
def check_7bbd16edca40_5 : Rule := ⟨.allocated, "市、县人民政府发展改革、财政、建设、科学技术、自然资源、水利、生态环境、市场监督管理、税务等部门", "做好促进发展新型墙体材料的有关工作"⟩
theorem rule_7bbd16edca40_5 (x : Record) :
    assess check_7bbd16edca40_5 x = .missing ↔
      x.inScope check_7bbd16edca40_5.office check_7bbd16edca40_5.matter = .yes ∧
      allocation check_7bbd16edca40_5 x = .yes ∧ x.performed check_7bbd16edca40_5.office check_7bbd16edca40_5.matter = .no :=
  missing_iff _ _
example : tests check_7bbd16edca40_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第三条（节选）　有关行政管理部门应当按照各自职责，做好公园行政管理的有关工作。
职责分工事项
-/
def check_448c2ac7e967_3 : Rule := ⟨.allocated, "有关行政管理部门", "做好公园行政管理的有关工作"⟩
theorem rule_448c2ac7e967_3 (x : Record) :
    assess check_448c2ac7e967_3 x = .missing ↔
      x.inScope check_448c2ac7e967_3.office check_448c2ac7e967_3.matter = .yes ∧
      allocation check_448c2ac7e967_3 x = .yes ∧ x.performed check_448c2ac7e967_3.office check_448c2ac7e967_3.matter = .no :=
  missing_iff _ _
example : tests check_448c2ac7e967_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第八条（节选）　进贤县水行政主管部门负责军山湖保护的统一监督管理。
直接负责事项
-/
def check_ec0337586ab5_8 : Rule := ⟨.direct, "进贤县水行政主管部门", "军山湖保护的统一监督管理"⟩
theorem rule_ec0337586ab5_8 (x : Record) :
    assess check_ec0337586ab5_8 x = .missing ↔
      x.inScope check_ec0337586ab5_8.office check_ec0337586ab5_8.matter = .yes ∧
      allocation check_ec0337586ab5_8 x = .yes ∧ x.performed check_ec0337586ab5_8.office check_ec0337586ab5_8.matter = .no :=
  missing_iff _ _
example : tests check_ec0337586ab5_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第三条（节选）　市人民代表大会财政经济委员会负责对计划草案及计划调整方案的初步审查和计划执行情况监督的具体工作。
直接负责事项
-/
def check_16199372f0d1_3 : Rule := ⟨.direct, "市人民代表大会财政经济委员会", "对计划草案及计划调整方案的初步审查和计划执行情况监督的具体工作"⟩
theorem rule_16199372f0d1_3 (x : Record) :
    assess check_16199372f0d1_3 x = .missing ↔
      x.inScope check_16199372f0d1_3.office check_16199372f0d1_3.matter = .yes ∧
      allocation check_16199372f0d1_3 x = .yes ∧ x.performed check_16199372f0d1_3.office check_16199372f0d1_3.matter = .no :=
  missing_iff _ _
example : tests check_16199372f0d1_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第四条（节选）　市人民政府负责计划草案的编制和计划的执行。
直接负责事项
-/
def check_16199372f0d1_4 : Rule := ⟨.direct, "市人民政府", "计划草案的编制和计划的执行"⟩
theorem rule_16199372f0d1_4 (x : Record) :
    assess check_16199372f0d1_4 x = .missing ↔
      x.inScope check_16199372f0d1_4.office check_16199372f0d1_4.matter = .yes ∧
      allocation check_16199372f0d1_4 x = .yes ∧ x.performed check_16199372f0d1_4.office check_16199372f0d1_4.matter = .no :=
  missing_iff _ _
example : tests check_16199372f0d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第三条（节选）　市、区教育主管部门负责对所属中小学校用地的使用情况进行监督；
直接负责事项
-/
def check_df496f307854_3 : Rule := ⟨.direct, "市、区教育主管部门", "对所属中小学校用地的使用情况进行监督"⟩
theorem rule_df496f307854_3 (x : Record) :
    assess check_df496f307854_3 x = .missing ↔
      x.inScope check_df496f307854_3.office check_df496f307854_3.matter = .yes ∧
      allocation check_df496f307854_3 x = .yes ∧ x.performed check_df496f307854_3.office check_df496f307854_3.matter = .no :=
  missing_iff _ _
example : tests check_df496f307854_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第三条（节选）　发展改革、城乡规划、卫生、价格、环境保护、国土资源、公安消防、质量技术监督等行政管理部门应当按照各自职责，做好城市供水和节约用水管理工作。
职责分工事项
-/
def check_76fc65901529_3 : Rule := ⟨.allocated, "发展改革、城乡规划、卫生、价格、环境保护、国土资源、公安消防、质量技术监督等行政管理部门", "做好城市供水和节约用水管理工作"⟩
theorem rule_76fc65901529_3 (x : Record) :
    assess check_76fc65901529_3 x = .missing ↔
      x.inScope check_76fc65901529_3.office check_76fc65901529_3.matter = .yes ∧
      allocation check_76fc65901529_3 x = .yes ∧ x.performed check_76fc65901529_3.office check_76fc65901529_3.matter = .no :=
  missing_iff _ _
example : tests check_76fc65901529_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第五条（节选）　自然资源主管部门负责地下管线的规划管理以及测绘成果质量的监督和管理。
直接负责事项
-/
def check_34d68d0bc6cb_5 : Rule := ⟨.direct, "自然资源主管部门", "地下管线的规划管理以及测绘成果质量的监督和管理"⟩
theorem rule_34d68d0bc6cb_5 (x : Record) :
    assess check_34d68d0bc6cb_5 x = .missing ↔
      x.inScope check_34d68d0bc6cb_5.office check_34d68d0bc6cb_5.matter = .yes ∧
      allocation check_34d68d0bc6cb_5 x = .yes ∧ x.performed check_34d68d0bc6cb_5.office check_34d68d0bc6cb_5.matter = .no :=
  missing_iff _ _
example : tests check_34d68d0bc6cb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第五条（节选）　市城市管理主管部门负责全市建筑垃圾监督管理工作；
直接负责事项
-/
def check_d6e0ab594e11_5 : Rule := ⟨.direct, "市城市管理主管部门", "全市建筑垃圾监督管理工作"⟩
theorem rule_d6e0ab594e11_5 (x : Record) :
    assess check_d6e0ab594e11_5 x = .missing ↔
      x.inScope check_d6e0ab594e11_5.office check_d6e0ab594e11_5.matter = .yes ∧
      allocation check_d6e0ab594e11_5 x = .yes ∧ x.performed check_d6e0ab594e11_5.office check_d6e0ab594e11_5.matter = .no :=
  missing_iff _ _
example : tests check_d6e0ab594e11_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第五条（节选）　市人民政府市场监督管理、公安等部门应当按照各自职责做好房屋租赁监督管理工作。
职责分工事项
-/
def check_b73e223be60e_5 : Rule := ⟨.allocated, "市人民政府市场监督管理、公安等部门", "做好房屋租赁监督管理工作"⟩
theorem rule_b73e223be60e_5 (x : Record) :
    assess check_b73e223be60e_5 x = .missing ↔
      x.inScope check_b73e223be60e_5.office check_b73e223be60e_5.matter = .yes ∧
      allocation check_b73e223be60e_5 x = .yes ∧ x.performed check_b73e223be60e_5.office check_b73e223be60e_5.matter = .no :=
  missing_iff _ _
example : tests check_b73e223be60e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第八条（节选）　市城市管理有关部门应当根据各自职责，明确划分市本级和各区的管理范围和具体事项；
职责分工事项
-/
def check_9618c25b6bd6_8 : Rule := ⟨.allocated, "市城市管理有关部门", "明确划分市本级和各区的管理范围和具体事项"⟩
theorem rule_9618c25b6bd6_8 (x : Record) :
    assess check_9618c25b6bd6_8 x = .missing ↔
      x.inScope check_9618c25b6bd6_8.office check_9618c25b6bd6_8.matter = .yes ∧
      allocation check_9618c25b6bd6_8 x = .yes ∧ x.performed check_9618c25b6bd6_8.office check_9618c25b6bd6_8.matter = .no :=
  missing_iff _ _
example : tests check_9618c25b6bd6_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第四条（节选）　市城市道路主管部门负责全市城市道路管理工作；
直接负责事项
-/
def check_40c423ded152_4 : Rule := ⟨.direct, "市城市道路主管部门", "全市城市道路管理工作"⟩
theorem rule_40c423ded152_4 (x : Record) :
    assess check_40c423ded152_4 x = .missing ↔
      x.inScope check_40c423ded152_4.office check_40c423ded152_4.matter = .yes ∧
      allocation check_40c423ded152_4 x = .yes ∧ x.performed check_40c423ded152_4.office check_40c423ded152_4.matter = .no :=
  missing_iff _ _
example : tests check_40c423ded152_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第七条（节选）　区人民政府负责本行政区域内的城市防洪工作。
直接负责事项
-/
def check_0baf3510cd0c_7 : Rule := ⟨.direct, "区人民政府", "本行政区域内的城市防洪工作"⟩
theorem rule_0baf3510cd0c_7 (x : Record) :
    assess check_0baf3510cd0c_7 x = .missing ↔
      x.inScope check_0baf3510cd0c_7.office check_0baf3510cd0c_7.matter = .yes ∧
      allocation check_0baf3510cd0c_7 x = .yes ∧ x.performed check_0baf3510cd0c_7.office check_0baf3510cd0c_7.matter = .no :=
  missing_iff _ _
example : tests check_0baf3510cd0c_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市娱乐场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a138836ea
原文节选
第五条（节选）　其他有关行政管理部门应当按照各自职责，协助公安机关做好娱乐场所的治安管理。
职责分工事项
-/
def check_5a1376be7a81_5 : Rule := ⟨.allocated, "其他有关行政管理部门", "协助公安机关做好娱乐场所的治安管理"⟩
theorem rule_5a1376be7a81_5 (x : Record) :
    assess check_5a1376be7a81_5 x = .missing ↔
      x.inScope check_5a1376be7a81_5.office check_5a1376be7a81_5.matter = .yes ∧
      allocation check_5a1376be7a81_5 x = .yes ∧ x.performed check_5a1376be7a81_5.office check_5a1376be7a81_5.matter = .no :=
  missing_iff _ _
example : tests check_5a1376be7a81_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第六条（节选）　市人民政府民政主管部门负责全市居家养老服务工作的指导、监督和管理。
直接负责事项
-/
def check_4883b5fc2504_6 : Rule := ⟨.direct, "市人民政府民政主管部门", "全市居家养老服务工作的指导、监督和管理"⟩
theorem rule_4883b5fc2504_6 (x : Record) :
    assess check_4883b5fc2504_6 x = .missing ↔
      x.inScope check_4883b5fc2504_6.office check_4883b5fc2504_6.matter = .yes ∧
      allocation check_4883b5fc2504_6 x = .yes ∧ x.performed check_4883b5fc2504_6.office check_4883b5fc2504_6.matter = .no :=
  missing_iff _ _
example : tests check_4883b5fc2504_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市工业园区环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
原文节选
第五条（节选）　发展改革、工业和信息化、自然资源、建设、市场监督管理等有关行政管理部门应当按照各自职责，做好工业园区环境保护监督管理工作。
职责分工事项
-/
def check_6c695ef1562d_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、自然资源、建设、市场监督管理等有关行政管理部门", "做好工业园区环境保护监督管理工作"⟩
theorem rule_6c695ef1562d_5 (x : Record) :
    assess check_6c695ef1562d_5 x = .missing ↔
      x.inScope check_6c695ef1562d_5.office check_6c695ef1562d_5.matter = .yes ∧
      allocation check_6c695ef1562d_5 x = .yes ∧ x.performed check_6c695ef1562d_5.office check_6c695ef1562d_5.matter = .no :=
  missing_iff _ _
example : tests check_6c695ef1562d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第三条（节选）　工业节能主管部门所属的节能监察机构负责工业节能监察具体工作。
直接负责事项
-/
def check_91690f3dd64b_3 : Rule := ⟨.direct, "工业节能主管部门所属的节能监察机构", "工业节能监察具体工作"⟩
theorem rule_91690f3dd64b_3 (x : Record) :
    assess check_91690f3dd64b_3 x = .missing ↔
      x.inScope check_91690f3dd64b_3.office check_91690f3dd64b_3.matter = .yes ∧
      allocation check_91690f3dd64b_3 x = .yes ∧ x.performed check_91690f3dd64b_3.office check_91690f3dd64b_3.matter = .no :=
  missing_iff _ _
example : tests check_91690f3dd64b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第四条（节选）　市建设主管部门负责全市建筑市场的监督管理；
直接负责事项
-/
def check_dd59a274bea0_4 : Rule := ⟨.direct, "市建设主管部门", "全市建筑市场的监督管理"⟩
theorem rule_dd59a274bea0_4 (x : Record) :
    assess check_dd59a274bea0_4 x = .missing ↔
      x.inScope check_dd59a274bea0_4.office check_dd59a274bea0_4.matter = .yes ∧
      allocation check_dd59a274bea0_4 x = .yes ∧ x.performed check_dd59a274bea0_4.office check_dd59a274bea0_4.matter = .no :=
  missing_iff _ _
example : tests check_dd59a274bea0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第五条（节选）　市人民政府房产主管部门负责本市房屋使用安全的统一监督管理工作。
直接负责事项
-/
def check_b95c3b1f5bf4_5 : Rule := ⟨.direct, "市人民政府房产主管部门", "本市房屋使用安全的统一监督管理工作"⟩
theorem rule_b95c3b1f5bf4_5 (x : Record) :
    assess check_b95c3b1f5bf4_5 x = .missing ↔
      x.inScope check_b95c3b1f5bf4_5.office check_b95c3b1f5bf4_5.matter = .yes ∧
      allocation check_b95c3b1f5bf4_5 x = .yes ∧ x.performed check_b95c3b1f5bf4_5.office check_b95c3b1f5bf4_5.matter = .no :=
  missing_iff _ _
example : tests check_b95c3b1f5bf4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第五条（节选）　市民政主管部门负责本市行政区域内的拥军优属工作；
直接负责事项
-/
def check_608bec242744_5 : Rule := ⟨.direct, "市民政主管部门", "本市行政区域内的拥军优属工作"⟩
theorem rule_608bec242744_5 (x : Record) :
    assess check_608bec242744_5 x = .missing ↔
      x.inScope check_608bec242744_5.office check_608bec242744_5.matter = .yes ∧
      allocation check_608bec242744_5 x = .yes ∧ x.performed check_608bec242744_5.office check_608bec242744_5.matter = .no :=
  missing_iff _ _
example : tests check_608bec242744_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第三条（节选）　市、县（区）人民政府有关行政管理部门应当按照各自职责，做好推广、发展散装水泥、预拌混凝土和预拌砂浆的有关工作。
职责分工事项
-/
def check_1f655f44a267_3 : Rule := ⟨.allocated, "市、县（区）人民政府有关行政管理部门", "做好推广、发展散装水泥、预拌混凝土和预拌砂浆的有关工作"⟩
theorem rule_1f655f44a267_3 (x : Record) :
    assess check_1f655f44a267_3 x = .missing ↔
      x.inScope check_1f655f44a267_3.office check_1f655f44a267_3.matter = .yes ∧
      allocation check_1f655f44a267_3 x = .yes ∧ x.performed check_1f655f44a267_3.office check_1f655f44a267_3.matter = .no :=
  missing_iff _ _
example : tests check_1f655f44a267_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第五条（节选）　市、县（区）人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_ba6bf778f9ca_5 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_ba6bf778f9ca_5 (x : Record) :
    assess check_ba6bf778f9ca_5 x = .missing ↔
      x.inScope check_ba6bf778f9ca_5.office check_ba6bf778f9ca_5.matter = .yes ∧
      allocation check_ba6bf778f9ca_5 x = .yes ∧ x.performed check_ba6bf778f9ca_5.office check_ba6bf778f9ca_5.matter = .no :=
  missing_iff _ _
example : tests check_ba6bf778f9ca_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第四条（节选）　公安机关交通管理、发展改革、市场监督管理、交通运输、商务等有关部门应当按照各自职责做好机动车排放污染防治相关工作。
职责分工事项
-/
def check_f786fecdf63c_4 : Rule := ⟨.allocated, "公安机关交通管理、发展改革、市场监督管理、交通运输、商务等有关部门", "做好机动车排放污染防治相关工作"⟩
theorem rule_f786fecdf63c_4 (x : Record) :
    assess check_f786fecdf63c_4 x = .missing ↔
      x.inScope check_f786fecdf63c_4.office check_f786fecdf63c_4.matter = .yes ∧
      allocation check_f786fecdf63c_4 x = .yes ∧ x.performed check_f786fecdf63c_4.office check_f786fecdf63c_4.matter = .no :=
  missing_iff _ _
example : tests check_f786fecdf63c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南昌市涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
原文节选
第四条（节选）　市国家安全机关负责本市行政区域内建设项目涉及国家安全事项的审批和管理工作。
直接负责事项
-/
def check_34ea27415a29_4 : Rule := ⟨.direct, "市国家安全机关", "本市行政区域内建设项目涉及国家安全事项的审批和管理工作"⟩
theorem rule_34ea27415a29_4 (x : Record) :
    assess check_34ea27415a29_4 x = .missing ↔
      x.inScope check_34ea27415a29_4.office check_34ea27415a29_4.matter = .yes ∧
      allocation check_34ea27415a29_4 x = .yes ∧ x.performed check_34ea27415a29_4.office check_34ea27415a29_4.matter = .no :=
  missing_iff _ _
example : tests check_34ea27415a29_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十五条（节选）　公安机关负责对盗用燃气及其设施的查处；
直接负责事项
-/
def check_dfc427545f59_45 : Rule := ⟨.direct, "公安机关", "对盗用燃气及其设施的查处"⟩
theorem rule_dfc427545f59_45 (x : Record) :
    assess check_dfc427545f59_45 x = .missing ↔
      x.inScope check_dfc427545f59_45.office check_dfc427545f59_45.matter = .yes ∧
      allocation check_dfc427545f59_45 x = .yes ∧ x.performed check_dfc427545f59_45.office check_dfc427545f59_45.matter = .no :=
  missing_iff _ _
example : tests check_dfc427545f59_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第五条（节选）　公安机关交通管理部门负责电动自行车的登记、通行等道路交通安全管理。
直接负责事项
-/
def check_fc47150c1b83_5 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车的登记、通行等道路交通安全管理"⟩
theorem rule_fc47150c1b83_5 (x : Record) :
    assess check_fc47150c1b83_5 x = .missing ↔
      x.inScope check_fc47150c1b83_5.office check_fc47150c1b83_5.matter = .yes ∧
      allocation check_fc47150c1b83_5 x = .yes ∧ x.performed check_fc47150c1b83_5.office check_fc47150c1b83_5.matter = .no :=
  missing_iff _ _
example : tests check_fc47150c1b83_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第四条（节选）　市、县（区）人民政府市场监督管理部门负责电梯安全的监督管理工作。
直接负责事项
-/
def check_0b990ed5de5e_4 : Rule := ⟨.direct, "市、县（区）人民政府市场监督管理部门", "电梯安全的监督管理工作"⟩
theorem rule_0b990ed5de5e_4 (x : Record) :
    assess check_0b990ed5de5e_4 x = .missing ↔
      x.inScope check_0b990ed5de5e_4.office check_0b990ed5de5e_4.matter = .yes ∧
      allocation check_0b990ed5de5e_4 x = .yes ∧ x.performed check_0b990ed5de5e_4.office check_0b990ed5de5e_4.matter = .no :=
  missing_iff _ _
example : tests check_0b990ed5de5e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第八条（节选）　市以及县、区科学技术行政部门负责本行政区域内科学技术投入的指导、管理和协调工作。
直接负责事项
-/
def check_6314b74d9d4b_8 : Rule := ⟨.direct, "市以及县、区科学技术行政部门", "本行政区域内科学技术投入的指导、管理和协调工作"⟩
theorem rule_6314b74d9d4b_8 (x : Record) :
    assess check_6314b74d9d4b_8 x = .missing ↔
      x.inScope check_6314b74d9d4b_8.office check_6314b74d9d4b_8.matter = .yes ∧
      allocation check_6314b74d9d4b_8 x = .yes ∧ x.performed check_6314b74d9d4b_8.office check_6314b74d9d4b_8.matter = .no :=
  missing_iff _ _
example : tests check_6314b74d9d4b_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第六条（节选）　市教育行政部门负责本市职业教育工作的统筹规划、综合协调和宏观管理。
直接负责事项
-/
def check_d4e08f31507b_6 : Rule := ⟨.direct, "市教育行政部门", "本市职业教育工作的统筹规划、综合协调和宏观管理"⟩
theorem rule_d4e08f31507b_6 (x : Record) :
    assess check_d4e08f31507b_6 x = .missing ↔
      x.inScope check_d4e08f31507b_6.office check_d4e08f31507b_6.matter = .yes ∧
      allocation check_d4e08f31507b_6 x = .yes ∧ x.performed check_d4e08f31507b_6.office check_d4e08f31507b_6.matter = .no :=
  missing_iff _ _
example : tests check_d4e08f31507b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第二条（节选）　市人民政府外事主管部门负责南昌市荣誉市民（以下简称荣誉市民）工作的组织协调和日常服务保障。
直接负责事项
-/
def check_84a2604601ac_2 : Rule := ⟨.direct, "市人民政府外事主管部门", "南昌市荣誉市民（以下简称荣誉市民）工作的组织协调和日常服务保障"⟩
theorem rule_84a2604601ac_2 (x : Record) :
    assess check_84a2604601ac_2 x = .missing ↔
      x.inScope check_84a2604601ac_2.office check_84a2604601ac_2.matter = .yes ∧
      allocation check_84a2604601ac_2 x = .yes ∧ x.performed check_84a2604601ac_2.office check_84a2604601ac_2.matter = .no :=
  missing_iff _ _
example : tests check_84a2604601ac_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五条（节选）　市建设主管部门负责本市轨道交通建设的监督管理工作；
直接负责事项
-/
def check_28c96519ed73_5 : Rule := ⟨.direct, "市建设主管部门", "本市轨道交通建设的监督管理工作"⟩
theorem rule_28c96519ed73_5 (x : Record) :
    assess check_28c96519ed73_5 x = .missing ↔
      x.inScope check_28c96519ed73_5.office check_28c96519ed73_5.matter = .yes ∧
      allocation check_28c96519ed73_5 x = .yes ∧ x.performed check_28c96519ed73_5.office check_28c96519ed73_5.matter = .no :=
  missing_iff _ _
example : tests check_28c96519ed73_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第六条（节选）　市、县（区）人民政府交通运输主管部门负责饮用水水源保护区、准保护区内船舶污染水域的防治以及对码头实施监督管理。
直接负责事项
-/
def check_acf80030145a_6 : Rule := ⟨.direct, "市、县（区）人民政府交通运输主管部门", "饮用水水源保护区、准保护区内船舶污染水域的防治以及对码头实施监督管理"⟩
theorem rule_acf80030145a_6 (x : Record) :
    assess check_acf80030145a_6 x = .missing ↔
      x.inScope check_acf80030145a_6.office check_acf80030145a_6.matter = .yes ∧
      allocation check_acf80030145a_6 x = .yes ∧ x.performed check_acf80030145a_6.office check_acf80030145a_6.matter = .no :=
  missing_iff _ _
example : tests check_acf80030145a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
