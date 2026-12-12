import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第四条（节选）　市、县（区）教育行政部门负责对所属中小学校、幼儿园用地的保护进行监督。
直接负责事项
-/
def check_b0480dd66ff8_4 : Rule := ⟨.direct, "市、县（区）教育行政部门", "对所属中小学校、幼儿园用地的保护进行监督"⟩
theorem rule_b0480dd66ff8_4 (x : Record) :
    assess check_b0480dd66ff8_4 x = .missing ↔
      x.inScope check_b0480dd66ff8_4.office check_b0480dd66ff8_4.matter = .yes ∧
      allocation check_b0480dd66ff8_4 x = .yes ∧ x.performed check_b0480dd66ff8_4.office check_b0480dd66ff8_4.matter = .no :=
  missing_iff _ _
example : tests check_b0480dd66ff8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第五条（节选）　市人民政府负责五象岭保护的领导、组织和协调工作。
直接负责事项
-/
def check_ae646ead47a4_5 : Rule := ⟨.direct, "市人民政府", "五象岭保护的领导、组织和协调工作"⟩
theorem rule_ae646ead47a4_5 (x : Record) :
    assess check_ae646ead47a4_5 x = .missing ↔
      x.inScope check_ae646ead47a4_5.office check_ae646ead47a4_5.matter = .yes ∧
      allocation check_ae646ead47a4_5 x = .yes ∧ x.performed check_ae646ead47a4_5.office check_ae646ead47a4_5.matter = .no :=
  missing_iff _ _
example : tests check_ae646ead47a4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第六条（节选）　市公安机关交通管理部门负责停车场的监督管理工作。
直接负责事项
-/
def check_22daafd5699d_6 : Rule := ⟨.direct, "市公安机关交通管理部门", "停车场的监督管理工作"⟩
theorem rule_22daafd5699d_6 (x : Record) :
    assess check_22daafd5699d_6 x = .missing ↔
      x.inScope check_22daafd5699d_6.office check_22daafd5699d_6.matter = .yes ∧
      allocation check_22daafd5699d_6 x = .yes ∧ x.performed check_22daafd5699d_6.office check_22daafd5699d_6.matter = .no :=
  missing_iff _ _
example : tests check_22daafd5699d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第三十一条（节选）　市公安机关交通管理部门负责道路车行道机动车停车位的设置和管理。
直接负责事项
-/
def check_22daafd5699d_31 : Rule := ⟨.direct, "市公安机关交通管理部门", "道路车行道机动车停车位的设置和管理"⟩
theorem rule_22daafd5699d_31 (x : Record) :
    assess check_22daafd5699d_31 x = .missing ↔
      x.inScope check_22daafd5699d_31.office check_22daafd5699d_31.matter = .yes ∧
      allocation check_22daafd5699d_31 x = .yes ∧ x.performed check_22daafd5699d_31.office check_22daafd5699d_31.matter = .no :=
  missing_iff _ _
example : tests check_22daafd5699d_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第四条（节选）　县园林绿化行政主管部门负责本辖区内公园的监督管理工作。
直接负责事项
-/
def check_53f630ee850d_4 : Rule := ⟨.direct, "县园林绿化行政主管部门", "本辖区内公园的监督管理工作"⟩
theorem rule_53f630ee850d_4 (x : Record) :
    assess check_53f630ee850d_4 x = .missing ↔
      x.inScope check_53f630ee850d_4.office check_53f630ee850d_4.matter = .yes ∧
      allocation check_53f630ee850d_4 x = .yes ∧ x.performed check_53f630ee850d_4.office check_53f630ee850d_4.matter = .no :=
  missing_iff _ _
