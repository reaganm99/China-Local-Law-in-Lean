import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十八条（节选）　行为人有下列行为之一的，由公安机关交通管理部门处二千元罚款，可以并处十五日以下拘留:（一）违反交通管制的规定强行通行，不听劝阻的;（二）非法拦截、扣留机动车，不听劝阻，造成交通严重阻塞或者较大财产损失的。
按共同前提逐项核对前两项归属
-/
def check_4729a5747ba5_88 : Rule :=
  ⟨"行为人有下列行为之一的，由公安机关交通管理部门处二千元罚款，可以并处十五日以下拘留", .member, "违反交通管制的规定强行通行，不听劝阻的", "非法拦截、扣留机动车，不听劝阻，造成交通严重阻塞或者较大财产损失的"⟩
theorem rule_4729a5747ba5_88 (e : Evidence) (i : Position) :
    review check_4729a5747ba5_88 e i = .listed ↔
    e.applies check_4729a5747ba5_88 i (words check_4729a5747ba5_88 i) = .yes ∧
    e.fact check_4729a5747ba5_88 i (words check_4729a5747ba5_88 i) = .yes :=
  positive_iff check_4729a5747ba5_88 e i
example : tests check_4729a5747ba5_88 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十一条（节选）　地下文物保护实行责任人制度：（一）依托地下文物建立的博物馆、纪念馆、文物保管所以及其他公共活动场所，管理单位为保护责任人；（二）尚未设立专门管理单位的，由县（市、区）人民政府指定保护责任人；
按共同前提逐项核对前两项归属
-/
def check_b8ccdbd0218a_31 : Rule :=
  ⟨"地下文物保护实行责任人制度", .member, "依托地下文物建立的博物馆、纪念馆、文物保管所以及其他公共活动场所，管理单位为保护责任人", "尚未设立专门管理单位的，由县（市、区）人民政府指定保护责任人"⟩
theorem rule_b8ccdbd0218a_31 (e : Evidence) (i : Position) :
    review check_b8ccdbd0218a_31 e i = .listed ↔
    e.applies check_b8ccdbd0218a_31 i (words check_b8ccdbd0218a_31 i) = .yes ∧
    e.fact check_b8ccdbd0218a_31 i (words check_b8ccdbd0218a_31 i) = .yes :=
  positive_iff check_b8ccdbd0218a_31 e i
example : tests check_b8ccdbd0218a_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第七条（节选）　气象台站探测环境的基本保护范围是:（一）地面气象探测场四周的障碍物、工程设施及污染源与探测场边缘的距离:孤立障碍物为该障碍物高度的3倍以远，成排障碍物为该障碍物高度的10倍以远，高秆作物为10米以远，水库等较大水体（最高水位线）为100米以远，铁路路基为200米以远，公路路基为30米以远，对探测环境有害的污染源为500米以远;（二）高空气象探测场半径50米范围内不得有架空电线、高大建筑和树木等障碍物，四周障碍物的仰角不得超过5度，附近不得有影响探空讯号的干扰源;
按共同前提逐项核对前两项归属
-/
def check_01531b6967f5_7 : Rule :=
  ⟨"气象台站探测环境的基本保护范围是", .member, "地面气象探测场四周的障碍物、工程设施及污染源与探测场边缘的距离:孤立障碍物为该障碍物高度的3倍以远，成排障碍物为该障碍物高度的10倍以远，高秆作物为10米以远，水库等较大水体（最高水位线）为100米以远，铁路路基为200米以远，公路路基为30米以远，对探测环境有害的污染源为500米以远", "高空气象探测场半径50米范围内不得有架空电线、高大建筑和树木等障碍物，四周障碍物的仰角不得超过5度，附近不得有影响探空讯号的干扰源"⟩
theorem rule_01531b6967f5_7 (e : Evidence) (i : Position) :
    review check_01531b6967f5_7 e i = .listed ↔
    e.applies check_01531b6967f5_7 i (words check_01531b6967f5_7 i) = .yes ∧
    e.fact check_01531b6967f5_7 i (words check_01531b6967f5_7 i) = .yes :=
  positive_iff check_01531b6967f5_7 e i
example : tests check_01531b6967f5_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第二十二条（节选）　违反本条例规定，有下列行为之一的，由有关行政主管部门依照法律、行政法规的规定予以处罚：（一）在重点保护区范围内从事游艇旅游、游泳、垂钓等可能污染水体的活动的;（二）在重点保护区范围内装载有毒化学品、工业废弃物的车辆穿越河床造成水体污染的;
按共同前提逐项核对前两项归属
-/
def check_e47aae4d68ce_22 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由有关行政主管部门依照法律、行政法规的规定予以处罚", .member, "在重点保护区范围内从事游艇旅游、游泳、垂钓等可能污染水体的活动的", "在重点保护区范围内装载有毒化学品、工业废弃物的车辆穿越河床造成水体污染的"⟩
theorem rule_e47aae4d68ce_22 (e : Evidence) (i : Position) :
    review check_e47aae4d68ce_22 e i = .listed ↔
    e.applies check_e47aae4d68ce_22 i (words check_e47aae4d68ce_22 i) = .yes ∧
    e.fact check_e47aae4d68ce_22 i (words check_e47aae4d68ce_22 i) = .yes :=
  positive_iff check_e47aae4d68ce_22 e i
