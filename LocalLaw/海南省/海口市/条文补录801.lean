import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第三条（节选）　市园林绿化行政主管部门负责万绿园的保护管理工作。
直接负责事项
-/
def check_3e6b904af512_3 : Rule := ⟨.direct, "市园林绿化行政主管部门", "万绿园的保护管理工作"⟩
theorem rule_3e6b904af512_3 (x : Record) :
    assess check_3e6b904af512_3 x = .missing ↔
      x.inScope check_3e6b904af512_3.office check_3e6b904af512_3.matter = .yes ∧
      allocation check_3e6b904af512_3 x = .yes ∧ x.performed check_3e6b904af512_3.office check_3e6b904af512_3.matter = .no :=
  missing_iff _ _
example : tests check_3e6b904af512_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第八条（节选）　市人大常委会代表工作机构负责代表建议、批评和意见的登记、整理、交办、督办、检查等具体工作；
直接负责事项
-/
def check_d452c2f4128a_8 : Rule := ⟨.direct, "市人大常委会代表工作机构", "代表建议、批评和意见的登记、整理、交办、督办、检查等具体工作"⟩
theorem rule_d452c2f4128a_8 (x : Record) :
    assess check_d452c2f4128a_8 x = .missing ↔
      x.inScope check_d452c2f4128a_8.office check_d452c2f4128a_8.matter = .yes ∧
      allocation check_d452c2f4128a_8 x = .yes ∧ x.performed check_d452c2f4128a_8.office check_d452c2f4128a_8.matter = .no :=
  missing_iff _ _
example : tests check_d452c2f4128a_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第四条（节选）　市、区农业农村、旅游和文化广电体育、自然资源和规划、财政、发展和改革、综合行政执法、乡村振兴等部门应当按照各自职责，做好传统村落保护和发展相关工作。
职责分工事项
-/
def check_4ad65a9a9418_4 : Rule := ⟨.allocated, "市、区农业农村、旅游和文化广电体育、自然资源和规划、财政、发展和改革、综合行政执法、乡村振兴等部门", "做好传统村落保护和发展相关工作"⟩
theorem rule_4ad65a9a9418_4 (x : Record) :
    assess check_4ad65a9a9418_4 x = .missing ↔
      x.inScope check_4ad65a9a9418_4.office check_4ad65a9a9418_4.matter = .yes ∧
      allocation check_4ad65a9a9418_4 x = .yes ∧ x.performed check_4ad65a9a9418_4.office check_4ad65a9a9418_4.matter = .no :=
  missing_iff _ _
example : tests check_4ad65a9a9418_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第六条（节选）　市商务行政主管部门负责会展业发展的具体工作。
直接负责事项
-/
def check_a0e81457488b_6 : Rule := ⟨.direct, "市商务行政主管部门", "会展业发展的具体工作"⟩
theorem rule_a0e81457488b_6 (x : Record) :
    assess check_a0e81457488b_6 x = .missing ↔
      x.inScope check_a0e81457488b_6.office check_a0e81457488b_6.matter = .yes ∧
      allocation check_a0e81457488b_6 x = .yes ∧ x.performed check_a0e81457488b_6.office check_a0e81457488b_6.matter = .no :=
  missing_iff _ _
example : tests check_a0e81457488b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第五条（节选）　市、区人民政府农业农村主管部门负责农村人居环境整治的综合协调和监督管理工作。
直接负责事项
-/
def check_11d69a996a9d_5 : Rule := ⟨.direct, "市、区人民政府农业农村主管部门", "农村人居环境整治的综合协调和监督管理工作"⟩
theorem rule_11d69a996a9d_5 (x : Record) :
    assess check_11d69a996a9d_5 x = .missing ↔
      x.inScope check_11d69a996a9d_5.office check_11d69a996a9d_5.matter = .yes ∧
      allocation check_11d69a996a9d_5 x = .yes ∧ x.performed check_11d69a996a9d_5.office check_11d69a996a9d_5.matter = .no :=
  missing_iff _ _
