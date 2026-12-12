import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十七条（节选）　汉江、丹江流域饮用水水源保护区内禁止使用含磷洗涤剂、化肥、农药。
直接禁止行为
-/
def check_57107dad1d56_17 : Rule := ⟨.direct, "汉江、丹江流域饮用水水源保护区内", "", "使用含磷洗涤剂、化肥、农药"⟩
theorem rule_57107dad1d56_17 (e : Evidence) :
    review check_57107dad1d56_17 e = .conflict ↔ conflictFacts check_57107dad1d56_17 e :=
  conflict_iff check_57107dad1d56_17 e
example : tests check_57107dad1d56_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十九条（节选）　禁止在禁采区和禁采期从事河道采砂活动。
直接禁止行为
-/
def check_5ad3c0fecc48_19 : Rule := ⟨.direct, "", "", "在禁采区和禁采期从事河道采砂活动"⟩
theorem rule_5ad3c0fecc48_19 (e : Evidence) :
    review check_5ad3c0fecc48_19 e = .conflict ↔ conflictFacts check_5ad3c0fecc48_19 e :=
  conflict_iff check_5ad3c0fecc48_19 e
example : tests check_5ad3c0fecc48_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十二条（节选）　禁止在易发生山体滑坡、崩岸、泥石流等地质灾害的河段和水库周边地带从事开山采石、采矿、开荒等危及山体稳定的活动。
直接禁止行为
-/
def check_5ad3c0fecc48_22 : Rule := ⟨.direct, "", "", "在易发生山体滑坡、崩岸、泥石流等地质灾害的河段和水库周边地带从事开山采石、采矿、开荒等危及山体稳定的活动"⟩
theorem rule_5ad3c0fecc48_22 (e : Evidence) :
    review check_5ad3c0fecc48_22 e = .conflict ↔ conflictFacts check_5ad3c0fecc48_22 e :=
  conflict_iff check_5ad3c0fecc48_22 e
example : tests check_5ad3c0fecc48_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十三条（节选）　禁止破坏河道测量标志、观测设备、通讯线路、照明报警器具、工程物料、界桩、里程桩、护堤护林标志、管护房等设施及抢险救生道路。
直接禁止行为
-/
def check_5ad3c0fecc48_23 : Rule := ⟨.direct, "", "", "破坏河道测量标志、观测设备、通讯线路、照明报警器具、工程物料、界桩、里程桩、护堤护林标志、管护房等设施及抢险救生道路"⟩
theorem rule_5ad3c0fecc48_23 (e : Evidence) :
    review check_5ad3c0fecc48_23 e = .conflict ↔ conflictFacts check_5ad3c0fecc48_23 e :=
  conflict_iff check_5ad3c0fecc48_23 e
example : tests check_5ad3c0fecc48_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十五条（节选）　禁止侵占、损毁、盗伐河道防护林。
直接禁止行为
-/
def check_5ad3c0fecc48_25 : Rule := ⟨.direct, "", "", "侵占、损毁、盗伐河道防护林"⟩
theorem rule_5ad3c0fecc48_25 (e : Evidence) :
    review check_5ad3c0fecc48_25 e = .conflict ↔ conflictFacts check_5ad3c0fecc48_25 e :=
  conflict_iff check_5ad3c0fecc48_25 e
example : tests check_5ad3c0fecc48_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十六条（节选）　禁止在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
直接禁止行为
-/
def check_5ad3c0fecc48_26 : Rule := ⟨.direct, "", "", "在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_5ad3c0fecc48_26 (e : Evidence) :
    review check_5ad3c0fecc48_26 e = .conflict ↔ conflictFacts check_5ad3c0fecc48_26 e :=
  conflict_iff check_5ad3c0fecc48_26 e
example : tests check_5ad3c0fecc48_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十一条（节选）　禁止擅自改变货物运输车辆的外廓尺寸和主要承载构件。
擅自行为限制
-/
def check_11747e6df200_11 : Rule := ⟨.unilateral, "", "擅自", "改变货物运输车辆的外廓尺寸和主要承载构件"⟩
theorem rule_11747e6df200_11 (e : Evidence) :
    review check_11747e6df200_11 e = .conflict ↔ conflictFacts check_11747e6df200_11 e :=
  conflict_iff check_11747e6df200_11 e
