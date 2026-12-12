import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第四条（节选）　县级人民政府负责组织落实本行政区域内乡村振兴示范带工作。
直接负责事项
-/
def check_39234059e347_4 : Rule := ⟨.direct, "县级人民政府", "组织落实本行政区域内乡村振兴示范带工作"⟩
theorem rule_39234059e347_4 (x : Record) :
    assess check_39234059e347_4 x = .missing ↔
      x.inScope check_39234059e347_4.office check_39234059e347_4.matter = .yes ∧
      allocation check_39234059e347_4 x = .yes ∧ x.performed check_39234059e347_4.office check_39234059e347_4.matter = .no :=
  missing_iff _ _
example : tests check_39234059e347_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第五条（节选）　农业农村主管部门负责统筹协调、指导和监督检查乡村振兴示范带工作。
直接负责事项
-/
def check_39234059e347_5 : Rule := ⟨.direct, "农业农村主管部门", "统筹协调、指导和监督检查乡村振兴示范带工作"⟩
theorem rule_39234059e347_5 (x : Record) :
    assess check_39234059e347_5 x = .missing ↔
      x.inScope check_39234059e347_5.office check_39234059e347_5.matter = .yes ∧
      allocation check_39234059e347_5 x = .yes ∧ x.performed check_39234059e347_5.office check_39234059e347_5.matter = .no :=
  missing_iff _ _
example : tests check_39234059e347_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第四条（节选）　镇人民政府负责组织实施本辖区内乡村绿美的具体工作。
直接负责事项
-/
def check_2e46446fe4ad_4 : Rule := ⟨.direct, "镇人民政府", "组织实施本辖区内乡村绿美的具体工作"⟩
theorem rule_2e46446fe4ad_4 (x : Record) :
    assess check_2e46446fe4ad_4 x = .missing ↔
      x.inScope check_2e46446fe4ad_4.office check_2e46446fe4ad_4.matter = .yes ∧
      allocation check_2e46446fe4ad_4 x = .yes ∧ x.performed check_2e46446fe4ad_4.office check_2e46446fe4ad_4.matter = .no :=
  missing_iff _ _
example : tests check_2e46446fe4ad_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市乡村绿美条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec
原文节选
第五条（节选）　林业主管部门负责乡村绿美的组织指导、监督管理工作。
直接负责事项
-/
def check_2e46446fe4ad_5 : Rule := ⟨.direct, "林业主管部门", "乡村绿美的组织指导、监督管理工作"⟩
theorem rule_2e46446fe4ad_5 (x : Record) :
    assess check_2e46446fe4ad_5 x = .missing ↔
      x.inScope check_2e46446fe4ad_5.office check_2e46446fe4ad_5.matter = .yes ∧
      allocation check_2e46446fe4ad_5 x = .yes ∧ x.performed check_2e46446fe4ad_5.office check_2e46446fe4ad_5.matter = .no :=
  missing_iff _ _
example : tests check_2e46446fe4ad_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第六条（节选）　工业和信息化、公安、民政、财政、人力资源社会保障、自然资源、生态环境、商务、应急管理、金融、税务等有关部门应当按照各自职责推进本行业、本领域企业信用促进工作。
职责分工事项
-/
def check_80f3ed62bca2_6 : Rule := ⟨.allocated, "工业和信息化、公安、民政、财政、人力资源社会保障、自然资源、生态环境、商务、应急管理、金融、税务等有关部门", "推进本行业、本领域企业信用促进工作"⟩
theorem rule_80f3ed62bca2_6 (x : Record) :
    assess check_80f3ed62bca2_6 x = .missing ↔
      x.inScope check_80f3ed62bca2_6.office check_80f3ed62bca2_6.matter = .yes ∧
      allocation check_80f3ed62bca2_6 x = .yes ∧ x.performed check_80f3ed62bca2_6.office check_80f3ed62bca2_6.matter = .no :=
  missing_iff _ _
example : tests check_80f3ed62bca2_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三条（节选）　其他有关部门应当按照各自职责做好优化营商环境相关工作。
职责分工事项
-/
def check_485ca466dd1f_3 : Rule := ⟨.allocated, "其他有关部门", "做好优化营商环境相关工作"⟩
theorem rule_485ca466dd1f_3 (x : Record) :
    assess check_485ca466dd1f_3 x = .missing ↔
      x.inScope check_485ca466dd1f_3.office check_485ca466dd1f_3.matter = .yes ∧
      allocation check_485ca466dd1f_3 x = .yes ∧ x.performed check_485ca466dd1f_3.office check_485ca466dd1f_3.matter = .no :=
  missing_iff _ _
