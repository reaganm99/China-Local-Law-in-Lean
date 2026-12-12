import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第六条（节选）　任何部门和个人不得挪用、克扣校园校舍建设、维修经费。
直接禁止行为
-/
def check_ee55bc2ed5d7_6 : Rule := ⟨.direct, "任何部门和个人", "", "挪用、克扣校园校舍建设、维修经费"⟩
theorem rule_ee55bc2ed5d7_6 (e : Evidence) :
    review check_ee55bc2ed5d7_6 e = .conflict ↔ conflictFacts check_ee55bc2ed5d7_6 e :=
  conflict_iff check_ee55bc2ed5d7_6 e
example : tests check_ee55bc2ed5d7_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十条（节选）　学校周围各种新建、改建、扩建和翻建的建（构）筑物，不得影响学校教室、操场的采光、通风。
直接禁止行为
-/
def check_ee55bc2ed5d7_20 : Rule := ⟨.direct, "学校周围各种新建、改建、扩建和翻建的建（构）筑物，", "", "影响学校教室、操场的采光、通风"⟩
theorem rule_ee55bc2ed5d7_20 (e : Evidence) :
    review check_ee55bc2ed5d7_20 e = .conflict ↔ conflictFacts check_ee55bc2ed5d7_20 e :=
  conflict_iff check_ee55bc2ed5d7_20 e
example : tests check_ee55bc2ed5d7_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十二条（节选）　各种车辆和行人不得从校园内穿行。
直接禁止行为
-/
def check_ee55bc2ed5d7_22 : Rule := ⟨.direct, "各种车辆和行人", "", "从校园内穿行"⟩
theorem rule_ee55bc2ed5d7_22 (e : Evidence) :
    review check_ee55bc2ed5d7_22 e = .conflict ↔ conflictFacts check_ee55bc2ed5d7_22 e :=
  conflict_iff check_ee55bc2ed5d7_22 e
example : tests check_ee55bc2ed5d7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第二十七条（节选）　物业服务人不得在物业服务合同中增设增值服务收费条款；
直接禁止行为
-/
def check_8b1d0031dabf_27 : Rule := ⟨.direct, "物业服务人", "", "在物业服务合同中增设增值服务收费条款"⟩
theorem rule_8b1d0031dabf_27 (e : Evidence) :
    review check_8b1d0031dabf_27 e = .conflict ↔ conflictFacts check_8b1d0031dabf_27 e :=
  conflict_iff check_8b1d0031dabf_27 e
example : tests check_8b1d0031dabf_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第十八条（节选）　评估机构不得转让或者变相转让受托的房屋征收评估业务。
直接禁止行为
-/
def check_8504fb5c92d5_18 : Rule := ⟨.direct, "评估机构", "", "转让或者变相转让受托的房屋征收评估业务"⟩
theorem rule_8504fb5c92d5_18 (e : Evidence) :
    review check_8504fb5c92d5_18 e = .conflict ↔ conflictFacts check_8504fb5c92d5_18 e :=
  conflict_iff check_8504fb5c92d5_18 e
example : tests check_8504fb5c92d5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十条（节选）　在区域锅炉供热管网敷设范围内，不得批准新建分散锅炉供热工程。
直接禁止行为
-/
def check_2e87e7ba3a0c_10 : Rule := ⟨.direct, "在区域锅炉供热管网敷设范围内，", "", "批准新建分散锅炉供热工程"⟩
theorem rule_2e87e7ba3a0c_10 (e : Evidence) :
    review check_2e87e7ba3a0c_10 e = .conflict ↔ conflictFacts check_2e87e7ba3a0c_10 e :=
  conflict_iff check_2e87e7ba3a0c_10 e
example : tests check_2e87e7ba3a0c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第七条（节选）　禁止在独户居所以外的场所饲养、存放犬只。
直接禁止行为
-/
def check_c3481f729050_7 : Rule := ⟨.direct, "", "", "在独户居所以外的场所饲养、存放犬只"⟩
theorem rule_c3481f729050_7 (e : Evidence) :
    review check_c3481f729050_7 e = .conflict ↔ conflictFacts check_c3481f729050_7 e :=
  conflict_iff check_c3481f729050_7 e