example : tests check_11747e6df200_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十四条（节选）　单位和个人不得指使、强令货物运输车辆驾驶人违法超限超载运输。
直接禁止行为
-/
def check_11747e6df200_14 : Rule := ⟨.direct, "单位和个人", "", "指使、强令货物运输车辆驾驶人违法超限超载运输"⟩
theorem rule_11747e6df200_14 (e : Evidence) :
    review check_11747e6df200_14 e = .conflict ↔ conflictFacts check_11747e6df200_14 e :=
  conflict_iff check_11747e6df200_14 e
example : tests check_11747e6df200_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十九条（节选）　单位和个人不得故意堵塞通行车道、强行冲卡或者以其他方式扰乱检测秩序；
直接禁止行为
-/
def check_11747e6df200_29 : Rule := ⟨.direct, "单位和个人", "", "故意堵塞通行车道、强行冲卡或者以其他方式扰乱检测秩序"⟩
theorem rule_11747e6df200_29 (e : Evidence) :
    review check_11747e6df200_29 e = .conflict ↔ conflictFacts check_11747e6df200_29 e :=
  conflict_iff check_11747e6df200_29 e
example : tests check_11747e6df200_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十七条（节选）　测绘单位的测绘资质证书、测绘专业技术人员的执业资格证书和测绘人员的测绘作业证件不得伪造、变造。
直接禁止行为
-/
def check_e5abfe534a05_27 : Rule := ⟨.direct, "测绘单位的测绘资质证书、测绘专业技术人员的执业资格证书和测绘人员的测绘作业证件", "", "伪造、变造"⟩
theorem rule_e5abfe534a05_27 (e : Evidence) :
    review check_e5abfe534a05_27 e = .conflict ↔ conflictFacts check_e5abfe534a05_27 e :=
  conflict_iff check_e5abfe534a05_27 e
example : tests check_e5abfe534a05_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十九条（节选）　中标的测绘单位不得向他人转让测绘项目。
直接禁止行为
-/
def check_e5abfe534a05_29 : Rule := ⟨.direct, "中标的测绘单位", "", "向他人转让测绘项目"⟩
theorem rule_e5abfe534a05_29 (e : Evidence) :
    review check_e5abfe534a05_29 e = .conflict ↔ conflictFacts check_e5abfe534a05_29 e :=
  conflict_iff check_e5abfe534a05_29 e
example : tests check_e5abfe534a05_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十六条（节选）　涉及国家秘密的地图不得以任何形式公开出版、发行或者展示。
直接禁止行为
-/
def check_e5abfe534a05_36 : Rule := ⟨.direct, "涉及国家秘密的地图", "", "以任何形式公开出版、发行或者展示"⟩
theorem rule_e5abfe534a05_36 (e : Evidence) :
    review check_e5abfe534a05_36 e = .conflict ↔ conflictFacts check_e5abfe534a05_36 e :=
  conflict_iff check_e5abfe534a05_36 e
example : tests check_e5abfe534a05_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十七条（节选）　普通地图不得刊登广告。
直接禁止行为
-/
def check_e5abfe534a05_37 : Rule := ⟨.direct, "普通地图", "", "刊登广告"⟩
theorem rule_e5abfe534a05_37 (e : Evidence) :
    review check_e5abfe534a05_37 e = .conflict ↔ conflictFacts check_e5abfe534a05_37 e :=
  conflict_iff check_e5abfe534a05_37 e
example : tests check_e5abfe534a05_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十三条（节选）　禁止在建筑物的公共门厅、共用走廊、楼梯间、疏散通道、安全出口等公共区域停放电动自行车、电动摩托车或者充电；
直接禁止行为
-/
def check_a983eb2c3aed_43 : Rule := ⟨.direct, "", "", "在建筑物的公共门厅、共用走廊、楼梯间、疏散通道、安全出口等公共区域停放电动自行车、电动摩托车或者充电"⟩
theorem rule_a983eb2c3aed_43 (e : Evidence) :
    review check_a983eb2c3aed_43 e = .conflict ↔ conflictFacts check_a983eb2c3aed_43 e :=
  conflict_iff check_a983eb2c3aed_43 e