example : tests check_53f630ee850d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第四条（节选）　县（区）林业行政主管部门负责本辖区内公益林建设、保护和管理工作。
直接负责事项
-/
def check_849f0217b32c_4 : Rule := ⟨.direct, "县（区）林业行政主管部门", "本辖区内公益林建设、保护和管理工作"⟩
theorem rule_849f0217b32c_4 (x : Record) :
    assess check_849f0217b32c_4 x = .missing ↔
      x.inScope check_849f0217b32c_4.office check_849f0217b32c_4.matter = .yes ∧
      allocation check_849f0217b32c_4 x = .yes ∧ x.performed check_849f0217b32c_4.office check_849f0217b32c_4.matter = .no :=
  missing_iff _ _
example : tests check_849f0217b32c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十一条（节选）　县（区）林业行政主管部门负责组织公益林区划界定范围内的宜林地植树造林。
直接负责事项
-/
def check_849f0217b32c_11 : Rule := ⟨.direct, "县（区）林业行政主管部门", "组织公益林区划界定范围内的宜林地植树造林"⟩
theorem rule_849f0217b32c_11 (x : Record) :
    assess check_849f0217b32c_11 x = .missing ↔
      x.inScope check_849f0217b32c_11.office check_849f0217b32c_11.matter = .yes ∧
      allocation check_849f0217b32c_11 x = .yes ∧ x.performed check_849f0217b32c_11.office check_849f0217b32c_11.matter = .no :=
  missing_iff _ _
example : tests check_849f0217b32c_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二十条（节选）　市、县（区）林业行政主管部门负责组织营造公益林生物防火林带。
直接负责事项
-/
def check_849f0217b32c_20 : Rule := ⟨.direct, "市、县（区）林业行政主管部门", "组织营造公益林生物防火林带"⟩
theorem rule_849f0217b32c_20 (x : Record) :
    assess check_849f0217b32c_20 x = .missing ↔
      x.inScope check_849f0217b32c_20.office check_849f0217b32c_20.matter = .yes ∧
      allocation check_849f0217b32c_20 x = .yes ∧ x.performed check_849f0217b32c_20.office check_849f0217b32c_20.matter = .no :=
  missing_iff _ _
example : tests check_849f0217b32c_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第四条（节选）　发展改革、工业和信息化、公安、自然资源、市场监督管理、税务等有关部门按照各自职责对出租汽车客运活动进行监督管理。
职责分工事项
-/
def check_402b60b11e76_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、自然资源、市场监督管理、税务等有关部门", "对出租汽车客运活动进行监督管理"⟩
theorem rule_402b60b11e76_4 (x : Record) :
    assess check_402b60b11e76_4 x = .missing ↔
      x.inScope check_402b60b11e76_4.office check_402b60b11e76_4.matter = .yes ∧
      allocation check_402b60b11e76_4 x = .yes ∧ x.performed check_402b60b11e76_4.office check_402b60b11e76_4.matter = .no :=
  missing_iff _ _
example : tests check_402b60b11e76_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第九条（节选）　常务委员会法制工作机构负责立法规划、立法计划编制的具体工作。
直接负责事项
-/
def check_1cf7b48db569_9 : Rule := ⟨.direct, "常务委员会法制工作机构", "立法规划、立法计划编制的具体工作"⟩
theorem rule_1cf7b48db569_9 (x : Record) :
    assess check_1cf7b48db569_9 x = .missing ↔
      x.inScope check_1cf7b48db569_9.office check_1cf7b48db569_9.matter = .yes ∧
      allocation check_1cf7b48db569_9 x = .yes ∧ x.performed check_1cf7b48db569_9.office check_1cf7b48db569_9.matter = .no :=
  missing_iff _ _
example : tests check_1cf7b48db569_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十五条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编和译本的审定工作。
直接负责事项
-/
def check_1cf7b48db569_65 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编和译本的审定工作"⟩
theorem rule_1cf7b48db569_65 (x : Record) :
    assess check_1cf7b48db569_65 x = .missing ↔
      x.inScope check_1cf7b48db569_65.office check_1cf7b48db569_65.matter = .yes ∧
      allocation check_1cf7b48db569_65 x = .yes ∧ x.performed check_1cf7b48db569_65.office check_1cf7b48db569_65.matter = .no :=
  missing_iff _ _
