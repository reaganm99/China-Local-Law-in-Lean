import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第六条（节选）　市、县（市）、区人民政府应当加强中医药文化保护，
加强工作
-/
def check_43a6e3d02a74_6 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "中医药文化保护"⟩
theorem rule_43a6e3d02a74_6 (e : Evidence) :
    review check_43a6e3d02a74_6 e = .missing ↔ gap check_43a6e3d02a74_6 e :=
  gap_iff check_43a6e3d02a74_6 e
example : tests check_43a6e3d02a74_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第二十八条（节选）　市、县（市）、区人民政府应当加强中医药体育卫生融合的创新发展，
加强工作
-/
def check_43a6e3d02a74_28 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "中医药体育卫生融合的创新发展"⟩
theorem rule_43a6e3d02a74_28 (e : Evidence) :
    review check_43a6e3d02a74_28 e = .missing ↔ gap check_43a6e3d02a74_28 e :=
  gap_iff check_43a6e3d02a74_28 e
example : tests check_43a6e3d02a74_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第十四条（节选）　学校应当加强门卫管理，
加强工作
-/
def check_5aca8cfa0025_14 : Rule := ⟨"学校", .strengthen, "门卫管理"⟩
theorem rule_5aca8cfa0025_14 (e : Evidence) :
    review check_5aca8cfa0025_14 e = .missing ↔ gap check_5aca8cfa0025_14 e :=
  gap_iff check_5aca8cfa0025_14 e
example : tests check_5aca8cfa0025_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第八条（节选）　市住房租赁、房地产经纪等行业组织应当加强行业自律，
加强工作
-/
def check_607d4feb01b4_8 : Rule := ⟨"市住房租赁、房地产经纪等行业组织", .strengthen, "行业自律"⟩
theorem rule_607d4feb01b4_8 (e : Evidence) :
    review check_607d4feb01b4_8 e = .missing ↔ gap check_607d4feb01b4_8 e :=
  gap_iff check_607d4feb01b4_8 e
example : tests check_607d4feb01b4_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第二十一条（节选）　价格主管部门应当加强监督管理。
加强工作
-/
def check_35b11c7e1a24_21 : Rule := ⟨"价格主管部门", .strengthen, "监督管理"⟩
theorem rule_35b11c7e1a24_21 (e : Evidence) :
    review check_35b11c7e1a24_21 e = .missing ↔ gap check_35b11c7e1a24_21 e :=
  gap_iff check_35b11c7e1a24_21 e
example : tests check_35b11c7e1a24_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第四条（节选）　市、区县（市）人民政府应当加强对古树名木及古树后备资源保护工作的组织领导，
加强工作
-/
def check_c7ab1e3d7b23_4 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对古树名木及古树后备资源保护工作的组织领导"⟩
theorem rule_c7ab1e3d7b23_4 (e : Evidence) :
    review check_c7ab1e3d7b23_4 e = .missing ↔ gap check_c7ab1e3d7b23_4 e :=
  gap_iff check_c7ab1e3d7b23_4 e
example : tests check_c7ab1e3d7b23_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第六十二条（节选）　常务委员会工作机构、办事机构应当加强立法宣传工作，
加强工作
-/
def check_c00845561029_62 : Rule := ⟨"常务委员会工作机构、办事机构", .strengthen, "立法宣传工作"⟩
theorem rule_c00845561029_62 (e : Evidence) :
    review check_c00845561029_62 e = .missing ↔ gap check_c00845561029_62 e :=
  gap_iff check_c00845561029_62 e
example : tests check_c00845561029_62 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十六条（节选）　市、县（市）、上街区人民政府应当组织城市公共交通主管部门和公安机关交通管理等部门，
组织活动
-/
def check_30f08d120002_16 : Rule := ⟨"市、县（市）、上街区人民政府", .organize, "城市公共交通主管部门和公安机关交通管理等部门"⟩
theorem rule_30f08d120002_16 (e : Evidence) :
    review check_30f08d120002_16 e = .missing ↔ gap check_30f08d120002_16 e :=
  gap_iff check_30f08d120002_16 e
example : tests check_30f08d120002_16 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第四条（节选）　市、县（市）和上街区人民政府应当加强对城市房地产市场的调控和指导。
加强工作
-/
def check_1f60d6f30c91_4 : Rule := ⟨"市、县（市）和上街区人民政府", .strengthen, "对城市房地产市场的调控和指导"⟩
theorem rule_1f60d6f30c91_4 (e : Evidence) :
    review check_1f60d6f30c91_4 e = .missing ↔ gap check_1f60d6f30c91_4 e :=
  gap_iff check_1f60d6f30c91_4 e
example : tests check_1f60d6f30c91_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三十五条（节选）　市、县（市）、上街区人民政府及其相关部门应当加强对保障性住房的规划、建设、销售、出租的监督管理工作。
加强工作
-/
def check_5ff23682b654_35 : Rule := ⟨"市、县（市）、上街区人民政府及其相关部门", .strengthen, "对保障性住房的规划、建设、销售、出租的监督管理工作"⟩
theorem rule_5ff23682b654_35 (e : Evidence) :
    review check_5ff23682b654_35 e = .missing ↔ gap check_5ff23682b654_35 e :=
  gap_iff check_5ff23682b654_35 e
