import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第三十条（节选）　超过国家标准的部分不得计入供水定价成本。
直接禁止行为
-/
def check_227739402b9a_30 : Rule := ⟨.direct, "超过国家标准的部分", "", "计入供水定价成本"⟩
theorem rule_227739402b9a_30 (e : Evidence) :
    review check_227739402b9a_30 e = .conflict ↔ conflictFacts check_227739402b9a_30 e :=
  conflict_iff check_227739402b9a_30 e
example : tests check_227739402b9a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十四条（节选）　禁止生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备；
直接禁止行为
-/
def check_62624f09fc8b_14 : Rule := ⟨.direct, "", "", "生产、进口、销售国家明令淘汰或者不符合强制性能源效率标准的用能产品、设备"⟩
theorem rule_62624f09fc8b_14 (e : Evidence) :
    review check_62624f09fc8b_14 e = .conflict ↔ conflictFacts check_62624f09fc8b_14 e :=
  conflict_iff check_62624f09fc8b_14 e
example : tests check_62624f09fc8b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十六条（节选）　禁止伪造、冒用能源效率标识或者利用能源效率标识进行虚假宣传。
直接禁止行为
-/
def check_62624f09fc8b_16 : Rule := ⟨.direct, "", "", "伪造、冒用能源效率标识或者利用能源效率标识进行虚假宣传"⟩
theorem rule_62624f09fc8b_16 (e : Evidence) :
    review check_62624f09fc8b_16 e = .conflict ↔ conflictFacts check_62624f09fc8b_16 e :=
  conflict_iff check_62624f09fc8b_16 e
example : tests check_62624f09fc8b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十七条（节选）　禁止使用伪造的节能产品认证标志或者冒用节能产品认证标志。
直接禁止行为
-/
def check_62624f09fc8b_17 : Rule := ⟨.direct, "", "", "使用伪造的节能产品认证标志或者冒用节能产品认证标志"⟩
theorem rule_62624f09fc8b_17 (e : Evidence) :
    review check_62624f09fc8b_17 e = .conflict ↔ conflictFacts check_62624f09fc8b_17 e :=
  conflict_iff check_62624f09fc8b_17 e
example : tests check_62624f09fc8b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十九条（节选）　出版者不得出版侵犯作者著作权的图书、音像制品、计算机软件和电子出版物；
直接禁止行为
-/
def check_db26ec271489_19 : Rule := ⟨.direct, "出版者", "", "出版侵犯作者著作权的图书、音像制品、计算机软件和电子出版物"⟩
theorem rule_db26ec271489_19 (e : Evidence) :
    review check_db26ec271489_19 e = .conflict ↔ conflictFacts check_db26ec271489_19 e :=
  conflict_iff check_db26ec271489_19 e
example : tests check_db26ec271489_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十二条（节选）　广播电台、电视台、娱乐场所、互联网上网服务营业场所和其他公共场所，不得播放侵权、盗版及非法进口的音像制品和电子出版物。
直接禁止行为
-/
def check_db26ec271489_22 : Rule := ⟨.direct, "广播电台、电视台、娱乐场所、互联网上网服务营业场所和其他公共场所，", "", "播放侵权、盗版及非法进口的音像制品和电子出版物"⟩
theorem rule_db26ec271489_22 (e : Evidence) :
    review check_db26ec271489_22 e = .conflict ↔ conflictFacts check_db26ec271489_22 e :=
  conflict_iff check_db26ec271489_22 e
example : tests check_db26ec271489_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第十七条（节选）　不得建设废物排放量大、污染重、不具备综合利用条件的项目。
直接禁止行为
-/
def check_6f95209abc2d_17 : Rule := ⟨.direct, "", "", "建设废物排放量大、污染重、不具备综合利用条件的项目"⟩
theorem rule_6f95209abc2d_17 (e : Evidence) :
    review check_6f95209abc2d_17 e = .conflict ↔ conflictFacts check_6f95209abc2d_17 e :=
  conflict_iff check_6f95209abc2d_17 e
example : tests check_6f95209abc2d_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第二十二条（节选）　禁止新建、扩建实心粘土砖厂的范围由设区的市人民政府规定。
直接禁止行为
-/
def check_6f95209abc2d_22 : Rule := ⟨.direct, "", "", "新建、扩建实心粘土砖厂的范围由设区的市人民政府规定"⟩
theorem rule_6f95209abc2d_22 (e : Evidence) :
    review check_6f95209abc2d_22 e = .conflict ↔ conflictFacts check_6f95209abc2d_22 e :=
  conflict_iff check_6f95209abc2d_22 e