example : tests check_1cf7b48db569_65 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
原文节选
第四条（节选）　其他乡（镇）人民政府负责本辖区的容貌和环境卫生管理工作。
直接负责事项
-/
def check_51533e75f860_4 : Rule := ⟨.direct, "其他乡（镇）人民政府", "本辖区的容貌和环境卫生管理工作"⟩
theorem rule_51533e75f860_4 (x : Record) :
    assess check_51533e75f860_4 x = .missing ↔
      x.inScope check_51533e75f860_4.office check_51533e75f860_4.matter = .yes ∧
      allocation check_51533e75f860_4 x = .yes ∧ x.performed check_51533e75f860_4.office check_51533e75f860_4.matter = .no :=
  missing_iff _ _
example : tests check_51533e75f860_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第三条（节选）　发展改革、自然资源、生态环境、水利、卫生健康、市场监督管理、市政和园林等部门按照各自的职责做好城市供水节水管理工作。
职责分工事项
-/
def check_517714ca337b_3 : Rule := ⟨.allocated, "发展改革、自然资源、生态环境、水利、卫生健康、市场监督管理、市政和园林等部门", "做好城市供水节水管理工作"⟩
theorem rule_517714ca337b_3 (x : Record) :
    assess check_517714ca337b_3 x = .missing ↔
      x.inScope check_517714ca337b_3.office check_517714ca337b_3.matter = .yes ∧
      allocation check_517714ca337b_3 x = .yes ∧ x.performed check_517714ca337b_3.office check_517714ca337b_3.matter = .no :=
  missing_iff _ _
example : tests check_517714ca337b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第五条（节选）　市人民政府住房和城乡建设主管部门负责组织城市内河湖泊水环境的建设、治理和监督。
直接负责事项
-/
def check_fc0bdabb3c50_5 : Rule := ⟨.direct, "市人民政府住房和城乡建设主管部门", "组织城市内河湖泊水环境的建设、治理和监督"⟩
theorem rule_fc0bdabb3c50_5 (x : Record) :
    assess check_fc0bdabb3c50_5 x = .missing ↔
      x.inScope check_fc0bdabb3c50_5.office check_fc0bdabb3c50_5.matter = .yes ∧
      allocation check_fc0bdabb3c50_5 x = .yes ∧ x.performed check_fc0bdabb3c50_5.office check_fc0bdabb3c50_5.matter = .no :=
  missing_iff _ _
example : tests check_fc0bdabb3c50_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第三条（节选）　城区市政设施行政主管部门负责其职责范围内的城市桥梁的管理工作。
直接负责事项
-/
def check_3146eda80855_3 : Rule := ⟨.direct, "城区市政设施行政主管部门", "其职责范围内的城市桥梁的管理工作"⟩
theorem rule_3146eda80855_3 (x : Record) :
    assess check_3146eda80855_3 x = .missing ↔
      x.inScope check_3146eda80855_3.office check_3146eda80855_3.matter = .yes ∧
      allocation check_3146eda80855_3 x = .yes ∧ x.performed check_3146eda80855_3.office check_3146eda80855_3.matter = .no :=
  missing_iff _ _
example : tests check_3146eda80855_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第三条（节选）　发展改革、自然资源、生态环境、交通运输、水利、应急、市政园林、城管综合执法、行政审批等相关部门按照各自职责，做好城镇排水和污水处理监督管理的相关工作。
职责分工事项
-/
def check_67da9d6cf326_3 : Rule := ⟨.allocated, "发展改革、自然资源、生态环境、交通运输、水利、应急、市政园林、城管综合执法、行政审批等相关部门", "做好城镇排水和污水处理监督管理的相关工作"⟩
theorem rule_67da9d6cf326_3 (x : Record) :
    assess check_67da9d6cf326_3 x = .missing ↔
      x.inScope check_67da9d6cf326_3.office check_67da9d6cf326_3.matter = .yes ∧
      allocation check_67da9d6cf326_3 x = .yes ∧ x.performed check_67da9d6cf326_3.office check_67da9d6cf326_3.matter = .no :=
  missing_iff _ _