example : tests check_5ff23682b654_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十七条（节选）　滨河公园管理机构应当加强对园林绿化植物及设施的养护，
加强工作
-/
def check_2e5743afd033_27 : Rule := ⟨"滨河公园管理机构", .strengthen, "对园林绿化植物及设施的养护"⟩
theorem rule_2e5743afd033_27 (e : Evidence) :
    review check_2e5743afd033_27 e = .missing ↔ gap check_2e5743afd033_27 e :=
  gap_iff check_2e5743afd033_27 e
example : tests check_2e5743afd033_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十七条（节选）　市、县（市）、区人民政府应当组织城乡建设、城乡规划、国土资源、住房保障和房地产管理、公安等相关部门，
组织活动
-/
def check_3cff60a6dfe5_37 : Rule := ⟨"市、县（市）、区人民政府", .organize, "城乡建设、城乡规划、国土资源、住房保障和房地产管理、公安等相关部门"⟩
theorem rule_3cff60a6dfe5_37 (e : Evidence) :
    review check_3cff60a6dfe5_37 e = .missing ↔ gap check_3cff60a6dfe5_37 e :=
  gap_iff check_3cff60a6dfe5_37 e
example : tests check_3cff60a6dfe5_37 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第六条（节选）　广告协会、商会等行业组织应当加强行业自律，
加强工作
-/
def check_f317c6cba3f7_6 : Rule := ⟨"广告协会、商会等行业组织", .strengthen, "行业自律"⟩
theorem rule_f317c6cba3f7_6 (e : Evidence) :
    review check_f317c6cba3f7_6 e = .missing ↔ gap check_f317c6cba3f7_6 e :=
  gap_iff check_f317c6cba3f7_6 e
example : tests check_f317c6cba3f7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当组织开展文明城市（县城）、文明村镇（社区）、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
组织开展活动
-/
def check_e743afd45c70_32 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "文明城市（县城）、文明村镇（社区）、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_e743afd45c70_32 (e : Evidence) :
    review check_e743afd45c70_32 e = .missing ↔ gap check_e743afd45c70_32 e :=
  gap_iff check_e743afd45c70_32 e
example : tests check_e743afd45c70_32 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三十三条（节选）　市、县（市）、上街区人民政府交通行政主管部门应当加强对机动车维修管理机构实施机动车维修市场管理工作的指导监督。
加强工作
-/
def check_cb80a7714523_33 : Rule := ⟨"市、县（市）、上街区人民政府交通行政主管部门", .strengthen, "对机动车维修管理机构实施机动车维修市场管理工作的指导监督"⟩
theorem rule_cb80a7714523_33 (e : Evidence) :
    review check_cb80a7714523_33 e = .missing ↔ gap check_cb80a7714523_33 e :=
  gap_iff check_cb80a7714523_33 e
example : tests check_cb80a7714523_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第十七条（节选）　市、县（市）、区人民政府应当组织应急管理、公安、自然资源和规划、交通运输、住房保障、水利、农业农村、城乡建设、城市管理、文化广电和旅游、消防救援、气象、智慧城市运行管理等有关部门和单位建立会商研判工作机制，
组织活动
-/
def check_9eb365395497_17 : Rule := ⟨"市、县（市）、区人民政府", .organize, "应急管理、公安、自然资源和规划、交通运输、住房保障、水利、农业农村、城乡建设、城市管理、文化广电和旅游、消防救援、气象、智慧城市运行管理等有关部门和单位建立会商研判工作机制"⟩
theorem rule_9eb365395497_17 (e : Evidence) :
    review check_9eb365395497_17 e = .missing ↔ gap check_9eb365395497_17 e :=
  gap_iff check_9eb365395497_17 e
example : tests check_9eb365395497_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十九条（节选）　殡仪馆、殡仪服务站、骨灰堂、公墓等殡葬服务单位应当加强内部管理，
加强工作
-/
def check_4793a41b5594_19 : Rule := ⟨"殡仪馆、殡仪服务站、骨灰堂、公墓等殡葬服务单位", .strengthen, "内部管理"⟩
theorem rule_4793a41b5594_19 (e : Evidence) :
    review check_4793a41b5594_19 e = .missing ↔ gap check_4793a41b5594_19 e :=
  gap_iff check_4793a41b5594_19 e
example : tests check_4793a41b5594_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第七条（节选）　市、县（市）、区人民政府应当加强消防安全宣传教育，
加强工作
-/
def check_7c90de807578_7 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "消防安全宣传教育"⟩
theorem rule_7c90de807578_7 (e : Evidence) :
    review check_7c90de807578_7 e = .missing ↔ gap check_7c90de807578_7 e :=
  gap_iff check_7c90de807578_7 e
