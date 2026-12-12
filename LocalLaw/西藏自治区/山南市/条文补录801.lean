import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第五条（节选）　县级以上人民政府农业农村与乡村振兴主管部门负责本行政区域内农牧区人居环境治理的协调督促和监督管理工作。
直接负责事项
-/
def check_f82f8e034892_5 : Rule := ⟨.direct, "县级以上人民政府农业农村与乡村振兴主管部门", "本行政区域内农牧区人居环境治理的协调督促和监督管理工作"⟩
theorem rule_f82f8e034892_5 (x : Record) :
    assess check_f82f8e034892_5 x = .missing ↔
      x.inScope check_f82f8e034892_5.office check_f82f8e034892_5.matter = .yes ∧
      allocation check_f82f8e034892_5 x = .yes ∧ x.performed check_f82f8e034892_5.office check_f82f8e034892_5.matter = .no :=
  missing_iff _ _
example : tests check_f82f8e034892_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十条（节选）　县级以上人民政府负责本辖区农牧区人居环境治理规划编制工作。
直接负责事项
-/
def check_f82f8e034892_10 : Rule := ⟨.direct, "县级以上人民政府", "本辖区农牧区人居环境治理规划编制工作"⟩
theorem rule_f82f8e034892_10 (x : Record) :
    assess check_f82f8e034892_10 x = .missing ↔
      x.inScope check_f82f8e034892_10.office check_f82f8e034892_10.matter = .yes ∧
      allocation check_f82f8e034892_10 x = .yes ∧ x.performed check_f82f8e034892_10.office check_f82f8e034892_10.matter = .no :=
  missing_iff _ _
example : tests check_f82f8e034892_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第六条（节选）　民政部门负责城乡社区治理的组织协调、指导、检查和考核工作。
直接负责事项
-/
def check_22bdd2e2cd33_6 : Rule := ⟨.direct, "民政部门", "城乡社区治理的组织协调、指导、检查和考核工作"⟩
theorem rule_22bdd2e2cd33_6 (x : Record) :
    assess check_22bdd2e2cd33_6 x = .missing ↔
      x.inScope check_22bdd2e2cd33_6.office check_22bdd2e2cd33_6.matter = .yes ∧
      allocation check_22bdd2e2cd33_6 x = .yes ∧ x.performed check_22bdd2e2cd33_6.office check_22bdd2e2cd33_6.matter = .no :=
  missing_iff _ _
example : tests check_22bdd2e2cd33_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第六条（节选）　市、县（区、市）人民政府文化和旅游主管部门负责促进文化旅游融合发展的统筹协调、行业指导、公共服务、监督管理和人才储备等工作。
直接负责事项
-/
def check_1e7beb315855_6 : Rule := ⟨.direct, "市、县（区、市）人民政府文化和旅游主管部门", "促进文化旅游融合发展的统筹协调、行业指导、公共服务、监督管理和人才储备等工作"⟩
theorem rule_1e7beb315855_6 (x : Record) :
    assess check_1e7beb315855_6 x = .missing ↔
      x.inScope check_1e7beb315855_6.office check_1e7beb315855_6.matter = .yes ∧
      allocation check_1e7beb315855_6 x = .yes ∧ x.performed check_1e7beb315855_6.office check_1e7beb315855_6.matter = .no :=
  missing_iff _ _
example : tests check_1e7beb315855_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第五条（节选）　林业草原主管部门负责沙棘林的保护和管理工作。
直接负责事项
-/
def check_3a5d26d120e7_5 : Rule := ⟨.direct, "林业草原主管部门", "沙棘林的保护和管理工作"⟩
theorem rule_3a5d26d120e7_5 (x : Record) :
    assess check_3a5d26d120e7_5 x = .missing ↔
      x.inScope check_3a5d26d120e7_5.office check_3a5d26d120e7_5.matter = .yes ∧
      allocation check_3a5d26d120e7_5 x = .yes ∧ x.performed check_3a5d26d120e7_5.office check_3a5d26d120e7_5.matter = .no :=
  missing_iff _ _
example : tests check_3a5d26d120e7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第六条（节选）　市、县（区）自然资源主管部门负责本行政区域内砂石料矿产资源的监督管理工作。
直接负责事项
-/
def check_ad216f7c397d_6 : Rule := ⟨.direct, "市、县（区）自然资源主管部门", "本行政区域内砂石料矿产资源的监督管理工作"⟩
theorem rule_ad216f7c397d_6 (x : Record) :
    assess check_ad216f7c397d_6 x = .missing ↔
      x.inScope check_ad216f7c397d_6.office check_ad216f7c397d_6.matter = .yes ∧
      allocation check_ad216f7c397d_6 x = .yes ∧ x.performed check_ad216f7c397d_6.office check_ad216f7c397d_6.matter = .no :=
  missing_iff _ _
