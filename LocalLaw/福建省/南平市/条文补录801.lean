import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第五条（节选）　市、县（市、区）人民政府科技特派员工作主管部门负责科技特派员选认选派、日常管理、考核评价、服务保障等具体工作。
直接负责事项
-/
def check_1337f75b0e61_5 : Rule := ⟨.direct, "市、县（市、区）人民政府科技特派员工作主管部门", "科技特派员选认选派、日常管理、考核评价、服务保障等具体工作"⟩
theorem rule_1337f75b0e61_5 (x : Record) :
    assess check_1337f75b0e61_5 x = .missing ↔
      x.inScope check_1337f75b0e61_5.office check_1337f75b0e61_5.matter = .yes ∧
      allocation check_1337f75b0e61_5 x = .yes ∧ x.performed check_1337f75b0e61_5.office check_1337f75b0e61_5.matter = .no :=
  missing_iff _ _
example : tests check_1337f75b0e61_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第六条（节选）　发展改革、公安机关交通管理、自然资源、城乡建设、交通运输、人民防空、应急管理、市场监管等部门按照各自职责，协同做好停车场规划、建设、使用和管理的相关工作。
职责分工事项
-/
def check_c885bab9d078_6 : Rule := ⟨.allocated, "发展改革、公安机关交通管理、自然资源、城乡建设、交通运输、人民防空、应急管理、市场监管等部门", "协同做好停车场规划、建设、使用和管理的相关工作"⟩
theorem rule_c885bab9d078_6 (x : Record) :
    assess check_c885bab9d078_6 x = .missing ↔
      x.inScope check_c885bab9d078_6.office check_c885bab9d078_6.matter = .yes ∧
      allocation check_c885bab9d078_6 x = .yes ∧ x.performed check_c885bab9d078_6.office check_c885bab9d078_6.matter = .no :=
  missing_iff _ _
example : tests check_c885bab9d078_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第四条（节选）　市、县级城市园林绿化行政主管部门负责城市绿地的保护和管理工作。
直接负责事项
-/
def check_fb5617368fec_4 : Rule := ⟨.direct, "市、县级城市园林绿化行政主管部门", "城市绿地的保护和管理工作"⟩
theorem rule_fb5617368fec_4 (x : Record) :
    assess check_fb5617368fec_4 x = .missing ↔
      x.inScope check_fb5617368fec_4.office check_fb5617368fec_4.matter = .yes ∧
      allocation check_fb5617368fec_4 x = .yes ∧ x.performed check_fb5617368fec_4.office check_fb5617368fec_4.matter = .no :=
  missing_iff _ _
example : tests check_fb5617368fec_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第五条（节选）　市、县（市、区）市容和环境卫生行政主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_0d5594b6f57e_5 : Rule := ⟨.direct, "市、县（市、区）市容和环境卫生行政主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_0d5594b6f57e_5 (x : Record) :
    assess check_0d5594b6f57e_5 x = .missing ↔
      x.inScope check_0d5594b6f57e_5.office check_0d5594b6f57e_5.matter = .yes ∧
      allocation check_0d5594b6f57e_5 x = .yes ∧ x.performed check_0d5594b6f57e_5.office check_0d5594b6f57e_5.matter = .no :=
  missing_iff _ _
example : tests check_0d5594b6f57e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第六条（节选）　市、县（市、区）文化和旅游主管部门负责指导、协调和监督廊桥的保护管理工作。
直接负责事项
-/
def check_9abaa1212eef_6 : Rule := ⟨.direct, "市、县（市、区）文化和旅游主管部门", "指导、协调和监督廊桥的保护管理工作"⟩
theorem rule_9abaa1212eef_6 (x : Record) :
    assess check_9abaa1212eef_6 x = .missing ↔
      x.inScope check_9abaa1212eef_6.office check_9abaa1212eef_6.matter = .yes ∧
      allocation check_9abaa1212eef_6 x = .yes ∧ x.performed check_9abaa1212eef_6.office check_9abaa1212eef_6.matter = .no :=
  missing_iff _ _