example : tests check_c3481f729050_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第八条（节选）　禁止携带犬只乘坐公共客运汽车（船）、火车等轨道车辆。
直接禁止行为
-/
def check_c3481f729050_8 : Rule := ⟨.direct, "", "", "携带犬只乘坐公共客运汽车（船）、火车等轨道车辆"⟩
theorem rule_c3481f729050_8 (e : Evidence) :
    review check_c3481f729050_8 e = .conflict ↔ conflictFacts check_c3481f729050_8 e :=
  conflict_iff check_c3481f729050_8 e
example : tests check_c3481f729050_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十条（节选）　早六点至晚八点期间，禁止携带中型犬在人民广场、世纪广场、吉林火车站东广场及西广场、松花江两岸的清水绿带、北山公园、龙潭山公园、玄天岭公园、儿童公园、江北公园等人员密集的开放式公共场所活动。
直接禁止行为
-/
def check_c3481f729050_10 : Rule := ⟨.direct, "早六点至晚八点期间，", "", "携带中型犬在人民广场、世纪广场、吉林火车站东广场及西广场、松花江两岸的清水绿带、北山公园、龙潭山公园、玄天岭公园、儿童公园、江北公园等人员密集的开放式公共场所活动"⟩
theorem rule_c3481f729050_10 (e : Evidence) :
    review check_c3481f729050_10 e = .conflict ↔ conflictFacts check_c3481f729050_10 e :=
  conflict_iff check_c3481f729050_10 e
example : tests check_c3481f729050_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第十四条（节选）　《城市出租汽车经营资格证》、《城市出租汽车车辆运营证》、《城市出租汽车驾驶员客运资格证》不得转借、涂改、伪造和买卖。
直接禁止行为
-/
def check_0c7313950453_14 : Rule := ⟨.direct, "《城市出租汽车经营资格证》、《城市出租汽车车辆运营证》、《城市出租汽车驾驶员客运资格证》", "", "转借、涂改、伪造和买卖"⟩
theorem rule_0c7313950453_14 (e : Evidence) :
    review check_0c7313950453_14 e = .conflict ↔ conflictFacts check_0c7313950453_14 e :=
  conflict_iff check_0c7313950453_14 e
example : tests check_0c7313950453_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十二条（节选）　任何部门、单位和个人不得向经营者、从业人员乱收费、乱摊派、乱罚款、乱扣营运证照和标志。
直接禁止行为
-/
def check_0c7313950453_22 : Rule := ⟨.direct, "任何部门、单位和个人", "", "向经营者、从业人员乱收费、乱摊派、乱罚款、乱扣营运证照和标志"⟩
theorem rule_0c7313950453_22 (e : Evidence) :
    review check_0c7313950453_22 e = .conflict ↔ conflictFacts check_0c7313950453_22 e :=
  conflict_iff check_0c7313950453_22 e
example : tests check_0c7313950453_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十五条（节选）　其他任何单位和个人不得擅自安装、维修、调试计价器。
擅自行为限制
-/
def check_0c7313950453_25 : Rule := ⟨.unilateral, "其他任何单位和个人", "擅自", "安装、维修、调试计价器"⟩
theorem rule_0c7313950453_25 (e : Evidence) :
    review check_0c7313950453_25 e = .conflict ↔ conflictFacts check_0c7313950453_25 e :=
  conflict_iff check_0c7313950453_25 e
example : tests check_0c7313950453_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第二十四条（节选）　禁止擅自挖掘城市道路。
擅自行为限制
-/
def check_0ecadfda04d0_24 : Rule := ⟨.unilateral, "", "擅自", "挖掘城市道路"⟩
theorem rule_0ecadfda04d0_24 (e : Evidence) :
    review check_0ecadfda04d0_24 e = .conflict ↔ conflictFacts check_0ecadfda04d0_24 e :=
  conflict_iff check_0ecadfda04d0_24 e
example : tests check_0ecadfda04d0_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十一条（节选）　禁止向旅游者强行出售联票、套票。
直接禁止行为
-/
def check_ef06595ad1cd_41 : Rule := ⟨.direct, "", "", "向旅游者强行出售联票、套票"⟩
theorem rule_ef06595ad1cd_41 (e : Evidence) :
    review check_ef06595ad1cd_41 e = .conflict ↔ conflictFacts check_ef06595ad1cd_41 e :=
  conflict_iff check_ef06595ad1cd_41 e