example : tests check_485ca466dd1f_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十八条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构在各自职责范围内具体组织实施。
职责分工事项
-/
def check_689b32c685c6_18 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会、常务委员会有关的工作机构", "具体组织实施"⟩
theorem rule_689b32c685c6_18 (x : Record) :
    assess check_689b32c685c6_18 x = .missing ↔
      x.inScope check_689b32c685c6_18.office check_689b32c685c6_18.matter = .yes ∧
      allocation check_689b32c685c6_18 x = .yes ∧ x.performed check_689b32c685c6_18.office check_689b32c685c6_18.matter = .no :=
  missing_iff _ _
example : tests check_689b32c685c6_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第五条（节选）　发展改革、公安、自然资源、住房城乡建设、城市管理和综合执法、交通运输、水务、农业农村、林业、海事、海警等有关部门按照各自职责，做好品清湖生态环境保护工作。
职责分工事项
-/
def check_413127287423_5 : Rule := ⟨.allocated, "发展改革、公安、自然资源、住房城乡建设、城市管理和综合执法、交通运输、水务、农业农村、林业、海事、海警等有关部门", "做好品清湖生态环境保护工作"⟩
theorem rule_413127287423_5 (x : Record) :
    assess check_413127287423_5 x = .missing ↔
      x.inScope check_413127287423_5.office check_413127287423_5.matter = .yes ∧
      allocation check_413127287423_5 x = .yes ∧ x.performed check_413127287423_5.office check_413127287423_5.matter = .no :=
  missing_iff _ _
example : tests check_413127287423_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第五条（节选）　交通运输、自然资源、农业农村、公安、城市管理综合执法、应急管理等有关主管部门和消防救援机构应当在各自职责范围内，做好三线管理工作。
职责分工事项
-/
def check_7ff37d4643af_5 : Rule := ⟨.allocated, "交通运输、自然资源、农业农村、公安、城市管理综合执法、应急管理等有关主管部门和消防救援机构", "做好三线管理工作"⟩
theorem rule_7ff37d4643af_5 (x : Record) :
    assess check_7ff37d4643af_5 x = .missing ↔
      x.inScope check_7ff37d4643af_5.office check_7ff37d4643af_5.matter = .yes ∧
      allocation check_7ff37d4643af_5 x = .yes ∧ x.performed check_7ff37d4643af_5.office check_7ff37d4643af_5.matter = .no :=
  missing_iff _ _
example : tests check_7ff37d4643af_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第五条（节选）　市、县级市容和环境卫生行政主管部门负责本行政区域内的市容和环境卫生管理工作。
直接负责事项
-/
def check_54e14f82404f_5 : Rule := ⟨.direct, "市、县级市容和环境卫生行政主管部门", "本行政区域内的市容和环境卫生管理工作"⟩
theorem rule_54e14f82404f_5 (x : Record) :
    assess check_54e14f82404f_5 x = .missing ↔
      x.inScope check_54e14f82404f_5.office check_54e14f82404f_5.matter = .yes ∧
      allocation check_54e14f82404f_5 x = .yes ∧ x.performed check_54e14f82404f_5.office check_54e14f82404f_5.matter = .no :=
  missing_iff _ _
example : tests check_54e14f82404f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第五条（节选）　市城市管理行政主管部门负责城市管理工作的业务指导、综合协调、监督管理。
直接负责事项
-/
def check_a24f30ef88c4_5 : Rule := ⟨.direct, "市城市管理行政主管部门", "城市管理工作的业务指导、综合协调、监督管理"⟩
theorem rule_a24f30ef88c4_5 (x : Record) :
    assess check_a24f30ef88c4_5 x = .missing ↔
      x.inScope check_a24f30ef88c4_5.office check_a24f30ef88c4_5.matter = .yes ∧
      allocation check_a24f30ef88c4_5 x = .yes ∧ x.performed check_a24f30ef88c4_5.office check_a24f30ef88c4_5.matter = .no :=
  missing_iff _ _