example : tests check_a983eb2c3aed_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十四条（节选）　人员密集场所的门窗不得设置或者堆放影响逃生和灭火救援的障碍物。
直接禁止行为
-/
def check_a983eb2c3aed_44 : Rule := ⟨.direct, "人员密集场所的门窗", "", "设置或者堆放影响逃生和灭火救援的障碍物"⟩
theorem rule_a983eb2c3aed_44 (e : Evidence) :
    review check_a983eb2c3aed_44 e = .conflict ↔ conflictFacts check_a983eb2c3aed_44 e :=
  conflict_iff check_a983eb2c3aed_44 e
example : tests check_a983eb2c3aed_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十五条（节选）　严禁使用不合格的配件和灭火剂维修消防设施和器材。
直接禁止行为
-/
def check_a983eb2c3aed_45 : Rule := ⟨.direct, "", "", "使用不合格的配件和灭火剂维修消防设施和器材"⟩
theorem rule_a983eb2c3aed_45 (e : Evidence) :
    review check_a983eb2c3aed_45 e = .conflict ↔ conflictFacts check_a983eb2c3aed_45 e :=
  conflict_iff check_a983eb2c3aed_45 e
example : tests check_a983eb2c3aed_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第十五条（节选）　清真食品生产经营场所内不得携带、食用清真禁忌食品。
直接禁止行为
-/
def check_20aa1fb37fbd_15 : Rule := ⟨.direct, "清真食品生产经营场所内", "", "携带、食用清真禁忌食品"⟩
theorem rule_20aa1fb37fbd_15 (e : Evidence) :
    review check_20aa1fb37fbd_15 e = .conflict ↔ conflictFacts check_20aa1fb37fbd_15 e :=
  conflict_iff check_20aa1fb37fbd_15 e
example : tests check_20aa1fb37fbd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十六条（节选）　未编制水域岸线保护利用规划、河道采砂规划或者规划未经审批，不得进行水域岸线开发利用和采砂活动。
须事先取得批准
-/
def check_872bf1468634_16 : Rule := ⟨.prior .approval, "未编制水域岸线保护利用规划、河道采砂规划或者规划未经审批，", "未经审批", "进行水域岸线开发利用和采砂活动"⟩
theorem rule_872bf1468634_16 (e : Evidence) :
    review check_872bf1468634_16 e = .conflict ↔ conflictFacts check_872bf1468634_16 e :=
  conflict_iff check_872bf1468634_16 e
example : tests check_872bf1468634_16 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第二十二条（节选）　未经依法批准，禁止占用永久基本农田。
须事先取得批准
-/
def check_872bf1468634_22 : Rule := ⟨.prior .approval, "未经依法批准，", "未经依法批准", "占用永久基本农田"⟩
theorem rule_872bf1468634_22 (e : Evidence) :
    review check_872bf1468634_22 e = .conflict ↔ conflictFacts check_872bf1468634_22 e :=
  conflict_iff check_872bf1468634_22 e
example : tests check_872bf1468634_22 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十二条（节选）　禁止无排污许可证或者违反排污许可证规定排放水污染物。
直接禁止行为
-/
def check_872bf1468634_62 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可证规定排放水污染物"⟩
theorem rule_872bf1468634_62 (e : Evidence) :
    review check_872bf1468634_62 e = .conflict ↔ conflictFacts check_872bf1468634_62 e :=
  conflict_iff check_872bf1468634_62 e
example : tests check_872bf1468634_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第六十六条（节选）　在渭河干流及其支流管理范围内禁止倾倒、填埋、堆放、丢弃、抛撒、遗撒或者焚烧固体废物。
直接禁止行为
-/
def check_872bf1468634_66 : Rule := ⟨.direct, "在渭河干流及其支流管理范围内", "", "倾倒、填埋、堆放、丢弃、抛撒、遗撒或者焚烧固体废物"⟩
theorem rule_872bf1468634_66 (e : Evidence) :
    review check_872bf1468634_66 e = .conflict ↔ conflictFacts check_872bf1468634_66 e :=
  conflict_iff check_872bf1468634_66 e