example : tests check_ef06595ad1cd_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7
原文节选
第九条（节选）　禁止任何单位和个人买卖无偿献血的血液。
直接禁止行为
-/
def check_1a8e3840936e_9 : Rule := ⟨.direct, "", "", "任何单位和个人买卖无偿献血的血液"⟩
theorem rule_1a8e3840936e_9 (e : Evidence) :
    review check_1a8e3840936e_9 e = .conflict ↔ conflictFacts check_1a8e3840936e_9 e :=
  conflict_iff check_1a8e3840936e_9 e
example : tests check_1a8e3840936e_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第十条（节选）　不得妨害公共秩序、危害公共安全、侵害他人合法权益。
直接禁止行为
-/
def check_2db5647f2741_10 : Rule := ⟨.direct, "", "", "妨害公共秩序、危害公共安全、侵害他人合法权益"⟩
theorem rule_2db5647f2741_10 (e : Evidence) :
    review check_2db5647f2741_10 e = .conflict ↔ conflictFacts check_2db5647f2741_10 e :=
  conflict_iff check_2db5647f2741_10 e
example : tests check_2db5647f2741_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第十一条（节选）　禁止在路口、村头、荒山、林地等殡仪场所以外烧纸。
直接禁止行为
-/
def check_2db5647f2741_11 : Rule := ⟨.direct, "", "", "在路口、村头、荒山、林地等殡仪场所以外烧纸"⟩
theorem rule_2db5647f2741_11 (e : Evidence) :
    review check_2db5647f2741_11 e = .conflict ↔ conflictFacts check_2db5647f2741_11 e :=
  conflict_iff check_2db5647f2741_11 e
example : tests check_2db5647f2741_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十条（节选）　禁止任何单位和个人制造、销售冥币和纸人、纸马、纸牛等迷信丧葬用品。
直接禁止行为
-/
def check_2db5647f2741_20 : Rule := ⟨.direct, "", "", "任何单位和个人制造、销售冥币和纸人、纸马、纸牛等迷信丧葬用品"⟩
theorem rule_2db5647f2741_20 (e : Evidence) :
    review check_2db5647f2741_20 e = .conflict ↔ conflictFacts check_2db5647f2741_20 e :=
  conflict_iff check_2db5647f2741_20 e
example : tests check_2db5647f2741_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十一条（节选）　严禁抽逃办学资金或者挪用办学经费。
直接禁止行为
-/
def check_a3f4c0a03ef0_11 : Rule := ⟨.direct, "", "", "抽逃办学资金或者挪用办学经费"⟩
theorem rule_a3f4c0a03ef0_11 (e : Evidence) :
    review check_a3f4c0a03ef0_11 e = .conflict ↔ conflictFacts check_a3f4c0a03ef0_11 e :=
  conflict_iff check_a3f4c0a03ef0_11 e
example : tests check_a3f4c0a03ef0_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十条（节选）　在上述区域内，不得擅自进行开垦荒地、采伐林木、建筑房屋、开采矿藏等活动。
擅自行为限制
-/
def check_68580fe61262_10 : Rule := ⟨.unilateral, "在上述区域内，", "擅自", "进行开垦荒地、采伐林木、建筑房屋、开采矿藏等活动"⟩
theorem rule_68580fe61262_10 (e : Evidence) :
    review check_68580fe61262_10 e = .conflict ↔ conflictFacts check_68580fe61262_10 e :=
  conflict_iff check_68580fe61262_10 e
example : tests check_68580fe61262_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十四条（节选）　禁止开垦二十度以上的陡坡地。
直接禁止行为
-/
def check_68580fe61262_14 : Rule := ⟨.direct, "", "", "开垦二十度以上的陡坡地"⟩
theorem rule_68580fe61262_14 (e : Evidence) :
    review check_68580fe61262_14 e = .conflict ↔ conflictFacts check_68580fe61262_14 e :=
  conflict_iff check_68580fe61262_14 e
example : tests check_68580fe61262_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十七条（节选）　水源涵养林、水土保持林、防风固沙林等防护林只准进行抚育和更新性质的采伐，严禁主伐和皆伐；
直接禁止行为
-/
def check_68580fe61262_17 : Rule := ⟨.direct, "水源涵养林、水土保持林、防风固沙林等防护林只准进行抚育和更新性质的采伐，", "", "主伐和皆伐"⟩
theorem rule_68580fe61262_17 (e : Evidence) :
    review check_68580fe61262_17 e = .conflict ↔ conflictFacts check_68580fe61262_17 e :=
  conflict_iff check_68580fe61262_17 e