example : tests check_a24f30ef88c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
原文节选
第三条（节选）　卫生健康主管部门负责统筹协调本行政区域内的基层公共卫生服务工作。
直接负责事项
-/
def check_e4d13a3da7b5_3 : Rule := ⟨.direct, "卫生健康主管部门", "统筹协调本行政区域内的基层公共卫生服务工作"⟩
theorem rule_e4d13a3da7b5_3 (x : Record) :
    assess check_e4d13a3da7b5_3 x = .missing ↔
      x.inScope check_e4d13a3da7b5_3.office check_e4d13a3da7b5_3.matter = .yes ∧
      allocation check_e4d13a3da7b5_3 x = .yes ∧ x.performed check_e4d13a3da7b5_3.office check_e4d13a3da7b5_3.matter = .no :=
  missing_iff _ _
example : tests check_e4d13a3da7b5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第八条（节选）　发展改革、政务服务数据管理、电力管理、应急管理、市场监管、农业农村、民政、自然资源等部门按照各自的职责做好居住出租房屋安全管理的相关工作。
职责分工事项
-/
def check_1f7a8b958c6a_8 : Rule := ⟨.allocated, "发展改革、政务服务数据管理、电力管理、应急管理、市场监管、农业农村、民政、自然资源等部门", "做好居住出租房屋安全管理的相关工作"⟩
theorem rule_1f7a8b958c6a_8 (x : Record) :
    assess check_1f7a8b958c6a_8 x = .missing ↔
      x.inScope check_1f7a8b958c6a_8.office check_1f7a8b958c6a_8.matter = .yes ∧
      allocation check_1f7a8b958c6a_8 x = .yes ∧ x.performed check_1f7a8b958c6a_8.office check_1f7a8b958c6a_8.matter = .no :=
  missing_iff _ _
example : tests check_1f7a8b958c6a_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第六条（节选）　自然资源主管部门负责监督检查山体保护范围内探矿、采矿、采石、采砂、取土等行为。
直接负责事项
-/
def check_d1635d5953e7_6 : Rule := ⟨.direct, "自然资源主管部门", "监督检查山体保护范围内探矿、采矿、采石、采砂、取土等行为"⟩
theorem rule_d1635d5953e7_6 (x : Record) :
    assess check_d1635d5953e7_6 x = .missing ↔
      x.inScope check_d1635d5953e7_6.office check_d1635d5953e7_6.matter = .yes ∧
      allocation check_d1635d5953e7_6 x = .yes ∧ x.performed check_d1635d5953e7_6.office check_d1635d5953e7_6.matter = .no :=
  missing_iff _ _
example : tests check_d1635d5953e7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第八条（节选）　住房城乡建设主管部门负责城乡房屋和市政工程施工、预拌混凝土和预拌砂浆生产等活动以及建筑垃圾消纳场、建筑渣土资源综合利用处理场等场所扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_6f3808e8ec6e_8 : Rule := ⟨.direct, "住房城乡建设主管部门", "城乡房屋和市政工程施工、预拌混凝土和预拌砂浆生产等活动以及建筑垃圾消纳场、建筑渣土资源综合利用处理场等场所扬尘污染防治的监督管理工作"⟩
theorem rule_6f3808e8ec6e_8 (x : Record) :
    assess check_6f3808e8ec6e_8 x = .missing ↔
      x.inScope check_6f3808e8ec6e_8.office check_6f3808e8ec6e_8.matter = .yes ∧
      allocation check_6f3808e8ec6e_8 x = .yes ∧ x.performed check_6f3808e8ec6e_8.office check_6f3808e8ec6e_8.matter = .no :=
  missing_iff _ _
example : tests check_6f3808e8ec6e_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第九条（节选）　城市管理和综合执法主管部门负责市政公用设施施工、公共停车场和广场以及道路园林绿化施工、市容和环境卫生作业、城乡生活垃圾和城市建筑垃圾收集清运等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_6f3808e8ec6e_9 : Rule := ⟨.direct, "城市管理和综合执法主管部门", "市政公用设施施工、公共停车场和广场以及道路园林绿化施工、市容和环境卫生作业、城乡生活垃圾和城市建筑垃圾收集清运等扬尘污染防治的监督管理工作"⟩
theorem rule_6f3808e8ec6e_9 (x : Record) :
    assess check_6f3808e8ec6e_9 x = .missing ↔
      x.inScope check_6f3808e8ec6e_9.office check_6f3808e8ec6e_9.matter = .yes ∧
      allocation check_6f3808e8ec6e_9 x = .yes ∧ x.performed check_6f3808e8ec6e_9.office check_6f3808e8ec6e_9.matter = .no :=
  missing_iff _ _
