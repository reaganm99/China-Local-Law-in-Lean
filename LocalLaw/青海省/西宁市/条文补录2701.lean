import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第十一条（节选）　市、县人民政府有关部门组织编制的交通、水利、生态环境保护、防灾减灾、电力、通信、能源等专项规划，应当与城市总体规划、镇总体规划相衔接。
衔接关系核对
-/
def check_162beafa22b5_11 : Rule := ⟨"市、县人民政府有关部门组织编制的交通、水利、生态环境保护、防灾减灾、电力、通信、能源等专项规划，", .relation, "与", "城市总体规划、镇总体规划", "相衔接"⟩
theorem rule_162beafa22b5_11 (e : Evidence) :
    review check_162beafa22b5_11 e = .met ↔ fulfilled check_162beafa22b5_11 e :=
  met_iff check_162beafa22b5_11 e
example : tests check_162beafa22b5_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十一条（节选）　新建排放大气污染物的工业项目，应当按照规划和环境保护规定进入工业园区。
遵照依据核对
-/
def check_28e72d5853b2_21 : Rule := ⟨"新建排放大气污染物的工业项目，", .source, "按照", "规划和环境", "保护规定进入工业园区"⟩
theorem rule_28e72d5853b2_21 (e : Evidence) :
    review check_28e72d5853b2_21 e = .met ↔ fulfilled check_28e72d5853b2_21 e :=
  met_iff check_28e72d5853b2_21 e
example : tests check_28e72d5853b2_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第十条（节选）　建设示范中心城市专项规划应当立足本市负荷中心用能需求，培育壮大绿电消纳能力，
结合情形核对
-/
def check_97d706d20909_10 : Rule := ⟨"建设示范中心城市专项规划", .circumstance, "立足", "本市负荷中心用能需求", "培育壮大绿电消纳能力"⟩
theorem rule_97d706d20909_10 (e : Evidence) :
    review check_97d706d20909_10 e = .met ↔ fulfilled check_97d706d20909_10 e :=
  met_iff check_97d706d20909_10 e
example : tests check_97d706d20909_10 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第十一条（节选）　市、县(区)人民政府应当根据环境资源承载力调整优化经济结构，节约集约使用土地、水和能源，
遵照依据核对
-/
def check_1445905ad4fa_11 : Rule := ⟨"市、县(区)人民政府", .source, "根据", "环境资源承载力调整优化经济结构", "节约集约使用土地、水和能源"⟩
theorem rule_1445905ad4fa_11 (e : Evidence) :
    review check_1445905ad4fa_11 e = .met ↔ fulfilled check_1445905ad4fa_11 e :=
  met_iff check_1445905ad4fa_11 e
example : tests check_1445905ad4fa_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第二十四条（节选）　市、县（区）人民政府、园区管委会应当依据本行政区域主要污染物排放、建设用地和用水总量控制指标，实施污染物排放、能源和水资源消耗、建设用地等总量和强度双控制度，
遵照依据核对
-/
def check_1445905ad4fa_24 : Rule := ⟨"市、县（区）人民政府、园区管委会", .source, "依据", "本行政区域主要污染物排放、建设用地和用水总量控制指标", "实施污染物排放、能源和水资源消耗、建设用地等总量和强度双控制度"⟩
theorem rule_1445905ad4fa_24 (e : Evidence) :
    review check_1445905ad4fa_24 e = .met ↔ fulfilled check_1445905ad4fa_24 e :=
  met_iff check_1445905ad4fa_24 e
example : tests check_1445905ad4fa_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第九条（节选）　买方应当按照合同约定使用技术和支付费用。
遵照依据核对
-/
def check_c66e1fa99fdb_9 : Rule := ⟨"买方", .source, "按照", "合同约定", "使用技术和支付费用"⟩
theorem rule_c66e1fa99fdb_9 (e : Evidence) :
    review check_c66e1fa99fdb_9 e = .met ↔ fulfilled check_c66e1fa99fdb_9 e :=
  met_iff check_c66e1fa99fdb_9 e