example : tests check_7c90de807578_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对湿地保护工作的领导，
加强工作
-/
def check_2f7b9219ebfa_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对湿地保护工作的领导"⟩
theorem rule_2f7b9219ebfa_5 (e : Evidence) :
    review check_2f7b9219ebfa_5 e = .missing ↔ gap check_2f7b9219ebfa_5 e :=
  gap_iff check_2f7b9219ebfa_5 e
example : tests check_2f7b9219ebfa_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当组织林业、水行政、园林、农业农村、城市管理、公安等部门建立湿地保护的行政执法协调联动机制，
组织活动
-/
def check_2f7b9219ebfa_32 : Rule := ⟨"市、县（市、区）人民政府", .organize, "林业、水行政、园林、农业农村、城市管理、公安等部门建立湿地保护的行政执法协调联动机制"⟩
theorem rule_2f7b9219ebfa_32 (e : Evidence) :
    review check_2f7b9219ebfa_32 e = .missing ↔ gap check_2f7b9219ebfa_32 e :=
  gap_iff check_2f7b9219ebfa_32 e
example : tests check_2f7b9219ebfa_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第三十四条（节选）　物业服务人应当加强对员工、物业服务外包人员的文明服务教育和管理。
加强工作
-/
def check_b41c2e8766ba_34 : Rule := ⟨"物业服务人", .strengthen, "对员工、物业服务外包人员的文明服务教育和管理"⟩
theorem rule_b41c2e8766ba_34 (e : Evidence) :
    review check_b41c2e8766ba_34 e = .missing ↔ gap check_b41c2e8766ba_34 e :=
  gap_iff check_b41c2e8766ba_34 e
example : tests check_b41c2e8766ba_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十九条（节选）　影视生产、发行和放映单位应当加强科普影视剧的制作、发行和放映；
加强工作
-/
def check_0ed205d25778_19 : Rule := ⟨"影视生产、发行和放映单位", .strengthen, "科普影视剧的制作、发行和放映"⟩
theorem rule_0ed205d25778_19 (e : Evidence) :
    review check_0ed205d25778_19 e = .missing ↔ gap check_0ed205d25778_19 e :=
  gap_iff check_0ed205d25778_19 e
example : tests check_0ed205d25778_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第四条（节选）　各级人民政府和有关部门应当加强对节约用水工作的领导，
加强工作
-/
def check_93431f97273a_4 : Rule := ⟨"各级人民政府和有关部门", .strengthen, "对节约用水工作的领导"⟩
theorem rule_93431f97273a_4 (e : Evidence) :
    review check_93431f97273a_4 e = .missing ↔ gap check_93431f97273a_4 e :=
  gap_iff check_93431f97273a_4 e
example : tests check_93431f97273a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十四条（节选）　市、贾鲁河流域县级人民政府应当组织对贾鲁河流域内河流水质不达标的河段进行治理和生态修复。
组织活动
-/
def check_630ed554cab9_34 : Rule := ⟨"市、贾鲁河流域县级人民政府", .organize, "对贾鲁河流域内河流水质不达标的河段进行治理和生态修复"⟩
theorem rule_630ed554cab9_34 (e : Evidence) :
    review check_630ed554cab9_34 e = .missing ↔ gap check_630ed554cab9_34 e :=
  gap_iff check_630ed554cab9_34 e
example : tests check_630ed554cab9_34 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第三十五条（节选）　市、贾鲁河流域县级人民政府应当加强水土流失防治，
加强工作
-/
def check_630ed554cab9_35 : Rule := ⟨"市、贾鲁河流域县级人民政府", .strengthen, "水土流失防治"⟩
theorem rule_630ed554cab9_35 (e : Evidence) :
    review check_630ed554cab9_35 e = .missing ↔ gap check_630ed554cab9_35 e :=
  gap_iff check_630ed554cab9_35 e
example : tests check_630ed554cab9_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十七条（节选）　市、贾鲁河流域县级人民政府及其有关部门应当加强古桥梁、古码头和古水闸等水文化遗产的挖掘、修缮和保护，
加强工作
-/
def check_630ed554cab9_47 : Rule := ⟨"市、贾鲁河流域县级人民政府及其有关部门", .strengthen, "古桥梁、古码头和古水闸等水文化遗产的挖掘、修缮和保护"⟩
theorem rule_630ed554cab9_47 (e : Evidence) :
    review check_630ed554cab9_47 e = .missing ↔ gap check_630ed554cab9_47 e :=
  gap_iff check_630ed554cab9_47 e
example : tests check_630ed554cab9_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第二十七条（节选）　市、县（市）、区人民政府及其相关部门应当加强对共享数据的开发利用，
加强工作
-/
def check_a143e5bd4fff_27 : Rule := ⟨"市、县（市）、区人民政府及其相关部门", .strengthen, "对共享数据的开发利用"⟩
theorem rule_a143e5bd4fff_27 (e : Evidence) :
    review check_a143e5bd4fff_27 e = .missing ↔ gap check_a143e5bd4fff_27 e :=
  gap_iff check_a143e5bd4fff_27 e
example : tests check_a143e5bd4fff_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