example : tests check_11d69a996a9d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第五条（节选）　公安、工商、规划、建设、人力资源社会保障、价格、环境保护、质量技术监督等政府有关部门按照各自职责，协同做好出租汽车客运的管理工作。
职责分工事项
-/
def check_eb2336caf7cb_5 : Rule := ⟨.allocated, "公安、工商、规划、建设、人力资源社会保障、价格、环境保护、质量技术监督等政府有关部门", "协同做好出租汽车客运的管理工作"⟩
theorem rule_eb2336caf7cb_5 (x : Record) :
    assess check_eb2336caf7cb_5 x = .missing ↔
      x.inScope check_eb2336caf7cb_5.office check_eb2336caf7cb_5.matter = .yes ∧
      allocation check_eb2336caf7cb_5 x = .yes ∧ x.performed check_eb2336caf7cb_5.office check_eb2336caf7cb_5.matter = .no :=
  missing_iff _ _
example : tests check_eb2336caf7cb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四条（节选）　市、区人民政府负责本行政区域内历史文化名城的保护、管理和利用工作。
直接负责事项
-/
def check_606fdc3be4c2_4 : Rule := ⟨.direct, "市、区人民政府", "本行政区域内历史文化名城的保护、管理和利用工作"⟩
theorem rule_606fdc3be4c2_4 (x : Record) :
    assess check_606fdc3be4c2_4 x = .missing ↔
      x.inScope check_606fdc3be4c2_4.office check_606fdc3be4c2_4.matter = .yes ∧
      allocation check_606fdc3be4c2_4 x = .yes ∧ x.performed check_606fdc3be4c2_4.office check_606fdc3be4c2_4.matter = .no :=
  missing_iff _ _
example : tests check_606fdc3be4c2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第四条（节选）　各区、镇人民政府负责本辖区内古树名木及古树后续资源的保护管理工作。
直接负责事项
-/
def check_d1ddec3364b8_4 : Rule := ⟨.direct, "各区、镇人民政府", "本辖区内古树名木及古树后续资源的保护管理工作"⟩
theorem rule_d1ddec3364b8_4 (x : Record) :
    assess check_d1ddec3364b8_4 x = .missing ↔
      x.inScope check_d1ddec3364b8_4.office check_d1ddec3364b8_4.matter = .yes ∧
      allocation check_d1ddec3364b8_4 x = .yes ∧ x.performed check_d1ddec3364b8_4.office check_d1ddec3364b8_4.matter = .no :=
  missing_iff _ _
example : tests check_d1ddec3364b8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六条（节选）　市、区人民政府有关部门应当按照各自职责做好相关的城乡规划工作。
职责分工事项
-/
def check_bfbbf9ab7d58_6 : Rule := ⟨.allocated, "市、区人民政府有关部门", "做好相关的城乡规划工作"⟩
theorem rule_bfbbf9ab7d58_6 (x : Record) :
    assess check_bfbbf9ab7d58_6 x = .missing ↔
      x.inScope check_bfbbf9ab7d58_6.office check_bfbbf9ab7d58_6.matter = .yes ∧
      allocation check_bfbbf9ab7d58_6 x = .yes ∧ x.performed check_bfbbf9ab7d58_6.office check_bfbbf9ab7d58_6.matter = .no :=
  missing_iff _ _
example : tests check_bfbbf9ab7d58_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第六十八条（节选）　市、区人民政府和主城区外的镇人民政府负责本行政区域内违法建设查处工作。
直接负责事项
-/
def check_bfbbf9ab7d58_68 : Rule := ⟨.direct, "市、区人民政府和主城区外的镇人民政府", "本行政区域内违法建设查处工作"⟩
theorem rule_bfbbf9ab7d58_68 (x : Record) :
    assess check_bfbbf9ab7d58_68 x = .missing ↔
      x.inScope check_bfbbf9ab7d58_68.office check_bfbbf9ab7d58_68.matter = .yes ∧
      allocation check_bfbbf9ab7d58_68 x = .yes ∧ x.performed check_bfbbf9ab7d58_68.office check_bfbbf9ab7d58_68.matter = .no :=
  missing_iff _ _
