import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第四条（节选）　市、县人民政府文化和旅游主管部门负责平遥推光漆器髹饰技艺的保护、保存等工作。
直接负责事项
-/
def check_bee3c3390662_4 : Rule := ⟨.direct, "市、县人民政府文化和旅游主管部门", "平遥推光漆器髹饰技艺的保护、保存等工作"⟩
theorem rule_bee3c3390662_4 (x : Record) :
    assess check_bee3c3390662_4 x = .missing ↔
      x.inScope check_bee3c3390662_4.office check_bee3c3390662_4.matter = .yes ∧
      allocation check_bee3c3390662_4 x = .yes ∧ x.performed check_bee3c3390662_4.office check_bee3c3390662_4.matter = .no :=
  missing_iff _ _
example : tests check_bee3c3390662_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第五条（节选）　规划和自然资源部门负责中小学校、幼儿园建设的用地保障工作。
直接负责事项
-/
def check_0515e26b9ec8_5 : Rule := ⟨.direct, "规划和自然资源部门", "中小学校、幼儿园建设的用地保障工作"⟩
theorem rule_0515e26b9ec8_5 (x : Record) :
    assess check_0515e26b9ec8_5 x = .missing ↔
      x.inScope check_0515e26b9ec8_5.office check_0515e26b9ec8_5.matter = .yes ∧
      allocation check_0515e26b9ec8_5 x = .yes ∧ x.performed check_0515e26b9ec8_5.office check_0515e26b9ec8_5.matter = .no :=
  missing_iff _ _
example : tests check_0515e26b9ec8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十八条（节选）　县（市、区）人民政府负责本行政区域内中小学校、幼儿园建设计划的组织实施工作。
直接负责事项
-/
def check_0515e26b9ec8_18 : Rule := ⟨.direct, "县（市、区）人民政府", "本行政区域内中小学校、幼儿园建设计划的组织实施工作"⟩
theorem rule_0515e26b9ec8_18 (x : Record) :
    assess check_0515e26b9ec8_18 x = .missing ↔
      x.inScope check_0515e26b9ec8_18.office check_0515e26b9ec8_18.matter = .yes ∧
      allocation check_0515e26b9ec8_18 x = .yes ∧ x.performed check_0515e26b9ec8_18.office check_0515e26b9ec8_18.matter = .no :=
  missing_iff _ _
example : tests check_0515e26b9ec8_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第四条（节选）　乡（镇）人民政府负责农村自建房屋建筑质量管理、服务和监督具体工作。
直接负责事项
-/
def check_866070201625_4 : Rule := ⟨.direct, "乡（镇）人民政府", "农村自建房屋建筑质量管理、服务和监督具体工作"⟩
theorem rule_866070201625_4 (x : Record) :
    assess check_866070201625_4 x = .missing ↔
      x.inScope check_866070201625_4.office check_866070201625_4.matter = .yes ∧
      allocation check_866070201625_4 x = .yes ∧ x.performed check_866070201625_4.office check_866070201625_4.matter = .no :=
  missing_iff _ _
example : tests check_866070201625_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第五条（节选）　市人民政府规划和自然资源、农业农村、住房和城乡建设、市场监督管理等主管部门按照各自职责，负责农村自建房屋建筑质量管理、服务和监督工作。
职责分工事项
-/
def check_866070201625_5 : Rule := ⟨.allocated, "市人民政府规划和自然资源、农业农村、住房和城乡建设、市场监督管理等主管部门", "负责农村自建房屋建筑质量管理、服务和监督工作"⟩
theorem rule_866070201625_5 (x : Record) :
    assess check_866070201625_5 x = .missing ↔
      x.inScope check_866070201625_5.office check_866070201625_5.matter = .yes ∧
      allocation check_866070201625_5 x = .yes ∧ x.performed check_866070201625_5.office check_866070201625_5.matter = .no :=
  missing_iff _ _
example : tests check_866070201625_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第六条（节选）　县（市、区）人民政府农业农村主管部门负责宅基地审批管理的业务指导工作。
直接负责事项
-/
def check_866070201625_6 : Rule := ⟨.direct, "县（市、区）人民政府农业农村主管部门", "宅基地审批管理的业务指导工作"⟩
theorem rule_866070201625_6 (x : Record) :
    assess check_866070201625_6 x = .missing ↔
      x.inScope check_866070201625_6.office check_866070201625_6.matter = .yes ∧
      allocation check_866070201625_6 x = .yes ∧ x.performed check_866070201625_6.office check_866070201625_6.matter = .no :=
  missing_iff _ _