example : tests check_6f3808e8ec6e_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十条（节选）　自然资源主管部门负责未确定建设单位的建设用地、矿山开采、矿山地质环境治理项目和违反土地管理的建（构）筑物拆除等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_6f3808e8ec6e_10 : Rule := ⟨.direct, "自然资源主管部门", "未确定建设单位的建设用地、矿山开采、矿山地质环境治理项目和违反土地管理的建（构）筑物拆除等扬尘污染防治的监督管理工作"⟩
theorem rule_6f3808e8ec6e_10 (x : Record) :
    assess check_6f3808e8ec6e_10 x = .missing ↔
      x.inScope check_6f3808e8ec6e_10.office check_6f3808e8ec6e_10.matter = .yes ∧
      allocation check_6f3808e8ec6e_10 x = .yes ∧ x.performed check_6f3808e8ec6e_10.office check_6f3808e8ec6e_10.matter = .no :=
  missing_iff _ _
example : tests check_6f3808e8ec6e_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十三条（节选）　水行政主管部门负责水利工程建设、维护、拆除以及河道管理范围内砂场作业等扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_6f3808e8ec6e_13 : Rule := ⟨.direct, "水行政主管部门", "水利工程建设、维护、拆除以及河道管理范围内砂场作业等扬尘污染防治的监督管理工作"⟩
theorem rule_6f3808e8ec6e_13 (x : Record) :
    assess check_6f3808e8ec6e_13 x = .missing ↔
      x.inScope check_6f3808e8ec6e_13.office check_6f3808e8ec6e_13.matter = .yes ∧
      allocation check_6f3808e8ec6e_13 x = .yes ∧ x.performed check_6f3808e8ec6e_13.office check_6f3808e8ec6e_13.matter = .no :=
  missing_iff _ _
example : tests check_6f3808e8ec6e_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十四条（节选）　农业农村主管部门负责农村农用地平整、非道路移动农业机械作业、农村宅基地房屋建设等扬尘污染防治以及秸秆等农业废弃物综合利用的监督管理工作。
直接负责事项
-/
def check_6f3808e8ec6e_14 : Rule := ⟨.direct, "农业农村主管部门", "农村农用地平整、非道路移动农业机械作业、农村宅基地房屋建设等扬尘污染防治以及秸秆等农业废弃物综合利用的监督管理工作"⟩
theorem rule_6f3808e8ec6e_14 (x : Record) :
    assess check_6f3808e8ec6e_14 x = .missing ↔
      x.inScope check_6f3808e8ec6e_14.office check_6f3808e8ec6e_14.matter = .yes ∧
      allocation check_6f3808e8ec6e_14 x = .yes ∧ x.performed check_6f3808e8ec6e_14.office check_6f3808e8ec6e_14.matter = .no :=
  missing_iff _ _
example : tests check_6f3808e8ec6e_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第十六条（节选）　发展改革、财政、市场监督管理、民政、林业、科技、人民防空等部门在各自职责范围内负责扬尘污染防治相关工作。
职责分工事项
-/
def check_6f3808e8ec6e_16 : Rule := ⟨.allocated, "发展改革、财政、市场监督管理、民政、林业、科技、人民防空等部门", "负责扬尘污染防治相关工作"⟩
theorem rule_6f3808e8ec6e_16 (x : Record) :
    assess check_6f3808e8ec6e_16 x = .missing ↔
      x.inScope check_6f3808e8ec6e_16.office check_6f3808e8ec6e_16.matter = .yes ∧
      allocation check_6f3808e8ec6e_16 x = .yes ∧ x.performed check_6f3808e8ec6e_16.office check_6f3808e8ec6e_16.matter = .no :=
  missing_iff _ _
example : tests check_6f3808e8ec6e_16 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第五条（节选）　文化和旅游主管部门负责本行政区域内文化旅游发展促进工作的行业指导、宣传推介、招商引资、外联合作、文旅资源的保护和开发利用、公共服务和监督管理等工作。
直接负责事项
-/
def check_fb670b6773b9_5 : Rule := ⟨.direct, "文化和旅游主管部门", "本行政区域内文化旅游发展促进工作的行业指导、宣传推介、招商引资、外联合作、文旅资源的保护和开发利用、公共服务和监督管理等工作"⟩
theorem rule_fb670b6773b9_5 (x : Record) :
    assess check_fb670b6773b9_5 x = .missing ↔
      x.inScope check_fb670b6773b9_5.office check_fb670b6773b9_5.matter = .yes ∧
      allocation check_fb670b6773b9_5 x = .yes ∧ x.performed check_fb670b6773b9_5.office check_fb670b6773b9_5.matter = .no :=
  missing_iff _ _