example : tests check_bfbbf9ab7d58_68 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三条（节选）　市人民政府有关部门按照各自职责，协同做好公交客运的管理工作。
职责分工事项
-/
def check_11d0d8697cc2_3 : Rule := ⟨.allocated, "市人民政府有关部门", "协同做好公交客运的管理工作"⟩
theorem rule_11d0d8697cc2_3 (x : Record) :
    assess check_11d0d8697cc2_3 x = .missing ↔
      x.inScope check_11d0d8697cc2_3.office check_11d0d8697cc2_3.matter = .yes ∧
      allocation check_11d0d8697cc2_3 x = .yes ∧ x.performed check_11d0d8697cc2_3.office check_11d0d8697cc2_3.matter = .no :=
  missing_iff _ _
example : tests check_11d0d8697cc2_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第四条（节选）　市城市容貌行政主管部门负责本市城市容貌的监督管理工作。
直接负责事项
-/
def check_383742da7f32_4 : Rule := ⟨.direct, "市城市容貌行政主管部门", "本市城市容貌的监督管理工作"⟩
theorem rule_383742da7f32_4 (x : Record) :
    assess check_383742da7f32_4 x = .missing ↔
      x.inScope check_383742da7f32_4.office check_383742da7f32_4.matter = .yes ∧
      allocation check_383742da7f32_4 x = .yes ∧ x.performed check_383742da7f32_4.office check_383742da7f32_4.matter = .no :=
  missing_iff _ _
example : tests check_383742da7f32_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第四条（节选）　市规划、园林绿化行政主管部门按照各自职责，负责城市绿线的划定和监督管理工作。
职责分工事项
-/
def check_478a8727bc8a_4 : Rule := ⟨.allocated, "市规划、园林绿化行政主管部门", "负责城市绿线的划定和监督管理工作"⟩
theorem rule_478a8727bc8a_4 (x : Record) :
    assess check_478a8727bc8a_4 x = .missing ↔
      x.inScope check_478a8727bc8a_4.office check_478a8727bc8a_4.matter = .yes ∧
      allocation check_478a8727bc8a_4 x = .yes ∧ x.performed check_478a8727bc8a_4.office check_478a8727bc8a_4.matter = .no :=
  missing_iff _ _
example : tests check_478a8727bc8a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第四条（节选）　市规划、市政行政主管部门按照各自职责，负责城市黄线的划定和监督管理工作。
职责分工事项
-/
def check_4d59b310d134_4 : Rule := ⟨.allocated, "市规划、市政行政主管部门", "负责城市黄线的划定和监督管理工作"⟩
theorem rule_4d59b310d134_4 (x : Record) :
    assess check_4d59b310d134_4 x = .missing ↔
      x.inScope check_4d59b310d134_4.office check_4d59b310d134_4.matter = .yes ∧
      allocation check_4d59b310d134_4 x = .yes ∧ x.performed check_4d59b310d134_4.office check_4d59b310d134_4.matter = .no :=
  missing_iff _ _
example : tests check_4d59b310d134_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第五条（节选）　市园林绿化行政主管部门负责本市城镇规划区范围内的园林绿化工作。
直接负责事项
-/
def check_3b0caa63b752_5 : Rule := ⟨.direct, "市园林绿化行政主管部门", "本市城镇规划区范围内的园林绿化工作"⟩
theorem rule_3b0caa63b752_5 (x : Record) :
    assess check_3b0caa63b752_5 x = .missing ↔
      x.inScope check_3b0caa63b752_5.office check_3b0caa63b752_5.matter = .yes ∧
      allocation check_3b0caa63b752_5 x = .yes ∧ x.performed check_3b0caa63b752_5.office check_3b0caa63b752_5.matter = .no :=
  missing_iff _ _
example : tests check_3b0caa63b752_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第四条（节选）　医疗保障行政主管部门负责居家老年人的医疗保障管理等相关工作。
直接负责事项
-/
def check_53b99561f587_4 : Rule := ⟨.direct, "医疗保障行政主管部门", "居家老年人的医疗保障管理等相关工作"⟩
theorem rule_53b99561f587_4 (x : Record) :
    assess check_53b99561f587_4 x = .missing ↔
      x.inScope check_53b99561f587_4.office check_53b99561f587_4.matter = .yes ∧
      allocation check_53b99561f587_4 x = .yes ∧ x.performed check_53b99561f587_4.office check_53b99561f587_4.matter = .no :=
  missing_iff _ _
