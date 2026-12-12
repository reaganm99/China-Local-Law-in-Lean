import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责农村村民住房建设的宅基地监督管理服务工作。
直接负责事项
-/
def check_22518f8f11f9_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "农村村民住房建设的宅基地监督管理服务工作"⟩
theorem rule_22518f8f11f9_5 (x : Record) :
    assess check_22518f8f11f9_5 x = .missing ↔
      x.inScope check_22518f8f11f9_5.office check_22518f8f11f9_5.matter = .yes ∧
      allocation check_22518f8f11f9_5 x = .yes ∧ x.performed check_22518f8f11f9_5.office check_22518f8f11f9_5.matter = .no :=
  missing_iff _ _
example : tests check_22518f8f11f9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文节选
第二条（节选）　商务主管部门负责家政服务业的产业发展、政策制定、监督管理等工作。
直接负责事项
-/
def check_4e949b3e656c_2 : Rule := ⟨.direct, "商务主管部门", "家政服务业的产业发展、政策制定、监督管理等工作"⟩
theorem rule_4e949b3e656c_2 (x : Record) :
    assess check_4e949b3e656c_2 x = .missing ↔
      x.inScope check_4e949b3e656c_2.office check_4e949b3e656c_2.matter = .yes ∧
      allocation check_4e949b3e656c_2 x = .yes ∧ x.performed check_4e949b3e656c_2.office check_4e949b3e656c_2.matter = .no :=
  missing_iff _ _
example : tests check_4e949b3e656c_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第八条（节选）　城市管理和综合执法主管部门负责实施城市综合管理区域内市政公用设施、城市道路、地下管线的维护维修工程施工和市容环境卫生作业、园林绿化工程施工、违法建（构）筑物拆除、取（弃）土场内作业、城市建筑垃圾和城市生活垃圾收集、运输等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_729396205fcc_8 : Rule := ⟨.direct, "城市管理和综合执法主管部门", "实施城市综合管理区域内市政公用设施、城市道路、地下管线的维护维修工程施工和市容环境卫生作业、园林绿化工程施工、违法建（构）筑物拆除、取（弃）土场内作业、城市建筑垃圾和城市生活垃圾收集、运输等扬尘污染防治的监督管理工作"⟩
theorem rule_729396205fcc_8 (x : Record) :
    assess check_729396205fcc_8 x = .missing ↔
      x.inScope check_729396205fcc_8.office check_729396205fcc_8.matter = .yes ∧
      allocation check_729396205fcc_8 x = .yes ∧ x.performed check_729396205fcc_8.office check_729396205fcc_8.matter = .no :=
  missing_iff _ _
example : tests check_729396205fcc_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第四条（节选）　益阳高新技术产业开发区管理委员会、大通湖区管理委员会应当在各自职责范围内做好生活垃圾分类管理工作。
职责分工事项
-/
def check_6b431ce82e03_4 : Rule := ⟨.allocated, "益阳高新技术产业开发区管理委员会、大通湖区管理委员会", "做好生活垃圾分类管理工作"⟩
theorem rule_6b431ce82e03_4 (x : Record) :
    assess check_6b431ce82e03_4 x = .missing ↔
      x.inScope check_6b431ce82e03_4.office check_6b431ce82e03_4.matter = .yes ∧
      allocation check_6b431ce82e03_4 x = .yes ∧ x.performed check_6b431ce82e03_4.office check_6b431ce82e03_4.matter = .no :=
  missing_iff _ _
example : tests check_6b431ce82e03_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内畜禽、水产养殖污染防治的统一监督管理。
直接负责事项
-/
def check_dde632f7bb66_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内畜禽、水产养殖污染防治的统一监督管理"⟩
theorem rule_dde632f7bb66_5 (x : Record) :
    assess check_dde632f7bb66_5 x = .missing ↔
      x.inScope check_dde632f7bb66_5.office check_dde632f7bb66_5.matter = .yes ∧
      allocation check_dde632f7bb66_5 x = .yes ∧ x.performed check_dde632f7bb66_5.office check_dde632f7bb66_5.matter = .no :=
  missing_iff _ _
example : tests check_dde632f7bb66_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第三条（节选）　生态环境主管部门负责对餐饮业油烟污染防治实施统一监督管理。
直接负责事项
-/
def check_adc1c9c70277_3 : Rule := ⟨.direct, "生态环境主管部门", "对餐饮业油烟污染防治实施统一监督管理"⟩
theorem rule_adc1c9c70277_3 (x : Record) :
    assess check_adc1c9c70277_3 x = .missing ↔
      x.inScope check_adc1c9c70277_3.office check_adc1c9c70277_3.matter = .yes ∧
      allocation check_adc1c9c70277_3 x = .yes ∧ x.performed check_adc1c9c70277_3.office check_adc1c9c70277_3.matter = .no :=
  missing_iff _ _
example : tests check_adc1c9c70277_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