example : tests check_6f95209abc2d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二十三条（节选）　禁止接受单位、登记机构、设立组织库的医疗机构买卖捐献的遗体、遗体组织或者违背捐献人的意愿提取遗体的组织。
直接禁止行为
-/
def check_f5adfa62d31a_23 : Rule := ⟨.direct, "", "", "接受单位、登记机构、设立组织库的医疗机构买卖捐献的遗体、遗体组织或者违背捐献人的意愿提取遗体的组织"⟩
theorem rule_f5adfa62d31a_23 (e : Evidence) :
    review check_f5adfa62d31a_23 e = .conflict ↔ conflictFacts check_f5adfa62d31a_23 e :=
  conflict_iff check_f5adfa62d31a_23 e
example : tests check_f5adfa62d31a_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十四条（节选）　高速铁路线路路堤坡脚、路堑坡顶或者铁路桥梁外侧起向外各二百米范围内禁止抽取地下水。
直接禁止行为
-/
def check_643007594580_34 : Rule := ⟨.direct, "高速铁路线路路堤坡脚、路堑坡顶或者铁路桥梁外侧起向外各二百米范围内", "", "抽取地下水"⟩
theorem rule_643007594580_34 (e : Evidence) :
    review check_643007594580_34 e = .conflict ↔ conflictFacts check_643007594580_34 e :=
  conflict_iff check_643007594580_34 e
example : tests check_643007594580_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十条（节选）　禁止无船名船号、无船舶证书、无船籍港的船舶航行、作业或者在海上停泊。
直接禁止行为
-/
def check_14f0b1457cd0_30 : Rule := ⟨.direct, "", "", "无船名船号、无船舶证书、无船籍港的船舶航行、作业或者在海上停泊"⟩
theorem rule_14f0b1457cd0_30 (e : Evidence) :
    review check_14f0b1457cd0_30 e = .conflict ↔ conflictFacts check_14f0b1457cd0_30 e :=
  conflict_iff check_14f0b1457cd0_30 e
example : tests check_14f0b1457cd0_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十一条（节选）　网络产品和服务提供者不得向未成年人提供诱导其沉迷的产品和服务。
直接禁止行为
-/
def check_0384efc776c0_11 : Rule := ⟨.direct, "网络产品和服务提供者", "", "向未成年人提供诱导其沉迷的产品和服务"⟩
theorem rule_0384efc776c0_11 (e : Evidence) :
    review check_0384efc776c0_11 e = .conflict ↔ conflictFacts check_0384efc776c0_11 e :=
  conflict_iff check_0384efc776c0_11 e
example : tests check_0384efc776c0_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十九条（节选）　新设立的风景名胜区与自然保护区不得重合或者交叉；
直接禁止行为
-/
def check_9e65b85b63f3_19 : Rule := ⟨.direct, "新设立的风景名胜区与自然保护区", "", "重合或者交叉"⟩
theorem rule_9e65b85b63f3_19 (e : Evidence) :
    review check_9e65b85b63f3_19 e = .conflict ↔ conflictFacts check_9e65b85b63f3_19 e :=
  conflict_iff check_9e65b85b63f3_19 e
example : tests check_9e65b85b63f3_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十七条（节选）　禁止在高速公路建筑控制区内修建任何建筑物或者地面构筑物；
直接禁止行为
-/
def check_f7c97ebb36e0_27 : Rule := ⟨.direct, "", "", "在高速公路建筑控制区内修建任何建筑物或者地面构筑物"⟩
theorem rule_f7c97ebb36e0_27 (e : Evidence) :
    review check_f7c97ebb36e0_27 e = .conflict ↔ conflictFacts check_f7c97ebb36e0_27 e :=
  conflict_iff check_f7c97ebb36e0_27 e
