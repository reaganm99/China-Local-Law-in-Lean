import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第六条（节选）　发展改革部门负责明确机动车停放服务收费定价形式；
直接负责事项
-/
def check_1bd7a1e7e2e0_6 : Rule := ⟨.direct, "发展改革部门", "明确机动车停放服务收费定价形式"⟩
theorem rule_1bd7a1e7e2e0_6 (x : Record) :
    assess check_1bd7a1e7e2e0_6 x = .missing ↔
      x.inScope check_1bd7a1e7e2e0_6.office check_1bd7a1e7e2e0_6.matter = .yes ∧
      allocation check_1bd7a1e7e2e0_6 x = .yes ∧ x.performed check_1bd7a1e7e2e0_6.office check_1bd7a1e7e2e0_6.matter = .no :=
  missing_iff _ _
example : tests check_1bd7a1e7e2e0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第六条（节选）　市、县（市、区）人民政府有关部门在各自职责范围内做好全民阅读促进相关工作。
职责分工事项
-/
def check_0c6c2b6f14c4_6 : Rule := ⟨.allocated, "市、县（市、区）人民政府有关部门", "做好全民阅读促进相关工作"⟩
theorem rule_0c6c2b6f14c4_6 (x : Record) :
    assess check_0c6c2b6f14c4_6 x = .missing ↔
      x.inScope check_0c6c2b6f14c4_6.office check_0c6c2b6f14c4_6.matter = .yes ∧
      allocation check_0c6c2b6f14c4_6 x = .yes ∧ x.performed check_0c6c2b6f14c4_6.office check_0c6c2b6f14c4_6.matter = .no :=
  missing_iff _ _
example : tests check_0c6c2b6f14c4_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第四条（节选）　城市管理部门负责养犬影响市容环境卫生等相关管理工作。
直接负责事项
-/
def check_65ac9a69cffc_4 : Rule := ⟨.direct, "城市管理部门", "养犬影响市容环境卫生等相关管理工作"⟩
theorem rule_65ac9a69cffc_4 (x : Record) :
    assess check_65ac9a69cffc_4 x = .missing ↔
      x.inScope check_65ac9a69cffc_4.office check_65ac9a69cffc_4.matter = .yes ∧
      allocation check_65ac9a69cffc_4 x = .yes ∧ x.performed check_65ac9a69cffc_4.office check_65ac9a69cffc_4.matter = .no :=
  missing_iff _ _
example : tests check_65ac9a69cffc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第六条（节选）　发展改革、财政、自然资源和规划、住房城乡建设、应急管理、市场监督管理、人力资源和社会保障等部门按照各自职责，做好养老服务相关工作。
职责分工事项
-/
def check_bd1639866ec0_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、住房城乡建设、应急管理、市场监督管理、人力资源和社会保障等部门", "做好养老服务相关工作"⟩
theorem rule_bd1639866ec0_6 (x : Record) :
    assess check_bd1639866ec0_6 x = .missing ↔
      x.inScope check_bd1639866ec0_6.office check_bd1639866ec0_6.matter = .yes ∧
      allocation check_bd1639866ec0_6 x = .yes ∧ x.performed check_bd1639866ec0_6.office check_bd1639866ec0_6.matter = .no :=
  missing_iff _ _
example : tests check_bd1639866ec0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第五条（节选）　发展改革、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、农业农村、海洋发展和渔业、文化和旅游等部门按照各自职责，负责养马岛及其周边海域生态环境保护工作。
职责分工事项
-/
def check_9f80de44b6b3_5 : Rule := ⟨.allocated, "发展改革、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、农业农村、海洋发展和渔业、文化和旅游等部门", "负责养马岛及其周边海域生态环境保护工作"⟩
theorem rule_9f80de44b6b3_5 (x : Record) :
    assess check_9f80de44b6b3_5 x = .missing ↔
      x.inScope check_9f80de44b6b3_5.office check_9f80de44b6b3_5.matter = .yes ∧
      allocation check_9f80de44b6b3_5 x = .yes ∧ x.performed check_9f80de44b6b3_5.office check_9f80de44b6b3_5.matter = .no :=
  missing_iff _ _
example : tests check_9f80de44b6b3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第四条（节选）　市、区（市）人民政府城市供水行政主管部门负责本辖区城市供水监督管理工作。
直接负责事项
-/
def check_331ac3496683_4 : Rule := ⟨.direct, "市、区（市）人民政府城市供水行政主管部门", "本辖区城市供水监督管理工作"⟩
theorem rule_331ac3496683_4 (x : Record) :
    assess check_331ac3496683_4 x = .missing ↔
      x.inScope check_331ac3496683_4.office check_331ac3496683_4.matter = .yes ∧
      allocation check_331ac3496683_4 x = .yes ∧ x.performed check_331ac3496683_4.office check_331ac3496683_4.matter = .no :=
  missing_iff _ _