example : tests check_53b99561f587_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三条（节选）　市、区住房和城乡建设行政主管部门负责统筹市政设施规划、建设管理工作。
直接负责事项
-/
def check_49e1a0e23cd7_3 : Rule := ⟨.direct, "市、区住房和城乡建设行政主管部门", "统筹市政设施规划、建设管理工作"⟩
theorem rule_49e1a0e23cd7_3 (x : Record) :
    assess check_49e1a0e23cd7_3 x = .missing ↔
      x.inScope check_49e1a0e23cd7_3.office check_49e1a0e23cd7_3.matter = .yes ∧
      allocation check_49e1a0e23cd7_3 x = .yes ∧ x.performed check_49e1a0e23cd7_3.office check_49e1a0e23cd7_3.matter = .no :=
  missing_iff _ _
example : tests check_49e1a0e23cd7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十七条（节选）　城市管理部门负责对城市道路照明设施的安全运行和维护工作进行监督检查。
直接负责事项
-/
def check_49e1a0e23cd7_47 : Rule := ⟨.direct, "城市管理部门", "对城市道路照明设施的安全运行和维护工作进行监督检查"⟩
theorem rule_49e1a0e23cd7_47 (x : Record) :
    assess check_49e1a0e23cd7_47 x = .missing ↔
      x.inScope check_49e1a0e23cd7_47.office check_49e1a0e23cd7_47.matter = .yes ∧
      allocation check_49e1a0e23cd7_47 x = .yes ∧ x.performed check_49e1a0e23cd7_47.office check_49e1a0e23cd7_47.matter = .no :=
  missing_iff _ _
example : tests check_49e1a0e23cd7_47 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第五条（节选）　市、区民政行政管理部门负责本行政区域内志愿服务组织登记、制定管理规范、查处相关违法行为等志愿服务行政管理工作。
直接负责事项
-/
def check_fd2b0c6a2d57_5 : Rule := ⟨.direct, "市、区民政行政管理部门", "本行政区域内志愿服务组织登记、制定管理规范、查处相关违法行为等志愿服务行政管理工作"⟩
theorem rule_fd2b0c6a2d57_5 (x : Record) :
    assess check_fd2b0c6a2d57_5 x = .missing ↔
      x.inScope check_fd2b0c6a2d57_5.office check_fd2b0c6a2d57_5.matter = .yes ∧
      allocation check_fd2b0c6a2d57_5 x = .yes ∧ x.performed check_fd2b0c6a2d57_5.office check_fd2b0c6a2d57_5.matter = .no :=
  missing_iff _ _
example : tests check_fd2b0c6a2d57_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第四条（节选）　市房产行政主管部门负责对本市房地产中介服务活动的监督和管理。
直接负责事项
-/
def check_30a32e3b248e_4 : Rule := ⟨.direct, "市房产行政主管部门", "对本市房地产中介服务活动的监督和管理"⟩
theorem rule_30a32e3b248e_4 (x : Record) :
    assess check_30a32e3b248e_4 x = .missing ↔
      x.inScope check_30a32e3b248e_4.office check_30a32e3b248e_4.matter = .yes ∧
      allocation check_30a32e3b248e_4 x = .yes ∧ x.performed check_30a32e3b248e_4.office check_30a32e3b248e_4.matter = .no :=
  missing_iff _ _
example : tests check_30a32e3b248e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四条（节选）　土地、规划、安全生产、财政、公安、城市管理等行政管理部门按照各自职责，协同做好房屋安全管理工作。
职责分工事项
-/
def check_60382a2061a4_4 : Rule := ⟨.allocated, "土地、规划、安全生产、财政、公安、城市管理等行政管理部门", "协同做好房屋安全管理工作"⟩
theorem rule_60382a2061a4_4 (x : Record) :
    assess check_60382a2061a4_4 x = .missing ↔
      x.inScope check_60382a2061a4_4.office check_60382a2061a4_4.matter = .yes ∧
      allocation check_60382a2061a4_4 x = .yes ∧ x.performed check_60382a2061a4_4.office check_60382a2061a4_4.matter = .no :=
  missing_iff _ _
