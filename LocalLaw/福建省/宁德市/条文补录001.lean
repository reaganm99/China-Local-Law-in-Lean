import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文
第四十条　市人民代表大会及其常务委员会通过的地方性法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_be098a8d2e5b_40 := remaining .day 15
theorem rule_be098a8d2e5b_40 (used : Nat) :
    (∃ r : Int, check_be098a8d2e5b_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_be098a8d2e5b_40 .day 14, check_be098a8d2e5b_40 .day 15, check_be098a8d2e5b_40 .day 16, check_be098a8d2e5b_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市公筷公勺使用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a
原文
第六条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_d3f8e51faa1d_6 := reached 20241101
theorem rule_d3f8e51faa1d_6 (d : Nat) (h : check_d3f8e51faa1d_6 d) (later : Nat) (le : d ≤ later) :
    check_d3f8e51faa1d_6 later := reached_later h le
example : ¬ check_d3f8e51faa1d_6 20241031 ∧ check_d3f8e51faa1d_6 20241101 := by
  unfold check_d3f8e51faa1d_6 reached
  decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十条　违反本条例第十三条、第十六条第一款、第二款规定，建设单位、施工单位有下列情形之一的，由工程所在地城市管理、住房和城乡建设、交通运输、水行政等建设工程行业主管部门按照职责分工责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工：
（一）超过建筑施工场界噪声排放标准排放噪声；
（二）未依法取得连续施工作业证明，于十二时至十四时三十分或者二十二时至次日六时在噪声敏感建筑物集中区域进行产生噪声的建筑施工作业的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_b1ed619d3fc4_30 := inBand 1000000 10000000
theorem rule_b1ed619d3fc4_30 (fen : Nat) :
    check_b1ed619d3fc4_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b1ed619d3fc4_30 999999, check_b1ed619d3fc4_30 1000000, check_b1ed619d3fc4_30 10000000, check_b1ed619d3fc4_30 10000001) =
    (false, true, true, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十一条　违反本条例第十四条第三项规定，在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的，建设单位未按照国家规定设置噪声自动监测系统，未与监督管理部门联网，未保存原始监测记录，以及未如实报告的，由工程所在地城市管理、住房和城乡建设、交通运输、水行政等建设工程行业主管部门按照职责分工责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_b1ed619d3fc4_31 := inBand 2000000 20000000
theorem rule_b1ed619d3fc4_31 (fen : Nat) :
    check_b1ed619d3fc4_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b1ed619d3fc4_31 1999999, check_b1ed619d3fc4_31 2000000, check_b1ed619d3fc4_31 20000000, check_b1ed619d3fc4_31 20000001) =
    (false, true, true, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十二条　违反本条例第十四条第四项、第十五条第一款、第十六条第二款规定，有下列情形之一的，由工程所在地城市管理、住房和城乡建设、交通运输、水行政等建设工程行业主管部门按照职责分工责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款：
（一）施工单位未按照规定制定噪声污染防治实施方案，或者未采取有效措施减少振动、降低噪声；
（二）建设单位未监督施工单位落实噪声污染防治实施方案；
（三）建设单位或者施工单位依法取得连续施工作业证明但未按照规定公告附近居民。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b1ed619d3fc4_32 := inBand 500000 5000000
theorem rule_b1ed619d3fc4_32 (fen : Nat) :
    check_b1ed619d3fc4_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b1ed619d3fc4_32 499999, check_b1ed619d3fc4_32 500000, check_b1ed619d3fc4_32 5000000, check_b1ed619d3fc4_32 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十三条　违反本条例第二十条规定，文化娱乐、体育、餐饮等场所（包括音乐餐吧、酒吧）的经营管理者未采取有效措施造成噪声污染的，由城市管理主管部门责令改正，处一万元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_b1ed619d3fc4_33 := inBand 1000000 5000000
theorem rule_b1ed619d3fc4_33 (fen : Nat) :
    check_b1ed619d3fc4_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b1ed619d3fc4_33 999999, check_b1ed619d3fc4_33 1000000, check_b1ed619d3fc4_33 5000000, check_b1ed619d3fc4_33 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十四条　违反本条例第二十一条规定，在餐饮、娱乐商业经营活动中使用空调器、冷却塔、水泵、油烟净化器、风机、发电机、变压器、锅炉、装卸设备等设备、设施噪声超标的，由城市管理主管部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。其他商业经营活动中使用同类设备、设施噪声超标的，由生态环境主管部门行使处罚权。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b1ed619d3fc4_34 := inBand 500000 5000000
theorem rule_b1ed619d3fc4_34 (fen : Nat) :
    check_b1ed619d3fc4_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b1ed619d3fc4_34 499999, check_b1ed619d3fc4_34 500000, check_b1ed619d3fc4_34 5000000, check_b1ed619d3fc4_34 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十五条　违反本条例第二十二条规定，在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传，由公安机关说服教育，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b1ed619d3fc4_35 := inBand 500000 5000000
theorem rule_b1ed619d3fc4_35 (fen : Nat) :
    check_b1ed619d3fc4_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b1ed619d3fc4_35 499999, check_b1ed619d3fc4_35 500000, check_b1ed619d3fc4_35 5000000, check_b1ed619d3fc4_35 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文
第三十六条　违反本条例第二十三条、第二十四条第一款、第二十五条规定，有下列情形之一的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在噪声敏感建筑物集中区域使用高音广播喇叭；
（二）在公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者有关活动区域、时段、音量等规定，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量；
（三）对已竣工交付使用的建筑物进行室内装修、装卸货物活动，未在限定作业时间内进行，或者未采取有效措施造成噪声污染。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_b1ed619d3fc4_36 := inBand 20000 100000
theorem rule_b1ed619d3fc4_36 (fen : Nat) :
    check_b1ed619d3fc4_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b1ed619d3fc4_36 19999, check_b1ed619d3fc4_36 20000, check_b1ed619d3fc4_36 100000, check_b1ed619d3fc4_36 100001) =
    (false, true, true, false) := by decide

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文
第四十条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_9fa9361329b2_40 := reached 20181001
theorem rule_9fa9361329b2_40 (d : Nat) (h : check_9fa9361329b2_40 d) (later : Nat) (le : d ≤ later) :
    check_9fa9361329b2_40 later := reached_later h le