example : tests check_872bf1468634_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十三条（节选）　禁止采用国家和本省明令淘汰的技术、工艺和设备进行煤炭、石油、天然气开发。
直接禁止行为
-/
def check_92a292533651_23 : Rule := ⟨.direct, "", "", "采用国家和本省明令淘汰的技术、工艺和设备进行煤炭、石油、天然气开发"⟩
theorem rule_92a292533651_23 (e : Evidence) :
    review check_92a292533651_23 e = .conflict ↔ conflictFacts check_92a292533651_23 e :=
  conflict_iff check_92a292533651_23 e
example : tests check_92a292533651_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三十三条（节选）　燃气管理部门以及燃气经营企业，不得要求用户在其指定的销售网点购买燃气器具或者购买其指定品牌的燃气器具。
直接禁止行为
-/
def check_5a07a741cbbe_33 : Rule := ⟨.direct, "燃气管理部门以及燃气经营企业，", "", "要求用户在其指定的销售网点购买燃气器具或者购买其指定品牌的燃气器具"⟩
theorem rule_5a07a741cbbe_33 (e : Evidence) :
    review check_5a07a741cbbe_33 e = .conflict ↔ conflictFacts check_5a07a741cbbe_33 e :=
  conflict_iff check_5a07a741cbbe_33 e
example : tests check_5a07a741cbbe_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十九条（节选）　大、中城市市区内禁止饲养家禽、家畜等有碍城市卫生的动物；
直接禁止行为
-/
def check_ac633ebc2004_19 : Rule := ⟨.direct, "大、中城市市区内", "", "饲养家禽、家畜等有碍城市卫生的动物"⟩
theorem rule_ac633ebc2004_19 (e : Evidence) :
    review check_ac633ebc2004_19 e = .conflict ↔ conflictFacts check_ac633ebc2004_19 e :=
  conflict_iff check_ac633ebc2004_19 e
example : tests check_ac633ebc2004_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第二十二条（节选）　建设单位制定的临时管理规约，不得侵害房屋买受人的合法权益。
直接禁止行为
-/
def check_8fbd45f5ed53_22 : Rule := ⟨.direct, "建设单位制定的临时管理规约，", "", "侵害房屋买受人的合法权益"⟩
theorem rule_8fbd45f5ed53_22 (e : Evidence) :
    review check_8fbd45f5ed53_22 e = .conflict ↔ conflictFacts check_8fbd45f5ed53_22 e :=
  conflict_iff check_8fbd45f5ed53_22 e
example : tests check_8fbd45f5ed53_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四十条（节选）　管理规约和业主大会议事规则不得违反法律、法规或者损害社会公共利益。
直接禁止行为
-/
def check_8fbd45f5ed53_40 : Rule := ⟨.direct, "管理规约和业主大会议事规则", "", "违反法律、法规或者损害社会公共利益"⟩
theorem rule_8fbd45f5ed53_40 (e : Evidence) :
    review check_8fbd45f5ed53_40 e = .conflict ↔ conflictFacts check_8fbd45f5ed53_40 e :=
  conflict_iff check_8fbd45f5ed53_40 e
example : tests check_8fbd45f5ed53_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第九条（节选）　禁止伪造、变造、出租、出借或者转让特种设备许可证。
直接禁止行为
-/
def check_0d63188a0bfd_9 : Rule := ⟨.direct, "", "", "伪造、变造、出租、出借或者转让特种设备许可证"⟩
theorem rule_0d63188a0bfd_9 (e : Evidence) :
    review check_0d63188a0bfd_9 e = .conflict ↔ conflictFacts check_0d63188a0bfd_9 e :=
  conflict_iff check_0d63188a0bfd_9 e
example : tests check_0d63188a0bfd_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十条（节选）　经规划确定的生活垃圾处理设施建设用地，任何单位和个人不得擅自占用或者改变土地用途。
擅自行为限制
-/
def check_8c4495325ef9_10 : Rule := ⟨.unilateral, "经规划确定的生活垃圾处理设施建设用地，任何单位和个人", "擅自", "占用或者改变土地用途"⟩
theorem rule_8c4495325ef9_10 (e : Evidence) :
    review check_8c4495325ef9_10 e = .conflict ↔ conflictFacts check_8c4495325ef9_10 e :=
  conflict_iff check_8c4495325ef9_10 e