example : tests check_f7c97ebb36e0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二十八条（节选）　任何单位和个人不得在高速公路、高速公路出入口通道、立交桥匝道、连接线、服务区停车场内及通道上摆摊设点、堆放物品、设置障碍；
直接禁止行为
-/
def check_f7c97ebb36e0_28 : Rule := ⟨.direct, "任何单位和个人", "", "在高速公路、高速公路出入口通道、立交桥匝道、连接线、服务区停车场内及通道上摆摊设点、堆放物品、设置障碍"⟩
theorem rule_f7c97ebb36e0_28 (e : Evidence) :
    review check_f7c97ebb36e0_28 e = .conflict ↔ conflictFacts check_f7c97ebb36e0_28 e :=
  conflict_iff check_f7c97ebb36e0_28 e
example : tests check_f7c97ebb36e0_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十一条（节选）　不得填充高速公路边沟、开设平面交叉道口。
直接禁止行为
-/
def check_f7c97ebb36e0_31 : Rule := ⟨.direct, "", "", "填充高速公路边沟、开设平面交叉道口"⟩
theorem rule_f7c97ebb36e0_31 (e : Evidence) :
    review check_f7c97ebb36e0_31 e = .conflict ↔ conflictFacts check_f7c97ebb36e0_31 e :=
  conflict_iff check_f7c97ebb36e0_31 e
example : tests check_f7c97ebb36e0_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十二条（节选）　任何单位和个人未经省政府交通主管部门批准，不得在高速公路用地范围内和建筑控制区内设置公路标志以外的其他标志。
须事先取得批准
-/
def check_f7c97ebb36e0_32 : Rule := ⟨.prior .approval, "任何单位和个人未经省政府交通主管部门批准，", "未经省政府交通主管部门批准", "在高速公路用地范围内和建筑控制区内设置公路标志以外的其他标志"⟩
theorem rule_f7c97ebb36e0_32 (e : Evidence) :
    review check_f7c97ebb36e0_32 e = .conflict ↔ conflictFacts check_f7c97ebb36e0_32 e :=
  conflict_iff check_f7c97ebb36e0_32 e
example : tests check_f7c97ebb36e0_32 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十三条（节选）　在高速公路上行驶的车辆，不得滴漏、流淌、抛洒任何物品；
直接禁止行为
-/
def check_f7c97ebb36e0_33 : Rule := ⟨.direct, "在高速公路上行驶的车辆，", "", "滴漏、流淌、抛洒任何物品"⟩
theorem rule_f7c97ebb36e0_33 (e : Evidence) :
    review check_f7c97ebb36e0_33 e = .conflict ↔ conflictFacts check_f7c97ebb36e0_33 e :=
  conflict_iff check_f7c97ebb36e0_33 e
example : tests check_f7c97ebb36e0_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第三十九条（节选）　禁止行人、非机动车、摩托车、三轮车、拖拉机、铁轮车、履带式车、全挂车、轮式专用机械以及设计时速低于七十公里的机动车进入高速公路。
直接禁止行为
-/
def check_f7c97ebb36e0_39 : Rule := ⟨.direct, "", "", "行人、非机动车、摩托车、三轮车、拖拉机、铁轮车、履带式车、全挂车、轮式专用机械以及设计时速低于七十公里的机动车进入高速公路"⟩
theorem rule_f7c97ebb36e0_39 (e : Evidence) :
    review check_f7c97ebb36e0_39 e = .conflict ↔ conflictFacts check_f7c97ebb36e0_39 e :=
  conflict_iff check_f7c97ebb36e0_39 e
example : tests check_f7c97ebb36e0_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十四条（节选）　沿黄河的城镇、乡村的建设和发展，不得占用黄河河道滩地和各类堤防工程。
直接禁止行为
-/
def check_538932b88f87_14 : Rule := ⟨.direct, "沿黄河的城镇、乡村的建设和发展，", "", "占用黄河河道滩地和各类堤防工程"⟩
theorem rule_538932b88f87_14 (e : Evidence) :
    review check_538932b88f87_14 e = .conflict ↔ conflictFacts check_538932b88f87_14 e :=
  conflict_iff check_538932b88f87_14 e
example : tests check_538932b88f87_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十六条（节选）　蓄滞洪区内不得围湖造田。
直接禁止行为
-/
def check_538932b88f87_16 : Rule := ⟨.direct, "蓄滞洪区内", "", "围湖造田"⟩
theorem rule_538932b88f87_16 (e : Evidence) :
    review check_538932b88f87_16 e = .conflict ↔ conflictFacts check_538932b88f87_16 e :=
  conflict_iff check_538932b88f87_16 e
