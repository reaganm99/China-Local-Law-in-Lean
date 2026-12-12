import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第五条（节选）　市人民政府办公室负责全市热线工作的管理与协调工作。
直接负责事项
-/
def check_7cec47f9997d_5 : Rule := ⟨.direct, "市人民政府办公室", "全市热线工作的管理与协调工作"⟩
theorem rule_7cec47f9997d_5 (x : Record) :
    assess check_7cec47f9997d_5 x = .missing ↔
      x.inScope check_7cec47f9997d_5.office check_7cec47f9997d_5.matter = .yes ∧
      allocation check_7cec47f9997d_5 x = .yes ∧ x.performed check_7cec47f9997d_5.office check_7cec47f9997d_5.matter = .no :=
  missing_iff _ _
example : tests check_7cec47f9997d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十九条（节选）　各县（区）热线工作机构负责本级热线事项督办工作。
直接负责事项
-/
def check_7cec47f9997d_29 : Rule := ⟨.direct, "各县（区）热线工作机构", "本级热线事项督办工作"⟩
theorem rule_7cec47f9997d_29 (x : Record) :
    assess check_7cec47f9997d_29 x = .missing ↔
      x.inScope check_7cec47f9997d_29.office check_7cec47f9997d_29.matter = .yes ∧
      allocation check_7cec47f9997d_29 x = .yes ∧ x.performed check_7cec47f9997d_29.office check_7cec47f9997d_29.matter = .no :=
  missing_iff _ _
example : tests check_7cec47f9997d_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第五条（节选）　市、县（区）人民政府文化和旅游主管部门负责本行政区域全域旅游的统筹协调、产业促进、规划编制和实施、整体形象推广、行业指导、公共服务和监督管理等工作。
直接负责事项
-/
def check_6d8022041311_5 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "本行政区域全域旅游的统筹协调、产业促进、规划编制和实施、整体形象推广、行业指导、公共服务和监督管理等工作"⟩
theorem rule_6d8022041311_5 (x : Record) :
    assess check_6d8022041311_5 x = .missing ↔
      x.inScope check_6d8022041311_5.office check_6d8022041311_5.matter = .yes ∧
      allocation check_6d8022041311_5 x = .yes ∧ x.performed check_6d8022041311_5.office check_6d8022041311_5.matter = .no :=
  missing_iff _ _
example : tests check_6d8022041311_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第六条（节选）　体育主管部门负责本行政区域内全民健身工作。
直接负责事项
-/
def check_786d8fad970a_6 : Rule := ⟨.direct, "体育主管部门", "本行政区域内全民健身工作"⟩
theorem rule_786d8fad970a_6 (x : Record) :
    assess check_786d8fad970a_6 x = .missing ↔
      x.inScope check_786d8fad970a_6.office check_786d8fad970a_6.matter = .yes ∧
      allocation check_786d8fad970a_6 x = .yes ∧ x.performed check_786d8fad970a_6.office check_786d8fad970a_6.matter = .no :=
  missing_iff _ _
example : tests check_786d8fad970a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第六条（节选）　卫生健康部门负责本行政区域内老年人疾病防治、医疗护理、健康管理等老年健康工作。
直接负责事项
-/
def check_3d1a6aedcaf1_6 : Rule := ⟨.direct, "卫生健康部门", "本行政区域内老年人疾病防治、医疗护理、健康管理等老年健康工作"⟩
theorem rule_3d1a6aedcaf1_6 (x : Record) :
    assess check_3d1a6aedcaf1_6 x = .missing ↔
      x.inScope check_3d1a6aedcaf1_6.office check_3d1a6aedcaf1_6.matter = .yes ∧
      allocation check_3d1a6aedcaf1_6 x = .yes ∧ x.performed check_3d1a6aedcaf1_6.office check_3d1a6aedcaf1_6.matter = .no :=
  missing_iff _ _