example : tests check_9abaa1212eef_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第六条（节选）　建瓯市发展和改革、自然资源、生态环境、交通运输、城市管理、应急管理、市场监督管理、消防救援等有关部门按照各自职责，共同做好历史文化名城保护管理工作。
职责分工事项
-/
def check_9db674fea313_6 : Rule := ⟨.allocated, "建瓯市发展和改革、自然资源、生态环境、交通运输、城市管理、应急管理、市场监督管理、消防救援等有关部门", "共同做好历史文化名城保护管理工作"⟩
theorem rule_9db674fea313_6 (x : Record) :
    assess check_9db674fea313_6 x = .missing ↔
      x.inScope check_9db674fea313_6.office check_9db674fea313_6.matter = .yes ∧
      allocation check_9db674fea313_6 x = .yes ∧ x.performed check_9db674fea313_6.office check_9db674fea313_6.matter = .no :=
  missing_iff _ _
example : tests check_9db674fea313_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第五条（节选）　市级文化文物主管部门负责本市朱子文化遗存保护工作的指导、监督和组织实施；
直接负责事项
-/
def check_e2baa7a7ae66_5 : Rule := ⟨.direct, "市级文化文物主管部门", "本市朱子文化遗存保护工作的指导、监督和组织实施"⟩
theorem rule_e2baa7a7ae66_5 (x : Record) :
    assess check_e2baa7a7ae66_5 x = .missing ↔
      x.inScope check_e2baa7a7ae66_5.office check_e2baa7a7ae66_5.matter = .yes ∧
      allocation check_e2baa7a7ae66_5 x = .yes ∧ x.performed check_e2baa7a7ae66_5.office check_e2baa7a7ae66_5.matter = .no :=
  missing_iff _ _
example : tests check_e2baa7a7ae66_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第五条（节选）　发展和改革、财政、自然资源、生态环境、交通运输、水利、气象、应急管理、城市管理、水文等部门在各自职责范围内做好海绵城市建设管理有关工作。
职责分工事项
-/
def check_fe51e9f285c0_5 : Rule := ⟨.allocated, "发展和改革、财政、自然资源、生态环境、交通运输、水利、气象、应急管理、城市管理、水文等部门", "做好海绵城市建设管理有关工作"⟩
theorem rule_fe51e9f285c0_5 (x : Record) :
    assess check_fe51e9f285c0_5 x = .missing ↔
      x.inScope check_fe51e9f285c0_5.office check_fe51e9f285c0_5.matter = .yes ∧
      allocation check_fe51e9f285c0_5 x = .yes ∧ x.performed check_fe51e9f285c0_5.office check_fe51e9f285c0_5.matter = .no :=
  missing_iff _ _
example : tests check_fe51e9f285c0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第六条（节选）　市、县级文物行政主管部门负责指导、协调、监督本行政区域内的革命旧址保护利用工作。
直接负责事项
-/
def check_d39b0398f916_6 : Rule := ⟨.direct, "市、县级文物行政主管部门", "指导、协调、监督本行政区域内的革命旧址保护利用工作"⟩
theorem rule_d39b0398f916_6 (x : Record) :
    assess check_d39b0398f916_6 x = .missing ↔
      x.inScope check_d39b0398f916_6.office check_d39b0398f916_6.matter = .yes ∧
      allocation check_d39b0398f916_6 x = .yes ∧ x.performed check_d39b0398f916_6.office check_d39b0398f916_6.matter = .no :=
  missing_iff _ _
example : tests check_d39b0398f916_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第五条（节选）　市、县级人民政府有关部门应当按照各自职责，做好饮用水水源保护工作。
职责分工事项
-/
def check_a11bec652210_5 : Rule := ⟨.allocated, "市、县级人民政府有关部门", "做好饮用水水源保护工作"⟩
theorem rule_a11bec652210_5 (x : Record) :
    assess check_a11bec652210_5 x = .missing ↔
      x.inScope check_a11bec652210_5.office check_a11bec652210_5.matter = .yes ∧
      allocation check_a11bec652210_5 x = .yes ∧ x.performed check_a11bec652210_5.office check_a11bec652210_5.matter = .no :=
  missing_iff _ _
example : tests check_a11bec652210_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