example : tests check_ad216f7c397d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十三条（节选）　常务委员会负责地方性法规草案起草工作的组织和指导。
直接负责事项
-/
def check_c9885e79679d_13 : Rule := ⟨.direct, "常务委员会", "地方性法规草案起草工作的组织和指导"⟩
theorem rule_c9885e79679d_13 (x : Record) :
    assess check_c9885e79679d_13 x = .missing ↔
      x.inScope check_c9885e79679d_13.office check_c9885e79679d_13.matter = .yes ∧
      allocation check_c9885e79679d_13 x = .yes ∧ x.performed check_c9885e79679d_13.office check_c9885e79679d_13.matter = .no :=
  missing_iff _ _
example : tests check_c9885e79679d_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第五条（节选）　贡嘎县、浪卡子县人民政府负责所辖行政区域内的羊卓雍错保护工作。
直接负责事项
-/
def check_0a781e34c219_5 : Rule := ⟨.direct, "贡嘎县、浪卡子县人民政府", "所辖行政区域内的羊卓雍错保护工作"⟩
theorem rule_0a781e34c219_5 (x : Record) :
    assess check_0a781e34c219_5 x = .missing ↔
      x.inScope check_0a781e34c219_5.office check_0a781e34c219_5.matter = .yes ∧
      allocation check_0a781e34c219_5 x = .yes ∧ x.performed check_0a781e34c219_5.office check_0a781e34c219_5.matter = .no :=
  missing_iff _ _
example : tests check_0a781e34c219_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第七条（节选）　发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、旅游、林业和草原等部门按照各自职责，做好羊卓雍错保护工作。
职责分工事项
-/
def check_0a781e34c219_7 : Rule := ⟨.allocated, "发展和改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、旅游、林业和草原等部门", "做好羊卓雍错保护工作"⟩
theorem rule_0a781e34c219_7 (x : Record) :
    assess check_0a781e34c219_7 x = .missing ↔
      x.inScope check_0a781e34c219_7.office check_0a781e34c219_7.matter = .yes ∧
      allocation check_0a781e34c219_7 x = .yes ∧ x.performed check_0a781e34c219_7.office check_0a781e34c219_7.matter = .no :=
  missing_iff _ _
example : tests check_0a781e34c219_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第六条（节选）　市、县（区、市）、乡镇人民政府负责本行政区域内饮用水水源地保护工作。
直接负责事项
-/
def check_aa2f5b14d9e3_6 : Rule := ⟨.direct, "市、县（区、市）、乡镇人民政府", "本行政区域内饮用水水源地保护工作"⟩
theorem rule_aa2f5b14d9e3_6 (x : Record) :
    assess check_aa2f5b14d9e3_6 x = .missing ↔
      x.inScope check_aa2f5b14d9e3_6.office check_aa2f5b14d9e3_6.matter = .yes ∧
      allocation check_aa2f5b14d9e3_6 x = .yes ∧ x.performed check_aa2f5b14d9e3_6.office check_aa2f5b14d9e3_6.matter = .no :=
  missing_iff _ _
example : tests check_aa2f5b14d9e3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第七条（节选）　自然资源、住房城乡建设、水行政、农业农村、卫生健康、林业和草原、城市管理等部门在各自职责范围内做好对饮用水水源地保护工作。
职责分工事项
-/
def check_aa2f5b14d9e3_7 : Rule := ⟨.allocated, "自然资源、住房城乡建设、水行政、农业农村、卫生健康、林业和草原、城市管理等部门", "做好对饮用水水源地保护工作"⟩
theorem rule_aa2f5b14d9e3_7 (x : Record) :
    assess check_aa2f5b14d9e3_7 x = .missing ↔
      x.inScope check_aa2f5b14d9e3_7.office check_aa2f5b14d9e3_7.matter = .yes ∧
      allocation check_aa2f5b14d9e3_7 x = .yes ∧ x.performed check_aa2f5b14d9e3_7.office check_aa2f5b14d9e3_7.matter = .no :=
  missing_iff _ _
example : tests check_aa2f5b14d9e3_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