example : tests check_c66e1fa99fdb_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第三十六条（节选）　工会、共青团、妇联等群团组织应当结合各自职责，加强对职工、青少年、妇女等群体的文明行为教育引导。
结合情形核对
-/
def check_c36ce0762149_36 : Rule := ⟨"工会、共青团、妇联等群团组织", .circumstance, "结合", "各自职责", "加强对职工、青少年、妇女等群体的文明行为教育引导"⟩
theorem rule_c36ce0762149_36 (e : Evidence) :
    review check_c36ce0762149_36 e = .met ↔ fulfilled check_c36ce0762149_36 e :=
  met_iff check_c36ce0762149_36 e
example : tests check_c36ce0762149_36 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第三十条（节选）　报刊、广播、电视、网络等新闻媒体应当采取多种形式，宣传有诉必应马上办工作以及相关法律、法规，
明示途径核对
-/
def check_2940e00c9d87_30 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .means, "采取", "多种形式", "宣传有诉必应马上办工作以及相关法律、法规"⟩
theorem rule_2940e00c9d87_30 (e : Evidence) :
    review check_2940e00c9d87_30 e = .met ↔ fulfilled check_2940e00c9d87_30 e :=
  met_iff check_2940e00c9d87_30 e
example : tests check_2940e00c9d87_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第七条（节选）　市、县（区）人民政府及有关部门应当采取有效措施，植树种草，
明示途径核对
-/
def check_87d5b40165a1_7 : Rule := ⟨"市、县（区）人民政府及有关部门", .means, "采取", "有效措施", "植树种草"⟩
theorem rule_87d5b40165a1_7 (e : Evidence) :
    review check_87d5b40165a1_7 e = .met ↔ fulfilled check_87d5b40165a1_7 e :=
  met_iff check_87d5b40165a1_7 e
example : tests check_87d5b40165a1_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第六条（节选）　市、县（区）、乡（镇）人民政府应当采取有效措施，保护传统生态文化遗产，
明示途径核对
-/
def check_666ea80f18bf_6 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .means, "采取", "有效措施", "保护传统生态文化遗产"⟩
theorem rule_666ea80f18bf_6 (e : Evidence) :
    review check_666ea80f18bf_6 e = .met ↔ fulfilled check_666ea80f18bf_6 e :=
  met_iff check_666ea80f18bf_6 e
example : tests check_666ea80f18bf_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十四条（节选）　市、县（区）人民政府水务、城市管理、住房保障房产、城乡建设等有关主管部门在城市规划建设管理过程中应当采取雨污分流等有效措施，控制雨水径流污染，
明示途径核对
-/
def check_666ea80f18bf_24 : Rule := ⟨"市、县（区）人民政府水务、城市管理、住房保障房产、城乡建设等有关主管部门在城市规划建设管理过程中", .means, "采取", "雨污分流等有效措施", "控制雨水径流污染"⟩
theorem rule_666ea80f18bf_24 (e : Evidence) :
    review check_666ea80f18bf_24 e = .met ↔ fulfilled check_666ea80f18bf_24 e :=
  met_iff check_666ea80f18bf_24 e
example : tests check_666ea80f18bf_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第十一条（节选）　计划用水单位和个人应当根据用水定额和实际用水需求，于每年12月31日前向市、县（区）人民政府水行政主管部门报送本年度用水情况，
遵照依据核对
-/
def check_10aa276102e6_11 : Rule := ⟨"计划用水单位和个人", .source, "根据", "用水定额和实际用水需求", "于每年12月31日前向市、县（区）人民政府水行政主管部门报送本年度用水情况"⟩
theorem rule_10aa276102e6_11 (e : Evidence) :
    review check_10aa276102e6_11 e = .met ↔ fulfilled check_10aa276102e6_11 e :=
  met_iff check_10aa276102e6_11 e
example : tests check_10aa276102e6_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
