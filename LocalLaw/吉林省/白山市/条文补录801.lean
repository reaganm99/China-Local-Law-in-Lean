import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第三十五条（节选）　常务委员会法制工作机构负责编制立法规划和拟定年度立法计划。
直接负责事项
-/
def check_443cceb2e3e1_35 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划和拟定年度立法计划"⟩
theorem rule_443cceb2e3e1_35 (x : Record) :
    assess check_443cceb2e3e1_35 x = .missing ↔
      x.inScope check_443cceb2e3e1_35.office check_443cceb2e3e1_35.matter = .yes ∧
      allocation check_443cceb2e3e1_35 x = .yes ∧ x.performed check_443cceb2e3e1_35.office check_443cceb2e3e1_35.matter = .no :=
  missing_iff _ _
example : tests check_443cceb2e3e1_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第五条（节选）　农业农村、城市管理行政执法、市场监督管理、住房和城乡建设、卫生健康、财政等部门按照各自职责，负责养犬管理相关工作。
职责分工事项
-/
def check_95e45d76a4ab_5 : Rule := ⟨.allocated, "农业农村、城市管理行政执法、市场监督管理、住房和城乡建设、卫生健康、财政等部门", "负责养犬管理相关工作"⟩
theorem rule_95e45d76a4ab_5 (x : Record) :
    assess check_95e45d76a4ab_5 x = .missing ↔
      x.inScope check_95e45d76a4ab_5.office check_95e45d76a4ab_5.matter = .yes ∧
      allocation check_95e45d76a4ab_5 x = .yes ∧ x.performed check_95e45d76a4ab_5.office check_95e45d76a4ab_5.matter = .no :=
  missing_iff _ _
example : tests check_95e45d76a4ab_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第五条（节选）　市、县（市、区）农业农村主管部门负责本行政区域内农村人居环境治理的综合协调、组织推动和监督管理工作。
直接负责事项
-/
def check_1b4b68a579c9_5 : Rule := ⟨.direct, "市、县（市、区）农业农村主管部门", "本行政区域内农村人居环境治理的综合协调、组织推动和监督管理工作"⟩
theorem rule_1b4b68a579c9_5 (x : Record) :
    assess check_1b4b68a579c9_5 x = .missing ↔
      x.inScope check_1b4b68a579c9_5.office check_1b4b68a579c9_5.matter = .yes ∧
      allocation check_1b4b68a579c9_5 x = .yes ∧ x.performed check_1b4b68a579c9_5.office check_1b4b68a579c9_5.matter = .no :=
  missing_iff _ _
example : tests check_1b4b68a579c9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第三条（节选）　市、区人民政府城市市容和环境卫生行政主管部门负责本行政区域内建筑外立面的日常监督工作。
直接负责事项
-/
def check_d2c355d8f302_3 : Rule := ⟨.direct, "市、区人民政府城市市容和环境卫生行政主管部门", "本行政区域内建筑外立面的日常监督工作"⟩
theorem rule_d2c355d8f302_3 (x : Record) :
    assess check_d2c355d8f302_3 x = .missing ↔
      x.inScope check_d2c355d8f302_3.office check_d2c355d8f302_3.matter = .yes ∧
      allocation check_d2c355d8f302_3 x = .yes ∧ x.performed check_d2c355d8f302_3.office check_d2c355d8f302_3.matter = .no :=
  missing_iff _ _
example : tests check_d2c355d8f302_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第三条（节选）　城市管理行政主管部门负责本行政区域内户外广告和招牌设置的监督管理工作。
直接负责事项
-/
def check_966d6c2c0b57_3 : Rule := ⟨.direct, "城市管理行政主管部门", "本行政区域内户外广告和招牌设置的监督管理工作"⟩
theorem rule_966d6c2c0b57_3 (x : Record) :
    assess check_966d6c2c0b57_3 x = .missing ↔
      x.inScope check_966d6c2c0b57_3.office check_966d6c2c0b57_3.matter = .yes ∧
      allocation check_966d6c2c0b57_3 x = .yes ∧ x.performed check_966d6c2c0b57_3.office check_966d6c2c0b57_3.matter = .no :=
  missing_iff _ _