example : tests check_67da9d6cf326_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第五条（节选）　自然资源、生态环境、林业、水利、文化广电和旅游等有关部门在各自职责范围内做好大明山保护管理的相关工作。
职责分工事项
-/
def check_594d0714b7a3_5 : Rule := ⟨.allocated, "自然资源、生态环境、林业、水利、文化广电和旅游等有关部门", "做好大明山保护管理的相关工作"⟩
theorem rule_594d0714b7a3_5 (x : Record) :
    assess check_594d0714b7a3_5 x = .missing ↔
      x.inScope check_594d0714b7a3_5.office check_594d0714b7a3_5.matter = .yes ∧
      allocation check_594d0714b7a3_5 x = .yes ∧ x.performed check_594d0714b7a3_5.office check_594d0714b7a3_5.matter = .no :=
  missing_iff _ _
example : tests check_594d0714b7a3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第六条（节选）　市人民政府文化主管部门负责宾阳炮龙文化保护工作的协调、指导。
直接负责事项
-/
def check_b451cc6968c0_6 : Rule := ⟨.direct, "市人民政府文化主管部门", "宾阳炮龙文化保护工作的协调、指导"⟩
theorem rule_b451cc6968c0_6 (x : Record) :
    assess check_b451cc6968c0_6 x = .missing ↔
      x.inScope check_b451cc6968c0_6.office check_b451cc6968c0_6.matter = .yes ∧
      allocation check_b451cc6968c0_6 x = .yes ∧ x.performed check_b451cc6968c0_6.office check_b451cc6968c0_6.matter = .no :=
  missing_iff _ _
example : tests check_b451cc6968c0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第四条（节选）　卫生健康部门负责居民生活用水二次供水的卫生监督工作。
直接负责事项
-/
def check_add27807f3fc_4 : Rule := ⟨.direct, "卫生健康部门", "居民生活用水二次供水的卫生监督工作"⟩
theorem rule_add27807f3fc_4 (x : Record) :
    assess check_add27807f3fc_4 x = .missing ↔
      x.inScope check_add27807f3fc_4.office check_add27807f3fc_4.matter = .yes ∧
      allocation check_add27807f3fc_4 x = .yes ∧ x.performed check_add27807f3fc_4.office check_add27807f3fc_4.matter = .no :=
  missing_iff _ _
example : tests check_add27807f3fc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第三条（节选）　市、县（市、区）民政部门负责本行政区域志愿服务行政管理工作。
直接负责事项
-/
def check_7f8e15064049_3 : Rule := ⟨.direct, "市、县（市、区）民政部门", "本行政区域志愿服务行政管理工作"⟩
theorem rule_7f8e15064049_3 (x : Record) :
    assess check_7f8e15064049_3 x = .missing ↔
      x.inScope check_7f8e15064049_3.office check_7f8e15064049_3.matter = .yes ∧
      allocation check_7f8e15064049_3 x = .yes ∧ x.performed check_7f8e15064049_3.office check_7f8e15064049_3.matter = .no :=
  missing_iff _ _
example : tests check_7f8e15064049_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第四条（节选）　住房和城乡建设行政主管部门负责市政基础设施、房屋建筑、建（构）筑物拆除和建筑装饰装修等工程施工现场扬尘污染防治的监督管理。
直接负责事项
-/
def check_24ad716a342c_4 : Rule := ⟨.direct, "住房和城乡建设行政主管部门", "市政基础设施、房屋建筑、建（构）筑物拆除和建筑装饰装修等工程施工现场扬尘污染防治的监督管理"⟩
theorem rule_24ad716a342c_4 (x : Record) :
    assess check_24ad716a342c_4 x = .missing ↔
      x.inScope check_24ad716a342c_4.office check_24ad716a342c_4.matter = .yes ∧
      allocation check_24ad716a342c_4 x = .yes ∧ x.performed check_24ad716a342c_4.office check_24ad716a342c_4.matter = .no :=
  missing_iff _ _