example : tests check_331ac3496683_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第七条（节选）　其他负有安全生产监督管理职责的部门在各自职责范围内依法对有关行业、领域的安全生产工作实施监督管理。
职责分工事项
-/
def check_a3518b1c0700_7 : Rule := ⟨.allocated, "其他负有安全生产监督管理职责的部门", "依法对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_a3518b1c0700_7 (x : Record) :
    assess check_a3518b1c0700_7 x = .missing ↔
      x.inScope check_a3518b1c0700_7.office check_a3518b1c0700_7.matter = .yes ∧
      allocation check_a3518b1c0700_7 x = .yes ∧ x.performed check_a3518b1c0700_7.office check_a3518b1c0700_7.matter = .no :=
  missing_iff _ _
example : tests check_a3518b1c0700_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第八条（节选）　自然资源和规划部门负责山体保护的监督管理工作。
直接负责事项
-/
def check_7fc810291c8b_8 : Rule := ⟨.direct, "自然资源和规划部门", "山体保护的监督管理工作"⟩
theorem rule_7fc810291c8b_8 (x : Record) :
    assess check_7fc810291c8b_8 x = .missing ↔
      x.inScope check_7fc810291c8b_8.office check_7fc810291c8b_8.matter = .yes ∧
      allocation check_7fc810291c8b_8 x = .yes ∧ x.performed check_7fc810291c8b_8.office check_7fc810291c8b_8.matter = .no :=
  missing_iff _ _
example : tests check_7fc810291c8b_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第五条（节选）　发展改革、教育、公安、民政、财政、自然资源和规划、城管、交通运输、农业农村、商务、文化和旅游、卫生健康、应急、体育、机关事务等部门按照各自职责，做好房屋使用安全管理的相关工作。
职责分工事项
-/
def check_07aa9b60418a_5 : Rule := ⟨.allocated, "发展改革、教育、公安、民政、财政、自然资源和规划、城管、交通运输、农业农村、商务、文化和旅游、卫生健康、应急、体育、机关事务等部门", "做好房屋使用安全管理的相关工作"⟩
theorem rule_07aa9b60418a_5 (x : Record) :
    assess check_07aa9b60418a_5 x = .missing ↔
      x.inScope check_07aa9b60418a_5.office check_07aa9b60418a_5.matter = .yes ∧
      allocation check_07aa9b60418a_5 x = .yes ∧ x.performed check_07aa9b60418a_5.office check_07aa9b60418a_5.matter = .no :=
  missing_iff _ _
example : tests check_07aa9b60418a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第五条（节选）　市、县（市、区）人民政府工业和信息化部门负责促进民营经济发展的协调、指导和服务工作。
直接负责事项
-/
def check_e5b0635233d0_5 : Rule := ⟨.direct, "市、县（市、区）人民政府工业和信息化部门", "促进民营经济发展的协调、指导和服务工作"⟩
theorem rule_e5b0635233d0_5 (x : Record) :
    assess check_e5b0635233d0_5 x = .missing ↔
      x.inScope check_e5b0635233d0_5.office check_e5b0635233d0_5.matter = .yes ∧
      allocation check_e5b0635233d0_5 x = .yes ∧ x.performed check_e5b0635233d0_5.office check_e5b0635233d0_5.matter = .no :=
  missing_iff _ _
example : tests check_e5b0635233d0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第五条（节选）　交通运输部门负责职责范围内海上交通运输行业的安全管理工作。
直接负责事项
-/
def check_f8f28f0c95a6_5 : Rule := ⟨.direct, "交通运输部门", "职责范围内海上交通运输行业的安全管理工作"⟩
theorem rule_f8f28f0c95a6_5 (x : Record) :
    assess check_f8f28f0c95a6_5 x = .missing ↔
      x.inScope check_f8f28f0c95a6_5.office check_f8f28f0c95a6_5.matter = .yes ∧
      allocation check_f8f28f0c95a6_5 x = .yes ∧ x.performed check_f8f28f0c95a6_5.office check_f8f28f0c95a6_5.matter = .no :=
  missing_iff _ _