example : tests check_866070201625_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第七条（节选）　发展改革、市容环境卫生等部门按照各自职责做好医疗废物监督管理工作。
职责分工事项
-/
def check_d9b4fb1db304_7 : Rule := ⟨.allocated, "发展改革、市容环境卫生等部门", "做好医疗废物监督管理工作"⟩
theorem rule_d9b4fb1db304_7 (x : Record) :
    assess check_d9b4fb1db304_7 x = .missing ↔
      x.inScope check_d9b4fb1db304_7.office check_d9b4fb1db304_7.matter = .yes ∧
      allocation check_d9b4fb1db304_7 x = .yes ∧ x.performed check_d9b4fb1db304_7.office check_d9b4fb1db304_7.matter = .no :=
  missing_iff _ _
example : tests check_d9b4fb1db304_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第十四条（节选）　市人民代表大会常务委员会法制工作委员会负责编制立法规划草案和拟订年度立法计划草案。
直接负责事项
-/
def check_f3155e3327e6_14 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作委员会", "编制立法规划草案和拟订年度立法计划草案"⟩
theorem rule_f3155e3327e6_14 (x : Record) :
    assess check_f3155e3327e6_14 x = .missing ↔
      x.inScope check_f3155e3327e6_14.office check_f3155e3327e6_14.matter = .yes ∧
      allocation check_f3155e3327e6_14 x = .yes ∧ x.performed check_f3155e3327e6_14.office check_f3155e3327e6_14.matter = .no :=
  missing_iff _ _
example : tests check_f3155e3327e6_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第五条（节选）　市、县（市、区）人民政府供热主管部门负责城市集中供热及其相关活动的监督管理工作。
直接负责事项
-/
def check_68e3f826fcbd_5 : Rule := ⟨.direct, "市、县（市、区）人民政府供热主管部门", "城市集中供热及其相关活动的监督管理工作"⟩
theorem rule_68e3f826fcbd_5 (x : Record) :
    assess check_68e3f826fcbd_5 x = .missing ↔
      x.inScope check_68e3f826fcbd_5.office check_68e3f826fcbd_5.matter = .yes ∧
      allocation check_68e3f826fcbd_5 x = .yes ∧ x.performed check_68e3f826fcbd_5.office check_68e3f826fcbd_5.matter = .no :=
  missing_iff _ _
example : tests check_68e3f826fcbd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第七条（节选）　市人民政府文物、退役军人事务行政主管部门按照各自职责负责红色文化遗址保护利用工作的指导和监督。
职责分工事项
-/
def check_833689853cc3_7 : Rule := ⟨.allocated, "市人民政府文物、退役军人事务行政主管部门", "负责红色文化遗址保护利用工作的指导和监督"⟩
theorem rule_833689853cc3_7 (x : Record) :
    assess check_833689853cc3_7 x = .missing ↔
      x.inScope check_833689853cc3_7.office check_833689853cc3_7.matter = .yes ∧
      allocation check_833689853cc3_7 x = .yes ∧ x.performed check_833689853cc3_7.office check_833689853cc3_7.matter = .no :=
  missing_iff _ _
example : tests check_833689853cc3_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第四条（节选）　市、县人民政府市场监督管理主管部门负责平遥牛肉的专利、商标、地理标志保护和食品安全监督管理等工作。
直接负责事项
-/
def check_57375bba726f_4 : Rule := ⟨.direct, "市、县人民政府市场监督管理主管部门", "平遥牛肉的专利、商标、地理标志保护和食品安全监督管理等工作"⟩
theorem rule_57375bba726f_4 (x : Record) :
    assess check_57375bba726f_4 x = .missing ↔
      x.inScope check_57375bba726f_4.office check_57375bba726f_4.matter = .yes ∧
      allocation check_57375bba726f_4 x = .yes ∧ x.performed check_57375bba726f_4.office check_57375bba726f_4.matter = .no :=
  missing_iff _ _