example : tests check_24ad716a342c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第五条（节选）　市人民政府负责昆仑关保护管理的领导、组织和协调工作。
直接负责事项
-/
def check_7ffb79c0b015_5 : Rule := ⟨.direct, "市人民政府", "昆仑关保护管理的领导、组织和协调工作"⟩
theorem rule_7ffb79c0b015_5 (x : Record) :
    assess check_7ffb79c0b015_5 x = .missing ↔
      x.inScope check_7ffb79c0b015_5.office check_7ffb79c0b015_5.matter = .yes ∧
      allocation check_7ffb79c0b015_5 x = .yes ∧ x.performed check_7ffb79c0b015_5.office check_7ffb79c0b015_5.matter = .no :=
  missing_iff _ _
example : tests check_7ffb79c0b015_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十七条（节选）　生态环境主管部门负责督促工业企业使用的非道路移动机械备案登记。
直接负责事项
-/
def check_3e0acf13b01c_17 : Rule := ⟨.direct, "生态环境主管部门", "督促工业企业使用的非道路移动机械备案登记"⟩
theorem rule_3e0acf13b01c_17 (x : Record) :
    assess check_3e0acf13b01c_17 x = .missing ↔
      x.inScope check_3e0acf13b01c_17.office check_3e0acf13b01c_17.matter = .yes ∧
      allocation check_3e0acf13b01c_17 x = .yes ∧ x.performed check_3e0acf13b01c_17.office check_3e0acf13b01c_17.matter = .no :=
  missing_iff _ _
example : tests check_3e0acf13b01c_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第三条（节选）　各级民政部门的殡葬管理机构负责殡葬活动的具体管理工作。
直接负责事项
-/
def check_cb2c1575f409_3 : Rule := ⟨.direct, "各级民政部门的殡葬管理机构", "殡葬活动的具体管理工作"⟩
theorem rule_cb2c1575f409_3 (x : Record) :
    assess check_cb2c1575f409_3 x = .missing ↔
      x.inScope check_cb2c1575f409_3.office check_cb2c1575f409_3.matter = .yes ∧
      allocation check_cb2c1575f409_3 x = .yes ∧ x.performed check_cb2c1575f409_3.office check_cb2c1575f409_3.matter = .no :=
  missing_iff _ _
example : tests check_cb2c1575f409_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第四条（节选）　市、县(区)人民政府负责对本行政区域内民族教育工作的领导、统筹协调和督导评估。
直接负责事项
-/
def check_e5cc2164df2d_4 : Rule := ⟨.direct, "市、县(区)人民政府", "对本行政区域内民族教育工作的领导、统筹协调和督导评估"⟩
theorem rule_e5cc2164df2d_4 (x : Record) :
    assess check_e5cc2164df2d_4 x = .missing ↔
      x.inScope check_e5cc2164df2d_4.office check_e5cc2164df2d_4.matter = .yes ∧
      allocation check_e5cc2164df2d_4 x = .yes ∧ x.performed check_e5cc2164df2d_4.office check_e5cc2164df2d_4.matter = .no :=
  missing_iff _ _
example : tests check_e5cc2164df2d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第五条（节选）　各县（区）教育行政部门负责本辖区内民族教育工作。
直接负责事项
-/
def check_e5cc2164df2d_5 : Rule := ⟨.direct, "各县（区）教育行政部门", "本辖区内民族教育工作"⟩
theorem rule_e5cc2164df2d_5 (x : Record) :
    assess check_e5cc2164df2d_5 x = .missing ↔
      x.inScope check_e5cc2164df2d_5.office check_e5cc2164df2d_5.matter = .yes ∧
      allocation check_e5cc2164df2d_5 x = .yes ∧ x.performed check_e5cc2164df2d_5.office check_e5cc2164df2d_5.matter = .no :=
  missing_iff _ _