example : tests check_fb670b6773b9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内水污染防治的统一监督和管理工作。
直接负责事项
-/
def check_bf13a5c89a4c_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内水污染防治的统一监督和管理工作"⟩
theorem rule_bf13a5c89a4c_5 (x : Record) :
    assess check_bf13a5c89a4c_5 x = .missing ↔
      x.inScope check_bf13a5c89a4c_5.office check_bf13a5c89a4c_5.matter = .yes ∧
      allocation check_bf13a5c89a4c_5 x = .yes ∧ x.performed check_bf13a5c89a4c_5.office check_bf13a5c89a4c_5.matter = .no :=
  missing_iff _ _
example : tests check_bf13a5c89a4c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第四条（节选）　自然资源主管部门负责海砂资源保护、利用和监督管理工作。
直接负责事项
-/
def check_6e496d53be81_4 : Rule := ⟨.direct, "自然资源主管部门", "海砂资源保护、利用和监督管理工作"⟩
theorem rule_6e496d53be81_4 (x : Record) :
    assess check_6e496d53be81_4 x = .missing ↔
      x.inScope check_6e496d53be81_4.office check_6e496d53be81_4.matter = .yes ∧
      allocation check_6e496d53be81_4 x = .yes ∧ x.performed check_6e496d53be81_4.office check_6e496d53be81_4.matter = .no :=
  missing_iff _ _
example : tests check_6e496d53be81_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市现代化海洋牧场发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e
原文节选
第五条（节选）　海洋综合执法部门负责现代化海洋牧场的海域使用、海洋生态环境、渔船安全生产等方面的相关执法工作。
直接负责事项
-/
def check_b1902ca1f376_5 : Rule := ⟨.direct, "海洋综合执法部门", "现代化海洋牧场的海域使用、海洋生态环境、渔船安全生产等方面的相关执法工作"⟩
theorem rule_b1902ca1f376_5 (x : Record) :
    assess check_b1902ca1f376_5 x = .missing ↔
      x.inScope check_b1902ca1f376_5.office check_b1902ca1f376_5.matter = .yes ∧
      allocation check_b1902ca1f376_5 x = .yes ∧ x.performed check_b1902ca1f376_5.office check_b1902ca1f376_5.matter = .no :=
  missing_iff _ _
example : tests check_b1902ca1f376_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第五条（节选）　电力行政主管部门负责本行政区域内电力设施规划、建设与保护的指导、协调和监督管理；
直接负责事项
-/
def check_0a0db946e73b_5 : Rule := ⟨.direct, "电力行政主管部门", "本行政区域内电力设施规划、建设与保护的指导、协调和监督管理"⟩
theorem rule_0a0db946e73b_5 (x : Record) :
    assess check_0a0db946e73b_5 x = .missing ↔
      x.inScope check_0a0db946e73b_5.office check_0a0db946e73b_5.matter = .yes ∧
      allocation check_0a0db946e73b_5 x = .yes ∧ x.performed check_0a0db946e73b_5.office check_0a0db946e73b_5.matter = .no :=
  missing_iff _ _
example : tests check_0a0db946e73b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第六条（节选）　市、县级文化行政主管部门负责本行政区域内红色资源保护工作的指导、监督和组织实施。
直接负责事项
-/
def check_af3e5da15d36_6 : Rule := ⟨.direct, "市、县级文化行政主管部门", "本行政区域内红色资源保护工作的指导、监督和组织实施"⟩
theorem rule_af3e5da15d36_6 (x : Record) :
    assess check_af3e5da15d36_6 x = .missing ↔
      x.inScope check_af3e5da15d36_6.office check_af3e5da15d36_6.matter = .yes ∧
      allocation check_af3e5da15d36_6 x = .yes ∧ x.performed check_af3e5da15d36_6.office check_af3e5da15d36_6.matter = .no :=
  missing_iff _ _
example : tests check_af3e5da15d36_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