example : tests check_966d6c2c0b57_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第四条（节选）　县（市、区）城市管理行政执法部门负责本行政区域内的城市管理行政执法工作。
直接负责事项
-/
def check_081176c8c6fd_4 : Rule := ⟨.direct, "县（市、区）城市管理行政执法部门", "本行政区域内的城市管理行政执法工作"⟩
theorem rule_081176c8c6fd_4 (x : Record) :
    assess check_081176c8c6fd_4 x = .missing ↔
      x.inScope check_081176c8c6fd_4.office check_081176c8c6fd_4.matter = .yes ∧
      allocation check_081176c8c6fd_4 x = .yes ∧ x.performed check_081176c8c6fd_4.office check_081176c8c6fd_4.matter = .no :=
  missing_iff _ _
example : tests check_081176c8c6fd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第九条（节选）　市城市管理行政执法部门负责跨区域、重大复杂违法违规案件以及市人民政府交办案件的查处；
直接负责事项
-/
def check_081176c8c6fd_9 : Rule := ⟨.direct, "市城市管理行政执法部门", "跨区域、重大复杂违法违规案件以及市人民政府交办案件的查处"⟩
theorem rule_081176c8c6fd_9 (x : Record) :
    assess check_081176c8c6fd_9 x = .missing ↔
      x.inScope check_081176c8c6fd_9.office check_081176c8c6fd_9.matter = .yes ∧
      allocation check_081176c8c6fd_9 x = .yes ∧ x.performed check_081176c8c6fd_9.office check_081176c8c6fd_9.matter = .no :=
  missing_iff _ _
example : tests check_081176c8c6fd_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第四条（节选）　市、县（市、区）人民政府城市绿化主管部门负责本辖区内城市绿化工作。
直接负责事项
-/
def check_a3f9aa505df8_4 : Rule := ⟨.direct, "市、县（市、区）人民政府城市绿化主管部门", "本辖区内城市绿化工作"⟩
theorem rule_a3f9aa505df8_4 (x : Record) :
    assess check_a3f9aa505df8_4 x = .missing ↔
      x.inScope check_a3f9aa505df8_4.office check_a3f9aa505df8_4.matter = .yes ∧
      allocation check_a3f9aa505df8_4 x = .yes ∧ x.performed check_a3f9aa505df8_4.office check_a3f9aa505df8_4.matter = .no :=
  missing_iff _ _
example : tests check_a3f9aa505df8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第四条（节选）　应急管理、住房和城乡建设、公安、自然资源、城市管理行政执法、市场监督管理、民政等有关部门按照各自职责依法做好居民住宅区消防安全管理工作。
职责分工事项
-/
def check_2fd8bc6eea64_4 : Rule := ⟨.allocated, "应急管理、住房和城乡建设、公安、自然资源、城市管理行政执法、市场监督管理、民政等有关部门", "依法做好居民住宅区消防安全管理工作"⟩
theorem rule_2fd8bc6eea64_4 (x : Record) :
    assess check_2fd8bc6eea64_4 x = .missing ↔
      x.inScope check_2fd8bc6eea64_4.office check_2fd8bc6eea64_4.matter = .yes ∧
      allocation check_2fd8bc6eea64_4 x = .yes ∧ x.performed check_2fd8bc6eea64_4.office check_2fd8bc6eea64_4.matter = .no :=
  missing_iff _ _
example : tests check_2fd8bc6eea64_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第四条（节选）　市、区人民政府市政设施行政主管部门负责市政设施的监督、管理工作。
直接负责事项
-/
def check_d42ab9f75bbe_4 : Rule := ⟨.direct, "市、区人民政府市政设施行政主管部门", "市政设施的监督、管理工作"⟩
theorem rule_d42ab9f75bbe_4 (x : Record) :
    assess check_d42ab9f75bbe_4 x = .missing ↔
      x.inScope check_d42ab9f75bbe_4.office check_d42ab9f75bbe_4.matter = .yes ∧
      allocation check_d42ab9f75bbe_4 x = .yes ∧ x.performed check_d42ab9f75bbe_4.office check_d42ab9f75bbe_4.matter = .no :=
  missing_iff _ _