example : tests check_e5cc2164df2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第六条（节选）　市、县（区）水行政主管部门负责本行政区域内水库的监督管理工作。
直接负责事项
-/
def check_1577178cee66_6 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "本行政区域内水库的监督管理工作"⟩
theorem rule_1577178cee66_6 (x : Record) :
    assess check_1577178cee66_6 x = .missing ↔
      x.inScope check_1577178cee66_6.office check_1577178cee66_6.matter = .yes ∧
      allocation check_1577178cee66_6 x = .yes ∧ x.performed check_1577178cee66_6.office check_1577178cee66_6.matter = .no :=
  missing_iff _ _
example : tests check_1577178cee66_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第三条（节选）　市、县（区）、乡（镇）人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_4ce3e9d15f02_3 : Rule := ⟨.direct, "市、县（区）、乡（镇）人民政府", "本行政区域内的消防工作"⟩
theorem rule_4ce3e9d15f02_3 (x : Record) :
    assess check_4ce3e9d15f02_3 x = .missing ↔
      x.inScope check_4ce3e9d15f02_3.office check_4ce3e9d15f02_3.matter = .yes ∧
      allocation check_4ce3e9d15f02_3 x = .yes ∧ x.performed check_4ce3e9d15f02_3.office check_4ce3e9d15f02_3.matter = .no :=
  missing_iff _ _
example : tests check_4ce3e9d15f02_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第三条（节选）　市住房和城乡建设行政主管部门负责全市的燃气管理工作。
直接负责事项
-/
def check_03e98c852a3e_3 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "全市的燃气管理工作"⟩
theorem rule_03e98c852a3e_3 (x : Record) :
    assess check_03e98c852a3e_3 x = .missing ↔
      x.inScope check_03e98c852a3e_3.office check_03e98c852a3e_3.matter = .yes ∧
      allocation check_03e98c852a3e_3 x = .yes ∧ x.performed check_03e98c852a3e_3.office check_03e98c852a3e_3.matter = .no :=
  missing_iff _ _
example : tests check_03e98c852a3e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第四条（节选）　市、县（市、区）人民政府公安机关负责本行政区域内特种行业治安管理工作。
直接负责事项
-/
def check_18dd069506f0_4 : Rule := ⟨.direct, "市、县（市、区）人民政府公安机关", "本行政区域内特种行业治安管理工作"⟩
theorem rule_18dd069506f0_4 (x : Record) :
    assess check_18dd069506f0_4 x = .missing ↔
      x.inScope check_18dd069506f0_4.office check_18dd069506f0_4.matter = .yes ∧
      allocation check_18dd069506f0_4 x = .yes ∧ x.performed check_18dd069506f0_4.office check_18dd069506f0_4.matter = .no :=
  missing_iff _ _
example : tests check_18dd069506f0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第六条（节选）　市、县（市、区）卫生健康主管部门负责本行政区域内献血工作的监督管理。
直接负责事项
-/
def check_5e714a29ce6d_6 : Rule := ⟨.direct, "市、县（市、区）卫生健康主管部门", "本行政区域内献血工作的监督管理"⟩
theorem rule_5e714a29ce6d_6 (x : Record) :
    assess check_5e714a29ce6d_6 x = .missing ↔
      x.inScope check_5e714a29ce6d_6.office check_5e714a29ce6d_6.matter = .yes ∧
      allocation check_5e714a29ce6d_6 x = .yes ∧ x.performed check_5e714a29ce6d_6.office check_5e714a29ce6d_6.matter = .no :=
  missing_iff _ _
example : tests check_5e714a29ce6d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三条（节选）　公安部门负责对交通和社会生活噪声污染防治实施监督管理。
直接负责事项
-/
def check_19822b9404c3_3 : Rule := ⟨.direct, "公安部门", "对交通和社会生活噪声污染防治实施监督管理"⟩
theorem rule_19822b9404c3_3 (x : Record) :
    assess check_19822b9404c3_3 x = .missing ↔
      x.inScope check_19822b9404c3_3.office check_19822b9404c3_3.matter = .yes ∧
      allocation check_19822b9404c3_3 x = .yes ∧ x.performed check_19822b9404c3_3.office check_19822b9404c3_3.matter = .no :=
  missing_iff _ _