example : tests check_3d1a6aedcaf1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第五条（节选）　市、县（区）人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_02008b6a3c1d_5 : Rule := ⟨.direct, "市、县（区）人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_02008b6a3c1d_5 (x : Record) :
    assess check_02008b6a3c1d_5 x = .missing ↔
      x.inScope check_02008b6a3c1d_5.office check_02008b6a3c1d_5.matter = .yes ∧
      allocation check_02008b6a3c1d_5 x = .yes ∧ x.performed check_02008b6a3c1d_5.office check_02008b6a3c1d_5.matter = .no :=
  missing_iff _ _
example : tests check_02008b6a3c1d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第六条（节选）　市、县（区）人民政府文物行政部门负责本行政区域内文物保护的监督管理工作。
直接负责事项
-/
def check_02008b6a3c1d_6 : Rule := ⟨.direct, "市、县（区）人民政府文物行政部门", "本行政区域内文物保护的监督管理工作"⟩
theorem rule_02008b6a3c1d_6 (x : Record) :
    assess check_02008b6a3c1d_6 x = .missing ↔
      x.inScope check_02008b6a3c1d_6.office check_02008b6a3c1d_6.matter = .yes ∧
      allocation check_02008b6a3c1d_6 x = .yes ∧ x.performed check_02008b6a3c1d_6.office check_02008b6a3c1d_6.matter = .no :=
  missing_iff _ _
example : tests check_02008b6a3c1d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第五条（节选）　市、县（区）人民政府农业农村主管部门负责本行政区域内日照绿茶产业发展的统筹协调、支持引导、服务保障和监督管理等相关具体工作。
直接负责事项
-/
def check_c8919a5c769c_5 : Rule := ⟨.direct, "市、县（区）人民政府农业农村主管部门", "本行政区域内日照绿茶产业发展的统筹协调、支持引导、服务保障和监督管理等相关具体工作"⟩
theorem rule_c8919a5c769c_5 (x : Record) :
    assess check_c8919a5c769c_5 x = .missing ↔
      x.inScope check_c8919a5c769c_5.office check_c8919a5c769c_5.matter = .yes ∧
      allocation check_c8919a5c769c_5 x = .yes ∧ x.performed check_c8919a5c769c_5.office check_c8919a5c769c_5.matter = .no :=
  missing_iff _ _
example : tests check_c8919a5c769c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第七条（节选）　财政部门负责保障本级人民政府停车设施专项规划编制、智慧停车管理平台建设运维、政府投资的停车设施建设管理等所需经费。
直接负责事项
-/
def check_59751a7ced43_7 : Rule := ⟨.direct, "财政部门", "保障本级人民政府停车设施专项规划编制、智慧停车管理平台建设运维、政府投资的停车设施建设管理等所需经费"⟩
theorem rule_59751a7ced43_7 (x : Record) :
    assess check_59751a7ced43_7 x = .missing ↔
      x.inScope check_59751a7ced43_7.office check_59751a7ced43_7.matter = .yes ∧
      allocation check_59751a7ced43_7 x = .yes ∧ x.performed check_59751a7ced43_7.office check_59751a7ced43_7.matter = .no :=
  missing_iff _ _
example : tests check_59751a7ced43_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第六条（节选）　海事管理机构负责海上交通安全监督管理工作。
直接负责事项
-/
def check_7d936bc43c44_6 : Rule := ⟨.direct, "海事管理机构", "海上交通安全监督管理工作"⟩
theorem rule_7d936bc43c44_6 (x : Record) :
    assess check_7d936bc43c44_6 x = .missing ↔
      x.inScope check_7d936bc43c44_6.office check_7d936bc43c44_6.matter = .yes ∧
      allocation check_7d936bc43c44_6 x = .yes ∧ x.performed check_7d936bc43c44_6.office check_7d936bc43c44_6.matter = .no :=
  missing_iff _ _
example : tests check_7d936bc43c44_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第六条（节选）　自然资源和规划部门负责海岸带空间规划管控、自然资源调查与管理。
直接负责事项
-/
def check_12cac828da32_6 : Rule := ⟨.direct, "自然资源和规划部门", "海岸带空间规划管控、自然资源调查与管理"⟩
theorem rule_12cac828da32_6 (x : Record) :
    assess check_12cac828da32_6 x = .missing ↔
      x.inScope check_12cac828da32_6.office check_12cac828da32_6.matter = .yes ∧
      allocation check_12cac828da32_6 x = .yes ∧ x.performed check_12cac828da32_6.office check_12cac828da32_6.matter = .no :=
  missing_iff _ _