example : tests check_e47aae4d68ce_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第七十三条（节选）　本条例所称共有部分，是指：（一）建筑区划内建筑物的共用部位、共用设施设备，包括建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、门厅、大堂等公共通行部分，电梯、消防、公共照明等附属设施、设备，避难层、设备层或者设备间等结构部分；（二）建筑区划内的道路，但是属于城镇公共道路的除外；建筑区划内的绿地，但是属于城镇公共绿地或者明示属于个人的除外；建筑区划内的其他公共场所（地）、公用设施和物业服务用房；
按共同前提逐项核对前两项归属
-/
def check_17b1f4937134_73 : Rule :=
  ⟨"本条例所称共有部分，是指", .member, "建筑区划内建筑物的共用部位、共用设施设备，包括建筑物的基础、承重结构、外墙、屋顶等基本结构部分，通道、楼梯、门厅、大堂等公共通行部分，电梯、消防、公共照明等附属设施、设备，避难层、设备层或者设备间等结构部分", "建筑区划内的道路，但是属于城镇公共道路的除外；建筑区划内的绿地，但是属于城镇公共绿地或者明示属于个人的除外；建筑区划内的其他公共场所（地）、公用设施和物业服务用房"⟩
theorem rule_17b1f4937134_73 (e : Evidence) (i : Position) :
    review check_17b1f4937134_73 e i = .listed ↔
    e.applies check_17b1f4937134_73 i (words check_17b1f4937134_73 i) = .yes ∧
    e.fact check_17b1f4937134_73 i (words check_17b1f4937134_73 i) = .yes :=
  positive_iff check_17b1f4937134_73 e i
example : tests check_17b1f4937134_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十九条（节选）　违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处警告或者二十元罚款：（一）未按规定佩戴乘员头盔；（二）进入城市快速路、高架桥、未设置非机动车道物理隔离的隧道行驶；
按共同前提逐项核对前两项归属
-/
def check_dadaa28b07cc_39 : Rule :=
  ⟨"违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处警告或者二十元罚款", .member, "未按规定佩戴乘员头盔", "进入城市快速路、高架桥、未设置非机动车道物理隔离的隧道行驶"⟩
theorem rule_dadaa28b07cc_39 (e : Evidence) (i : Position) :
    review check_dadaa28b07cc_39 e i = .listed ↔
    e.applies check_dadaa28b07cc_39 i (words check_dadaa28b07cc_39 i) = .yes ∧
    e.fact check_dadaa28b07cc_39 i (words check_dadaa28b07cc_39 i) = .yes :=
  positive_iff check_dadaa28b07cc_39 e i
example : tests check_dadaa28b07cc_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十六条（节选）　驾驶人员有吸毒行为记录的，不得驾驶下列交通工具：（一）铁路机车车辆；（二）校车；
按共同前提逐项核对前两项归属
-/
def check_71629d58bdc4_26 : Rule :=
  ⟨"驾驶人员有吸毒行为记录的，不得驾驶下列交通工具", .member, "铁路机车车辆", "校车"⟩
theorem rule_71629d58bdc4_26 (e : Evidence) (i : Position) :
    review check_71629d58bdc4_26 e i = .listed ↔
    e.applies check_71629d58bdc4_26 i (words check_71629d58bdc4_26 i) = .yes ∧
    e.fact check_71629d58bdc4_26 i (words check_71629d58bdc4_26 i) = .yes :=
  positive_iff check_71629d58bdc4_26 e i
example : tests check_71629d58bdc4_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十七条（节选）　从事下列岗位工作的人员有吸毒行为的，所在单位应当予以调离，并向所在地公安机关报告：（一）火车、城市轨道交通、航空器等信号、指挥岗位；（二）电力、燃气、供热、矿山、金属冶炼、建筑、石油、化工等行业中对公共安全负有重大责任的岗位；
按共同前提逐项核对前两项归属
-/
def check_71629d58bdc4_27 : Rule :=
  ⟨"从事下列岗位工作的人员有吸毒行为的，所在单位应当予以调离，并向所在地公安机关报告", .member, "火车、城市轨道交通、航空器等信号、指挥岗位", "电力、燃气、供热、矿山、金属冶炼、建筑、石油、化工等行业中对公共安全负有重大责任的岗位"⟩
theorem rule_71629d58bdc4_27 (e : Evidence) (i : Position) :
    review check_71629d58bdc4_27 e i = .listed ↔
    e.applies check_71629d58bdc4_27 i (words check_71629d58bdc4_27 i) = .yes ∧
    e.fact check_71629d58bdc4_27 i (words check_71629d58bdc4_27 i) = .yes :=
  positive_iff check_71629d58bdc4_27 e i
example : tests check_71629d58bdc4_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