example : tests check_60382a2061a4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第七条（节选）　市、区房屋行政管理部门、相关行政管理部门以及街道办事处、镇人民政府应当按照各自职责及时受理、依法查处。
职责分工事项
-/
def check_60382a2061a4_7 : Rule := ⟨.allocated, "市、区房屋行政管理部门、相关行政管理部门以及街道办事处、镇人民政府", "及时受理、依法查处"⟩
theorem rule_60382a2061a4_7 (x : Record) :
    assess check_60382a2061a4_7 x = .missing ↔
      x.inScope check_60382a2061a4_7.office check_60382a2061a4_7.matter = .yes ∧
      allocation check_60382a2061a4_7 x = .yes ∧ x.performed check_60382a2061a4_7.office check_60382a2061a4_7.matter = .no :=
  missing_iff _ _
example : tests check_60382a2061a4_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第六条（节选）　公安、市场监督管理、卫生健康、综合行政执法、自然资源和规划、税务等部门应当按照各自职责，依法对房屋租赁实施监督管理。
职责分工事项
-/
def check_817aa7a2d896_6 : Rule := ⟨.allocated, "公安、市场监督管理、卫生健康、综合行政执法、自然资源和规划、税务等部门", "依法对房屋租赁实施监督管理"⟩
theorem rule_817aa7a2d896_6 (x : Record) :
    assess check_817aa7a2d896_6 x = .missing ↔
      x.inScope check_817aa7a2d896_6.office check_817aa7a2d896_6.matter = .yes ∧
      allocation check_817aa7a2d896_6 x = .yes ∧ x.performed check_817aa7a2d896_6.office check_817aa7a2d896_6.matter = .no :=
  missing_iff _ _
example : tests check_817aa7a2d896_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第五条（节选）　市网信部门负责统筹协调与智慧城市建设相关的网络安全和数据安全工作。
直接负责事项
-/
def check_43fca26123dc_5 : Rule := ⟨.direct, "市网信部门", "统筹协调与智慧城市建设相关的网络安全和数据安全工作"⟩
theorem rule_43fca26123dc_5 (x : Record) :
    assess check_43fca26123dc_5 x = .missing ↔
      x.inScope check_43fca26123dc_5.office check_43fca26123dc_5.matter = .yes ∧
      allocation check_43fca26123dc_5 x = .yes ∧ x.performed check_43fca26123dc_5.office check_43fca26123dc_5.matter = .no :=
  missing_iff _ _
example : tests check_43fca26123dc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第十条（节选）　市信息化行政主管部门负责电子政务信息系统的统一部署、项目论证、业务指导和标准落实。
直接负责事项
-/
def check_43fca26123dc_10 : Rule := ⟨.direct, "市信息化行政主管部门", "电子政务信息系统的统一部署、项目论证、业务指导和标准落实"⟩
theorem rule_43fca26123dc_10 (x : Record) :
    assess check_43fca26123dc_10 x = .missing ↔
      x.inScope check_43fca26123dc_10.office check_43fca26123dc_10.matter = .yes ∧
      allocation check_43fca26123dc_10 x = .yes ∧ x.performed check_43fca26123dc_10.office check_43fca26123dc_10.matter = .no :=
  missing_iff _ _
example : tests check_43fca26123dc_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三条（节选）　市、区人民政府其他工作部门在各自职责范围内，依法做好消防工作。
职责分工事项
-/
def check_bb1b3e249e94_3 : Rule := ⟨.allocated, "市、区人民政府其他工作部门", "依法做好消防工作"⟩
theorem rule_bb1b3e249e94_3 (x : Record) :
    assess check_bb1b3e249e94_3 x = .missing ↔
      x.inScope check_bb1b3e249e94_3.office check_bb1b3e249e94_3.matter = .yes ∧
      allocation check_bb1b3e249e94_3 x = .yes ∧ x.performed check_bb1b3e249e94_3.office check_bb1b3e249e94_3.matter = .no :=
  missing_iff _ _