example : tests check_8c4495325ef9_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十五条（节选）　市场主体不得滥用知识产权实施垄断行为或者不正当竞争行为。
直接禁止行为
-/
def check_4c67cd539f8b_25 : Rule := ⟨.direct, "市场主体", "", "滥用知识产权实施垄断行为或者不正当竞争行为"⟩
theorem rule_4c67cd539f8b_25 (e : Evidence) :
    review check_4c67cd539f8b_25 e = .conflict ↔ conflictFacts check_4c67cd539f8b_25 e :=
  conflict_iff check_4c67cd539f8b_25 e
example : tests check_4c67cd539f8b_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十一条（节选）　石峁遗址保护范围内禁止新批宅基地。
直接禁止行为
-/
def check_e26d9d33de57_21 : Rule := ⟨.direct, "石峁遗址保护范围内", "", "新批宅基地"⟩
theorem rule_e26d9d33de57_21 (e : Evidence) :
    review check_e26d9d33de57_21 e = .conflict ↔ conflictFacts check_e26d9d33de57_21 e :=
  conflict_iff check_e26d9d33de57_21 e
example : tests check_e26d9d33de57_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第四十六条（节选）　禁止任何单位和个人收购违法开采的矿产品。
直接禁止行为
-/
def check_eca64a133a9b_46 : Rule := ⟨.direct, "", "", "任何单位和个人收购违法开采的矿产品"⟩
theorem rule_eca64a133a9b_46 (e : Evidence) :
    review check_eca64a133a9b_46 e = .conflict ↔ conflictFacts check_eca64a133a9b_46 e :=
  conflict_iff check_eca64a133a9b_46 e
example : tests check_eca64a133a9b_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第四条（节选）　其合法权益和合法经营活动受法律保护，任何单位和个人不得侵害或者非法干涉。
直接禁止行为
-/
def check_10fc39ce3a38_4 : Rule := ⟨.direct, "其合法权益和合法经营活动受法律保护，任何单位和个人", "", "侵害或者非法干涉"⟩
theorem rule_10fc39ce3a38_4 (e : Evidence) :
    review check_10fc39ce3a38_4 e = .conflict ↔ conflictFacts check_10fc39ce3a38_4 e :=
  conflict_iff check_10fc39ce3a38_4 e
example : tests check_10fc39ce3a38_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十五条（节选）　收费单位和收费人员不得隐瞒、截留、占压、坐支和挪用收费资金。
直接禁止行为
-/
def check_3a6329e2eed0_25 : Rule := ⟨.direct, "收费单位和收费人员", "", "隐瞒、截留、占压、坐支和挪用收费资金"⟩
theorem rule_3a6329e2eed0_25 (e : Evidence) :
    review check_3a6329e2eed0_25 e = .conflict ↔ conflictFacts check_3a6329e2eed0_25 e :=
  conflict_iff check_3a6329e2eed0_25 e
example : tests check_3a6329e2eed0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第二十四条（节选）　实施行政执法监督不得收取任何费用。
直接禁止行为
-/
def check_7a14496b584e_24 : Rule := ⟨.direct, "实施行政执法监督", "", "收取任何费用"⟩
theorem rule_7a14496b584e_24 (e : Evidence) :
    review check_7a14496b584e_24 e = .conflict ↔ conflictFacts check_7a14496b584e_24 e :=
  conflict_iff check_7a14496b584e_24 e
example : tests check_7a14496b584e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十八条（节选）　经营者不得将户外管线或者其他设施的损耗和损失转嫁给用户。
直接禁止行为
-/
def check_8f2b8b2069c3_18 : Rule := ⟨.direct, "经营者", "", "将户外管线或者其他设施的损耗和损失转嫁给用户"⟩
theorem rule_8f2b8b2069c3_18 (e : Evidence) :
    review check_8f2b8b2069c3_18 e = .conflict ↔ conflictFacts check_8f2b8b2069c3_18 e :=
  conflict_iff check_8f2b8b2069c3_18 e
example : tests check_8f2b8b2069c3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十九条（节选）　不得以添加异物或者其他方法加大商品的贸易量值。
直接禁止行为
-/
def check_8f2b8b2069c3_19 : Rule := ⟨.direct, "", "", "以添加异物或者其他方法加大商品的贸易量值"⟩
theorem rule_8f2b8b2069c3_19 (e : Evidence) :
    review check_8f2b8b2069c3_19 e = .conflict ↔ conflictFacts check_8f2b8b2069c3_19 e :=
  conflict_iff check_8f2b8b2069c3_19 e