example : tests check_d42ab9f75bbe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第五条（节选）　靖宇县文物保护主管部门负责对杨靖宇将军殉国地文物的监督管理工作。
直接负责事项
-/
def check_a37af1cb31b6_5 : Rule := ⟨.direct, "靖宇县文物保护主管部门", "对杨靖宇将军殉国地文物的监督管理工作"⟩
theorem rule_a37af1cb31b6_5 (x : Record) :
    assess check_a37af1cb31b6_5 x = .missing ↔
      x.inScope check_a37af1cb31b6_5.office check_a37af1cb31b6_5.matter = .yes ∧
      allocation check_a37af1cb31b6_5 x = .yes ∧ x.performed check_a37af1cb31b6_5.office check_a37af1cb31b6_5.matter = .no :=
  missing_iff _ _
example : tests check_a37af1cb31b6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第四条（节选）　发展和改革、财政、文化和旅游、自然资源、林业、公安、应急等部门应当在各自职责范围内，依法做好石人血泪山保护相关工作。
职责分工事项
-/
def check_97fb5d52596e_4 : Rule := ⟨.allocated, "发展和改革、财政、文化和旅游、自然资源、林业、公安、应急等部门", "依法做好石人血泪山保护相关工作"⟩
theorem rule_97fb5d52596e_4 (x : Record) :
    assess check_97fb5d52596e_4 x = .missing ↔
      x.inScope check_97fb5d52596e_4.office check_97fb5d52596e_4.matter = .yes ∧
      allocation check_97fb5d52596e_4 x = .yes ∧ x.performed check_97fb5d52596e_4.office check_97fb5d52596e_4.matter = .no :=
  missing_iff _ _
example : tests check_97fb5d52596e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第四条（节选）　市发改、财政、工信、环保、水务、公安、住建、交运、民政、林业、卫计、国土资源等部门按照各自职责做好西北岔水库饮用水水源保护工作。
职责分工事项
-/
def check_4c3cfbd4396d_4 : Rule := ⟨.allocated, "市发改、财政、工信、环保、水务、公安、住建、交运、民政、林业、卫计、国土资源等部门", "做好西北岔水库饮用水水源保护工作"⟩
theorem rule_4c3cfbd4396d_4 (x : Record) :
    assess check_4c3cfbd4396d_4 x = .missing ↔
      x.inScope check_4c3cfbd4396d_4.office check_4c3cfbd4396d_4.matter = .yes ∧
      allocation check_4c3cfbd4396d_4 x = .yes ∧ x.performed check_4c3cfbd4396d_4.office check_4c3cfbd4396d_4.matter = .no :=
  missing_iff _ _
example : tests check_4c3cfbd4396d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第二十四条（节选）　市人民政府住房和城乡建设部门负责从西北岔水库大发电站流量计至浑江区供水设施的维护监督和管理；
直接负责事项
-/
def check_4c3cfbd4396d_24 : Rule := ⟨.direct, "市人民政府住房和城乡建设部门", "从西北岔水库大发电站流量计至浑江区供水设施的维护监督和管理"⟩
theorem rule_4c3cfbd4396d_24 (x : Record) :
    assess check_4c3cfbd4396d_24 x = .missing ↔
      x.inScope check_4c3cfbd4396d_24.office check_4c3cfbd4396d_24.matter = .yes ∧
      allocation check_4c3cfbd4396d_24 x = .yes ∧ x.performed check_4c3cfbd4396d_24.office check_4c3cfbd4396d_24.matter = .no :=
  missing_iff _ _
example : tests check_4c3cfbd4396d_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第五条（节选）　环境卫生主管部门负责对餐厨垃圾投放、收运、处理进行监督管理。
直接负责事项
-/
def check_807655db570e_5 : Rule := ⟨.direct, "环境卫生主管部门", "对餐厨垃圾投放、收运、处理进行监督管理"⟩
theorem rule_807655db570e_5 (x : Record) :
    assess check_807655db570e_5 x = .missing ↔
      x.inScope check_807655db570e_5.office check_807655db570e_5.matter = .yes ∧
      allocation check_807655db570e_5 x = .yes ∧ x.performed check_807655db570e_5.office check_807655db570e_5.matter = .no :=
  missing_iff _ _
example : tests check_807655db570e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