example : tests check_57375bba726f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第九条（节选）　生态环境主管部门负责混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站及其他工矿企业扬尘污染防治的监督管理。
直接负责事项
-/
def check_8ae9c336785c_9 : Rule := ⟨.direct, "生态环境主管部门", "混凝土（沥青）搅拌站、预拌砂浆站、水稳拌和站及其他工矿企业扬尘污染防治的监督管理"⟩
theorem rule_8ae9c336785c_9 (x : Record) :
    assess check_8ae9c336785c_9 x = .missing ↔
      x.inScope check_8ae9c336785c_9.office check_8ae9c336785c_9.matter = .yes ∧
      allocation check_8ae9c336785c_9 x = .yes ∧ x.performed check_8ae9c336785c_9.office check_8ae9c336785c_9.matter = .no :=
  missing_iff _ _
example : tests check_8ae9c336785c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第十条（节选）　住房城乡建设主管部门负责房屋建筑、市政基础设施建设以及建（构）筑物拆除、装饰装修施工、建筑材料堆放等扬尘污染防治的监督管理。
直接负责事项
-/
def check_8ae9c336785c_10 : Rule := ⟨.direct, "住房城乡建设主管部门", "房屋建筑、市政基础设施建设以及建（构）筑物拆除、装饰装修施工、建筑材料堆放等扬尘污染防治的监督管理"⟩
theorem rule_8ae9c336785c_10 (x : Record) :
    assess check_8ae9c336785c_10 x = .missing ↔
      x.inScope check_8ae9c336785c_10.office check_8ae9c336785c_10.matter = .yes ∧
      allocation check_8ae9c336785c_10 x = .yes ∧ x.performed check_8ae9c336785c_10.office check_8ae9c336785c_10.matter = .no :=
  missing_iff _ _
example : tests check_8ae9c336785c_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第五条（节选）　市、县（市、区）人民政府相关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_57b87593fd10_5 : Rule := ⟨.allocated, "市、县（市、区）人民政府相关部门", "做好文明行为促进工作"⟩
theorem rule_57b87593fd10_5 (x : Record) :
    assess check_57b87593fd10_5 x = .missing ↔
      x.inScope check_57b87593fd10_5.office check_57b87593fd10_5.matter = .yes ∧
      allocation check_57b87593fd10_5 x = .yes ∧ x.performed check_57b87593fd10_5.office check_57b87593fd10_5.matter = .no :=
  missing_iff _ _
example : tests check_57b87593fd10_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第五条（节选）　市、县（市、区）人民政府海绵城市建设管理主管部门负责海绵城市建设管理的综合协调、技术指导、监督检查、评价考核等工作。
直接负责事项
-/
def check_f015a54d8ddb_5 : Rule := ⟨.direct, "市、县（市、区）人民政府海绵城市建设管理主管部门", "海绵城市建设管理的综合协调、技术指导、监督检查、评价考核等工作"⟩
theorem rule_f015a54d8ddb_5 (x : Record) :
    assess check_f015a54d8ddb_5 x = .missing ↔
      x.inScope check_f015a54d8ddb_5.office check_f015a54d8ddb_5.matter = .yes ∧
      allocation check_f015a54d8ddb_5 x = .yes ∧ x.performed check_f015a54d8ddb_5.office check_f015a54d8ddb_5.matter = .no :=
  missing_iff _ _
example : tests check_f015a54d8ddb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第四条（节选）　市、县（市、区）人民政府发展和改革、工业和信息化、城市管理、能源管理、市场监督管理、交通运输、公安交通管理、供热主管等部门在各自职责范围内对燃煤污染防治实施监督管理。
职责分工事项
-/
def check_dd849316cd96_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府发展和改革、工业和信息化、城市管理、能源管理、市场监督管理、交通运输、公安交通管理、供热主管等部门", "对燃煤污染防治实施监督管理"⟩
theorem rule_dd849316cd96_4 (x : Record) :
    assess check_dd849316cd96_4 x = .missing ↔
      x.inScope check_dd849316cd96_4.office check_dd849316cd96_4.matter = .yes ∧
      allocation check_dd849316cd96_4 x = .yes ∧ x.performed check_dd849316cd96_4.office check_dd849316cd96_4.matter = .no :=
  missing_iff _ _