example : ¬ check_9fa9361329b2_40 20180930 ∧ check_9fa9361329b2_40 20181001 := by
  unfold check_9fa9361329b2_40 reached
  decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第二十九条　公民应当自觉维护城市环境卫生，不得有下列行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、纸屑、烟蒂、饮料罐、玻璃瓶（渣）、包装袋（盒）等废弃物；
（三）从建筑物中抛掷物品；
（四）驾驶或者乘坐机动车时，向车外抛掷物品；
（五）随地倾倒垃圾、污水、污油、粪便等废弃物和随意抛弃动物尸体；
（六）乱丢电池、荧光灯管、电子显示屏等含有毒有害物质的废弃物；
（七）随地焚烧生活垃圾以及其他废弃物；
（八）法律、法规规定的其他影响环境卫生的行为。
禁止行为 · 「公民应当自觉维护城市环境卫生，不得有下列行为：」
-/
def check_1afae8ff2aa6_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1afae8ff2aa6_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1afae8ff2aa6_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1afae8ff2aa6_29, and_assoc]
example : (check_1afae8ff2aa6_29 false false false false false false false false, check_1afae8ff2aa6_29 false false false false false false false true, check_1afae8ff2aa6_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十三条　违反本条例第十二条第一款第三项规定，在主要街道的临街建（构）筑物的阳台、窗外和屋顶堆放、吊挂有碍市容的物品，由城市管理主管部门责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_1afae8ff2aa6_43 := inBand 20000 200000
theorem rule_1afae8ff2aa6_43 (fen : Nat) :
    check_1afae8ff2aa6_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_1afae8ff2aa6_43 19999, check_1afae8ff2aa6_43 20000, check_1afae8ff2aa6_43 200000, check_1afae8ff2aa6_43 200001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十五条　违反本条例第十四条第三款规定，损坏或擅自开启、移动城市道路上设置的各种井盖、沟盖，损坏、移动相关警示标志或安全防护设施的，由城市管理主管部门处五百元以上二千元以下罚款；故意损毁、盗窃、非法销售或者收购井盖、沟盖，构成违反治安管理处罚行为的，由公安机关依照《中华人民共和国治安管理处罚法》处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1afae8ff2aa6_45 := inBand 50000 200000
theorem rule_1afae8ff2aa6_45 (fen : Nat) :
    check_1afae8ff2aa6_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1afae8ff2aa6_45 49999, check_1afae8ff2aa6_45 50000, check_1afae8ff2aa6_45 200000, check_1afae8ff2aa6_45 200001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十六条　违反本条例第十五条规定第二款规定，管线经营者、所有权人未及时清除管、线、箱、杆架等废弃物的，由城市管理主管部门责令清除；拒不清除的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1afae8ff2aa6_46 := inBand 50000 200000
theorem rule_1afae8ff2aa6_46 (fen : Nat) :
    check_1afae8ff2aa6_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1afae8ff2aa6_46 49999, check_1afae8ff2aa6_46 50000, check_1afae8ff2aa6_46 200000, check_1afae8ff2aa6_46 200001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十七条　违反本条例第十六条第一款、第三款规定的，由城市管理主管部门责令改正；拒不改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1afae8ff2aa6_47 := inBand 20000 100000
theorem rule_1afae8ff2aa6_47 (fen : Nat) :
    check_1afae8ff2aa6_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1afae8ff2aa6_47 19999, check_1afae8ff2aa6_47 20000, check_1afae8ff2aa6_47 100000, check_1afae8ff2aa6_47 100001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十八条　违反本条例第十八条规定，在道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等公共场所的设施上晾晒、吊挂衣物和其他物品的，由城市管理主管部门责令改正；拒不改正的，对个人处一百元以上一千元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_1afae8ff2aa6_48 := inBand 10000 100000
theorem rule_1afae8ff2aa6_48 (fen : Nat) :
    check_1afae8ff2aa6_48 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1afae8ff2aa6_48 9999, check_1afae8ff2aa6_48 10000, check_1afae8ff2aa6_48 100000, check_1afae8ff2aa6_48 100001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第四十九条　违反本条例第十九条规定，运输和装卸煤炭、矿石、砂石、土方、灰浆、渣土、垃圾等散装、流体物料的车辆，未采取密闭、覆盖等措施防止物料抛撒滴漏，造成扬尘污染的，由城市管理主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_1afae8ff2aa6_49 := inBand 200000 2000000
theorem rule_1afae8ff2aa6_49 (fen : Nat) :
    check_1afae8ff2aa6_49 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1afae8ff2aa6_49 199999, check_1afae8ff2aa6_49 200000, check_1afae8ff2aa6_49 2000000, check_1afae8ff2aa6_49 2000001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十条　违反本条例第二十条第二款规定，占用城市道路从事经营性车辆维修、装饰或者清洗的，由城市管理主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1afae8ff2aa6_50 := inBand 50000 200000
theorem rule_1afae8ff2aa6_50 (fen : Nat) :
    check_1afae8ff2aa6_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1afae8ff2aa6_50 49999, check_1afae8ff2aa6_50 50000, check_1afae8ff2aa6_50 200000, check_1afae8ff2aa6_50 200001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十一条　违反本条例第二十二条第二款规定，擅自在城市建（构）筑物立面、市政环卫设施、桥梁、护栏、电（灯）杆、树木、路面、围挡及其他设施或者户外公共场所悬挂、张贴、刻画、涂写、喷涂、设置宣传品、标语，由城市管理主管部门责令清除或者清理；拒不清除或者清理的，对个人处二百元以上一千元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1afae8ff2aa6_51 := inBand 20000 100000
theorem rule_1afae8ff2aa6_51 (fen : Nat) :
    check_1afae8ff2aa6_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1afae8ff2aa6_51 19999, check_1afae8ff2aa6_51 20000, check_1afae8ff2aa6_51 100000, check_1afae8ff2aa6_51 100001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十二条　违反本条例第二十四条规定，互联网租赁交通工具运营企业未按照指定地点、数量投放车辆，未采取电子停车围栏等措施规范停放秩序，未及时清理违规停放、存在安全隐患等影响通行或者市容市貌的车辆的，由城市管理主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1afae8ff2aa6_52 := inBand 500000 1000000
theorem rule_1afae8ff2aa6_52 (fen : Nat) :
    check_1afae8ff2aa6_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1afae8ff2aa6_52 499999, check_1afae8ff2aa6_52 500000, check_1afae8ff2aa6_52 1000000, check_1afae8ff2aa6_52 1000001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十三条　违反本条例第二十九条第一项、第二项规定的，由城市管理主管部门责令改正，处五十元以上二百元以下罚款；
违反本条例第二十九条第三项、第五项、第六项、第七项规定的，由城市管理主管部门责令改正，处一百元以上五百元以下罚款；
违反本条例第二十九条第四项规定的，由公安机关交通管理部门依法处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_1afae8ff2aa6_53 := inBand 5000 20000
theorem rule_1afae8ff2aa6_53 (fen : Nat) :
    check_1afae8ff2aa6_53 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_1afae8ff2aa6_53 4999, check_1afae8ff2aa6_53 5000, check_1afae8ff2aa6_53 20000, check_1afae8ff2aa6_53 20001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十四条　违反本条例第三十条第一款规定，在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽的，由城市管理主管部门责令改正；拒不改正的没收所有物，并按照家畜每头五百元、家禽每只一百元的标准处以罚款。
违反本条例第三十条第二款规定，饲养宠物和信鸽影响环境卫生以及他人安全和生活安宁的，由城市管理主管部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第三十条第三款规定，宠物在城市道路和其他公共场所产生的排泄物，由城市管理主管部门责令饲养者或者携带者立即清除；拒不清除的，处二百元罚款。
违反本条例第三十条第四款规定，犬只进行户外活动时，未由成年人束犬链牵领，或者携大型犬出户时未为大型犬佩戴嘴套的，由公安机关责令改正；拒不改正的，对饲养者或者携带者处二百元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_1afae8ff2aa6_54 := inBand 20000 100000
theorem rule_1afae8ff2aa6_54 (fen : Nat) :
    check_1afae8ff2aa6_54 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_1afae8ff2aa6_54 19999, check_1afae8ff2aa6_54 20000, check_1afae8ff2aa6_54 100000, check_1afae8ff2aa6_54 100001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十五条　违反本条例第三十五条规定，废品收购单位或者个人未采取围挡、遮盖等措施，造成废品散落影响周围环境的，由城市管理主管部门责令改正；拒不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1afae8ff2aa6_55 := inBand 50000 200000
theorem rule_1afae8ff2aa6_55 (fen : Nat) :
    check_1afae8ff2aa6_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1afae8ff2aa6_55 49999, check_1afae8ff2aa6_55 50000, check_1afae8ff2aa6_55 200000, check_1afae8ff2aa6_55 200001) =
    (false, true, true, false) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文
