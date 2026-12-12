import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第六条（节选）　市人民政府水行政主管部门负责对四方井水库饮用水水源保护范围内的水资源、河道采砂、水域岸线、水土流失、涉水工程设施建设实施统一监督管理。
直接负责事项
-/
def check_8c1344660cc4_6 : Rule := ⟨.direct, "市人民政府水行政主管部门", "对四方井水库饮用水水源保护范围内的水资源、河道采砂、水域岸线、水土流失、涉水工程设施建设实施统一监督管理"⟩
theorem rule_8c1344660cc4_6 (x : Record) :
    assess check_8c1344660cc4_6 x = .missing ↔
      x.inScope check_8c1344660cc4_6.office check_8c1344660cc4_6.matter = .yes ∧
      allocation check_8c1344660cc4_6 x = .yes ∧ x.performed check_8c1344660cc4_6.office check_8c1344660cc4_6.matter = .no :=
  missing_iff _ _
example : tests check_8c1344660cc4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第六条（节选）　市、县（市、区）人民政府市场监督管理部门负责农贸市场经营秩序和食品安全的监督管理。
直接负责事项
-/
def check_b3ff1089132b_6 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "农贸市场经营秩序和食品安全的监督管理"⟩
theorem rule_b3ff1089132b_6 (x : Record) :
    assess check_b3ff1089132b_6 x = .missing ↔
      x.inScope check_b3ff1089132b_6.office check_b3ff1089132b_6.matter = .yes ∧
      allocation check_b3ff1089132b_6 x = .yes ∧ x.performed check_b3ff1089132b_6.office check_b3ff1089132b_6.matter = .no :=
  missing_iff _ _
example : tests check_b3ff1089132b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第五条（节选）　市、县（市、区）城市市容和环境卫生主管部门负责本行政区域内城市市容和环境卫生管理工作。
直接负责事项
-/
def check_55eb2ab81a46_5 : Rule := ⟨.direct, "市、县（市、区）城市市容和环境卫生主管部门", "本行政区域内城市市容和环境卫生管理工作"⟩
theorem rule_55eb2ab81a46_5 (x : Record) :
    assess check_55eb2ab81a46_5 x = .missing ↔
      x.inScope check_55eb2ab81a46_5.office check_55eb2ab81a46_5.matter = .yes ∧
      allocation check_55eb2ab81a46_5 x = .yes ∧ x.performed check_55eb2ab81a46_5.office check_55eb2ab81a46_5.matter = .no :=
  missing_iff _ _
example : tests check_55eb2ab81a46_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第三条（节选）　住房和城乡建设主管部门负责居民住宅区新建、改建、扩建建设工程的消防设计审查、消防验收、备案和抽查工作；
直接负责事项
-/
def check_480bd6c2e2fc_3 : Rule := ⟨.direct, "住房和城乡建设主管部门", "居民住宅区新建、改建、扩建建设工程的消防设计审查、消防验收、备案和抽查工作"⟩
theorem rule_480bd6c2e2fc_3 (x : Record) :
    assess check_480bd6c2e2fc_3 x = .missing ↔
      x.inScope check_480bd6c2e2fc_3.office check_480bd6c2e2fc_3.matter = .yes ∧
      allocation check_480bd6c2e2fc_3 x = .yes ∧ x.performed check_480bd6c2e2fc_3.office check_480bd6c2e2fc_3.matter = .no :=
  missing_iff _ _
example : tests check_480bd6c2e2fc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第五条（节选）　市人民政府负责温汤地热水资源的统一保护和管理工作。
直接负责事项
-/
def check_5d64c4002b64_5 : Rule := ⟨.direct, "市人民政府", "温汤地热水资源的统一保护和管理工作"⟩
theorem rule_5d64c4002b64_5 (x : Record) :
    assess check_5d64c4002b64_5 x = .missing ↔
      x.inScope check_5d64c4002b64_5.office check_5d64c4002b64_5.matter = .yes ∧
      allocation check_5d64c4002b64_5 x = .yes ∧ x.performed check_5d64c4002b64_5.office check_5d64c4002b64_5.matter = .no :=
  missing_iff _ _
example : tests check_5d64c4002b64_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第七条（节选）　水利、国土资源、环保、住建、规划、城管、物价、市场和质量监督、卫生、公安、林业、农业、旅游等主管部门应当按照各自职责，共同做好温汤地热水资源的保护管理工作。
职责分工事项
-/
def check_5d64c4002b64_7 : Rule := ⟨.allocated, "水利、国土资源、环保、住建、规划、城管、物价、市场和质量监督、卫生、公安、林业、农业、旅游等主管部门", "共同做好温汤地热水资源的保护管理工作"⟩
theorem rule_5d64c4002b64_7 (x : Record) :
    assess check_5d64c4002b64_7 x = .missing ↔
      x.inScope check_5d64c4002b64_7.office check_5d64c4002b64_7.matter = .yes ∧
      allocation check_5d64c4002b64_7 x = .yes ∧ x.performed check_5d64c4002b64_7.office check_5d64c4002b64_7.matter = .no :=
  missing_iff _ _
example : tests check_5d64c4002b64_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
