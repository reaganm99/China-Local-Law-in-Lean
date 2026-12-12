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

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第五十一条　违反本条例第十六条规定，集中交易市场的开办者、柜台出租者和展销会举办者未履行检查、记录、报告义务的，由市场监督管理部门责令限期改正，给予警告；逾期不改正的，处二千元以上二万元以下罚款。发生食品安全事故，使消费者合法权益受到损害的，应当承担连带责任。
房屋出租人明知承租人用于非法食品生产经营活动，仍提供出租房屋给承租人的，由市场监督管理部门处五千元以上二万元以下罚款。房屋出租人明知承租人利用出租房屋进行非法食品生产经营活动，不向市场监督管理部门或者其派出机构报告的，由市场监督管理部门处二千元以上五千元以下罚款。发生食品安全事故，使消费者合法权益受到损害的，房屋出租人应当承担连带责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b335a1bc4d0c_51 := inBand 200000 2000000
theorem rule_b335a1bc4d0c_51 (fen : Nat) :
    check_b335a1bc4d0c_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b335a1bc4d0c_51 199999, check_b335a1bc4d0c_51 200000, check_b335a1bc4d0c_51 2000000, check_b335a1bc4d0c_51 2000001) =
    (false, true, true, false) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第五十三条　县级以上人民政府在食品安全监督管理中未履行职责，出现重大食品安全事故、造成严重社会影响的，对直接负责的主管人员和其他直接责任人员依法给予处分。
市场监督管理部门及其派出机构以及其他有关行政机关有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行监管职责，导致发生食品安全事故的；
（二）索取、收受财物或者谋取其他非法利益的；
（三）缓报、谎报、瞒报食品安全事故的；
（四）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「市场监督管理部门及其派出机构以及其他有关行政机关有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_b335a1bc4d0c_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b335a1bc4d0c_53 (x1 x2 x3 x4 : Bool) :
    check_b335a1bc4d0c_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b335a1bc4d0c_53, and_assoc]
example : (check_b335a1bc4d0c_53 false false false false, check_b335a1bc4d0c_53 false false false true, check_b335a1bc4d0c_53 true false false false) =
    (false, true, true) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文
第三十五条　违反本条例规定，有下列行为之一的，由龙虎山管委会或者龟峰管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款：
（一）在龙虎山和龟峰风景名胜区内进行开山、采石、开矿等破坏景观、植被、地形地貌的活动的；
（二）在龙虎山和龟峰风景名胜区内修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施的；
（三）在核心景区内建设宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建（构）筑物的。
县级以上人民政府及其有关主管部门批准实施前款规定行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职的处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_f49e4e0b1b01_35 := inBand 50000000 100000000
theorem rule_f49e4e0b1b01_35 (fen : Nat) :
    check_f49e4e0b1b01_35 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_f49e4e0b1b01_35 49999999, check_f49e4e0b1b01_35 50000000, check_f49e4e0b1b01_35 100000000, check_f49e4e0b1b01_35 100000001) =
    (false, true, true, false) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文
第三十七条　违反本条例规定，在龙虎山和龟峰风景名胜区内从事禁止范围以外的建设活动，未经龙虎山管委会或者龟峰管委会审核的，由龙虎山管委会或者龟峰管委会责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f49e4e0b1b01_37 := inBand 2000000 5000000
theorem rule_f49e4e0b1b01_37 (fen : Nat) :
    check_f49e4e0b1b01_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f49e4e0b1b01_37 1999999, check_f49e4e0b1b01_37 2000000, check_f49e4e0b1b01_37 5000000, check_f49e4e0b1b01_37 5000001) =
    (false, true, true, false) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文
第三十八条　违反本条例规定，未经龙虎山管委会或者龟峰管委会审核，在龙虎山和龟峰风景名胜区进行本条例第十九条所列活动的，由龙虎山管委会或者龟峰管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f49e4e0b1b01_38 := inBand 5000000 10000000
theorem rule_f49e4e0b1b01_38 (fen : Nat) :
    check_f49e4e0b1b01_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f49e4e0b1b01_38 4999999, check_f49e4e0b1b01_38 5000000, check_f49e4e0b1b01_38 10000000, check_f49e4e0b1b01_38 10000001) =
    (false, true, true, false) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文