example : tests check_8f2b8b2069c3_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十条（节选）　经营者不得销售未标明净含量的定量包装商品。
直接禁止行为
-/
def check_8f2b8b2069c3_20 : Rule := ⟨.direct, "经营者", "", "销售未标明净含量的定量包装商品"⟩
theorem rule_8f2b8b2069c3_20 (e : Evidence) :
    review check_8f2b8b2069c3_20 e = .conflict ↔ conflictFacts check_8f2b8b2069c3_20 e :=
  conflict_iff check_8f2b8b2069c3_20 e
example : tests check_8f2b8b2069c3_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十四条（节选）　任何单位未经授权，不得开展强制检定或者向社会开展其他检定、测试业务。
须事先办理手续
-/
def check_8f2b8b2069c3_24 : Rule := ⟨.prior .procedure, "任何单位未经授权，", "未经授权", "开展强制检定或者向社会开展其他检定、测试业务"⟩
theorem rule_8f2b8b2069c3_24 (e : Evidence) :
    review check_8f2b8b2069c3_24 e = .conflict ↔ conflictFacts check_8f2b8b2069c3_24 e :=
  conflict_iff check_8f2b8b2069c3_24 e
example : tests check_8f2b8b2069c3_24 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第三十三条（节选）　任何单位和个人不得拒绝、阻碍计量监督执法人员依法进行计量监督检查；
直接禁止行为
-/
def check_8f2b8b2069c3_33 : Rule := ⟨.direct, "任何单位和个人", "", "拒绝、阻碍计量监督执法人员依法进行计量监督检查"⟩
theorem rule_8f2b8b2069c3_33 (e : Evidence) :
    review check_8f2b8b2069c3_33 e = .conflict ↔ conflictFacts check_8f2b8b2069c3_33 e :=
  conflict_iff check_8f2b8b2069c3_33 e
example : tests check_8f2b8b2069c3_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三十九条（节选）　禁止涂改、倒卖、出租或者出借《计量认证合格证书》和资质确认证书。
直接禁止行为
-/
def check_de5a51cdc7f9_39 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租或者出借《计量认证合格证书》和资质确认证书"⟩
theorem rule_de5a51cdc7f9_39 (e : Evidence) :
    review check_de5a51cdc7f9_39 e = .conflict ↔ conflictFacts check_de5a51cdc7f9_39 e :=
  conflict_iff check_de5a51cdc7f9_39 e
example : tests check_de5a51cdc7f9_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十五条（节选）　单位和个人未经许可，不得经营快递业务。
须事先办理手续
-/
def check_1dd78c77459d_35 : Rule := ⟨.prior .procedure, "单位和个人未经许可，", "未经许可", "经营快递业务"⟩
theorem rule_1dd78c77459d_35 (e : Evidence) :
    review check_1dd78c77459d_35 e = .conflict ↔ conflictFacts check_1dd78c77459d_35 e :=
  conflict_iff check_1dd78c77459d_35 e
example : tests check_1dd78c77459d_35 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十六条（节选）　快递业务经营许可证不得涂改、租借和转让。
直接禁止行为
-/
def check_1dd78c77459d_36 : Rule := ⟨.direct, "快递业务经营许可证", "", "涂改、租借和转让"⟩
theorem rule_1dd78c77459d_36 (e : Evidence) :
    review check_1dd78c77459d_36 e = .conflict ↔ conflictFacts check_1dd78c77459d_36 e :=
  conflict_iff check_1dd78c77459d_36 e
example : tests check_1dd78c77459d_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十四条（节选）　禁止擅自移动或者破坏重点保护野生植物的保护设施和保护标志。
擅自行为限制
-/
def check_dfa9e110d150_14 : Rule := ⟨.unilateral, "", "擅自", "移动或者破坏重点保护野生植物的保护设施和保护标志"⟩
theorem rule_dfa9e110d150_14 (e : Evidence) :
    review check_dfa9e110d150_14 e = .conflict ↔ conflictFacts check_dfa9e110d150_14 e :=
  conflict_iff check_dfa9e110d150_14 e