example : tests check_538932b88f87_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十九条（节选）　任何单位和个人不得在黄河河道管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全以及其他妨碍河道行洪的活动；
直接禁止行为
-/
def check_538932b88f87_19 : Rule := ⟨.direct, "任何单位和个人", "", "在黄河河道管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全以及其他妨碍河道行洪的活动"⟩
theorem rule_538932b88f87_19 (e : Evidence) :
    review check_538932b88f87_19 e = .conflict ↔ conflictFacts check_538932b88f87_19 e :=
  conflict_iff check_538932b88f87_19 e
example : tests check_538932b88f87_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十三条（节选）　禁止在与山丘、高地相连接的上下游两段堤防中心连线临背河各三百米范围内的山丘、高地上开山采石、挖掘取土。
直接禁止行为
-/
def check_538932b88f87_23 : Rule := ⟨.direct, "", "", "在与山丘、高地相连接的上下游两段堤防中心连线临背河各三百米范围内的山丘、高地上开山采石、挖掘取土"⟩
theorem rule_538932b88f87_23 (e : Evidence) :
    review check_538932b88f87_23 e = .conflict ↔ conflictFacts check_538932b88f87_23 e :=
  conflict_iff check_538932b88f87_23 e
example : tests check_538932b88f87_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十五条（节选）　黄河河道管理范围内浮桥的建设与经营，不得缩窄河道、设立永久性桥头建筑物或者构筑物、危害河道工程、影响水文测验和河道观测。
直接禁止行为
-/
def check_538932b88f87_25 : Rule := ⟨.direct, "黄河河道管理范围内浮桥的建设与经营，", "", "缩窄河道、设立永久性桥头建筑物或者构筑物、危害河道工程、影响水文测验和河道观测"⟩
theorem rule_538932b88f87_25 (e : Evidence) :
    review check_538932b88f87_25 e = .conflict ↔ conflictFacts check_538932b88f87_25 e :=
  conflict_iff check_538932b88f87_25 e
example : tests check_538932b88f87_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十四条（节选）　禁止在堤顶行驶非防汛抢险的履带车辆。
直接禁止行为
-/
def check_538932b88f87_34 : Rule := ⟨.direct, "", "", "在堤顶行驶非防汛抢险的履带车辆"⟩
theorem rule_538932b88f87_34 (e : Evidence) :
    review check_538932b88f87_34 e = .conflict ↔ conflictFacts check_538932b88f87_34 e :=
  conflict_iff check_538932b88f87_34 e
example : tests check_538932b88f87_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十六条（节选）　黄河河道主管机关管理的黄河原河道、旧堤、旧坝以及其他工程设施，不得擅自填堵、占用或者拆毁。
擅自行为限制
-/
def check_538932b88f87_36 : Rule := ⟨.unilateral, "黄河河道主管机关管理的黄河原河道、旧堤、旧坝以及其他工程设施，", "擅自", "填堵、占用或者拆毁"⟩
theorem rule_538932b88f87_36 (e : Evidence) :
    review check_538932b88f87_36 e = .conflict ↔ conflictFacts check_538932b88f87_36 e :=
  conflict_iff check_538932b88f87_36 e
example : tests check_538932b88f87_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第八条（节选）　严禁以任何名义和方式出让或者变相出让风景名胜资源及景区土地。
直接禁止行为
-/
def check_d05e811d8f05_8 : Rule := ⟨.direct, "", "", "以任何名义和方式出让或者变相出让风景名胜资源及景区土地"⟩
theorem rule_d05e811d8f05_8 (e : Evidence) :
    review check_d05e811d8f05_8 e = .conflict ↔ conflictFacts check_d05e811d8f05_8 e :=
  conflict_iff check_d05e811d8f05_8 e
example : tests check_d05e811d8f05_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十四条（节选）　禁止盗采、销售泰山石。
直接禁止行为
-/
def check_d05e811d8f05_14 : Rule := ⟨.direct, "", "", "盗采、销售泰山石"⟩
theorem rule_d05e811d8f05_14 (e : Evidence) :
    review check_d05e811d8f05_14 e = .conflict ↔ conflictFacts check_d05e811d8f05_14 e :=
  conflict_iff check_d05e811d8f05_14 e
example : tests check_d05e811d8f05_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