example : tests check_19822b9404c3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第六条（节选）　市环境卫生主管部门负责生活垃圾分类管理工作的组织推进、协调指导和监督管理工作。
直接负责事项
-/
def check_6a263c1c4962_6 : Rule := ⟨.direct, "市环境卫生主管部门", "生活垃圾分类管理工作的组织推进、协调指导和监督管理工作"⟩
theorem rule_6a263c1c4962_6 (x : Record) :
    assess check_6a263c1c4962_6 x = .missing ↔
      x.inScope check_6a263c1c4962_6.office check_6a263c1c4962_6.matter = .yes ∧
      allocation check_6a263c1c4962_6 x = .yes ∧ x.performed check_6a263c1c4962_6.office check_6a263c1c4962_6.matter = .no :=
  missing_iff _ _
example : tests check_6a263c1c4962_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第七条（节选）　生态环境主管部门负责对有害垃圾收集、运输、处置等过程进行监督管理。
直接负责事项
-/
def check_6a263c1c4962_7 : Rule := ⟨.direct, "生态环境主管部门", "对有害垃圾收集、运输、处置等过程进行监督管理"⟩
theorem rule_6a263c1c4962_7 (x : Record) :
    assess check_6a263c1c4962_7 x = .missing ↔
      x.inScope check_6a263c1c4962_7.office check_6a263c1c4962_7.matter = .yes ∧
      allocation check_6a263c1c4962_7 x = .yes ∧ x.performed check_6a263c1c4962_7.office check_6a263c1c4962_7.matter = .no :=
  missing_iff _ _
example : tests check_6a263c1c4962_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第五条（节选）　工业和信息化、自然资源、住房和城乡建设、交通运输、商务、市政和园林、应急管理、城市管理综合行政执法等有关部门在各自职责范围内做好电动自行车监督管理工作。
职责分工事项
-/
def check_35a80e532b79_5 : Rule := ⟨.allocated, "工业和信息化、自然资源、住房和城乡建设、交通运输、商务、市政和园林、应急管理、城市管理综合行政执法等有关部门", "做好电动自行车监督管理工作"⟩
theorem rule_35a80e532b79_5 (x : Record) :
    assess check_35a80e532b79_5 x = .missing ↔
      x.inScope check_35a80e532b79_5.office check_35a80e532b79_5.matter = .yes ∧
      allocation check_35a80e532b79_5 x = .yes ∧ x.performed check_35a80e532b79_5.office check_35a80e532b79_5.matter = .no :=
  missing_iff _ _
example : tests check_35a80e532b79_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁市科技创新促进规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1f6f385814
原文节选
第三条（节选）　市、县（市、区）人民政府科学技术行政部门负责本行政区域内科技创新的统筹协调、服务保障以及监督管理等工作。
直接负责事项
-/
def check_2148dbf131d9_3 : Rule := ⟨.direct, "市、县（市、区）人民政府科学技术行政部门", "本行政区域内科技创新的统筹协调、服务保障以及监督管理等工作"⟩
theorem rule_2148dbf131d9_3 (x : Record) :
    assess check_2148dbf131d9_3 x = .missing ↔
      x.inScope check_2148dbf131d9_3.office check_2148dbf131d9_3.matter = .yes ∧
      allocation check_2148dbf131d9_3 x = .yes ∧ x.performed check_2148dbf131d9_3.office check_2148dbf131d9_3.matter = .no :=
  missing_iff _ _
example : tests check_2148dbf131d9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第三条（节选）　市城市管理综合行政执法部门负责违法小广告查处工作的协调指导监督。
直接负责事项
-/
def check_cdbf14db2846_3 : Rule := ⟨.direct, "市城市管理综合行政执法部门", "违法小广告查处工作的协调指导监督"⟩
theorem rule_cdbf14db2846_3 (x : Record) :
    assess check_cdbf14db2846_3 x = .missing ↔
      x.inScope check_cdbf14db2846_3.office check_cdbf14db2846_3.matter = .yes ∧
      allocation check_cdbf14db2846_3 x = .yes ∧ x.performed check_cdbf14db2846_3.office check_cdbf14db2846_3.matter = .no :=
  missing_iff _ _