example : tests check_dfa9e110d150_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十五条（节选）　禁止在禁采期、禁采区内采挖野生植物。
直接禁止行为
-/
def check_dfa9e110d150_15 : Rule := ⟨.direct, "", "", "在禁采期、禁采区内采挖野生植物"⟩
theorem rule_dfa9e110d150_15 (e : Evidence) :
    review check_dfa9e110d150_15 e = .conflict ↔ conflictFacts check_dfa9e110d150_15 e :=
  conflict_iff check_dfa9e110d150_15 e
example : tests check_dfa9e110d150_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二十条（节选）　禁止采集国家一级保护野生植物。
直接禁止行为
-/
def check_dfa9e110d150_20 : Rule := ⟨.direct, "", "", "采集国家一级保护野生植物"⟩
theorem rule_dfa9e110d150_20 (e : Evidence) :
    review check_dfa9e110d150_20 e = .conflict ↔ conflictFacts check_dfa9e110d150_20 e :=
  conflict_iff check_dfa9e110d150_20 e
example : tests check_dfa9e110d150_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二十二条（节选）　禁止超采和采用灭绝性方式采集。
直接禁止行为
-/
def check_dfa9e110d150_22 : Rule := ⟨.direct, "", "", "超采和采用灭绝性方式采集"⟩
theorem rule_dfa9e110d150_22 (e : Evidence) :
    review check_dfa9e110d150_22 e = .conflict ↔ conflictFacts check_dfa9e110d150_22 e :=
  conflict_iff check_dfa9e110d150_22 e
example : tests check_dfa9e110d150_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十二条（节选）　设区的市城区中、小学校校门外道路两侧一百米范围内，县（市）城区中、小学校校门外道路两侧五十米范围内不得划定食品摊贩经营区域。
直接禁止行为
-/
def check_24bcf4fbd2f5_32 : Rule := ⟨.direct, "设区的市城区中、小学校校门外道路两侧一百米范围内，县（市）城区中、小学校校门外道路两侧五十米范围内", "", "划定食品摊贩经营区域"⟩
theorem rule_24bcf4fbd2f5_32 (e : Evidence) :
    review check_24bcf4fbd2f5_32 e = .conflict ↔ conflictFacts check_24bcf4fbd2f5_32 e :=
  conflict_iff check_24bcf4fbd2f5_32 e
example : tests check_24bcf4fbd2f5_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十九条（节选）　复检机构与初检机构不得为同一机构。
直接禁止行为
-/
def check_24bcf4fbd2f5_39 : Rule := ⟨.direct, "复检机构与初检机构", "", "为同一机构"⟩
theorem rule_24bcf4fbd2f5_39 (e : Evidence) :
    review check_24bcf4fbd2f5_39 e = .conflict ↔ conflictFacts check_24bcf4fbd2f5_39 e :=
  conflict_iff check_24bcf4fbd2f5_39 e
example : tests check_24bcf4fbd2f5_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十二条（节选）　禁止伪造、涂改、倒卖、出租、出借或者以其他方式转让食盐定点生产企业证书或者食盐定点批发企业证书。
直接禁止行为
-/
def check_3dbf31db2e1d_12 : Rule := ⟨.direct, "", "", "伪造、涂改、倒卖、出租、出借或者以其他方式转让食盐定点生产企业证书或者食盐定点批发企业证书"⟩
theorem rule_3dbf31db2e1d_12 (e : Evidence) :
    review check_3dbf31db2e1d_12 e = .conflict ↔ conflictFacts check_3dbf31db2e1d_12 e :=
  conflict_iff check_3dbf31db2e1d_12 e
example : tests check_3dbf31db2e1d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十条（节选）　高新技术产业发展专项资金专款专用，单位或者个人不得挪用、侵占、截留。
直接禁止行为
-/
def check_28b65dc24aef_40 : Rule := ⟨.direct, "高新技术产业发展专项资金专款专用，单位或者个人", "", "挪用、侵占、截留"⟩
theorem rule_28b65dc24aef_40 (e : Evidence) :
    review check_28b65dc24aef_40 e = .conflict ↔ conflictFacts check_28b65dc24aef_40 e :=
  conflict_iff check_28b65dc24aef_40 e
example : tests check_28b65dc24aef_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