example : tests check_f8f28f0c95a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第五条（节选）　发展改革、科技、公安、财政、自然资源和规划、生态环境、住房城乡建设、城管、交通运输、水利、农业农村、文化旅游、海事等有关部门按照各自职责，共同做好海岸带保护与管理相关工作。
职责分工事项
-/
def check_3b89890049c7_5 : Rule := ⟨.allocated, "发展改革、科技、公安、财政、自然资源和规划、生态环境、住房城乡建设、城管、交通运输、水利、农业农村、文化旅游、海事等有关部门", "共同做好海岸带保护与管理相关工作"⟩
theorem rule_3b89890049c7_5 (x : Record) :
    assess check_3b89890049c7_5 x = .missing ↔
      x.inScope check_3b89890049c7_5.office check_3b89890049c7_5.matter = .yes ∧
      allocation check_3b89890049c7_5 x = .yes ∧ x.performed check_3b89890049c7_5.office check_3b89890049c7_5.matter = .no :=
  missing_iff _ _
example : tests check_3b89890049c7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第五条（节选）　渔业行政主管部门负责海洋牧场的综合管理工作。
直接负责事项
-/
def check_2775d25e9fc9_5 : Rule := ⟨.direct, "渔业行政主管部门", "海洋牧场的综合管理工作"⟩
theorem rule_2775d25e9fc9_5 (x : Record) :
    assess check_2775d25e9fc9_5 x = .missing ↔
      x.inScope check_2775d25e9fc9_5.office check_2775d25e9fc9_5.matter = .yes ∧
      allocation check_2775d25e9fc9_5 x = .yes ∧ x.performed check_2775d25e9fc9_5.office check_2775d25e9fc9_5.matter = .no :=
  missing_iff _ _
example : tests check_2775d25e9fc9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
原文节选
第六条（节选）　教育、民政、生态环境、城管、应急、市场监管等部门应当按照各自职责，做好燃放烟花爆竹管理的相关工作。
职责分工事项
-/
def check_06939bf37118_6 : Rule := ⟨.allocated, "教育、民政、生态环境、城管、应急、市场监管等部门", "做好燃放烟花爆竹管理的相关工作"⟩
theorem rule_06939bf37118_6 (x : Record) :
    assess check_06939bf37118_6 x = .missing ↔
      x.inScope check_06939bf37118_6.office check_06939bf37118_6.matter = .yes ∧
      allocation check_06939bf37118_6 x = .yes ∧ x.performed check_06939bf37118_6.office check_06939bf37118_6.matter = .no :=
  missing_iff _ _
example : tests check_06939bf37118_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第五条（节选）　发展改革、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、农业农村、海洋发展和渔业、文化和旅游等部门按照各自职责，负责芝罘岛及其周边海域生态环境保护工作。
职责分工事项
-/
def check_80597f13aeed_5 : Rule := ⟨.allocated, "发展改革、公安、民政、财政、自然资源和规划、生态环境、住房城乡建设、城市管理、农业农村、海洋发展和渔业、文化和旅游等部门", "负责芝罘岛及其周边海域生态环境保护工作"⟩
theorem rule_80597f13aeed_5 (x : Record) :
    assess check_80597f13aeed_5 x = .missing ↔
      x.inScope check_80597f13aeed_5.office check_80597f13aeed_5.matter = .yes ∧
      allocation check_80597f13aeed_5 x = .yes ∧ x.performed check_80597f13aeed_5.office check_80597f13aeed_5.matter = .no :=
  missing_iff _ _
example : tests check_80597f13aeed_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第八条（节选）　生态环境部门负责饮用水水源保护的统一监督管理。
直接负责事项
-/
def check_d9ce413369ea_8 : Rule := ⟨.direct, "生态环境部门", "饮用水水源保护的统一监督管理"⟩
theorem rule_d9ce413369ea_8 (x : Record) :
    assess check_d9ce413369ea_8 x = .missing ↔
      x.inScope check_d9ce413369ea_8.office check_d9ce413369ea_8.matter = .yes ∧
      allocation check_d9ce413369ea_8 x = .yes ∧ x.performed check_d9ce413369ea_8.office check_d9ce413369ea_8.matter = .no :=
  missing_iff _ _
example : tests check_d9ce413369ea_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第三条（节选）　市商务部门负责烟台葡萄酒产区的保护和组织协调工作。
直接负责事项
-/
def check_20a4169b798d_3 : Rule := ⟨.direct, "市商务部门", "烟台葡萄酒产区的保护和组织协调工作"⟩
theorem rule_20a4169b798d_3 (x : Record) :
    assess check_20a4169b798d_3 x = .missing ↔
      x.inScope check_20a4169b798d_3.office check_20a4169b798d_3.matter = .yes ∧
      allocation check_20a4169b798d_3 x = .yes ∧ x.performed check_20a4169b798d_3.office check_20a4169b798d_3.matter = .no :=
  missing_iff _ _
example : tests check_20a4169b798d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