example : tests check_bb1b3e249e94_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第六条（节选）　水行政管理部门负责河流、湖泊、水库等区域湿地的水土保持、水资源保护与管理工作。
直接负责事项
-/
def check_0ce9a4b9a5e4_6 : Rule := ⟨.direct, "水行政管理部门", "河流、湖泊、水库等区域湿地的水土保持、水资源保护与管理工作"⟩
theorem rule_0ce9a4b9a5e4_6 (x : Record) :
    assess check_0ce9a4b9a5e4_6 x = .missing ↔
      x.inScope check_0ce9a4b9a5e4_6.office check_0ce9a4b9a5e4_6.matter = .yes ∧
      allocation check_0ce9a4b9a5e4_6 x = .yes ∧ x.performed check_0ce9a4b9a5e4_6.office check_0ce9a4b9a5e4_6.matter = .no :=
  missing_iff _ _
example : tests check_0ce9a4b9a5e4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第三条（节选）　应急管理行政主管部门负责烟花爆竹安全生产的监督管理；
直接负责事项
-/
def check_5e25d388b7e0_3 : Rule := ⟨.direct, "应急管理行政主管部门", "烟花爆竹安全生产的监督管理"⟩
theorem rule_5e25d388b7e0_3 (x : Record) :
    assess check_5e25d388b7e0_3 x = .missing ↔
      x.inScope check_5e25d388b7e0_3.office check_5e25d388b7e0_3.matter = .yes ∧
      allocation check_5e25d388b7e0_3 x = .yes ∧ x.performed check_5e25d388b7e0_3.office check_5e25d388b7e0_3.matter = .no :=
  missing_iff _ _
example : tests check_5e25d388b7e0_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第四条（节选）　区燃气行政主管部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_a85441047056_4 : Rule := ⟨.direct, "区燃气行政主管部门", "本行政区域内的燃气管理工作"⟩
theorem rule_a85441047056_4 (x : Record) :
    assess check_a85441047056_4 x = .missing ↔
      x.inScope check_a85441047056_4.office check_a85441047056_4.matter = .yes ∧
      allocation check_a85441047056_4 x = .yes ∧ x.performed check_a85441047056_4.office check_a85441047056_4.matter = .no :=
  missing_iff _ _
example : tests check_a85441047056_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第六条（节选）　发展和改革、财政、自然资源和规划、公安、教育、农业农村、市场监督管理、综合行政执法等部门应当按照各自职责，做好生活垃圾分类管理的相关工作。
职责分工事项
-/
def check_3275fa3ccb9d_6 : Rule := ⟨.allocated, "发展和改革、财政、自然资源和规划、公安、教育、农业农村、市场监督管理、综合行政执法等部门", "做好生活垃圾分类管理的相关工作"⟩
theorem rule_3275fa3ccb9d_6 (x : Record) :
    assess check_3275fa3ccb9d_6 x = .missing ↔
      x.inScope check_3275fa3ccb9d_6.office check_3275fa3ccb9d_6.matter = .yes ∧
      allocation check_3275fa3ccb9d_6 x = .yes ∧ x.performed check_3275fa3ccb9d_6.office check_3275fa3ccb9d_6.matter = .no :=
  missing_iff _ _
example : tests check_3275fa3ccb9d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四条（节选）　市公安机关交通管理部门负责电动自行车的道路交通安全管理。
直接负责事项
-/
def check_c6156c519629_4 : Rule := ⟨.direct, "市公安机关交通管理部门", "电动自行车的道路交通安全管理"⟩
theorem rule_c6156c519629_4 (x : Record) :
    assess check_c6156c519629_4 x = .missing ↔
      x.inScope check_c6156c519629_4.office check_c6156c519629_4.matter = .yes ∧
      allocation check_c6156c519629_4 x = .yes ∧ x.performed check_c6156c519629_4.office check_c6156c519629_4.matter = .no :=
  missing_iff _ _