第三十九条　违反本条例规定，施工单位在施工过程中，对周围景物、水体、林草植被、野生动物资源和地形地貌造成破坏的，由龙虎山管委会或者龟峰管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由龙虎山管委会或者龟峰管委会责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f49e4e0b1b01_39 := inBand 2000000 10000000
theorem rule_f49e4e0b1b01_39 (fen : Nat) :
    check_f49e4e0b1b01_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f49e4e0b1b01_39 1999999, check_f49e4e0b1b01_39 2000000, check_f49e4e0b1b01_39 10000000, check_f49e4e0b1b01_39 10000001) =
    (false, true, true, false) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文
第四十条　违反本条例规定，在龙虎山风景名胜区泸溪河水域进行围、填、堵、塞干流或者改变河道等活动的，由龙虎山管委会责令停止违法行为，限期恢复原状或者采取其他补救措施，并处五万元以上十万元以下罚款。在龙虎山风景名胜区泸溪河水域使用燃油机动船从事经营活动的，由龙虎山管委会责令停止违法行为，限期恢复原状或者采取其他补救措施，并处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f49e4e0b1b01_40 := inBand 5000000 10000000
theorem rule_f49e4e0b1b01_40 (fen : Nat) :
    check_f49e4e0b1b01_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f49e4e0b1b01_40 4999999, check_f49e4e0b1b01_40 5000000, check_f49e4e0b1b01_40 10000000, check_f49e4e0b1b01_40 10000001) =
    (false, true, true, false) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第二十四条　湖体核心保护区内禁止下列行为：
（一）围湖造地、围湖养殖；
（二）非法围（开）垦、填埋湿地，烧荒，采矿，排放湿地水资源，或者修建阻水、排水设施；
（三）向鄱阳湖水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在鄱阳湖最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物；
（四）破坏鱼类等水生动物洄游通道，采用炸鱼、电鱼、毒鱼、耙网、定置网、机动底拖网等破坏渔业资源的方式和渔具捕捞鱼类、螺蚌及其他水生动物和底栖动物，或者在禁渔区、禁渔期内进行捕捞；
（五）投放无机肥、有机肥和生物复合肥进行水产养殖；
（六）采用天网、投毒、强光、仿声等方式非法猎捕以及非法出售、收购、运输、携带候鸟及其他受保护的野生动物；
（七）种植有碍湿地保护或者阻碍行洪的林木和高秆作物。
禁止行为 · 「湖体核心保护区内禁止下列行为：」
-/
def check_ec50cc93b5b7_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ec50cc93b5b7_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ec50cc93b5b7_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ec50cc93b5b7_24, and_assoc]
example : (check_ec50cc93b5b7_24 false false false false false false false, check_ec50cc93b5b7_24 false false false false false false true, check_ec50cc93b5b7_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第五十一条　违反本条例第二十四条规定，有下列行为之一的，由相关主管部门依法处罚：
（一）围湖造地的，由县级以上人民政府水行政主管部门依照职权责令其停止违法行为，限期恢复原状，处二万元以上五万元以下的罚款。
（二）擅自围（开）垦、填埋湿地的，由县级以上人民政府湿地保护有关部门责令其停止违法行为，限期恢复原状，处每平方米二十元以上五十元以下的罚款；拒不恢复的，由县级以上人民政府湿地保护有关部门代为恢复，所需费用由违法者承担。擅自排放湿地水资源或者修建阻水、排水设施的，由县级以上人民政府水行政主管部门或者湿地保护有关部门依照职权责令其停止违法行为，限期恢复原状，处三千元以上一万元以下的罚款；造成严重后果的，处二万元以上十万元以下的罚款；拒不恢复的，由县级以上人民政府水行政主管部门或者湿地保护有关部门代为恢复，所需费用由违法者承担。
（三）向鄱阳湖水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在鄱阳湖最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物的，由县级以上生态环境主管部门责令停止违法行为，限期采取治理措施、消除污染，处五万元以上二十万元以下的罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
（四）采用炸鱼、电鱼、毒鱼、耙网、定置网、机动底拖网等破坏渔业资源的方式和渔具捕捞鱼类、螺蚌及其他水生动物和底栖动物，或者在禁渔区、禁渔期内进行捕捞的，由县级以上人民政府农业农村主管部门没收渔获物和违法所得，处一万元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
（五）向禁止投放区投放无机肥、有机肥和生物复合肥进行水产养殖的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上五万元以下的罚款。
（六）采用天网、投毒、强光、仿声等方式非法猎捕以及非法出售、收购、运输、携带候鸟及其他受保护的野生动物的，依照有关野生动物保护法律、行政法规的规定予以处罚。
（七）种植阻碍行洪的林木和高秆作物的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处三万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_ec50cc93b5b7_51 := inBand 2000000 5000000
theorem rule_ec50cc93b5b7_51 (fen : Nat) :
    check_ec50cc93b5b7_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ec50cc93b5b7_51 1999999, check_ec50cc93b5b7_51 2000000, check_ec50cc93b5b7_51 5000000, check_ec50cc93b5b7_51 5000001) =
    (false, true, true, false) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第五十二条　违反本条例第二十八条规定使用高毒、高残留化学农药的，根据所造成的危害后果，由县级以上人民政府农业农村主管部门给予警告，对单位处一万元以上三万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_ec50cc93b5b7_52 := inBand 1000000 3000000