example : tests check_dd849316cd96_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第五条（节选）　市、县（市、区）人民政府环境卫生主管部门负责统筹协调、督促指导、监督考核生活垃圾分类管理工作。
直接负责事项
-/
def check_9dc24a9dc065_5 : Rule := ⟨.direct, "市、县（市、区）人民政府环境卫生主管部门", "统筹协调、督促指导、监督考核生活垃圾分类管理工作"⟩
theorem rule_9dc24a9dc065_5 (x : Record) :
    assess check_9dc24a9dc065_5 x = .missing ↔
      x.inScope check_9dc24a9dc065_5.office check_9dc24a9dc065_5.matter = .yes ∧
      allocation check_9dc24a9dc065_5 x = .yes ∧ x.performed check_9dc24a9dc065_5.office check_9dc24a9dc065_5.matter = .no :=
  missing_iff _ _
example : tests check_9dc24a9dc065_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第五条（节选）　市、县（市、区）人民政府公安机关交通管理部门负责电动自行车的登记、通行等道路交通安全管理工作。
直接负责事项
-/
def check_3bd5ade0056f_5 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关交通管理部门", "电动自行车的登记、通行等道路交通安全管理工作"⟩
theorem rule_3bd5ade0056f_5 (x : Record) :
    assess check_3bd5ade0056f_5 x = .missing ↔
      x.inScope check_3bd5ade0056f_5.office check_3bd5ade0056f_5.matter = .yes ∧
      allocation check_3bd5ade0056f_5 x = .yes ∧ x.performed check_3bd5ade0056f_5.office check_3bd5ade0056f_5.matter = .no :=
  missing_iff _ _
example : tests check_3bd5ade0056f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第四条（节选）　市、县（市、区）人民政府市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_8d97717d95e4_4 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_8d97717d95e4_4 (x : Record) :
    assess check_8d97717d95e4_4 x = .missing ↔
      x.inScope check_8d97717d95e4_4.office check_8d97717d95e4_4.matter = .yes ∧
      allocation check_8d97717d95e4_4 x = .yes ∧ x.performed check_8d97717d95e4_4.office check_8d97717d95e4_4.matter = .no :=
  missing_iff _ _
example : tests check_8d97717d95e4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第五条（节选）　市、县（市、区）人民政府农业农村主管部门负责集中式饮用水水源地的农业面源污染防治工作。
直接负责事项
-/
def check_a0f77e9bab36_5 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村主管部门", "集中式饮用水水源地的农业面源污染防治工作"⟩
theorem rule_a0f77e9bab36_5 (x : Record) :
    assess check_a0f77e9bab36_5 x = .missing ↔
      x.inScope check_a0f77e9bab36_5.office check_a0f77e9bab36_5.matter = .yes ∧
      allocation check_a0f77e9bab36_5 x = .yes ∧ x.performed check_a0f77e9bab36_5.office check_a0f77e9bab36_5.matter = .no :=
  missing_iff _ _
example : tests check_a0f77e9bab36_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第五条（节选）　市城市管理部门负责全市餐厨废弃物产生、收集、运输和处理的监督管理工作。
直接负责事项
-/
def check_ec05bfbecb8b_5 : Rule := ⟨.direct, "市城市管理部门", "全市餐厨废弃物产生、收集、运输和处理的监督管理工作"⟩
theorem rule_ec05bfbecb8b_5 (x : Record) :
    assess check_ec05bfbecb8b_5 x = .missing ↔
      x.inScope check_ec05bfbecb8b_5.office check_ec05bfbecb8b_5.matter = .yes ∧
      allocation check_ec05bfbecb8b_5 x = .yes ∧ x.performed check_ec05bfbecb8b_5.office check_ec05bfbecb8b_5.matter = .no :=
  missing_iff _ _
example : tests check_ec05bfbecb8b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文节选
第四条（节选）　市、县（市、区）人民政府市场监督管理部门负责餐饮服务从业人员佩戴口罩的监督管理工作。
直接负责事项
-/
def check_855b6cf2819d_4 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "餐饮服务从业人员佩戴口罩的监督管理工作"⟩
theorem rule_855b6cf2819d_4 (x : Record) :
    assess check_855b6cf2819d_4 x = .missing ↔
      x.inScope check_855b6cf2819d_4.office check_855b6cf2819d_4.matter = .yes ∧
      allocation check_855b6cf2819d_4 x = .yes ∧ x.performed check_855b6cf2819d_4.office check_855b6cf2819d_4.matter = .no :=
  missing_iff _ _
example : tests check_855b6cf2819d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