example : tests check_c6156c519629_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第六条（节选）　住房和城乡建设行政主管部门负责建筑工地、拆迁工地等场所病媒生物预防控制工作的监督管理。
直接负责事项
-/
def check_8d2962a991d6_6 : Rule := ⟨.direct, "住房和城乡建设行政主管部门", "建筑工地、拆迁工地等场所病媒生物预防控制工作的监督管理"⟩
theorem rule_8d2962a991d6_6 (x : Record) :
    assess check_8d2962a991d6_6 x = .missing ↔
      x.inScope check_8d2962a991d6_6.office check_8d2962a991d6_6.matter = .yes ∧
      allocation check_8d2962a991d6_6 x = .yes ∧ x.performed check_8d2962a991d6_6.office check_8d2962a991d6_6.matter = .no :=
  missing_iff _ _
example : tests check_8d2962a991d6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第六条（节选）　市市政市容行政主管部门负责美舍河保护管理范围内城市市政设施、环境卫生、城市园林绿化等保护管理工作。
直接负责事项
-/
def check_c31ffc7ce71c_6 : Rule := ⟨.direct, "市市政市容行政主管部门", "美舍河保护管理范围内城市市政设施、环境卫生、城市园林绿化等保护管理工作"⟩
theorem rule_c31ffc7ce71c_6 (x : Record) :
    assess check_c31ffc7ce71c_6 x = .missing ↔
      x.inScope check_c31ffc7ce71c_6.office check_c31ffc7ce71c_6.matter = .yes ∧
      allocation check_c31ffc7ce71c_6 x = .yes ∧ x.performed check_c31ffc7ce71c_6.office check_c31ffc7ce71c_6.matter = .no :=
  missing_iff _ _
example : tests check_c31ffc7ce71c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第五条（节选）　区人民政府负责组织协调本辖区内防控和处置违法建筑工作。
直接负责事项
-/
def check_8ed4966f512e_5 : Rule := ⟨.direct, "区人民政府", "组织协调本辖区内防控和处置违法建筑工作"⟩
theorem rule_8ed4966f512e_5 (x : Record) :
    assess check_8ed4966f512e_5 x = .missing ↔
      x.inScope check_8ed4966f512e_5.office check_8ed4966f512e_5.matter = .yes ∧
      allocation check_8ed4966f512e_5 x = .yes ∧ x.performed check_8ed4966f512e_5.office check_8ed4966f512e_5.matter = .no :=
  missing_iff _ _
example : tests check_8ed4966f512e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第六条（节选）　规划部门负责协助认定违法建筑。
直接负责事项
-/
def check_8ed4966f512e_6 : Rule := ⟨.direct, "规划部门", "协助认定违法建筑"⟩
theorem rule_8ed4966f512e_6 (x : Record) :
    assess check_8ed4966f512e_6 x = .missing ↔
      x.inScope check_8ed4966f512e_6.office check_8ed4966f512e_6.matter = .yes ∧
      allocation check_8ed4966f512e_6 x = .yes ∧ x.performed check_8ed4966f512e_6.office check_8ed4966f512e_6.matter = .no :=
  missing_iff _ _
example : tests check_8ed4966f512e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第五条（节选）　旅游和文化主管部门负责非物质文化遗产的调查、认定、记录、建档、传承、传播等保护工作。
直接负责事项
-/
def check_52658ddc8f99_5 : Rule := ⟨.direct, "旅游和文化主管部门", "非物质文化遗产的调查、认定、记录、建档、传承、传播等保护工作"⟩
theorem rule_52658ddc8f99_5 (x : Record) :
    assess check_52658ddc8f99_5 x = .missing ↔
      x.inScope check_52658ddc8f99_5.office check_52658ddc8f99_5.matter = .yes ∧
      allocation check_52658ddc8f99_5 x = .yes ∧ x.performed check_52658ddc8f99_5.office check_52658ddc8f99_5.matter = .no :=
  missing_iff _ _
example : tests check_52658ddc8f99_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