example : tests check_cdbf14db2846_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第三条（节选）　市、县公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_c0ea741b3101_3 : Rule := ⟨.direct, "市、县公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_c0ea741b3101_3 (x : Record) :
    assess check_c0ea741b3101_3 x = .missing ↔
      x.inScope check_c0ea741b3101_3.office check_c0ea741b3101_3.matter = .yes ∧
      allocation check_c0ea741b3101_3 x = .yes ∧ x.performed check_c0ea741b3101_3.office check_c0ea741b3101_3.matter = .no :=
  missing_iff _ _
example : tests check_c0ea741b3101_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市邕江滨水区域条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08f792396fd1
原文节选
第五条（节选）　市人民政府生态环境部门负责邕江滨水区域生态环境保护工作的统一监督管理。
直接负责事项
-/
def check_720546f42490_5 : Rule := ⟨.direct, "市人民政府生态环境部门", "邕江滨水区域生态环境保护工作的统一监督管理"⟩
theorem rule_720546f42490_5 (x : Record) :
    assess check_720546f42490_5 x = .missing ↔
      x.inScope check_720546f42490_5.office check_720546f42490_5.matter = .yes ∧
      allocation check_720546f42490_5 x = .yes ∧ x.performed check_720546f42490_5.office check_720546f42490_5.matter = .no :=
  missing_iff _ _
example : tests check_720546f42490_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第五条（节选）　市、县（区）水行政主管部门负责本辖区内饮用水水源保护规划、调配、监督的统一管理工作。
直接负责事项
-/
def check_0c6ee43ad832_5 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "本辖区内饮用水水源保护规划、调配、监督的统一管理工作"⟩
theorem rule_0c6ee43ad832_5 (x : Record) :
    assess check_0c6ee43ad832_5 x = .missing ↔
      x.inScope check_0c6ee43ad832_5.office check_0c6ee43ad832_5.matter = .yes ∧
      allocation check_0c6ee43ad832_5 x = .yes ∧ x.performed check_0c6ee43ad832_5.office check_0c6ee43ad832_5.matter = .no :=
  missing_iff _ _
example : tests check_0c6ee43ad832_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第三十一条（节选）　水行政主管部门、环境保护行政主管部门应当依照各自职责定期向社会公布饮用水水源水量、水质状况。
职责分工事项
-/
def check_0c6ee43ad832_31 : Rule := ⟨.allocated, "水行政主管部门、环境保护行政主管部门", "定期向社会公布饮用水水源水量、水质状况"⟩
theorem rule_0c6ee43ad832_31 (x : Record) :
    assess check_0c6ee43ad832_31 x = .missing ↔
      x.inScope check_0c6ee43ad832_31.office check_0c6ee43ad832_31.matter = .yes ∧
      allocation check_0c6ee43ad832_31 x = .yes ∧ x.performed check_0c6ee43ad832_31.office check_0c6ee43ad832_31.matter = .no :=
  missing_iff _ _
example : tests check_0c6ee43ad832_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第五条（节选）　南宁市农业、文化行政主管部门负责茉莉花保护发展工作的协调、指导。
直接负责事项
-/
def check_849bde8cc364_5 : Rule := ⟨.direct, "南宁市农业、文化行政主管部门", "茉莉花保护发展工作的协调、指导"⟩
theorem rule_849bde8cc364_5 (x : Record) :
    assess check_849bde8cc364_5 x = .missing ↔
      x.inScope check_849bde8cc364_5.office check_849bde8cc364_5.matter = .yes ∧
      allocation check_849bde8cc364_5 x = .yes ∧ x.performed check_849bde8cc364_5.office check_849bde8cc364_5.matter = .no :=
  missing_iff _ _
example : tests check_849bde8cc364_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