第五十九条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_1afae8ff2aa6_59 := reached 20201101
theorem rule_1afae8ff2aa6_59 (d : Nat) (h : check_1afae8ff2aa6_59 d) (later : Nat) (le : d ≤ later) :
    check_1afae8ff2aa6_59 later := reached_later h le
example : ¬ check_1afae8ff2aa6_59 20201031 ∧ check_1afae8ff2aa6_59 20201101 := by
  unfold check_1afae8ff2aa6_59 reached
  decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文
第十条　市、县人民政府教育主管部门应当将幼儿园布局专项规划报请本级人民政府批准后实施，并报同级人民代表大会常务委员会备案。
幼儿园布局专项规划报送审批前，教育主管部门应当在本地教育门户网站予以公示并征求公众意见，公示时间不得少于三十日；经批准后三十日内，在本地主要新闻媒体上向社会公布。
日数余量 · 「三十日内」
-/
def check_aa29410bbfca_10 := remaining .day 30
theorem rule_aa29410bbfca_10 (used : Nat) :
    (∃ r : Int, check_aa29410bbfca_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aa29410bbfca_10 .day 29, check_aa29410bbfca_10 .day 30, check_aa29410bbfca_10 .day 31, check_aa29410bbfca_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文
第二十八条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_aa29410bbfca_28 := reached 20191001
theorem rule_aa29410bbfca_28 (d : Nat) (h : check_aa29410bbfca_28 d) (later : Nat) (le : d ≤ later) :
    check_aa29410bbfca_28 later := reached_later h le
example : ¬ check_aa29410bbfca_28 20190930 ∧ check_aa29410bbfca_28 20191001 := by
  unfold check_aa29410bbfca_28 reached
  decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第十一条　户外广告设置，应当符合户外广告设置专项规划、户外广告设置导则。有下列情形之一的，不得设置户外广告：
（一）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者县级以上地方人民政府禁止设置户外广告的区域设置的；
（二）在中小学及大中专院校、博物馆、图书馆、美术馆、艺术馆等文化建筑上；
（三）利用交通安全设施、交通标志的；
（四）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（五）利用行道树或者损毁绿地的；
（六）利用建筑物屋顶、桥体、高立柱的；
（七）利用违法建（构）筑物、危险建（构）筑物及其他危险设施的；
（八）妨碍生产或者人民生活，损害市容市貌或者建筑物形象的；
（九）法律、法规禁止的其他情形。
任一情形 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_8469af3207e6_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_8469af3207e6_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_8469af3207e6_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_8469af3207e6_11, and_assoc]
example : (check_8469af3207e6_11 false false false false false false false false false, check_8469af3207e6_11 false false false false false false false false true, check_8469af3207e6_11 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第十四条　申请大型户外广告设置许可的，应当向城市管理主管部门提交下列材料:
（一）申请表；
（二）营业执照或者其他证明主体资格的有效文件；
（三）广告位置示意图、现状照片、广告立面彩色效果图；
（四）设置的场地或者场所等载体所有权或使用权证明文件；
（五）具有建筑结构设计资质的机构出具的户外广告施工图纸、施工组织方案说明书；
（六）安全措施承诺书；
（七）法律、法规规定的其他材料。
城市管理主管部门应当自受理申请之日起十个工作日内对申请材料进行审查，对符合设置要求的，作出行政许可决定并核发户外广告设置许可证；对不符合设置要求的，不予许可，并书面说明理由。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_8469af3207e6_14 := remaining .workday 10
theorem rule_8469af3207e6_14 (used : Nat) :
    (∃ r : Int, check_8469af3207e6_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8469af3207e6_14 .workday 9, check_8469af3207e6_14 .workday 10, check_8469af3207e6_14 .workday 11, check_8469af3207e6_14 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第十六条　大型户外广告设置许可有效期为：
（一）电子显示装置的大型户外广告设置许可有效期最长为五年；
（二）其他大型户外广告设置许可有效期最长为三年。
利用公共场地、公共设施等公共载体设置大型户外广告的，设置许可有效期限不得超过公共载体使用期限。
大型户外广告设置许可有效期届满，需要继续设置的，设置人应当于期限届满前三十日内向原批准部门提出申请。不再申请设置或者延续申请未获得批准的，设置人应当自有效期届满之日起二十日内自行拆除，恢复原状。
日数余量 · 「自有效期届满之日起二十日内」
-/
def check_8469af3207e6_16 := remaining .day 20
theorem rule_8469af3207e6_16 (used : Nat) :
    (∃ r : Int, check_8469af3207e6_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8469af3207e6_16 .day 19, check_8469af3207e6_16 .day 20, check_8469af3207e6_16 .day 21, check_8469af3207e6_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第十七条　因举办文化、旅游、体育、节庆活动、公益活动或者商品交易会、展销会等需要临时设置大型户外广告的，应当持下列材料向城市管理主管部门申请办理户外广告临时设置许可证:
（一）申请表；
（二）营业执照或者其他证明主体资格的有效文件；
（三）临时大型户外广告的设置形式、范围和期限等书面说明；
（四）举办活动的有关批准文件或者其他证明材料。
城市管理主管部门应当自受理申请之日起三个工作日内进行审查，对符合设置要求的，作出行政许可决定并核发户外广告临时设置许可证；对不符合设置要求的，不予许可，并书面说明理由。
临时大型户外广告设置的期限与临时性活动期限一致，最长不超过三十日，设置人应当在设置期满后十日内将临时大型户外广告拆除，恢复原状。
工作日数余量 · 「自受理申请之日起三个工作日内」
-/
def check_8469af3207e6_17 := remaining .workday 3
theorem rule_8469af3207e6_17 (used : Nat) :
    (∃ r : Int, check_8469af3207e6_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_8469af3207e6_17 .workday 2, check_8469af3207e6_17 .workday 3, check_8469af3207e6_17 .workday 4, check_8469af3207e6_17 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二十二条　户外招牌设置人搬迁或者终止办公、生产经营的，设置人应当在搬迁或者终止办公、生产经营之日起七日内拆除招牌，并做好清理、修复等工作。
设置人未按前款规定拆除招牌的，招牌附着建（构）筑物所有权人或管理人应当及时拆除。
日数余量 · 「七日内」
-/
def check_8469af3207e6_22 := remaining .day 7
theorem rule_8469af3207e6_22 (used : Nat) :
    (∃ r : Int, check_8469af3207e6_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8469af3207e6_22 .day 6, check_8469af3207e6_22 .day 7, check_8469af3207e6_22 .day 8, check_8469af3207e6_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二十三条　户外广告和招牌的设计、施工、维护和管养应当符合国家有关规定、相关技术规范以及户外广告和招牌设置导则。
大型户外广告设置人应当遵守下列规定:
（一）委托具有相关专业资质单位结合建筑整体布局、建筑物立面及周边环境要求进行设计，出具设计施工图，并且明确户外广告设施的设计使用年限；
（二）委托具备建筑、钢结构工程专业施工资质的企业，按照设计施工图及标准要求进行施工；
（三）设施竣工后，组织设计、施工、监理、检测等机构工程质量进行验收，自收到验收报告之日起五日内将验收合格报告报城市管理主管部门备案；
（四）委托相应专业资质单位维护、管养，并且签订维护管养协议；
设置人应当在户外广告上公示日常维护责任人及其联系电话，接受社会监督。大型户外广告还应当公示设置许可证号并在醒目位置悬挂安全警示标识。
日数余量 · 「自收到验收报告之日起五日内」
-/
def check_8469af3207e6_23 := remaining .day 5
theorem rule_8469af3207e6_23 (used : Nat) :
    (∃ r : Int, check_8469af3207e6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8469af3207e6_23 .day 4, check_8469af3207e6_23 .day 5, check_8469af3207e6_23 .day 6, check_8469af3207e6_23 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二十四条　户外广告和招牌设置人是户外广告和招牌安全管理的责任人，应当履行以下安全管理责任：
（一）建立户外广告和招牌的维护管养、隐患排查和应急处置制度并组织落实，做好台账记录和管理；
（二）对存在安全隐患的户外广告和招牌，采取加固或者拆除、设置安全警示标志、启动应急预案、配备应急人员等安全防范措施；
（三）遇到台风、暴雨等灾害性天气，及时进行安全检查并采取必要的安全防范措施，排除安全隐患；
（四）每年委托具有专业检测资质的机构对大型户外广告进行安全检测，并且根据检测结果进行维护、整修或拆除。设置人应当于安全检测报告出具之日起五日内将报告提交城市管理主管部门备案。
日数余量 · 「五日内」
-/
def check_8469af3207e6_24 := remaining .day 5
theorem rule_8469af3207e6_24 (used : Nat) :
    (∃ r : Int, check_8469af3207e6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8469af3207e6_24 .day 4, check_8469af3207e6_24 .day 5, check_8469af3207e6_24 .day 6, check_8469af3207e6_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二十八条　违反本条例第十一条规定设置户外广告的，由城市管理主管部门责令限期改正；逾期未改正的，属大型户外广告的，处以三万元以上十五万元以下罚款，并依法强制拆除；属非大型户外广告的，处以一万元以上五万元以下的罚款，并依法强制拆除。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_8469af3207e6_28 := inBand 3000000 15000000
theorem rule_8469af3207e6_28 (fen : Nat) :
    check_8469af3207e6_28 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_8469af3207e6_28 2999999, check_8469af3207e6_28 3000000, check_8469af3207e6_28 15000000, check_8469af3207e6_28 15000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第二十九条　违反本条例第十二条规定设置户外招牌的，由城市管理主管部门责令限期改正；逾期未改正的，处以五千元以上二万元以下的罚款，并依法强制拆除。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_8469af3207e6_29 := inBand 500000 2000000
theorem rule_8469af3207e6_29 (fen : Nat) :
    check_8469af3207e6_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8469af3207e6_29 499999, check_8469af3207e6_29 500000, check_8469af3207e6_29 2000000, check_8469af3207e6_29 2000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十条　违反本条例第十三条第一款规定，未经许可擅自设置大型户外广告的，由城市管理主管部门责令限期改正；逾期未改正的，处以三万元以上十五万元以下的罚款，并依法强制拆除。
罚款区间 · 「三万元以上十五万元以下的罚款」
-/
def check_8469af3207e6_30 := inBand 3000000 15000000
theorem rule_8469af3207e6_30 (fen : Nat) :
    check_8469af3207e6_30 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_8469af3207e6_30 2999999, check_8469af3207e6_30 3000000, check_8469af3207e6_30 15000000, check_8469af3207e6_30 15000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十一条　违反本条例第十五条规定，未按照许可的位置、形式、规格等要求设置大型户外广告的，由城市管理主管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下的罚款，并依法强制拆除。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8469af3207e6_31 := inBand 1000000 5000000
theorem rule_8469af3207e6_31 (fen : Nat) :
    check_8469af3207e6_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8469af3207e6_31 999999, check_8469af3207e6_31 1000000, check_8469af3207e6_31 5000000, check_8469af3207e6_31 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十二条　违反本条例第十六条第三款规定，大型户外广告设置许可有效期届满后未按照规定拆除的，由城市管理主管部门责令限期拆除；逾期未拆除的，处以一万元以上五万元以下的罚款，并依法强制拆除。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8469af3207e6_32 := inBand 1000000 5000000
theorem rule_8469af3207e6_32 (fen : Nat) :
    check_8469af3207e6_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8469af3207e6_32 999999, check_8469af3207e6_32 1000000, check_8469af3207e6_32 5000000, check_8469af3207e6_32 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十四条　违反本条例第十八条第一款规定，大型户外广告设施版面连续空置时间超过十日的，由城市管理主管部门责令改正；逾期未改正的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8469af3207e6_34 := inBand 100000 500000
theorem rule_8469af3207e6_34 (fen : Nat) :
    check_8469af3207e6_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8469af3207e6_34 99999, check_8469af3207e6_34 100000, check_8469af3207e6_34 500000, check_8469af3207e6_34 500001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十五条　违反本条例第二十二条第一款规定，户外招牌设置人未在规定期限内自行拆除招牌的，由城市管理主管部门责令限期拆除；逾期未拆除的，处以一千元以上五千元以下的罚款，并依法强制拆除。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_8469af3207e6_35 := inBand 100000 500000
theorem rule_8469af3207e6_35 (fen : Nat) :
    check_8469af3207e6_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8469af3207e6_35 99999, check_8469af3207e6_35 100000, check_8469af3207e6_35 500000, check_8469af3207e6_35 500001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十六条　违反本条例第二十三条规定，未按要求做好户外广告和招牌的设计、施工、验收、维护、警示的，由城市管理主管部门责令限期改正；逾期未改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8469af3207e6_36 := inBand 1000000 5000000
theorem rule_8469af3207e6_36 (fen : Nat) :
    check_8469af3207e6_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8469af3207e6_36 999999, check_8469af3207e6_36 1000000, check_8469af3207e6_36 5000000, check_8469af3207e6_36 5000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十七条　违反本条例第二十四条规定，设置人未履行户外广告和招牌安全管理责任的，由城市管理主管部门责令限期改正；逾期未改正的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_8469af3207e6_37 := inBand 200000 1000000
theorem rule_8469af3207e6_37 (fen : Nat) :
    check_8469af3207e6_37 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8469af3207e6_37 199999, check_8469af3207e6_37 200000, check_8469af3207e6_37 1000000, check_8469af3207e6_37 1000001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第三十八条　违反本条例第二十五条规定，设置人未履行户外广告和招牌日常检查以及维护保养责任的，由城市管理主管部门责令限期改正；逾期未改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_8469af3207e6_38 := inBand 50000 200000
theorem rule_8469af3207e6_38 (fen : Nat) :
    check_8469af3207e6_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8469af3207e6_38 49999, check_8469af3207e6_38 50000, check_8469af3207e6_38 200000, check_8469af3207e6_38 200001) =
    (false, true, true, false) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文
第四十一条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_8469af3207e6_41 := reached 20211201
theorem rule_8469af3207e6_41 (d : Nat) (h : check_8469af3207e6_41 d) (later : Nat) (le : d ≤ later) :
    check_8469af3207e6_41 later := reached_later h le
example : ¬ check_8469af3207e6_41 20211130 ∧ check_8469af3207e6_41 20211201 := by
  unfold check_8469af3207e6_41 reached
  decide

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文
第二十三条　禁止任何单位和个人实施下列行为：
（一）在木拱廊桥上吸烟、焚烧祭祀品或者在保护范围内燃放烟花爆竹等使用明火；
（二）擅自拆除木拱廊桥及其附属物；
（三）在木拱廊桥上安装、敷设与保护无关的设备、管线；
（四）损毁或者擅自移动、拆除木拱廊桥保护标志、界桩界标；
（五）在木拱廊桥及其附属物上刻划、涂污或者任意张贴广告等；
（六）危害木拱廊桥安全的其他行为。
禁止行为 · 「禁止任何单位和个人实施下列行为：」
-/
def check_1f7454a102f4_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1f7454a102f4_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1f7454a102f4_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1f7454a102f4_23, and_assoc]
example : (check_1f7454a102f4_23 false false false false false false, check_1f7454a102f4_23 false false false false false true, check_1f7454a102f4_23 true false false false false false) =
    (false, true, true) := by decide

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文
第二十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_1f7454a102f4_27 := reached 20240101
theorem rule_1f7454a102f4_27 (d : Nat) (h : check_1f7454a102f4_27 d) (later : Nat) (le : d ≤ later) :
    check_1f7454a102f4_27 later := reached_later h le
example : ¬ check_1f7454a102f4_27 20231231 ∧ check_1f7454a102f4_27 20240101 := by
  unfold check_1f7454a102f4_27 reached
  decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第二十条　禁止下列电动自行车充电行为：
（一）在禁止停放区域充电；
（二）圈占、遮挡消火栓或者占用防火间距充电；
（三）违反安全用电要求乱拉电线和插座充电；
（四）使用老化、破损的蓄电池、充电器、插座；
（五）其他违反安全管理规定的充电行为。
禁止行为 · 「禁止下列电动自行车充电行为：」
-/
def check_1663955cf742_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1663955cf742_20 (x1 x2 x3 x4 x5 : Bool) :
    check_1663955cf742_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1663955cf742_20, and_assoc]
example : (check_1663955cf742_20 false false false false false, check_1663955cf742_20 false false false false true, check_1663955cf742_20 true false false false false) =
    (false, true, true) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第二十三条　违反本条例第八条规定，电动自行车销售者未建立进货台账和销售台账、未公示或者披露相关信息的，由市场监督管理部门处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_1663955cf742_23 := inBand 100000 300000
theorem rule_1663955cf742_23 (fen : Nat) :
    check_1663955cf742_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_1663955cf742_23 99999, check_1663955cf742_23 100000, check_1663955cf742_23 300000, check_1663955cf742_23 300001) =
    (false, true, true, false) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第二十六条　违反本条例第十七条第二项规定，互联网租赁电动自行车运营企业未按照规定将车辆投放和租赁等信息提供给监管部门的，由城市管理主管部门约谈其相关负责人、责令改正，拒不改正的，可以限制车辆投放。
违反本条例第十七条第六项规定，互联网租赁电动自行车运营企业未按规定提供安全头盔的，由城市管理主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_1663955cf742_26 := inBand 500000 1000000
theorem rule_1663955cf742_26 (fen : Nat) :
    check_1663955cf742_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_1663955cf742_26 499999, check_1663955cf742_26 500000, check_1663955cf742_26 1000000, check_1663955cf742_26 1000001) =
    (false, true, true, false) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文
第二十九条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_1663955cf742_29 := reached 20221001
theorem rule_1663955cf742_29 (d : Nat) (h : check_1663955cf742_29 d) (later : Nat) (le : d ≤ later) :
    check_1663955cf742_29 later := reached_later h le
example : ¬ check_1663955cf742_29 20220930 ∧ check_1663955cf742_29 20221001 := by
  unfold check_1663955cf742_29 reached
  decide

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文
第二十八条　本条例自2017年7月1日起施行。
施行日 · 「本条例自2017年7月1日起施行。」
-/
def check_d8a11a7b0d59_28 := reached 20170701
theorem rule_d8a11a7b0d59_28 (d : Nat) (h : check_d8a11a7b0d59_28 d) (later : Nat) (le : d ≤ later) :
    check_d8a11a7b0d59_28 later := reached_later h le
example : ¬ check_d8a11a7b0d59_28 20170630 ∧ check_d8a11a7b0d59_28 20170701 := by
  unfold check_d8a11a7b0d59_28 reached
  decide

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文
第二十九条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_cc412dd96e5b_29 := reached 20260501
theorem rule_cc412dd96e5b_29 (d : Nat) (h : check_cc412dd96e5b_29 d) (later : Nat) (le : d ≤ later) :
    check_cc412dd96e5b_29 later := reached_later h le
example : ¬ check_cc412dd96e5b_29 20260430 ∧ check_cc412dd96e5b_29 20260501 := by
  unfold check_cc412dd96e5b_29 reached
  decide

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文
第二十一条　在河道管理范围内，禁止从事下列行为：
（一）建设妨碍行洪、危害河岸堤防安全的建筑物、构筑物；
（二）流放影响行洪、航运和水工程安全的竹木和其他漂流物；
（三）侵占河道水域从事餐饮、娱乐等经营活动；
（四）洗砂、制砂以及弃置、倾倒矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物；
（五）侵占河道规划岸线；
（六）弃置或者倾倒病、死畜禽；
（七）丢弃农药、农药包装物或者清洗施药器械；
（八）炸鱼、毒鱼、电鱼、地笼网鱼等破坏渔业资源的方法捕鱼；
（九）法律、法规规定的其他禁止行为。
禁止行为 · 「在河道管理范围内，禁止从事下列行为：」
-/
def check_7d4f54d272e5_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_7d4f54d272e5_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_7d4f54d272e5_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_7d4f54d272e5_21, and_assoc]
example : (check_7d4f54d272e5_21 false false false false false false false false false, check_7d4f54d272e5_21 false false false false false false false false true, check_7d4f54d272e5_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文
第十四条　在饮用水水源保护区内，禁止下列行为：
（一）排放污水、设置排污口；
（二）倾倒、堆放、贮存固体废物和其他污染物；
（三）开采矿产；
（四）除抚育、更新和低质低效林改造性质以及因科研或者实验、防治林业有害生物、建设护林防火设施、营造生物防火隔离带、遭受自然灾害等需要以外的采伐；
（五）使用农药、滥用化肥；
（六）建设畜禽养殖场、养殖小区；
（七）建设工业固体废物、建筑垃圾、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（八）法律法规规定的其他禁止行为。
禁止行为 · 「在饮用水水源保护区内，禁止下列行为：」
-/
def check_d7fa16089cf9_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_d7fa16089cf9_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_d7fa16089cf9_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_d7fa16089cf9_14, and_assoc]
example : (check_d7fa16089cf9_14 false false false false false false false false, check_d7fa16089cf9_14 false false false false false false false true, check_d7fa16089cf9_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文
第十七条　在饮用水水源准保护区内，禁止从事下列行为：
（一）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
（二）使用含磷洗涤剂、高残留农药，滥用化肥；
（三）破坏湿地、毁林开荒、损害植被等破坏水环境生态平衡的行为；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止从事下列行为：」
-/
def check_d7fa16089cf9_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d7fa16089cf9_17 (x1 x2 x3 x4 : Bool) :
    check_d7fa16089cf9_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d7fa16089cf9_17, and_assoc]
example : (check_d7fa16089cf9_17 false false false false, check_d7fa16089cf9_17 false false false true, check_d7fa16089cf9_17 true false false false) =
    (false, true, true) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文
第二十七条　违反本条例第十五条第二款规定，在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓、餐饮或者其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款；个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d7fa16089cf9_27 := inBand 2000000 10000000
theorem rule_d7fa16089cf9_27 (fen : Nat) :
    check_d7fa16089cf9_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d7fa16089cf9_27 1999999, check_d7fa16089cf9_27 2000000, check_d7fa16089cf9_27 10000000, check_d7fa16089cf9_27 10000001) =
    (false, true, true, false) := by decide

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文
第二十八条　市、县、乡三级人民政府和有关部门违反本条例规定，有下列行为之一，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定审批、核准建设项目，造成严重后果的；
（二）未按照规定开展饮用水水质监测、水源巡查和综合评估，或者经巡查和综合评估后，对发现问题未及时整改，造成严重后果的；
（三）因监督管理失职，导致本辖区饮用水水源地水体受到污染，造成严重后果的；
（四）对饮用水水源地内不能确定责任人的污染源，不及时处理的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「市、县、乡三级人民政府和有关部门违反本条例规定，有下列行为之一，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d7fa16089cf9_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d7fa16089cf9_28 (x1 x2 x3 x4 x5 : Bool) :
    check_d7fa16089cf9_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d7fa16089cf9_28, and_assoc]
example : (check_d7fa16089cf9_28 false false false false false, check_d7fa16089cf9_28 false false false false true, check_d7fa16089cf9_28 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