example : tests check_12cac828da32_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第五条（节选）　渔业行政主管部门负责海洋牧场的综合管理工作。
直接负责事项
-/
def check_8be92b1744b7_5 : Rule := ⟨.direct, "渔业行政主管部门", "海洋牧场的综合管理工作"⟩
theorem rule_8be92b1744b7_5 (x : Record) :
    assess check_8be92b1744b7_5 x = .missing ↔
      x.inScope check_8be92b1744b7_5.office check_8be92b1744b7_5.matter = .yes ∧
      allocation check_8be92b1744b7_5 x = .yes ∧ x.performed check_8be92b1744b7_5.office check_8be92b1744b7_5.matter = .no :=
  missing_iff _ _
example : tests check_8be92b1744b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五条（节选）　县（区）人民政府物业主管部门负责本辖区内物业管理活动的监督管理工作。
直接负责事项
-/
def check_72c390d7a7aa_5 : Rule := ⟨.direct, "县（区）人民政府物业主管部门", "本辖区内物业管理活动的监督管理工作"⟩
theorem rule_72c390d7a7aa_5 (x : Record) :
    assess check_72c390d7a7aa_5 x = .missing ↔
      x.inScope check_72c390d7a7aa_5.office check_72c390d7a7aa_5.matter = .yes ∧
      allocation check_72c390d7a7aa_5 x = .yes ∧ x.performed check_72c390d7a7aa_5.office check_72c390d7a7aa_5.matter = .no :=
  missing_iff _ _
example : tests check_72c390d7a7aa_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第五条（节选）　市、县（区）人民政府城市管理主管部门负责生活垃圾分类管理工作的组织、协调、指导和监督。
直接负责事项
-/
def check_39147acbc030_5 : Rule := ⟨.direct, "市、县（区）人民政府城市管理主管部门", "生活垃圾分类管理工作的组织、协调、指导和监督"⟩
theorem rule_39147acbc030_5 (x : Record) :
    assess check_39147acbc030_5 x = .missing ↔
      x.inScope check_39147acbc030_5.office check_39147acbc030_5.matter = .yes ∧
      allocation check_39147acbc030_5 x = .yes ∧ x.performed check_39147acbc030_5.office check_39147acbc030_5.matter = .no :=
  missing_iff _ _
example : tests check_39147acbc030_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第六条（节选）　生态环境部门负责阳光海岸范围内的生态环境保护与污染防治的监督管理。
直接负责事项
-/
def check_1fb9812f3fb9_6 : Rule := ⟨.direct, "生态环境部门", "阳光海岸范围内的生态环境保护与污染防治的监督管理"⟩
theorem rule_1fb9812f3fb9_6 (x : Record) :
    assess check_1fb9812f3fb9_6 x = .missing ↔
      x.inScope check_1fb9812f3fb9_6.office check_1fb9812f3fb9_6.matter = .yes ∧
      allocation check_1fb9812f3fb9_6 x = .yes ∧ x.performed check_1fb9812f3fb9_6.office check_1fb9812f3fb9_6.matter = .no :=
  missing_iff _ _
example : tests check_1fb9812f3fb9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第五条（节选）　市、县（区）人民政府自然资源和规划部门负责饮用水水源保护区及其周边湿地和林地的监督管理。
直接负责事项
-/
def check_bf14dc861168_5 : Rule := ⟨.direct, "市、县（区）人民政府自然资源和规划部门", "饮用水水源保护区及其周边湿地和林地的监督管理"⟩
theorem rule_bf14dc861168_5 (x : Record) :
    assess check_bf14dc861168_5 x = .missing ↔
      x.inScope check_bf14dc861168_5.office check_bf14dc861168_5.matter = .yes ∧
      allocation check_bf14dc861168_5 x = .yes ∧ x.performed check_bf14dc861168_5.office check_bf14dc861168_5.matter = .no :=
  missing_iff _ _
example : tests check_bf14dc861168_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
