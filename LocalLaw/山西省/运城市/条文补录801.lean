import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第四条（节选）　市人民政府水行政主管部门负责本行政区域内古堆泉水资源保护的管理和监督。
直接负责事项
-/
def check_a5a2842ebe55_4 : Rule := ⟨.direct, "市人民政府水行政主管部门", "本行政区域内古堆泉水资源保护的管理和监督"⟩
theorem rule_a5a2842ebe55_4 (x : Record) :
    assess check_a5a2842ebe55_4 x = .missing ↔
      x.inScope check_a5a2842ebe55_4.office check_a5a2842ebe55_4.matter = .yes ∧
      allocation check_a5a2842ebe55_4 x = .yes ∧ x.performed check_a5a2842ebe55_4.office check_a5a2842ebe55_4.matter = .no :=
  missing_iff _ _
example : tests check_a5a2842ebe55_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《运城市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83ba682172a1
原文节选
第五条（节选）　国家湿地公园管理机构负责国家湿地公园保护管理的具体工作。
直接负责事项
-/
def check_e4ea228da7ef_5 : Rule := ⟨.direct, "国家湿地公园管理机构", "国家湿地公园保护管理的具体工作"⟩
theorem rule_e4ea228da7ef_5 (x : Record) :
    assess check_e4ea228da7ef_5 x = .missing ↔
      x.inScope check_e4ea228da7ef_5.office check_e4ea228da7ef_5.matter = .yes ∧
      allocation check_e4ea228da7ef_5 x = .yes ∧ x.performed check_e4ea228da7ef_5.office check_e4ea228da7ef_5.matter = .no :=
  missing_iff _ _
example : tests check_e4ea228da7ef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责本行政区域内的建筑垃圾管理工作。
直接负责事项
-/
def check_0896c1ab7523_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "本行政区域内的建筑垃圾管理工作"⟩
theorem rule_0896c1ab7523_5 (x : Record) :
    assess check_0896c1ab7523_5 x = .missing ↔
      x.inScope check_0896c1ab7523_5.office check_0896c1ab7523_5.matter = .yes ∧
      allocation check_0896c1ab7523_5 x = .yes ∧ x.performed check_0896c1ab7523_5.office check_0896c1ab7523_5.matter = .no :=
  missing_iff _ _
example : tests check_0896c1ab7523_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《运城市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关、住房和城乡建设、城市管理、行政审批服务管理、自然资源、市场监督管理、财政等有关部门在各自的职责范围内，负责居民住宅区消防安全管理的相关工作。
职责分工事项
-/
def check_f236c8fc8fb0_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府公安机关、住房和城乡建设、城市管理、行政审批服务管理、自然资源、市场监督管理、财政等有关部门", "负责居民住宅区消防安全管理的相关工作"⟩
theorem rule_f236c8fc8fb0_5 (x : Record) :
    assess check_f236c8fc8fb0_5 x = .missing ↔
      x.inScope check_f236c8fc8fb0_5.office check_f236c8fc8fb0_5.matter = .yes ∧
      allocation check_f236c8fc8fb0_5 x = .yes ∧ x.performed check_f236c8fc8fb0_5.office check_f236c8fc8fb0_5.matter = .no :=
  missing_iff _ _
example : tests check_f236c8fc8fb0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第六条（节选）　流域内县（市、区）人民政府负责本行政区域内涑水河流域生态修复与保护工作。
直接负责事项
-/
def check_9e1b5bf1216a_6 : Rule := ⟨.direct, "流域内县（市、区）人民政府", "本行政区域内涑水河流域生态修复与保护工作"⟩
theorem rule_9e1b5bf1216a_6 (x : Record) :
    assess check_9e1b5bf1216a_6 x = .missing ↔
      x.inScope check_9e1b5bf1216a_6.office check_9e1b5bf1216a_6.matter = .yes ∧
      allocation check_9e1b5bf1216a_6 x = .yes ∧ x.performed check_9e1b5bf1216a_6.office check_9e1b5bf1216a_6.matter = .no :=
  missing_iff _ _
example : tests check_9e1b5bf1216a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责电动自行车登记和道路通行管理工作。
直接负责事项
-/
def check_d2a646298fb4_5 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "电动自行车登记和道路通行管理工作"⟩
theorem rule_d2a646298fb4_5 (x : Record) :
    assess check_d2a646298fb4_5 x = .missing ↔
      x.inScope check_d2a646298fb4_5.office check_d2a646298fb4_5.matter = .yes ∧
      allocation check_d2a646298fb4_5 x = .yes ∧ x.performed check_d2a646298fb4_5.office check_d2a646298fb4_5.matter = .no :=
  missing_iff _ _
example : tests check_d2a646298fb4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第四条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门负责电梯安全监督管理工作。
直接负责事项
-/
def check_06d3b005f081_4 : Rule := ⟨.direct, "市、县（市、区）人民政府特种设备安全监督管理部门", "电梯安全监督管理工作"⟩
theorem rule_06d3b005f081_4 (x : Record) :
    assess check_06d3b005f081_4 x = .missing ↔
      x.inScope check_06d3b005f081_4.office check_06d3b005f081_4.matter = .yes ∧
      allocation check_06d3b005f081_4 x = .yes ∧ x.performed check_06d3b005f081_4.office check_06d3b005f081_4.matter = .no :=
  missing_iff _ _
example : tests check_06d3b005f081_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