example : tests check_68580fe61262_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十三条（节选）　禁止任何单位和个人破坏梯田、沟头防护、水土保持林草及苗圃、水土保持科学试验示范场地等水土保持设施。
直接禁止行为
-/
def check_68580fe61262_23 : Rule := ⟨.direct, "", "", "任何单位和个人破坏梯田、沟头防护、水土保持林草及苗圃、水土保持科学试验示范场地等水土保持设施"⟩
theorem rule_68580fe61262_23 (e : Evidence) :
    review check_68580fe61262_23 e = .conflict ↔ conflictFacts check_68580fe61262_23 e :=
  conflict_iff check_68580fe61262_23 e
example : tests check_68580fe61262_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十二条（节选）　江河故道、旧堤、原有河道工程设施等，不得擅自填堵、占用或者拆毁。
擅自行为限制
-/
def check_1730cf77969b_22 : Rule := ⟨.unilateral, "江河故道、旧堤、原有河道工程设施等，", "擅自", "填堵、占用或者拆毁"⟩
theorem rule_1730cf77969b_22 (e : Evidence) :
    review check_1730cf77969b_22 e = .conflict ↔ conflictFacts check_1730cf77969b_22 e :=
  conflict_iff check_1730cf77969b_22 e
example : tests check_1730cf77969b_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十八条（节选）　禁止损坏河道堤防、护岸、涵闸、护栏、戗台、里程桩、界桩、标识牌及通讯、照明、河道水文监测等工程和管理设施。
直接禁止行为
-/
def check_1730cf77969b_28 : Rule := ⟨.direct, "", "", "损坏河道堤防、护岸、涵闸、护栏、戗台、里程桩、界桩、标识牌及通讯、照明、河道水文监测等工程和管理设施"⟩
theorem rule_1730cf77969b_28 (e : Evidence) :
    review check_1730cf77969b_28 e = .conflict ↔ conflictFacts check_1730cf77969b_28 e :=
  conflict_iff check_1730cf77969b_28 e
example : tests check_1730cf77969b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十二条（节选）　堤坡上只准种植草皮或灌木，不得种植乔木。
直接禁止行为
-/
def check_1730cf77969b_32 : Rule := ⟨.direct, "堤坡上只准种植草皮或灌木，", "", "种植乔木"⟩
theorem rule_1730cf77969b_32 (e : Evidence) :
    review check_1730cf77969b_32 e = .conflict ↔ conflictFacts check_1730cf77969b_32 e :=
  conflict_iff check_1730cf77969b_32 e
example : tests check_1730cf77969b_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第三十六条（节选）　在河道行洪区范围内，任何单位或个人不得擅自种植林木。
擅自行为限制
-/
def check_1730cf77969b_36 : Rule := ⟨.unilateral, "在河道行洪区范围内，任何单位或个人", "擅自", "种植林木"⟩
theorem rule_1730cf77969b_36 (e : Evidence) :
    review check_1730cf77969b_36 e = .conflict ↔ conflictFacts check_1730cf77969b_36 e :=
  conflict_iff check_1730cf77969b_36 e
example : tests check_1730cf77969b_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第二十七条（节选）　职业资格证书不得涂改、出租、出借、转让。
直接禁止行为
-/
def check_eb7a7c354e0f_27 : Rule := ⟨.direct, "职业资格证书", "", "涂改、出租、出借、转让"⟩
theorem rule_eb7a7c354e0f_27 (e : Evidence) :
    review check_eb7a7c354e0f_27 e = .conflict ↔ conflictFacts check_eb7a7c354e0f_27 e :=
  conflict_iff check_eb7a7c354e0f_27 e
example : tests check_eb7a7c354e0f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第九条（节选）　高危体育经营活动场所内参加活动的人员数量，不得超出场所容量限制规定。
直接禁止行为
-/
def check_d67817f844a9_9 : Rule := ⟨.direct, "高危体育经营活动场所内参加活动的人员数量，", "", "超出场所容量限制规定"⟩
theorem rule_d67817f844a9_9 (e : Evidence) :
    review check_d67817f844a9_9 e = .conflict ↔ conflictFacts check_d67817f844a9_9 e :=
  conflict_iff check_d67817f844a9_9 e
example : tests check_d67817f844a9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