theorem rule_ec50cc93b5b7_52 (fen : Nat) :
    check_ec50cc93b5b7_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ec50cc93b5b7_52 999999, check_ec50cc93b5b7_52 1000000, check_ec50cc93b5b7_52 3000000, check_ec50cc93b5b7_52 3000001) =
    (false, true, true, false) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第五十三条　违反本条例第四十一条规定，重点排污单位未按规定安装或者闲置在线监测监控装置的，由县级以上生态环境主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款；擅自拆除、改变、损毁在线监测监控装置的，处五万元以上十万元以下的罚款；在线监测监控装置系统发生故障未在规定时间内报告的，处五千元以上二万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_ec50cc93b5b7_53 := inBand 1000000 10000000
theorem rule_ec50cc93b5b7_53 (fen : Nat) :
    check_ec50cc93b5b7_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ec50cc93b5b7_53 999999, check_ec50cc93b5b7_53 1000000, check_ec50cc93b5b7_53 10000000, check_ec50cc93b5b7_53 10000001) =
    (false, true, true, false) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第五十四条　违反本条例第四十七条规定向水体直接排放畜禽粪便、沼液、沼渣等废弃物的，由县级以上生态环境主管部门责令停止违法行为，限期采取治理措施、消除污染；逾期不采取治理措施的，县级以上生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担，并处五万元以上二十万元以下的罚款；向其他环境排放畜禽粪便、沼液、沼渣等废弃物的，由县级以上生态环境主管部门责令停止违法行为，限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_ec50cc93b5b7_54 := inBand 5000000 20000000
theorem rule_ec50cc93b5b7_54 (fen : Nat) :
    check_ec50cc93b5b7_54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ec50cc93b5b7_54 4999999, check_ec50cc93b5b7_54 5000000, check_ec50cc93b5b7_54 20000000, check_ec50cc93b5b7_54 20000001) =
    (false, true, true, false) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第五十五条　行政机关及工作人员有下列行为之一的，由各级人民政府及有关部门予以问责，依法予以处分：
（一）对环境影响评价文件未经生态环境主管部门审查或者审查后未予批准的建设项目批准建设的；
（二）在禁止勘查、开采规划区内新设固体矿产探矿权、采矿权的；
（三）在鄱阳湖生态经济区生态环境保护工作中，玩忽职守、徇私舞弊、滥用职权等不依法履行职责的。
任一情形 · 「行政机关及工作人员有下列行为之一的，由各级人民政府及有关部门予以问责，依法予以处分：」
-/
def check_ec50cc93b5b7_55 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ec50cc93b5b7_55 (x1 x2 x3 : Bool) :
    check_ec50cc93b5b7_55 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ec50cc93b5b7_55, and_assoc]
example : (check_ec50cc93b5b7_55 false false false, check_ec50cc93b5b7_55 false false true, check_ec50cc93b5b7_55 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
