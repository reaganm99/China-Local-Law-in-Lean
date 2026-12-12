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

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十六条　无从业资格证或者安排无证人员从事出租汽车客运驾驶活动的，由城市交通运输主管部门责令改正，对驾驶人员处五百元以上一千元以下的罚款，对经营者处二千元以上五千元以下的罚款；造成重大以上交通责任事故的，吊销许可。
无出租汽车服务监督卡或者安排无服务监督卡人员从事经营活动的，依照前款规定处罚。
出租汽车客运驾驶员未随车携带服务监督卡的，由城市交通运输主管部门给予警告，并处二十元以上二百元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_4f7b9d5e80c3_66 := inBand 50000 100000
theorem rule_4f7b9d5e80c3_66 (fen : Nat) :
    check_4f7b9d5e80c3_66 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_4f7b9d5e80c3_66 49999, check_4f7b9d5e80c3_66 50000, check_4f7b9d5e80c3_66 100000, check_4f7b9d5e80c3_66 100001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十七条　出租汽车驾驶员有下列行为之一的，由城市交通运输主管部门责令改正，处以二百元以上五百元以下罚款；情节严重的，处以五百元以上二千元以下罚款；情节特别严重的，可以吊销从业资格证：
（一）未经乘客同意搭载他人乘车、启用待租标志后拒载、主动揽客或者甩客的；
（二）未按照乘客要求或者合理的路线行驶，故意绕行的；
（三）以欺骗、威胁等方式向乘客高额收取费用的；
（四）在运营服务中有其他侵害乘客合法权益行为的。
出租汽车驾驶员利用出租汽车从事违法犯罪活动被依法处理的，城市交通运输主管部门可以吊销其从业资格证。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4f7b9d5e80c3_67 := inBand 20000 50000
theorem rule_4f7b9d5e80c3_67 (fen : Nat) :
    check_4f7b9d5e80c3_67 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4f7b9d5e80c3_67 19999, check_4f7b9d5e80c3_67 20000, check_4f7b9d5e80c3_67 50000, check_4f7b9d5e80c3_67 50001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十九条　未按照规定安装、使用合格计价器的，未使用出租汽车专用发票的，由城市交通运输主管部门责令改正，对驾驶员处以二百元以上五百元以下罚款；对经营者处以一千元以上三千元以下罚款。
擅自改动计价器或者拆卸计价器铅封的，对相关责任人处以二千元以上五千元以下罚款；情节严重的，可以并处吊销许可。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4f7b9d5e80c3_69 := inBand 20000 50000
theorem rule_4f7b9d5e80c3_69 (fen : Nat) :
    check_4f7b9d5e80c3_69 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4f7b9d5e80c3_69 19999, check_4f7b9d5e80c3_69 20000, check_4f7b9d5e80c3_69 50000, check_4f7b9d5e80c3_69 50001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第三十五条　禁止下列影响环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等；
（三）乱倒垃圾、污水、粪便，乱弃动物尸体；
（四）在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（五）抛撒、焚烧冥纸、冥币；
（六）法律法规规定的其他影响环境卫生的行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_fc175734a1ee_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fc175734a1ee_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fc175734a1ee_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fc175734a1ee_35, and_assoc]
example : (check_fc175734a1ee_35 false false false false false false, check_fc175734a1ee_35 false false false false false true, check_fc175734a1ee_35 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十一条　违反本条例第十五条规定，责任区的责任人未履行清扫保洁责任的，由城市市容和环境卫生主管部门予以警告、责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_fc175734a1ee_61 := inBand 20000 100000
theorem rule_fc175734a1ee_61 (fen : Nat) :
    check_fc175734a1ee_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_fc175734a1ee_61 19999, check_fc175734a1ee_61 20000, check_fc175734a1ee_61 100000, check_fc175734a1ee_61 100001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十二条　违反本条例第十九条规定，未经批准，擅自在街道两侧和公共场地搭建建筑物、构筑物或者其他设施影响市容的，由城市市容和环境卫生主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，对个人处一千元以上三千元以下罚款，对单位处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_fc175734a1ee_62 := inBand 100000 300000
theorem rule_fc175734a1ee_62 (fen : Nat) :
    check_fc175734a1ee_62 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_fc175734a1ee_62 99999, check_fc175734a1ee_62 100000, check_fc175734a1ee_62 300000, check_fc175734a1ee_62 300001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十四条　违反本条例第二十三条第一款规定，未经批准在城市建筑物、构筑物和其他设施上悬挂、张贴宣传品，利用条幅、旗帜、充气装置、实物造型等载体设置宣传品的，由城市市容和环境卫生主管部门责令限期改正、予以警告；逾期不改正的，处二百元以上二千元以下罚款；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_fc175734a1ee_64 := inBand 20000 200000
theorem rule_fc175734a1ee_64 (fen : Nat) :
    check_fc175734a1ee_64 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fc175734a1ee_64 19999, check_fc175734a1ee_64 20000, check_fc175734a1ee_64 200000, check_fc175734a1ee_64 200001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十五条　违反本条例第二十三条第三款规定，采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传的，由城市市容和环境卫生主管部门责令清除，对行为人处一千元以上五千元以下罚款；对组织者处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款。
在违法刻画、喷涂、胶贴的广告中标明其通信工具号码的，由城市市容和环境卫生主管部门通知违法行为人到指定地点接受处理，并通知电信部门暂停该通信工具号码的使用，有关电信部门应当在接到通知后予以暂停使用。违法行为人接受处理的，城市市容和环境卫生主管部门应当及时通知有关电信部门予以恢复使用。暂停及重新开通号码等所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fc175734a1ee_65 := inBand 100000 500000
theorem rule_fc175734a1ee_65 (fen : Nat) :
    check_fc175734a1ee_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fc175734a1ee_65 99999, check_fc175734a1ee_65 100000, check_fc175734a1ee_65 500000, check_fc175734a1ee_65 500001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十六条　违反本条例第二十四条第一款规定，设置牌匾、商幌、画廊、标语牌、指示牌等不符合规划或者当地城市市容和环境卫生主管部门的规定的，由城市市容和环境卫生主管部门责令停止违法行为，限期清理或者采取其他补救措施。
违反第二款规定，未经城市市容和环境卫生主管部门同意，设置大型户外广告牌影响市容的，由城市市容和环境卫生主管部门责令停止违法行为，限期清理或者采取其他补救措施，并处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_fc175734a1ee_66 := inBand 100000 500000
theorem rule_fc175734a1ee_66 (fen : Nat) :
    check_fc175734a1ee_66 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_fc175734a1ee_66 99999, check_fc175734a1ee_66 100000, check_fc175734a1ee_66 500000, check_fc175734a1ee_66 500001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十八条　违反本条例第二十八条第一款规定，建筑工程、拆迁工程、市政工程等施工现场未作封闭围挡和警示标志不符合规范要求的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_fc175734a1ee_68 := inBand 200000 1000000
theorem rule_fc175734a1ee_68 (fen : Nat) :
    check_fc175734a1ee_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fc175734a1ee_68 199999, check_fc175734a1ee_68 200000, check_fc175734a1ee_68 1000000, check_fc175734a1ee_68 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第六十九条　违反本条例第二十九条第一款规定，未经批准从事城市生活垃圾经营性清扫、收集、运输服务和处理，未经批准处置和运输城市建筑垃圾的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
违反第二款规定，涂改、倒卖、出租、出借或者以其他形式非法转让涉及城市市容和环境卫生管理的许可文件的，由城市市容和环境卫生主管部门予以警告、责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_fc175734a1ee_69 := inBand 1000000 3000000
theorem rule_fc175734a1ee_69 (fen : Nat) :
    check_fc175734a1ee_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fc175734a1ee_69 999999, check_fc175734a1ee_69 1000000, check_fc175734a1ee_69 3000000, check_fc175734a1ee_69 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十条　违反本条例第三十五条规定的，由城市市容和环境卫生主管部门责令改正；拒不改正的，按照以下规定处以罚款：
（一）随地吐痰、便溺，乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等的，处二十元以上一百元以下罚款；
（二）乱倒垃圾、污水、粪便，抛撒、焚烧冥纸、冥币的，处一百元以上五百元以下罚款；
（三）在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物的，处二百元以上五百元以下罚款。其他有关环境保护的法律、行政法规另有规定的，从其规定。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_fc175734a1ee_70 := inBand 2000 10000
theorem rule_fc175734a1ee_70 (fen : Nat) :
    check_fc175734a1ee_70 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_fc175734a1ee_70 1999, check_fc175734a1ee_70 2000, check_fc175734a1ee_70 10000, check_fc175734a1ee_70 10001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十一条　违反本条例第三十七条规定，车辆清洗维修、废品收购的经营者造成污水外流或者废弃物向外散落的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_fc175734a1ee_71 := inBand 20000 200000
theorem rule_fc175734a1ee_71 (fen : Nat) :
    check_fc175734a1ee_71 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_fc175734a1ee_71 19999, check_fc175734a1ee_71 20000, check_fc175734a1ee_71 200000, check_fc175734a1ee_71 200001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十二条　违反本条例第三十八条规定，除因教学、科研以及其他特殊需要以外饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜影响市容和环境卫生的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，可以没收饲养的家禽家畜，并可处五十元以上五百元以下罚款。未及时清除宠物粪便的，由城市市容和环境卫生主管部门责令改正；拒不改正的，处一百元以上二百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_fc175734a1ee_72 := inBand 5000 50000
theorem rule_fc175734a1ee_72 (fen : Nat) :
    check_fc175734a1ee_72 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_fc175734a1ee_72 4999, check_fc175734a1ee_72 5000, check_fc175734a1ee_72 50000, check_fc175734a1ee_72 50001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十三条　违反本条例第四十七条规定，随意倾倒、抛撒或者堆放建筑垃圾的，由城市市容和环境卫生主管部门责令改正，没收违法所得，对个人处五十元以上二百元以下罚款，对工程施工单位处十万元以上一百万元以下罚款，对其他单位处五千元以上三万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_fc175734a1ee_73 := inBand 5000 20000
theorem rule_fc175734a1ee_73 (fen : Nat) :
    check_fc175734a1ee_73 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_fc175734a1ee_73 4999, check_fc175734a1ee_73 5000, check_fc175734a1ee_73 20000, check_fc175734a1ee_73 20001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十五条　违反本条例第五十一条第一款规定，运输流体、散装物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由城市市容和环境卫生主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上路行使。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_fc175734a1ee_75 := inBand 200000 2000000
theorem rule_fc175734a1ee_75 (fen : Nat) :
    check_fc175734a1ee_75 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fc175734a1ee_75 199999, check_fc175734a1ee_75 200000, check_fc175734a1ee_75 2000000, check_fc175734a1ee_75 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十六条　违反本条例第五十三条第二款规定，擅自拆除一般环境卫生设施的，由城市市容和环境卫生主管部门责令限期改正、恢复原状；逾期不改正的，处五百元以上一千元以下罚款；单位擅自拆除生活垃圾处理设施的，处十万元以上一百万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_fc175734a1ee_76 := inBand 50000 100000
theorem rule_fc175734a1ee_76 (fen : Nat) :
    check_fc175734a1ee_76 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_fc175734a1ee_76 49999, check_fc175734a1ee_76 50000, check_fc175734a1ee_76 100000, check_fc175734a1ee_76 100001) =
    (false, true, true, false) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第九条　新建的房屋，权利人应当自交付使用之日起90日内申请房屋所有权初始登记，并提交下列文件:
（一）申请书；
（二）土地使用权证；
（三）建设用地规划许可证；
（四）建设项目批准文件；
（五）建设工程规划许可证；
（六）施工许可证；
（七）房屋竣工验收资料。
房产行政主管部门经审核，对符合规定的，应当自受理之日起30日内予以初始登记，并颁发房屋权属证书。
日数余量 · 「自交付使用之日起90日内」
-/
def check_3c433f1e91c9_9 := remaining .day 90
theorem rule_3c433f1e91c9_9 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_3c433f1e91c9_9 .day 89, check_3c433f1e91c9_9 .day 90, check_3c433f1e91c9_9 .day 91, check_3c433f1e91c9_9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十条　经初始登记的房屋有下列情形之一的，权利人应当自有关合同或协议签订之日，或有关司法文书生效之日起30日内申请转移登记:
（一）买卖；
（二）交换；
（三）赠与或遗赠；
（四）继承；
（五）分割；
（六）合并；
（七）划拨；
（八）人民法院判决产权转移；
（九）仲裁机构裁决产权转移；
（十）法律、法规规定的其他情形。
申请转移登记，权利人应当提交下列文件和证件:
（一）申请书；
（二）身份证明或法人资格证明；
（三）房屋权属证书；
（四）完税证明；
（五）有关的合同、协议、证明文件、行政决定书和其他司法文书。
日数余量 · 「30日内」
-/
def check_3c433f1e91c9_10 := remaining .day 30
theorem rule_3c433f1e91c9_10 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_10 .day 29, check_3c433f1e91c9_10 .day 30, check_3c433f1e91c9_10 .day 31, check_3c433f1e91c9_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十一条　经初始登记的房屋有下列情形之一的，权利人应当自事实发生之日起30日内申请变更登记:
（一）房屋用途发生变化的；
（二）房屋权利人姓名或名称发生变化的；
（三）房屋座落的地址名称或房屋名称发生变化的；
（四）房屋改建、扩建的；
（五）法律、法规规定的其他情形。
权利人申请房屋变更登记，应当提交下列文件和证件:
（一）申请书；
（二）身份证明或法人资格证明；
（三）房屋权属证书；
（四）与变更事实相关的证明文件或政府主管部门的批准文件、行政决定书等。
日数余量 · 「自事实发生之日起30日内」
-/
def check_3c433f1e91c9_11 := remaining .day 30
theorem rule_3c433f1e91c9_11 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_11 .day 29, check_3c433f1e91c9_11 .day 30, check_3c433f1e91c9_11 .day 31, check_3c433f1e91c9_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十三条　已经登记发证的房屋可以依法设定抵押权、典权等他项权利。房屋设定他项权利的，当事人应当从合同签订之日起30日内申请他项权利登记，并提交下列文件和证件:
（一）申请书；
（二）土地使用权证；
（三）房屋权属证书；
（四）身份证明或法人资格证明；
（五）主合同和他项权利合同及相关证明文件。
房产行政主管部门对他项权利登记申请文件进行审核，对符合规定的，应当自受理之日起30日内予以登记，并颁发房屋他项权利证。
他项权利自登记之日起生效。
日数余量 · 「自受理之日起30日内」
-/
def check_3c433f1e91c9_13 := remaining .day 30
theorem rule_3c433f1e91c9_13 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_13 .day 29, check_3c433f1e91c9_13 .day 30, check_3c433f1e91c9_13 .day 31, check_3c433f1e91c9_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十四条　因房屋灭失、土地使用年限届满、他项权利终止等，权利人应当自事实发生之日起30日内申请注销登记。
申请注销登记，权利人应当提交原房屋权属证书，相关的合同、协议、证明等文件。
日数余量 · 「自事实发生之日起30日内」
-/
def check_3c433f1e91c9_14 := remaining .day 30
theorem rule_3c433f1e91c9_14 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_14 .day 29, check_3c433f1e91c9_14 .day 30, check_3c433f1e91c9_14 .day 31, check_3c433f1e91c9_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十五条　凡有下列情形之一的，由房产行政主管部门决定注销全部或部分登记事项:
（一）权利人在申请登记时隐瞒真实情况或伪造有关文件、证件，用非法手段获取登记的；
（二）依法应当注销登记的其他情形。
注销登记的决定应当自决定之日起30日内书面通知当事人，限期缴回房屋权属证书。当事人未在规定期限内缴回房屋权属证书的，房产行政主管部门可通过本地主要报纸公告该房屋权属证书作废。
因房产行政主管部门工作人员过错致使核准登记不当的，应当予以纠正，如实登记。给权利人造成损失的，应负赔偿责任。
日数余量 · 「自决定之日起30日内」
-/
def check_3c433f1e91c9_15 := remaining .day 30
theorem rule_3c433f1e91c9_15 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_15 .day 29, check_3c433f1e91c9_15 .day 30, check_3c433f1e91c9_15 .day 31, check_3c433f1e91c9_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十六条　有下列情形之一的，房产行政主管部门应当自受理之日起30日内作出不予登记的决定，并且通知申请人:
（一）房屋产权有纠纷尚未解决的；
（二）不能提供有效的房屋权属证明的；
（三）法律、法规规定的其他情形。
日数余量 · 「自受理之日起30日内」
-/
def check_3c433f1e91c9_16 := remaining .day 30
theorem rule_3c433f1e91c9_16 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_16 .day 29, check_3c433f1e91c9_16 .day 30, check_3c433f1e91c9_16 .day 31, check_3c433f1e91c9_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第二十四条　房屋租赁当事人应当在租赁合同签订之日起30日内，到房屋所在地市、县人民政府房产行政主管部门办理登记备案手续。
日数余量 · 「30日内」
-/
def check_3c433f1e91c9_24 := remaining .day 30
theorem rule_3c433f1e91c9_24 (used : Nat) :
    (∃ r : Int, check_3c433f1e91c9_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c433f1e91c9_24 .day 29, check_3c433f1e91c9_24 .day 30, check_3c433f1e91c9_24 .day 31, check_3c433f1e91c9_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文
第四十四条　有下列行为之一的，由县级以上人民政府生态环境主管部门责令停止违法行为，处以十万元以上二十万元以下的罚款，情节严重的处以二十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在城镇饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在城镇饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在城镇饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_38d11e89674b_44 := inBand 10000000 20000000
theorem rule_38d11e89674b_44 (fen : Nat) :
    check_38d11e89674b_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_38d11e89674b_44 9999999, check_38d11e89674b_44 10000000, check_38d11e89674b_44 20000000, check_38d11e89674b_44 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文
第四十五条　在城镇饮用水水源一级保护区内从事网箱养殖、家畜家禽养殖或者组织进行旅游、游泳、垂钓、放牧、开矿、采砂或者其他可能污染饮用水水体活动的，由县级以上人民政府生态环境主管部门责令停止违法行为，处以二万元以上十万元以下罚款。个人在城镇饮用水水源一级保护区内游泳、垂钓、放牧或者从事其他可能污染饮用水水体活动的，由县级以上人民政府生态环境主管部门责令停止违法行为，并处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_38d11e89674b_45 := inBand 2000000 10000000
theorem rule_38d11e89674b_45 (fen : Nat) :
    check_38d11e89674b_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_38d11e89674b_45 1999999, check_38d11e89674b_45 2000000, check_38d11e89674b_45 10000000, check_38d11e89674b_45 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文
第四十七条　各级人民政府和有关部门有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定审批、核准建设项目的；
（二）未按照规定开展饮用水水源巡查、水质监测和综合评估的；
（三）未按照规定处置饮用水水源污染事故，造成严重后果的；
（四）未及时上报水污染事故的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和有关部门有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_38d11e89674b_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_38d11e89674b_47 (x1 x2 x3 x4 x5 : Bool) :
    check_38d11e89674b_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_38d11e89674b_47, and_assoc]
example : (check_38d11e89674b_47 false false false false false, check_38d11e89674b_47 false false false false true, check_38d11e89674b_47 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文
第五十八条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_7e9aa5386f95_58 := reached 20200701
theorem rule_7e9aa5386f95_58 (d : Nat) (h : check_7e9aa5386f95_58 d) (later : Nat) (le : d ≤ later) :
    check_7e9aa5386f95_58 later := reached_later h le
example : ¬ check_7e9aa5386f95_58 20200630 ∧ check_7e9aa5386f95_58 20200701 := by
  unfold check_7e9aa5386f95_58 reached
  decide

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文
第六十三条　省人民政府按照国家要求，推动依法设立数据交易场所；完善和规范数据流通规则，构建促进使用和流通、场内和场外相结合的交易制度体系；统筹引导符合条件的市场主体在依法设立的数据交易场所开展数据交易。
数据交易活动应当遵循自愿、平等、公平和诚实信用原则，遵守法律法规和商业道德，履行数据安全保护、个人信息保护、知识产权保护等义务。有下列情形之一的，不得交易：
（一）危害国家安全、公共利益，侵害个人隐私的；
（二）未经合法权利人授权同意的；
（三）法律法规规定禁止交易的其他情形。
任一情形 · 「有下列情形之一的，不得交易：」
-/
def check_d64efb7df639_63 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d64efb7df639_63 (x1 x2 x3 : Bool) :
    check_d64efb7df639_63 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d64efb7df639_63, and_assoc]
example : (check_d64efb7df639_63 false false false, check_d64efb7df639_63 false false true, check_d64efb7df639_63 true false false) =
    (false, true, true) := by decide

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文
第九十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_d64efb7df639_96 := reached 20240101
theorem rule_d64efb7df639_96 (d : Nat) (h : check_d64efb7df639_96 d) (later : Nat) (le : d ≤ later) :
    check_d64efb7df639_96 later := reached_later h le
example : ¬ check_d64efb7df639_96 20231231 ∧ check_d64efb7df639_96 20240101 := by
  unfold check_d64efb7df639_96 reached
  decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第四十七条　违反本条例第九条规定，重点排污单位有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定对其所排放的大气污染物进行自行监测或者委托有环境监测资质的单位监测的；
（二）原始监测记录保存期限少于五年的；
（三）未按照规定安装并使用大气污染物排放自动监测设备，或者未按照规定与生态环境主管部门的监控平台联网，并保证监测设备正常运行和数据传输的；
（四）未依法并如实公开排放信息的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0ca52f429a69_47 := inBand 2000000 20000000
theorem rule_0ca52f429a69_47 (fen : Nat) :
    check_0ca52f429a69_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0ca52f429a69_47 1999999, check_0ca52f429a69_47 2000000, check_0ca52f429a69_47 20000000, check_0ca52f429a69_47 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第四十八条　违反本条例第十二条第一款规定，在城市建成区新建、改建、扩建燃煤供热锅炉不符合国家和省有关规定的，或者未在城市人民政府规定的期限内改造或者拆除已建成的不符合有关规定的燃煤供热锅炉的，由生态环境主管部门责令限期改造或者拆除，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0ca52f429a69_48 := inBand 2000000 20000000
theorem rule_0ca52f429a69_48 (fen : Nat) :
    check_0ca52f429a69_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0ca52f429a69_48 1999999, check_0ca52f429a69_48 2000000, check_0ca52f429a69_48 20000000, check_0ca52f429a69_48 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第四十九条　违反本条例第十六条第三款、第四款规定，施工单位有下列行为之一的，由县级以上人民政府住房和城乡建设等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治：
（一）施工工地未设置硬质密闭围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗或者清理地面和车辆等有效防尘降尘措施的；
（二）建筑土方、工程渣土、建筑垃圾未及时清运，或者未采用密闭式防尘网遮盖的；
（三）未按照规定在环境敏感区的施工场地内安装扬尘在线监测设施。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0ca52f429a69_49 := inBand 1000000 10000000
theorem rule_0ca52f429a69_49 (fen : Nat) :
    check_0ca52f429a69_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0ca52f429a69_49 999999, check_0ca52f429a69_49 1000000, check_0ca52f429a69_49 10000000, check_0ca52f429a69_49 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十条　违反本条例第十八条第一款规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由县级以上人民政府住房和城乡建设等主管部门按照职责责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0ca52f429a69_50 := inBand 1000000 10000000
theorem rule_0ca52f429a69_50 (fen : Nat) :
    check_0ca52f429a69_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0ca52f429a69_50 999999, check_0ca52f429a69_50 1000000, check_0ca52f429a69_50 10000000, check_0ca52f429a69_50 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十一条　违反本条例第十九条第一款规定，运输煤炭、垃圾、渣土、砂石、土方、水泥、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒造成扬尘污染的，由县级以上人民政府确定的监督管理部门责令改正，并处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
违反本条例第十九条第二款规定，装卸物料未采取密闭或者喷淋等方式防治扬尘污染的，由生态环境等主管部门按照职责责令改正，处一万元以上十万元以下的罚款;拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0ca52f429a69_51 := inBand 200000 2000000
theorem rule_0ca52f429a69_51 (fen : Nat) :
    check_0ca52f429a69_51 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0ca52f429a69_51 199999, check_0ca52f429a69_51 200000, check_0ca52f429a69_51 2000000, check_0ca52f429a69_51 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十二条　违反本条例第二十二条规定，石油、化工以及其他生产和使用有机溶剂的企业，未建立泄漏检测与修复制度的，由生态环境主管部门责令限期改正，逾期不改正的，处二万元以下的罚款。未采取措施对管道、设备、贮罐进行日常维护、维修，或者未采取措施减少物料泄漏，或者对泄漏的物料未及时收集处理的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_0ca52f429a69_52 := inBand 2000000 20000000
theorem rule_0ca52f429a69_52 (fen : Nat) :
    check_0ca52f429a69_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0ca52f429a69_52 1999999, check_0ca52f429a69_52 2000000, check_0ca52f429a69_52 20000000, check_0ca52f429a69_52 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十三条　违反本条例第二十三条第二款规定，在城市人民政府禁止的时段和区域内燃放烟花爆竹的，由县级以上人民政府确定的监督管理部门责令停止燃放，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_0ca52f429a69_53 := inBand 10000 50000
theorem rule_0ca52f429a69_53 (fen : Nat) :
    check_0ca52f429a69_53 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_0ca52f429a69_53 9999, check_0ca52f429a69_53 10000, check_0ca52f429a69_53 50000, check_0ca52f429a69_53 50001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十五条　违反本条例第三十条第二款规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由县级以上人民政府确定的监督管理部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_0ca52f429a69_55 := inBand 1000000 10000000
theorem rule_0ca52f429a69_55 (fen : Nat) :
    check_0ca52f429a69_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0ca52f429a69_55 999999, check_0ca52f429a69_55 1000000, check_0ca52f429a69_55 10000000, check_0ca52f429a69_55 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十七条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_0ca52f429a69_57 := reached 20221001
theorem rule_0ca52f429a69_57 (d : Nat) (h : check_0ca52f429a69_57 d) (later : Nat) (le : d ≤ later) :
    check_0ca52f429a69_57 later := reached_later h le
example : ¬ check_0ca52f429a69_57 20220930 ∧ check_0ca52f429a69_57 20221001 := by
  unfold check_0ca52f429a69_57 reached
  decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第三十条　申请设立学前教育机构的，举办者应当向所在地的县级教育主管部门或者其委托的乡镇人民政府提出申请，并按照规定提交相关材料。
县级教育主管部门或者其委托的乡镇人民政府应当按照规定的条件和标准进行审核，并实地核查。
县级教育主管部门或者其委托的乡镇人民政府应当在三十日内，对符合条件和标准的学前教育机构作出准予行政许可的决定；对不予行政许可的，应当书面说明理由。
县级教育主管部门对准予行政许可的学前教育机构发放办学许可证。
日数余量 · 「三十日内」
-/
def check_fa9cb7ce2361_30 := remaining .day 30
theorem rule_fa9cb7ce2361_30 (used : Nat) :
    (∃ r : Int, check_fa9cb7ce2361_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fa9cb7ce2361_30 .day 29, check_fa9cb7ce2361_30 .day 30, check_fa9cb7ce2361_30 .day 31, check_fa9cb7ce2361_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第三十二条　学前教育机构变更办学许可中所列事项的，应当向原审批机关申请。
原审批机关应当在二十日内作出是否准予变更的决定，并书面告知申请人。
日数余量 · 「二十日内」
-/
def check_fa9cb7ce2361_32 := remaining .day 20
theorem rule_fa9cb7ce2361_32 (used : Nat) :
    (∃ r : Int, check_fa9cb7ce2361_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fa9cb7ce2361_32 .day 19, check_fa9cb7ce2361_32 .day 20, check_fa9cb7ce2361_32 .day 21, check_fa9cb7ce2361_32 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第五十一条　违反本条例第三十二条第一款、第三十三条第一款规定，变更或者注销许可未向原审批机关申请的，由县级教育主管部门处三千元以上五千元以下的罚款。
罚款区间 · 「三千元以上五千元以下的罚款」
-/
def check_fa9cb7ce2361_51 := inBand 300000 500000
theorem rule_fa9cb7ce2361_51 (fen : Nat) :
    check_fa9cb7ce2361_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_fa9cb7ce2361_51 299999, check_fa9cb7ce2361_51 300000, check_fa9cb7ce2361_51 500000, check_fa9cb7ce2361_51 500001) =
    (false, true, true, false) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第五十五条　违反本条例第四十五条规定，学前教育机构聘用未取得健康合格证或者有犯罪记录、精神病史和慢性传染病人员的，由县级教育主管部门给予警告，责令限期改正；情节严重的，由县级教育主管部门责令停止招生、停止办园，对直接负责的主管人员和其他直接责任人员依法给予处分，并对学前教育机构处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_fa9cb7ce2361_55 := inBand 200000 500000
theorem rule_fa9cb7ce2361_55 (fen : Nat) :
    check_fa9cb7ce2361_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_fa9cb7ce2361_55 199999, check_fa9cb7ce2361_55 200000, check_fa9cb7ce2361_55 500000, check_fa9cb7ce2361_55 500001) =
    (false, true, true, false) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第十四条　宗教团体和寺观教堂开展培养宗教教职人员的宗教教育培训，学习时间在三个月以上的，应当在拟培训日的三十日前报设区的市、自治州宗教事务部门审批。设区的市、自治州宗教事务部门批准同意的，应当于批准之日起十日内，报省宗教事务部门备案；学习时间不超过三个月的，应当在培训前将培训内容、人数、地点、授课人员等情况报县（市、区）以上相应的宗教事务部门备案。
非宗教团体、非宗教院校、非寺观教堂不得开展宗教教育培训。
日数余量 · 「十日内」
-/
def check_60fdad97aa85_14 := remaining .day 10
theorem rule_60fdad97aa85_14 (used : Nat) :
    (∃ r : Int, check_60fdad97aa85_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_60fdad97aa85_14 .day 9, check_60fdad97aa85_14 .day 10, check_60fdad97aa85_14 .day 11, check_60fdad97aa85_14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第四十二条　在广场、公园、旅游景点、车站、码头、机场、医院、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品，组织宗教音乐形式的广场舞、健身操等进行传教或者人为扩大宗教影响的，由所在地宗教事务部门会同相关部门责令改正，可以处五百元以上三千元以下罚款；有违法所得、非法财物的，没收违法所得和非法财物。
乡（镇）人民政府、街道办事处或者相关单位发现前款规定的行为，应当予以劝阻、制止，并及时向所在地宗教事务部门报告。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_60fdad97aa85_42 := inBand 50000 300000
theorem rule_60fdad97aa85_42 (fen : Nat) :
    check_60fdad97aa85_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_60fdad97aa85_42 49999, check_60fdad97aa85_42 50000, check_60fdad97aa85_42 300000, check_60fdad97aa85_42 300001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文
第十五条　禁止下列危及人民防空工程安全的行为：
（一）在危及人民防空工程安全范围内取土、采石、爆破、钻探、打桩、修建地面设施和地下构筑物；
（二）非法占用人民防空工程、设施及控制用地和权属用地；
（三）损坏或者擅自改造人民防空工程。
禁止行为 · 「禁止下列危及人民防空工程安全的行为：」
-/
def check_1ad0fbf75278_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ad0fbf75278_15 (x1 x2 x3 : Bool) :
    check_1ad0fbf75278_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ad0fbf75278_15, and_assoc]
example : (check_1ad0fbf75278_15 false false false, check_1ad0fbf75278_15 false false true, check_1ad0fbf75278_15 true false false) =
    (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第二十二条　对有下列情形之一的单位或者个人，按照国家和本省有关规定给予表彰、奖励，并对相关信息予以保密：
（一）举报涉嫌恐怖活动违法犯罪线索，对破获案件确有帮助的；
（二）协助防范、制止恐怖活动有突出贡献的；
（三）在反恐怖主义工作中做出其他突出贡献的。
任一情形 · 「对有下列情形之一的单位或者个人，按照国家和本省有关规定给予表彰、奖励，并对相关信息予以保密：」
-/
def check_78b7ebe0ec96_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_78b7ebe0ec96_22 (x1 x2 x3 : Bool) :
    check_78b7ebe0ec96_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_78b7ebe0ec96_22, and_assoc]
example : (check_78b7ebe0ec96_22 false false false, check_78b7ebe0ec96_22 false false true, check_78b7ebe0ec96_22 true false false) =
    (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第二十五条　电信业务经营者、互联网服务提供者有下列情形之一的，由网信、通信管理等部门依据《中华人民共和国反恐怖主义法》第八十四条规定的情节严重的情形予以处罚：
（一）未按照规定为公安机关、国家安全机关依法进行防范调查恐怖活动提供技术接口和解密等技术支持和协助，造成涉嫌恐怖活动调查重大延误、恐怖活动危害后果扩大或者一年内两次以上未按照规定提供数据支持、技术支持与协助的；
（二）未按照主管部门的要求，停止传输、删除含有恐怖主义、极端主义内容的信息，保存相关记录，关闭相关网站或者关停相关服务，造成恐怖活动发生、涉嫌恐怖活动调查重大延误，或者造成含有恐怖主义、极端主义内容的信息广泛传播、引起社会恐慌的；
（三）未落实网络安全、信息内容监督制度和安全技术防范措施，造成含有恐怖主义、极端主义内容的信息传播，情节严重且拒不按照有关部门的要求改正的；
（四）其他依法属于情节严重的情形。
任一情形 · 「电信业务经营者、互联网服务提供者有下列情形之一的，由网信、通信管理等部门依据《中华人民共和国反恐怖主义法》第八十四条规定的情节严重的情形予以处罚：」
-/
def check_78b7ebe0ec96_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_78b7ebe0ec96_25 (x1 x2 x3 x4 : Bool) :
    check_78b7ebe0ec96_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_78b7ebe0ec96_25, and_assoc]
example : (check_78b7ebe0ec96_25 false false false false, check_78b7ebe0ec96_25 false false false true, check_78b7ebe0ec96_25 true false false false) =
    (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文
第二十八条　本办法自2024年7月1日起施行。
施行日 · 「本办法自2024年7月1日起施行。」
-/
def check_78b7ebe0ec96_28 := reached 20240701
theorem rule_78b7ebe0ec96_28 (d : Nat) (h : check_78b7ebe0ec96_28 d) (later : Nat) (le : d ≤ later) :
    check_78b7ebe0ec96_28 later := reached_later h le
example : ¬ check_78b7ebe0ec96_28 20240630 ∧ check_78b7ebe0ec96_28 20240701 := by
  unfold check_78b7ebe0ec96_28 reached
  decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文
第十四条　常务委员会会议结束后五个工作日内，有关专门委员会或者常务委员会工作机构应当根据常务委员会组成人员对专项工作报告的审议意见，整理常务委员会会议对专项工作报告的审议意见，经主任会议通过后，由常务委员会办事机构交由本级人民政府、人民法院或者人民检察院研究处理。
人民政府、人民法院或者人民检察院收到审议意见后三个月内，将研究处理情况征求有关专门委员会或者常务委员会工作机构意见后，向常务委员会提出书面报告。
工作日数余量 · 「五个工作日内」
-/
def check_8c311be551e7_14 := remaining .workday 5
theorem rule_8c311be551e7_14 (used : Nat) :
    (∃ r : Int, check_8c311be551e7_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8c311be551e7_14 .workday 4, check_8c311be551e7_14 .workday 5, check_8c311be551e7_14 .workday 6, check_8c311be551e7_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文
第三十一条　常务委员会会议结束后五个工作日内，财政经济委员会或者财政经济工作机构应当根据常务委员会组成人员的审议意见，分别整理常务委员会会议对国民经济和社会发展计划执行情况报告、预算执行情况报告、审计工作报告的审议意见，经主任会议通过后，交由人民政府及有关部门研究处理。
人民政府及有关部门收到审议意见后，一般应在二个月内，将研究处理情况向常务委员会提出书面报告。书面报告印发常务委员会组成人员。
工作日数余量 · 「五个工作日内」
-/
def check_8c311be551e7_31 := remaining .workday 5
theorem rule_8c311be551e7_31 (used : Nat) :
    (∃ r : Int, check_8c311be551e7_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8c311be551e7_31 .workday 4, check_8c311be551e7_31 .workday 5, check_8c311be551e7_31 .workday 6, check_8c311be551e7_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文
第四十条　常务委员会会议结束后五个工作日内，组织实施执法检查的专门委员会或者常务委员会工作机构应当根据常务委员会组成人员对执法检查报告的审议意见，整理常务委员会会议对执法检查报告的审议意见，经主任会议通过后，连同执法检查报告分送本级人民政府、人民法院或者人民检察院研究处理。
人民政府、人民法院或者人民检察院收到执法检查报告和审议意见后三个月内，应当将审议意见研究处理情况由其办事机构送交有关专门委员会或者常务委员会工作机构征求意见后，向常务委员会提出书面报告。
工作日数余量 · 「五个工作日内」
-/
def check_8c311be551e7_40 := remaining .workday 5
theorem rule_8c311be551e7_40 (used : Nat) :
    (∃ r : Int, check_8c311be551e7_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8c311be551e7_40 .workday 4, check_8c311be551e7_40 .workday 5, check_8c311be551e7_40 .workday 6, check_8c311be551e7_40 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文
第五十条　经沟通协调制定机关不接受意见的，有关专门委员会报主任会议同意，向制定机关提出书面审查意见；常务委员会工作机构报常务委员会秘书长或者有关负责人同意，提交主任会议决定。
制定机关收到对规范性文件的书面审查意见后，应当在六十日内提出是否修改或者废止的意见，报送有关专门委员会或者常务委员会工作机构。
日数余量 · 「六十日内」
-/
def check_8c311be551e7_50 := remaining .day 60
theorem rule_8c311be551e7_50 (used : Nat) :
    (∃ r : Int, check_8c311be551e7_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_8c311be551e7_50 .day 59, check_8c311be551e7_50 .day 60, check_8c311be551e7_50 .day 61, check_8c311be551e7_50 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文
第二十九条　本规定自2026年9月1日起施行。
施行日 · 「本规定自2026年9月1日起施行。」
-/
def check_bef7a32f49c4_29 := reached 20260901
theorem rule_bef7a32f49c4_29 (d : Nat) (h : check_bef7a32f49c4_29 d) (later : Nat) (le : d ≤ later) :
    check_bef7a32f49c4_29 later := reached_later h le
example : ¬ check_bef7a32f49c4_29 20260831 ∧ check_bef7a32f49c4_29 20260901 := by
  unfold check_bef7a32f49c4_29 reached
  decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第二十四条　有十分之一以上村民或者三分之一以上的村民代表联名提出审查村财务的，村务监督委员会应当在十五日内审查有关账目，审查时可以聘请有关部门或者专业人员参加。
村务监督委员会应当及时向村民公布审查结果。
日数余量 · 「十五日内」
-/
def check_0b03233960e6_24 := remaining .day 15
theorem rule_0b03233960e6_24 (used : Nat) :
    (∃ r : Int, check_0b03233960e6_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0b03233960e6_24 .day 14, check_0b03233960e6_24 .day 15, check_0b03233960e6_24 .day 16, check_0b03233960e6_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第二十五条　村民对村务公开的事项有异议的，可以向村民委员会或者村务监督委员会反映。村民反映的问题能当场答复的，应当当场答复；不能当场答复的，应当在十日内作出答复。
日数余量 · 「十日内」
-/
def check_0b03233960e6_25 := remaining .day 10
theorem rule_0b03233960e6_25 (used : Nat) :
    (∃ r : Int, check_0b03233960e6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_0b03233960e6_25 .day 9, check_0b03233960e6_25 .day 10, check_0b03233960e6_25 .day 11, check_0b03233960e6_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文
第二十条　河道采砂实行许可制度。在河道管理范围内采砂应当向砂场所在地县级以上人民政府水行政主管部门申请采砂许可证。图们江的河道采砂许可证由延边朝鲜族自治州人民政府水行政主管部门审批发放。
河道采砂许可证由省人民政府水行政主管部门统一印制。河道采砂应当按照国家和省有关规定缴纳河道采砂管理费。
申请采砂许可应当符合下列条件：
（一）符合河道及堤防安全要求；
（二）符合河道采砂规划；
（三）符合法律、法规、规章规定。
全部条件 · 「申请采砂许可应当符合下列条件：」
-/
def check_417957edae3a_20 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_417957edae3a_20 (x1 x2 x3 : Bool) :
    check_417957edae3a_20 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_417957edae3a_20, and_assoc]
example : (check_417957edae3a_20 true true true, check_417957edae3a_20 true true false, check_417957edae3a_20 false true true) =
    (true, false, false) := by decide

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文
第四十一条　县级以上人民政府水行政主管部门及其水政监督检查人员在查处水事违法案件时，在证据可能灭失或者以后难以取得的情况下，经水行政主管部门负责人批准，先行登记保存，并应在7日内作出处理决定。
日数余量 · 「7日内」
-/
def check_417957edae3a_41 := remaining .day 7
theorem rule_417957edae3a_41 (used : Nat) :
    (∃ r : Int, check_417957edae3a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_417957edae3a_41 .day 6, check_417957edae3a_41 .day 7, check_417957edae3a_41 .day 8, check_417957edae3a_41 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第九条　矿山建设工程竣工验收前一个月，建设单位应当向参加设计审查的部门和组织报送安全设施完成情况、检测数据及安全设施质量与可靠性综合评价资料。有关部门和组织应当在接到报告后七日内到现场检查，建设单位应当及时改正检查中发现的问题。
主管部门在组织验收时，必须有参加设计审查的部门和组织参加。没有上述部门参加或者验收不合格的，不得批准矿山工程投入生产和使用。
矿山建设工程竣工验收合格后，建设单位应将矿山建设工程施工情况和验收综合报告，报劳动行政部门备案。
日数余量 · 「七日内」
-/
def check_6661b50fcd3a_9 := remaining .day 7
theorem rule_6661b50fcd3a_9 (used : Nat) :
    (∃ r : Int, check_6661b50fcd3a_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6661b50fcd3a_9 .day 6, check_6661b50fcd3a_9 .day 7, check_6661b50fcd3a_9 .day 8, check_6661b50fcd3a_9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第三十九条　矿山事故调查处理工作应当在三十日内结束，特殊情况不得超过六十日。
日数余量 · 「三十日内」
-/
def check_6661b50fcd3a_39 := remaining .day 30
theorem rule_6661b50fcd3a_39 (used : Nat) :
    (∃ r : Int, check_6661b50fcd3a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6661b50fcd3a_39 .day 29, check_6661b50fcd3a_39 .day 30, check_6661b50fcd3a_39 .day 31, check_6661b50fcd3a_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第四十三条　违反本办法，有下列行为之一的，由劳动行政部门责令改正，可以并处罚款；情节严重的，由劳动行政部门报请县级以上人民政府决定，由有关部门责令停产整顿，对主管人员和直接责任人员，由其所在单位或者上级主管机关给予行政处分：
（一）职工未经安全教育培训，分配上岗作业的，按每人次三百元处以罚款；
（二）特种作业人员未取得操作证书就上岗作业的；
（三）使用不符合国家安全标准或行业安全标准的设备、器材、防护用品、安全检测仪器或者未按规定向劳动者提供劳动防护用品的，处以五百元以上五千元以下罚款；
（四）未按规定安排和使用安全技术措施专项费用的，处以二千元以上二万元以下罚款；
（五）未按规定及时、如实报告矿山事故或者故意破坏事故现场的，处以单位二千元以上二万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6661b50fcd3a_43 := inBand 50000 500000
theorem rule_6661b50fcd3a_43 (fen : Nat) :
    check_6661b50fcd3a_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6661b50fcd3a_43 49999, check_6661b50fcd3a_43 50000, check_6661b50fcd3a_43 500000, check_6661b50fcd3a_43 500001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第四十五条　矿山建设工程安全设施未经验收或者验收不合格擅自投产的，由劳动行政部门处以五千元以上五万元以下罚款，并由劳动行政部门会同管理矿山企业的主管部门或行业管理部门责令停止生产；拒不停止生产的，由劳动行政部门报请县级以上人民政府决定，由有关主管部门吊销其采矿许可证和营业执照。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_6661b50fcd3a_45 := inBand 500000 5000000
theorem rule_6661b50fcd3a_45 (fen : Nat) :
    check_6661b50fcd3a_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_6661b50fcd3a_45 499999, check_6661b50fcd3a_45 500000, check_6661b50fcd3a_45 5000000, check_6661b50fcd3a_45 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第七十四条　行人、乘车人、非机动车驾驶人违反道路交通安全法律、法规关于道路通行规定的，处警告或者10元以上50元以下罚款。
机动车驾驶人违反道路交通安全法律、法规关于道路通行规定的，处警告或者20元以上200元以下罚款。
本办法另有规定的，依照规定处罚。
罚款区间 · 「10元以上50元以下罚款」
-/
def check_cf489207f45e_74 := inBand 1000 5000
theorem rule_cf489207f45e_74 (fen : Nat) :
    check_cf489207f45e_74 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_cf489207f45e_74 999, check_cf489207f45e_74 1000, check_cf489207f45e_74 5000, check_cf489207f45e_74 5001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文
第十一条　具有下列情形之一，主管机关可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：
（一）在交通拥挤路段或者职工上、下班的高峰时间举行集会、游行、示威的；
（二）申请举行集会、游行、示威的地点、路线与参加人数不相适应的；
（三）申请举行集会、游行、示威在同一时间内，同一地点、路线已有他人申请并获许可的；
（四）申请举行集会、游行、示威在同一地点、路线的同一时间内，有重要国事活动或者有其他重大活动的；
（五）申请举行集会、游行、示威的时间、地点和途径路线，正在进行道路施工或者其他市政建设的；
（六）影响集会、游行、示威顺利进行或者严重影响交通秩序和社会秩序的其他情况。
任一情形 · 「具有下列情形之一，主管机关可以变更举行集会、游行、示威的时间、地点、路线，并及时通知其负责人：」
-/
def check_2a25dc7ad2b1_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2a25dc7ad2b1_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2a25dc7ad2b1_11 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2a25dc7ad2b1_11, and_assoc]
example : (check_2a25dc7ad2b1_11 false false false false false false, check_2a25dc7ad2b1_11 false false false false false true, check_2a25dc7ad2b1_11 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文
第十八条　游行队伍在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：
（一）发生重大交通事故或者交通堵塞的；
（二）发生火灾事故的；
（三）发生严重治安、刑事案件的；
（四）遇有其他不可预料情况而使游行无法进行的。
任一情形 · 「游行队伍在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：」
-/
def check_2a25dc7ad2b1_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2a25dc7ad2b1_18 (x1 x2 x3 x4 : Bool) :
    check_2a25dc7ad2b1_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2a25dc7ad2b1_18, and_assoc]
example : (check_2a25dc7ad2b1_18 false false false false, check_2a25dc7ad2b1_18 false false false true, check_2a25dc7ad2b1_18 true false false false) =
    (false, true, true) := by decide

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文
第三十一条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_2c2c9f7ed72f_31 := reached 20250501
theorem rule_2c2c9f7ed72f_31 (d : Nat) (h : check_2c2c9f7ed72f_31 d) (later : Nat) (le : d ≤ later) :
    check_2c2c9f7ed72f_31 later := reached_later h le
example : ¬ check_2c2c9f7ed72f_31 20250430 ∧ check_2c2c9f7ed72f_31 20250501 := by
  unfold check_2c2c9f7ed72f_31 reached
  decide

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文
第五十六条　违反本条例第三十六条第一项、第三项、第四项规定，职业中介机构提供虚假就业信息，为无合法证照的用人单位提供职业中介服务，伪造、涂改、转让职业中介许可证的，由人力资源和社会保障行政部门责令改正，有违法所得的，没收违法所得，并处以1万元以上3万以下罚款；情节严重的，处以3万元以上5万元以下罚款，并吊销职业中介许可证。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def check_e90f7417c287_56 := inBand 3000000 5000000
theorem rule_e90f7417c287_56 (fen : Nat) :
    check_e90f7417c287_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_e90f7417c287_56 2999999, check_e90f7417c287_56 3000000, check_e90f7417c287_56 5000000, check_e90f7417c287_56 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二十三条　违反本条例第十五条和第十六条第二项、第四项、第七项规定的，由县级以上人民政府广播电视行政管理部门责令改正，限期拆除违章建筑、设施，对个人处一千元以上一万元以下的罚款，对单位处二万元以上十万元以下的罚款；对其直接负责的主管人员及其他直接责任人员依法给予处分；违反治安管理规定的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_68763c07e918_23 := inBand 100000 1000000
theorem rule_68763c07e918_23 (fen : Nat) :
    check_68763c07e918_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_68763c07e918_23 99999, check_68763c07e918_23 100000, check_68763c07e918_23 1000000, check_68763c07e918_23 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二十九条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_68763c07e918_29 := reached 20200701
theorem rule_68763c07e918_29 (d : Nat) (h : check_68763c07e918_29 d) (later : Nat) (le : d ≤ later) :
    check_68763c07e918_29 later := reached_later h le
example : ¬ check_68763c07e918_29 20200630 ∧ check_68763c07e918_29 20200701 := by
  unfold check_68763c07e918_29 reached
  decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文
第四十条　违反本条例第二十条第二款规定，施工单位、监理单位擅自更换施工现场配备的施工、监理管理人员，或者更换的施工、监理管理人员不具备同等或者以上资格，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_251b2e9bf458_40 := inBand 1000000 3000000
theorem rule_251b2e9bf458_40 (fen : Nat) :
    check_251b2e9bf458_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_251b2e9bf458_40 999999, check_251b2e9bf458_40 1000000, check_251b2e9bf458_40 3000000, check_251b2e9bf458_40 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文
第四十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_251b2e9bf458_44 := reached 20260101
theorem rule_251b2e9bf458_44 (d : Nat) (h : check_251b2e9bf458_44 d) (later : Nat) (le : d ≤ later) :
    check_251b2e9bf458_44 later := reached_later h le
example : ¬ check_251b2e9bf458_44 20251231 ∧ check_251b2e9bf458_44 20260101 := by
  unfold check_251b2e9bf458_44 reached
  decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第七条　勘察设计发包依法实行招标发包或者直接发包。
按照相关法律法规规定，应当进行勘察设计招标发包的建设工程，依法履行招标投标程序。
国家规定需要政府审批的项目，有下列情形之一的，经批准，项目的勘察设计可以直接发包：
（一）涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况，不适宜进行招标；
（二）主要工艺、技术采用不可替代的专利或者专有技术，或者其建筑艺术造型有特殊要求；
（三）采购人依法能够自行勘察、设计；
（四）已通过招标方式选定的特许经营项目投资人依法能够自行勘察、设计；
（五）技术复杂或者专业性强，能够满足条件的勘察设计单位少于三家，不能形成有效竞争；
（六）已建成项目需要改、扩建或者技术改造，由其他单位进行设计，影响项目功能配套性；
（七）国家规定的其他特殊情形。
任一情形 · 「国家规定需要政府审批的项目，有下列情形之一的，经批准，项目的勘察设计可以直接发包：」
-/
def check_35b941641280_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_35b941641280_7 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_35b941641280_7 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_35b941641280_7, and_assoc]
example : (check_35b941641280_7 false false false false false false false, check_35b941641280_7 false false false false false false true, check_35b941641280_7 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第四十五条　施工图审查机构不得有下列行为：
（一）使用不符合条件的审查人员；
（二）未按照规定的内容和程序进行审查；
（三）未按照规定报告在审查过程中发现的违法违规行为；
（四）未按照规定在审查合格报告书和施工图上签字盖章；
（五）出具虚假审查合格报告书。
禁止行为 · 「施工图审查机构不得有下列行为：」
-/
def check_35b941641280_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_35b941641280_45 (x1 x2 x3 x4 x5 : Bool) :
    check_35b941641280_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_35b941641280_45, and_assoc]
example : (check_35b941641280_45 false false false false false, check_35b941641280_45 false false false false true, check_35b941641280_45 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第四十六条　勘察设计单位、施工图审查机构的注册执业人员和其他专业技术人员不得有下列行为：
（一）同时受聘于两个以上勘察设计单位或者施工图审查机构，从事相关专业技术业务活动；
（二）以个人名义承包工程；
（三）涂改、出租、出借或者以其他非法形式转让执业资格证书、注册证书或者执业印章；
（四）未经注册的勘察设计人员，以注册执业人员的名义从事建设工程勘察设计活动。
禁止行为 · 「勘察设计单位、施工图审查机构的注册执业人员和其他专业技术人员不得有下列行为：」
-/
def check_35b941641280_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_35b941641280_46 (x1 x2 x3 x4 : Bool) :
    check_35b941641280_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_35b941641280_46, and_assoc]
example : (check_35b941641280_46 false false false false, check_35b941641280_46 false false false true, check_35b941641280_46 true false false false) =
    (false, true, true) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第四十八条　勘察设计单位违反本条例规定，有下列行为之一的，由县级以上人民政府住房和城乡建设主管部门予以处罚：
（一）超越资质等级许可的范围承包业务，以其他单位名义承包业务或者允许其他单位、个人以本单位名义承包业务的，责令停止违法行为，处合同约定的勘察费、设计费一倍以上二倍以下罚款；有违法所得的，没收违法所得；可以依法责令停业整顿，降低资质等级；情节严重的，依法吊销资质证书；
（二）将承包的业务转包或者违法分包的，责令改正，没收违法所得，处合同约定的勘察费、设计费百分之二十五以上百分之五十以下罚款；可以依法责令停业整顿，降低资质等级；情节严重的，依法吊销资质证书；
（三）涂改、倒卖、出租、出借或者以其他非法形式转让资质证书的，给予警告，责令改正，处一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任；
（四）未按照工程建设强制性标准进行勘察设计，弄虚作假、提供虚假成果资料，指定建筑材料、建筑构配件的生产厂、供应商的，责令改正，处十万元以上三十万元以下罚款；造成工程质量事故的，依法责令停业整顿，降低资质等级；情节严重的，依法吊销资质证书；造成损失的，依法承担赔偿责任；
（五）采用国家、省明令淘汰、禁止使用的建筑材料的，责令改正，处十万元以上三十万元以下罚款；情节严重的，依法责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（六）未按照超限高层建筑工程抗震设防审批意见进行施工图设计的，责令改正，处十万元以上三十万元以下罚款；情节严重的，依法责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（七）外省勘察设计单位在本省承包勘察设计业务未按照要求报送信息的，责令限期改正；
（八）未按照规定向住房和城乡建设主管部门报送统计报表的，责令限期报送。
任一情形 · 「勘察设计单位违反本条例规定，有下列行为之一的，由县级以上人民政府住房和城乡建设主管部门予以处罚：」
-/
def check_35b941641280_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_35b941641280_48 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_35b941641280_48 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_35b941641280_48, and_assoc]
example : (check_35b941641280_48 false false false false false false false false, check_35b941641280_48 false false false false false false false true, check_35b941641280_48 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文
第二十五条　违反本条例，有下列行为之一的，由县以上卫生行政部门给予批评教育，责令限期改正，并处以一百元至三千元的罚款：
（一）入境人员不能出示艾滋病检疫证明，又拒绝接受检查的；
（二）卖淫、嫖娼和吸毒人员拒绝接受性病检查和治疗的；
（三）艾滋病患者拒绝隔离治疗的。
任一情形 · 「违反本条例，有下列行为之一的，由县以上卫生行政部门给予批评教育，责令限期改正，并处以一百元至三千元的罚款：」
-/
def check_6af593f55ae3_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6af593f55ae3_25 (x1 x2 x3 : Bool) :
    check_6af593f55ae3_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6af593f55ae3_25, and_assoc]
example : (check_6af593f55ae3_25 false false false, check_6af593f55ae3_25 false false true, check_6af593f55ae3_25 true false false) =
    (false, true, true) := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文
第二十六条　违反本条例，有下列行为之一的，由县以上卫生行政部门给予通报批评，责令限期改正，并对责任人处以五十元至一千元的罚款，对责任单位处以一千元至五千元的罚款：
（一）特定人群拒绝接受性病预防性体检的；
（二）性病患者及允许性病患者从事易使性病扩散工作或进入禁入场所活动的；
（三）不按规定报告性病疫情的；
（四）接到重大疫情报告，不及时采取措施的；
（五）造成性病医源性传播的。
任一情形 · 「违反本条例，有下列行为之一的，由县以上卫生行政部门给予通报批评，责令限期改正，并对责任人处以五十元至一千元的罚款，对责任单位处以一千元至五千元的罚款：」
-/
def check_6af593f55ae3_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6af593f55ae3_26 (x1 x2 x3 x4 x5 : Bool) :
    check_6af593f55ae3_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6af593f55ae3_26, and_assoc]
example : (check_6af593f55ae3_26 false false false false false, check_6af593f55ae3_26 false false false false true, check_6af593f55ae3_26 true false false false false) =
    (false, true, true) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文
第十八条　为同一募捐目的开展的公开募捐活动可以合并备案。公开募捐活动进行中，募捐方案的有关事项发生变化的，慈善组织应当在事项发生变化之日起十日内向办理其登记的民政部门补正并说明理由。
有业务主管单位的慈善组织开展公开募捐活动，除向办理其登记的民政部门备案外，应当同时向业务主管单位备案。
慈善组织在办理其登记的民政部门管辖区域外，以在公共场所设置募捐箱，举办面向社会公众的义演、义赛、义卖、义展、义拍、慈善晚会等方式开展公开募捐的，除向办理其登记的民政部门备案外，还应当在开展公开募捐十日前，按照有关规定向其开展募捐活动所在地的县级以上人民政府民政部门备案并予以说明。
日数余量 · 「十日内」
-/
def check_5fa4f7e55716_18 := remaining .day 10
theorem rule_5fa4f7e55716_18 (used : Nat) :
    (∃ r : Int, check_5fa4f7e55716_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5fa4f7e55716_18 .day 9, check_5fa4f7e55716_18 .day 10, check_5fa4f7e55716_18 .day 11, check_5fa4f7e55716_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文
第二十八条　设立慈善信托、确定受托人和监察人，应当采取信托合同、遗嘱或者法律、行政法规规定的书面形式。
慈善信托的受托人，可以由委托人确定其信赖的慈善组织或者信托公司担任。
受托人应当在慈善信托文件签订之日起七日内，按照下列规定进行备案：
（一）慈善组织担任受托人的，向办理其登记或者予以认定的民政部门备案；
（二）信托公司担任受托人的，向办理其登记注册地的设区的市级人民政府民政部门备案。
日数余量 · 「七日内」
-/
def check_5fa4f7e55716_28 := remaining .day 7
theorem rule_5fa4f7e55716_28 (used : Nat) :
    (∃ r : Int, check_5fa4f7e55716_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_5fa4f7e55716_28 .day 6, check_5fa4f7e55716_28 .day 7, check_5fa4f7e55716_28 .day 8, check_5fa4f7e55716_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文
第三十五条　慈善组织为应对重大突发事件，无法在开展公开募捐前报备募捐方案的，应当在募捐活动开始后十日内补办备案手续。
日数余量 · 「十日内」
-/
def check_5fa4f7e55716_35 := remaining .day 10
theorem rule_5fa4f7e55716_35 (used : Nat) :
    (∃ r : Int, check_5fa4f7e55716_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5fa4f7e55716_35 .day 9, check_5fa4f7e55716_35 .day 10, check_5fa4f7e55716_35 .day 11, check_5fa4f7e55716_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文
第五十四条　本条例自2024年9月5日起施行。
施行日 · 「本条例自2024年9月5日起施行。」
-/
def check_5fa4f7e55716_54 := reached 20240905
theorem rule_5fa4f7e55716_54 (d : Nat) (h : check_5fa4f7e55716_54 d) (later : Nat) (le : d ≤ later) :
    check_5fa4f7e55716_54 later := reached_later h le
example : ¬ check_5fa4f7e55716_54 20240904 ∧ check_5fa4f7e55716_54 20240905 := by
  unfold check_5fa4f7e55716_54 reached
  decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文
第十五条　在技术交易活动中，禁止下列行为：
（一）侵犯他人知识产权及其他技术权益；
（二）向他人提供国家禁止研究开发、使用的危害国家安全、损害社会公共利益、危害人体健康、违反伦理道德的技术或者虚假的技术及相关的检测结果、评估报告；
（三）以欺诈、胁迫等非法手段订立技术合同；
（四）非法垄断技术，阻碍技术成果转化应用；
（五）作虚假宣传的；
（六）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_aa89eb196cb2_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_aa89eb196cb2_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_aa89eb196cb2_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_aa89eb196cb2_15, and_assoc]
example : (check_aa89eb196cb2_15 false false false false false false, check_aa89eb196cb2_15 false false false false false true, check_aa89eb196cb2_15 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文
第三十五条　违反本条例第三十三条规定的，由当地民族事务主管部门会同工商等有关部门，责令改正；拒不改正的，收回清真标识，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_510bd08061f5_35 := inBand 100000 500000
theorem rule_510bd08061f5_35 (fen : Nat) :
    check_510bd08061f5_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_510bd08061f5_35 99999, check_510bd08061f5_35 100000, check_510bd08061f5_35 500000, check_510bd08061f5_35 500001) =
    (false, true, true, false) := by decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文
第十七条　进行大型基本建设工程和历史文化名城、名镇的改造与开发，建设单位应当事先报请省人民政府文物行政部门组织进行考古调查、勘探。
省人民政府文物行政部门应当在接到考古调查、勘探申请之日起十五日内，组织考古调查、勘探。考古调查、勘探、发掘所需费用由建设单位列入建设工程预算。
考古调查、勘探、发掘发现文物的，按照法律、行政法规的规定处理。未发现文物的，省人民政府文物行政部门应当在考古调查、勘探结束之日起三日内，书面通知建设单位。
日数余量 · 「十五日内」
-/
def check_79b0a8d5c013_17 := remaining .day 15
theorem rule_79b0a8d5c013_17 (used : Nat) :
    (∃ r : Int, check_79b0a8d5c013_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_79b0a8d5c013_17 .day 14, check_79b0a8d5c013_17 .day 15, check_79b0a8d5c013_17 .day 16, check_79b0a8d5c013_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文
第三十一条　违反本条例第十一条第三项，在文物保护单位的保护范围内擅自从事取土、挖沙、采石和修筑沟渠等活动，由县级以上人民政府文物行政部门责令改正；对文物造成损坏后果严重的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_79b0a8d5c013_31 := inBand 5000000 50000000
theorem rule_79b0a8d5c013_31 (fen : Nat) :
    check_79b0a8d5c013_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_79b0a8d5c013_31 4999999, check_79b0a8d5c013_31 5000000, check_79b0a8d5c013_31 50000000, check_79b0a8d5c013_31 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文
第三十四条　违反本条例第十七条第二款、第三款，在接到申请后十五日内未组织考古调查、勘探或者考古调查、勘探结束后未在三日内书面通知建设单位的，由有关部门对主管人员和直接责任人员予以批评教育；造成后果的，依法给予行政处分；造成损失的，由其所在单位予以赔偿，所在单位赔偿后，可以向直接责任人员追偿。
日数余量 · 「十五日内」
-/
def check_79b0a8d5c013_34 := remaining .day 15
theorem rule_79b0a8d5c013_34 (used : Nat) :
    (∃ r : Int, check_79b0a8d5c013_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_79b0a8d5c013_34 .day 14, check_79b0a8d5c013_34 .day 15, check_79b0a8d5c013_34 .day 16, check_79b0a8d5c013_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第五十一条　旅行社及其委派的导游、领队不得有下列行为：
（一）擅自减少游览项目或者缩短游览时间；
（二）欺骗、胁迫旅游者购物或者参加需要另行付费的游览项目；
（三）向旅游经营者索要或者收受回扣；
（四）向旅游者索要小费或者其他财物；
（五）强行滞留旅游团队或者在旅途中甩团、甩客；
（六）殴打、谩骂或者以其他方式侮辱旅游者；
（七）其他损害旅游者合法权益的行为。
禁止行为 · 「旅行社及其委派的导游、领队不得有下列行为：」
-/
def check_919056f00d1e_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_919056f00d1e_51 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_919056f00d1e_51 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_919056f00d1e_51, and_assoc]
example : (check_919056f00d1e_51 false false false false false false false, check_919056f00d1e_51 false false false false false false true, check_919056f00d1e_51 true false false false false false false) =
    (false, true, true) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第七十三条　县级以上人民政府旅游主管部门应当建立健全旅游投诉受理制度，设立并公布受理旅游投诉电话，接受旅游者的投诉。
旅游主管部门接到旅游者的投诉，应当在五个工作日内作出是否受理的决定。决定受理的，应当在六十日内作出处理；可以当场处理的，应当当场作出处理决定。决定不受理的，应当书面说明理由。对应当由其他行政管理部门处理的，在五个工作日内移交有关部门，并书面告知投诉人。
日数余量 · 「六十日内」
-/
def check_919056f00d1e_73 := remaining .day 60
theorem rule_919056f00d1e_73 (used : Nat) :
    (∃ r : Int, check_919056f00d1e_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_919056f00d1e_73 .day 59, check_919056f00d1e_73 .day 60, check_919056f00d1e_73 .day 61, check_919056f00d1e_73 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第七十六条　违反本条例第四十条第一款规定的，由旅游主管部门或者工商行政管理部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_919056f00d1e_76 := inBand 1000000 5000000
theorem rule_919056f00d1e_76 (fen : Nat) :
    check_919056f00d1e_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_919056f00d1e_76 999999, check_919056f00d1e_76 1000000, check_919056f00d1e_76 5000000, check_919056f00d1e_76 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第七十七条　违反本条例第四十二条第三项规定的，由旅游主管部门或者有关部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；违法所得五万元以上的，并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_919056f00d1e_77 := inBand 1000000 5000000
theorem rule_919056f00d1e_77 (fen : Nat) :
    check_919056f00d1e_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_919056f00d1e_77 999999, check_919056f00d1e_77 1000000, check_919056f00d1e_77 5000000, check_919056f00d1e_77 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第七十八条　违反本条例第四十九条第一款、第六十二条规定的，由旅游主管部门责令改正，没收违法所得，并处二千元以上一万元以下罚款，予以公告。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_919056f00d1e_78 := inBand 200000 1000000
theorem rule_919056f00d1e_78 (fen : Nat) :
    check_919056f00d1e_78 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_919056f00d1e_78 199999, check_919056f00d1e_78 200000, check_919056f00d1e_78 1000000, check_919056f00d1e_78 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第七十九条　违反本条例第五十一条第一、第五项规定的，由旅游主管部门责令改正，处三万元以上十五万元以下罚款，并责令停业整顿；造成旅游者滞留等严重后果的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款，并暂扣或者吊销导游证、领队证。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_919056f00d1e_79 := inBand 3000000 15000000
theorem rule_919056f00d1e_79 (fen : Nat) :
    check_919056f00d1e_79 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_919056f00d1e_79 2999999, check_919056f00d1e_79 3000000, check_919056f00d1e_79 15000000, check_919056f00d1e_79 15000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第八十条　违反本条例第五十一条第二项规定的，对旅行社，由旅游主管部门或者工商行政管理部门责令改正，处十万元以上五十万元以下罚款；对导游、领队，由旅游主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，吊销旅行社业务经营许可证、导游证或者领队证。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_919056f00d1e_80 := inBand 10000000 50000000
theorem rule_919056f00d1e_80 (fen : Nat) :
    check_919056f00d1e_80 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_919056f00d1e_80 9999999, check_919056f00d1e_80 10000000, check_919056f00d1e_80 50000000, check_919056f00d1e_80 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第八十一条　违反本条例第五十一条第四项规定的，由旅游主管部门责令退还，处二千元以上一万元以下罚款；情节严重的，并暂扣或者吊销导游证、领队证。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_919056f00d1e_81 := inBand 200000 1000000
theorem rule_919056f00d1e_81 (fen : Nat) :
    check_919056f00d1e_81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_919056f00d1e_81 199999, check_919056f00d1e_81 200000, check_919056f00d1e_81 1000000, check_919056f00d1e_81 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第八十二条　违反本条例第六十四条规定的，由旅游主管部门责令改正，没收违法所得，责令停业整顿，并处二万元以上十万元以下罚款；情节严重的，吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款，并暂扣或者吊销导游证、领队证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_919056f00d1e_82 := inBand 2000000 10000000
theorem rule_919056f00d1e_82 (fen : Nat) :
    check_919056f00d1e_82 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_919056f00d1e_82 1999999, check_919056f00d1e_82 2000000, check_919056f00d1e_82 10000000, check_919056f00d1e_82 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第八十三条　违反本条例第六十六条、第六十七条规定的，由旅游主管部门处一万元以上五万元以下罚款；情节严重的，责令停业整顿或者吊销旅行社业务经营许可证；对直接负责的主管人员和其他直接责任人员，处五千元以上二万元以下罚款，并暂扣或者吊销导游证、领队证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_919056f00d1e_83 := inBand 1000000 5000000
theorem rule_919056f00d1e_83 (fen : Nat) :
    check_919056f00d1e_83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_919056f00d1e_83 999999, check_919056f00d1e_83 1000000, check_919056f00d1e_83 5000000, check_919056f00d1e_83 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第八条　使用无线电频率，应当依照《中华人民共和国无线电管理条例》规定，申请取得无线电频率使用许可。
无线电管理机构受理申请后，应当在二十个工作日内作出是否许可的决定并书面告知申请人。不予许可的，应当书面告知申请人并说明理由。
工作日数余量 · 「二十个工作日内」
-/
def check_f7d5f7ad694b_8 := remaining .workday 20
theorem rule_f7d5f7ad694b_8 (used : Nat) :
    (∃ r : Int, check_f7d5f7ad694b_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_f7d5f7ad694b_8 .workday 19, check_f7d5f7ad694b_8 .workday 20, check_f7d5f7ad694b_8 .workday 21, check_f7d5f7ad694b_8 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第十五条　设置、使用无线电台（站）应当依照《中华人民共和国无线电管理条例》规定，申请取得无线电台执照。
无线电管理机构受理设置、使用无线电台（站）申请后，应当在三十个工作日内作出是否许可的决定并书面告知申请人。对给予许可的，核发无线电台执照，需要使用无线电台识别码的，同时核发无线电台识别码；不予许可的，应当说明理由和依据。
工作日数余量 · 「三十个工作日内」
-/
def check_f7d5f7ad694b_15 := remaining .workday 30
theorem rule_f7d5f7ad694b_15 (used : Nat) :
    (∃ r : Int, check_f7d5f7ad694b_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_f7d5f7ad694b_15 .workday 29, check_f7d5f7ad694b_15 .workday 30, check_f7d5f7ad694b_15 .workday 31, check_f7d5f7ad694b_15 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第二十三条　无线电台（站）停用或者被撤销的，使用者应当在停用或者被撤销后三十日内，到核发执照的无线电管理机构办理注销手续，交回无线电台执照并及时拆除废弃无线电台（站）的天线、电缆及其附属设施。
日数余量 · 「三十日内」
-/
def check_f7d5f7ad694b_23 := remaining .day 30
theorem rule_f7d5f7ad694b_23 (used : Nat) :
    (∃ r : Int, check_f7d5f7ad694b_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f7d5f7ad694b_23 .day 29, check_f7d5f7ad694b_23 .day 30, check_f7d5f7ad694b_23 .day 31, check_f7d5f7ad694b_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第四十二条　违反本条例规定，有下列行为之一的，由无线电管理机构责令改正，没收从事违法活动的设备和违法所得，可以并处五万元以下的罚款；拒不改正的，并处五万元以上二十万元以下的罚款：
（一）紧急情况解除后，未停止使用临时启用的无线电台（站）的；
（二）未申请办理临时设置、使用无线电台（站）手续进行实效发射试验的。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_f7d5f7ad694b_42 := inBand 5000000 20000000
theorem rule_f7d5f7ad694b_42 (fen : Nat) :
    check_f7d5f7ad694b_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_f7d5f7ad694b_42 4999999, check_f7d5f7ad694b_42 5000000, check_f7d5f7ad694b_42 20000000, check_f7d5f7ad694b_42 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第四十四条　违反本条例规定，擅自转让无线电频率的，由无线电管理机构责令改正，没收违法所得；拒不改正的，并处违法所得一倍以上三倍以下的罚款；没有违法所得或者违法所得不足十万元的，处一万元以上十万元以下的罚款；造成严重后果的，吊销无线电频率使用许可证。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f7d5f7ad694b_44 := inBand 1000000 10000000
theorem rule_f7d5f7ad694b_44 (fen : Nat) :
    check_f7d5f7ad694b_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f7d5f7ad694b_44 999999, check_f7d5f7ad694b_44 1000000, check_f7d5f7ad694b_44 10000000, check_f7d5f7ad694b_44 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第四十八条　从事动物诊疗活动的机构，应当具备下列条件：
（一）有与动物诊疗活动相适应并符合动物防疫条件的场所；
（二）有与动物诊疗活动相适应的执业兽医；
（三）有与动物诊疗活动相适应的兽医器械和设备；
（四）有完善的管理制度。
符合上述条件的单位和个人，应当向县级以上畜牧兽医主管部门申请动物诊疗许可证，市辖区未设立畜牧兽医主管部门的，发证机关为上一级人民政府畜牧兽医主管部门。
畜牧兽医主管部门受理申请后，应当在7个工作日内完成对申请材料的审核和对动物诊疗场所的实地考查。符合规定条件的，发证机关应当向申请人颁发动物诊疗许可证；不符合条件的，书面通知申请人，并说明理由。
工作日数余量 · 「7个工作日内」
-/
def check_788e56ce49a4_48 := remaining .workday 7
theorem rule_788e56ce49a4_48 (used : Nat) :
    (∃ r : Int, check_788e56ce49a4_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_788e56ce49a4_48 .workday 6, check_788e56ce49a4_48 .workday 7, check_788e56ce49a4_48 .workday 8, check_788e56ce49a4_48 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十二条　违反本条例第十九条第一款规定的，未履行规定动物疫病的强制免疫义务，由县级以上人民政府畜牧兽医主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由县级以上人民政府畜牧兽医主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
违反本条例第十九条第四款，未按规定建立免疫档案，由县级以上人民政府畜牧兽医主管部门责令限期改正，可以处一万元以下罚款，未加施畜禽标识的，由县级以上人民政府畜牧兽医主管部门责令改正，可以处二千元以下罚款。
违反本条例第四十五条规定的，未按规定建立无害化处理台账，由县级以上人民政府畜牧兽医主管部门责令限期改正，可以处一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_788e56ce49a4_72 := inBand 100000 500000
theorem rule_788e56ce49a4_72 (fen : Nat) :
    check_788e56ce49a4_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_788e56ce49a4_72 99999, check_788e56ce49a4_72 100000, check_788e56ce49a4_72 500000, check_788e56ce49a4_72 500001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十三条　违反本条例第二十条第五款规定的，拒绝或者阻碍动物疫病预防控制机构及其工作人员对规定动物疫病监测活动的，由县级以上人民政府畜牧兽医主管部门责令改正，可以处一万元以下罚款；拒不改正的，处一万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_788e56ce49a4_73 := inBand 1000000 5000000
theorem rule_788e56ce49a4_73 (fen : Nat) :
    check_788e56ce49a4_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_788e56ce49a4_73 999999, check_788e56ce49a4_73 1000000, check_788e56ce49a4_73 5000000, check_788e56ce49a4_73 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十五条　违反本条例第二十二条第二款规定的，饲养种用、乳用动物的单位和个人，未按照国务院农业农村主管部门的要求，定期开展动物疫病检测的，或者经检测不合格而未按照规定处理的，由县级以上人民政府畜牧兽医主管部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_788e56ce49a4_75 := inBand 100000 500000
theorem rule_788e56ce49a4_75 (fen : Nat) :
    check_788e56ce49a4_75 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_788e56ce49a4_75 99999, check_788e56ce49a4_75 100000, check_788e56ce49a4_75 500000, check_788e56ce49a4_75 500001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十六条　违反本条例第二十三条规定的，未实行舍饲圈养或者定点放养的，由县级人民政府畜牧兽医主管部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_788e56ce49a4_76 := inBand 50000 200000
theorem rule_788e56ce49a4_76 (fen : Nat) :
    check_788e56ce49a4_76 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_788e56ce49a4_76 49999, check_788e56ce49a4_76 50000, check_788e56ce49a4_76 200000, check_788e56ce49a4_76 200001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十八条　违反本条例第三十九条规定的，从省外引进的种用、乳用动物，未向当地人民政府畜牧兽医主管部门报告，未按照有关规定进行隔离观察的，由县级以上人民政府畜牧兽医主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_788e56ce49a4_78 := inBand 300000 3000000
theorem rule_788e56ce49a4_78 (fen : Nat) :
    check_788e56ce49a4_78 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_788e56ce49a4_78 299999, check_788e56ce49a4_78 300000, check_788e56ce49a4_78 3000000, check_788e56ce49a4_78 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十九条　违反本条例第四十条第二款规定的，从省外输入动物、动物产品未按照有关规定向输入地动物卫生监督机构报验的，由县级以上人民政府畜牧兽医主管部门责令其到最近的动物卫生监督机构报验，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_788e56ce49a4_79 := inBand 300000 1000000
theorem rule_788e56ce49a4_79 (fen : Nat) :
    check_788e56ce49a4_79 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_788e56ce49a4_79 299999, check_788e56ce49a4_79 300000, check_788e56ce49a4_79 1000000, check_788e56ce49a4_79 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第八十条　违反本条例第四十条第四款规定的，接收未经指定道口检查并取得道口检查签章的动物、动物产品的，由县级以上人民政府畜牧兽医主管部门，处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_788e56ce49a4_80 := inBand 500000 1000000
theorem rule_788e56ce49a4_80 (fen : Nat) :
    check_788e56ce49a4_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_788e56ce49a4_80 499999, check_788e56ce49a4_80 500000, check_788e56ce49a4_80 1000000, check_788e56ce49a4_80 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第八十一条　动物诊疗机构违反本条例规定，未按照规定实施卫生安全防护、消毒、隔离和处置诊疗废弃物的，由县级以上人民政府畜牧兽医主管部门责令改正，处一千元以上一万元以下罚款。
动物诊疗机构违反本条例规定，造成动物疫病扩散的，由县级以上人民政府畜牧兽医主管部门，处一万元以上五万元以下罚款；情节严重的，由发证机关吊销动物诊疗许可证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_788e56ce49a4_81 := inBand 100000 1000000
theorem rule_788e56ce49a4_81 (fen : Nat) :
    check_788e56ce49a4_81 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_788e56ce49a4_81 99999, check_788e56ce49a4_81 100000, check_788e56ce49a4_81 1000000, check_788e56ce49a4_81 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文
第三十六条　违反本条例第二十二条第一款第一项规定，机动车排放检验机构未按照规定的排放检验方法、技术规范进行检验，可能导致不真实检验结果的，由生态环境主管部门责令改正，没收违法所得，并处十万元以上二十万元以下罚款。
违反本条例第二十二条第一款第三项、第四项规定，机动车排放检验机构未与生态环境主管部门联网并实时传送检验数据、视频和影像等信息，或者未建立机动车排放检验档案并保存检验信息和有关技术资料的，由生态环境主管部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_d42be48565b9_36 := inBand 10000000 20000000
theorem rule_d42be48565b9_36 (fen : Nat) :
    check_d42be48565b9_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_d42be48565b9_36 9999999, check_d42be48565b9_36 10000000, check_d42be48565b9_36 20000000, check_d42be48565b9_36 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第十五条　村民选举委员会应当在正式选举日的二十日前将登记参加选举的村民名单张榜公布。
对公布的名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉。村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。村民对处理决定不服的，可以自处理结果公布之日起三日内向乡、民族乡、镇的村民委员会换届选举工作指导小组申诉。乡、民族乡、镇的村民委员会换届选举工作指导小组应当自收到申诉之日起两日内作出处理决定。
村民选举委员会应当在正式选举日的七日前确定参加选举的村民名单，并发放参选证。
日数余量 · 「自名单公布之日起五日内」
-/
def check_7844bf58a150_15 := remaining .day 5
theorem rule_7844bf58a150_15 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7844bf58a150_15 .day 4, check_7844bf58a150_15 .day 5, check_7844bf58a150_15 .day 6, check_7844bf58a150_15 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第三十六条　村民委员会选举产生后，村民委员会主任应当在三日内主持召开新一届村民委员会第一次会议，确定村民委员会各成员的职责，由村民委员会成员分工负责生产经营、财务管理、治安保卫、公共卫生、计划生育、人民调解等工作。
规模较大的村需要设立下属委员会的，村民委员会成员可以兼任下属委员会的成员。
日数余量 · 「三日内」
-/
def check_7844bf58a150_36 := remaining .day 3
theorem rule_7844bf58a150_36 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7844bf58a150_36 .day 2, check_7844bf58a150_36 .day 3, check_7844bf58a150_36 .day 4, check_7844bf58a150_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第三十七条　村民委员会产生后，设村民小组的应当在十日内主持召开村民小组会议，推选产生村民小组组长。
村民小组组长的任期与村民委员会成员的任期相同，可以连选连任。
日数余量 · 「十日内」
-/
def check_7844bf58a150_37 := remaining .day 10
theorem rule_7844bf58a150_37 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7844bf58a150_37 .day 9, check_7844bf58a150_37 .day 10, check_7844bf58a150_37 .day 11, check_7844bf58a150_37 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第三十八条　村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持，由乡、民族乡、镇的人民政府监督。未能在规定期限内移交的，乡、民族乡、镇的人民政府应当督促移交。
日数余量 · 「自新一届村民委员会产生之日起十日内」
-/
def check_7844bf58a150_38 := remaining .day 10
theorem rule_7844bf58a150_38 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7844bf58a150_38 .day 9, check_7844bf58a150_38 .day 10, check_7844bf58a150_38 .day 11, check_7844bf58a150_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第三十九条　本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以要求罢免村民委员会成员。
罢免要求应当说明理由，以书面形式向村民委员会提出，同时报乡、民族乡、镇的人民政府。
乡、民族乡、镇的人民政府应当督促村民委员会完成对联名的真实性调查核实工作。确认属实的，村民委员会应当在三十日内召集登记参加选举的村民，投票表决罢免要求。
日数余量 · 「三十日内」
-/
def check_7844bf58a150_39 := remaining .day 30
theorem rule_7844bf58a150_39 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7844bf58a150_39 .day 29, check_7844bf58a150_39 .day 30, check_7844bf58a150_39 .day 31, check_7844bf58a150_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第四十条　村民委员会成员违反法律、法规及国家政策，不适合继续担任村民委员会成员的，以及失职渎职造成村民利益重大损失的，乡、民族乡、镇的人民政府可以向村民委员会提出罢免建议。
村民委员会应当在接到罢免建议之日起三十日内召集登记参加选举的村民，投票表决罢免建议。
日数余量 · 「三十日内」
-/
def check_7844bf58a150_40 := remaining .day 30
theorem rule_7844bf58a150_40 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7844bf58a150_40 .day 29, check_7844bf58a150_40 .day 30, check_7844bf58a150_40 .day 31, check_7844bf58a150_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第四十八条　村民对选举程序或者选举结果有异议的，可以向乡、民族乡、镇的人民代表大会、人民政府或者县级人民代表大会常务委员会、人民政府及其有关主管部门提出，由乡级或者县级人民政府负责调查核实，并在三十日内作出书面处理决定并告知提出异议的村民。
日数余量 · 「三十日内」
-/
def check_7844bf58a150_48 := remaining .day 30
theorem rule_7844bf58a150_48 (used : Nat) :
    (∃ r : Int, check_7844bf58a150_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7844bf58a150_48 .day 29, check_7844bf58a150_48 .day 30, check_7844bf58a150_48 .day 31, check_7844bf58a150_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级人民政府建设行政主管部门责令停止设计或者施工，限期改正，并可对当事人处以五百元至一千元的罚款：
（一）未取得设计资质证书，承担跨度、跨径超过9米和高度超过3．5米的工程以及二层以上住宅的设计任务或者未按设计资质证规定的经营范围，承担设计任务的；
（二）未按设计图纸施工或者擅自修改设计图纸的；
（三）未取得施工资质等级证书、资质审查证书或者未按规定的经营范围，承担施工任务的；
（四）未按有关技术规定施工或者使用不符合工程质量要求的建筑材料和建筑构件的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级人民政府建设行政主管部门责令停止设计或者施工，限期改正，并可对当事人处以五百元至一千元的罚款：」
-/
def check_19385eb33238_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_19385eb33238_42 (x1 x2 x3 x4 : Bool) :
    check_19385eb33238_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_19385eb33238_42, and_assoc]
example : (check_19385eb33238_42 false false false false, check_19385eb33238_42 false false false true, check_19385eb33238_42 true false false false) =
    (false, true, true) := by decide

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文
第三十三条　违反本条例规定，未经保护局审查同意，自行审批，有下列行为之一的，对有关责任人员由其所在单位或上级主管机关给予行政处分：
（一）违反本条例第十八条第二款规定，批准采伐的；
（二）违反本条例第二十条第一款规定，批准挖砂、取土、采石、开采矿藏的；
（三）违反本条例第二十一条第一款规定，批准修建宾馆、度假村、疗养院、饭店等设施的；
（四）违反本条例第二十二条规定，批准设置旅游景点、开辟旅游线路的。
任一情形 · 「违反本条例规定，未经保护局审查同意，自行审批，有下列行为之一的，对有关责任人员由其所在单位或上级主管机关给予行政处分：」
-/
def check_bed2be018281_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bed2be018281_33 (x1 x2 x3 x4 : Bool) :
    check_bed2be018281_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bed2be018281_33, and_assoc]
example : (check_bed2be018281_33 false false false false, check_bed2be018281_33 false false false true, check_bed2be018281_33 true false false false) =
    (false, true, true) := by decide

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文
第五十九条　违反本条例第三十三条第二款规定，松花江流域工业集聚区污水集中处理设施运营单位擅自停运污水处理设施的，由负有监督管理职责的部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十三条第三款规定，未按照国家有关规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_d30df981da4e_59 := inBand 10000000 50000000
theorem rule_d30df981da4e_59 (fen : Nat) :
    check_d30df981da4e_59 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d30df981da4e_59 9999999, check_d30df981da4e_59 10000000, check_d30df981da4e_59 50000000, check_d30df981da4e_59 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文
第六十条　违反本条例第四十条第二款规定，在松花江流域内，以填埋方式进行垃圾处理，未对垃圾渗滤液依法进行处置的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，并处二万元以上二十万元以下罚款。逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_d30df981da4e_60 := inBand 2000000 20000000
theorem rule_d30df981da4e_60 (fen : Nat) :
    check_d30df981da4e_60 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_d30df981da4e_60 1999999, check_d30df981da4e_60 2000000, check_d30df981da4e_60 20000000, check_d30df981da4e_60 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十四条　违反本条例第二十一条第一款规定，使用携带检疫性、危险性林业有害生物的林木种子、苗木和其他繁殖材料进行育苗和造林的，由县级以上人民政府林业主管部门责令停止造林绿化并限期销毁、赔偿损失；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_49e360636412_54 := inBand 500000 5000000
theorem rule_49e360636412_54 (fen : Nat) :
    check_49e360636412_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_49e360636412_54 499999, check_49e360636412_54 500000, check_49e360636412_54 5000000, check_49e360636412_54 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十五条　违反本条例第二十五条第四款规定，工程建设、施工单位未及时回收或者销毁废弃的松木及其制品的，由县级以上人民政府林业主管部门责令限期改正，并处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_49e360636412_55 := inBand 1000000 5000000
theorem rule_49e360636412_55 (fen : Nat) :
    check_49e360636412_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_49e360636412_55 999999, check_49e360636412_55 1000000, check_49e360636412_55 5000000, check_49e360636412_55 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十六条　违反本条例第三十五条第二款规定，实施疫木采伐的单位或者个人造成疫木流失的，由县级以上人民政府林业主管部门处五千元以上五万元以下罚款。
违反本条例第三十五条第三款规定，由县级以上人民政府林业主管部门对疫木及其剩余物予以没收和销毁。对擅自捡拾、挖掘疫木采伐剩余物的，处二千元以上一万元以下罚款；对擅自出售、收购、存放、加工和利用疫木及其剩余物的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_49e360636412_56 := inBand 500000 5000000
theorem rule_49e360636412_56 (fen : Nat) :
    check_49e360636412_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_49e360636412_56 499999, check_49e360636412_56 500000, check_49e360636412_56 5000000, check_49e360636412_56 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十七条　违反本条例第四十五条规定，擅自移动、占用、拆除或者损毁林业有害生物防治设施、标志的，由县级以上人民政府林业主管部门责令恢复，所需费用由违法者承担；拒不履行的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_49e360636412_57 := inBand 500000 3000000
theorem rule_49e360636412_57 (fen : Nat) :
    check_49e360636412_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_49e360636412_57 499999, check_49e360636412_57 500000, check_49e360636412_57 3000000, check_49e360636412_57 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十八条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令纠正，没收非法所得，造成损失的，应当责令赔偿，并处一万元以上五万元以下罚款：
（一）采取欺骗手段办理《植物检疫证书》的；
（二）伪造、涂改、买卖、转让植物检疫单证的；
（三）调（承）运应施检疫而未经检疫的林业植物及其产品的；
（四）从境外引进林木种子、苗木和其他繁殖材料后，未按规定进行隔离试种的；
（五）应施检疫的林业植物及其产品的生产经营者，在生产和经营之前未向所在地森防检疫机构备案的，在生产期间或者调运前未申请产地检疫的；
（六）擅自开拆产品包装，调换林业植物及其产品，或者擅自改变林业植物及其产品规定用途的；
（七）从松材线虫病疫区调运松科植物及其制品的；
（八）从美国白蛾疫区调运带土坨的苗木、树木的。
对违反规定调运的林业植物及其产品，林业主管部门有权予以封存、没收、销毁，或者责令限期除害处理、改变用途，销毁所需费用由责任人承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_49e360636412_58 := inBand 1000000 5000000
theorem rule_49e360636412_58 (fen : Nat) :
    check_49e360636412_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_49e360636412_58 999999, check_49e360636412_58 1000000, check_49e360636412_58 5000000, check_49e360636412_58 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十九条　有下列行为之一的，县级以上人民政府林业主管部门应当责令整改、赔偿损失，并处二千元以上五万元以下罚款：
（一）发生林业有害生物不除治或者除治不力，造成林业有害生物蔓延成灾的；
（二）隐瞒或者虚报林业有害生物灾（疫）情，造成林业有害生物蔓延成灾的；
（三）使用国家明令禁止的药剂进行林业有害生物防治的。
任一情形 · 「有下列行为之一的，县级以上人民政府林业主管部门应当责令整改、赔偿损失，并处二千元以上五万元以下罚款：」
-/
def check_49e360636412_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_49e360636412_59 (x1 x2 x3 : Bool) :
    check_49e360636412_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_49e360636412_59, and_assoc]
example : (check_49e360636412_59 false false false, check_49e360636412_59 false false true, check_49e360636412_59 true false false) =
    (false, true, true) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第六十二条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_49e360636412_62 := reached 20211001
theorem rule_49e360636412_62 (d : Nat) (h : check_49e360636412_62 d) (later : Nat) (le : d ≤ later) :
    check_49e360636412_62 later := reached_later h le
example : ¬ check_49e360636412_62 20210930 ∧ check_49e360636412_62 20211001 := by
  unfold check_49e360636412_62 reached
  decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文
第四十八条　违反本条例第十二条第一款第二项、第三项规定，携带、引进外来林木种质资源、转基因林木种质资源进入林木种质资源库、林木种质资源保护区、林木种质资源保护地，或者擅自在林木种质资源库、林木种质资源保护区、林木种质资源保护地内培植、繁殖各类外来林木种质资源、转基因林木种质资源的，由县级以上人民政府林业和草原主管部门责令停止违法行为，没收违法所得和种子，并处一万元以上三万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5ef15016643f_48 := inBand 1000000 3000000
theorem rule_5ef15016643f_48 (fen : Nat) :
    check_5ef15016643f_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5ef15016643f_48 999999, check_5ef15016643f_48 1000000, check_5ef15016643f_48 3000000, check_5ef15016643f_48 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文
第四十九条　违反本条例第三十四条规定，拒绝、阻挠林业和草原主管部门依法实施监督检查的，处五千元以上五万元以下罚款，可以责令停产停业整顿；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5ef15016643f_49 := inBand 500000 5000000
theorem rule_5ef15016643f_49 (fen : Nat) :
    check_5ef15016643f_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5ef15016643f_49 499999, check_5ef15016643f_49 500000, check_5ef15016643f_49 5000000, check_5ef15016643f_49 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文
第五十条　违反本条例规定，县级以上人民政府林业和草原主管部门工作人员有下列行为之一的，依法给予处分：
（一）不依照法定条件、程序和期限实施行政许可的；
（二）从事或者参与林木种子生产经营活动的；
（三）发现违法行为或者接到对违法行为的举报不依法予以查处的；
（四）其他未依照法律、法规规定履行职责的行为。
任一情形 · 「违反本条例规定，县级以上人民政府林业和草原主管部门工作人员有下列行为之一的，依法给予处分：」
-/
def check_5ef15016643f_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5ef15016643f_50 (x1 x2 x3 x4 : Bool) :
    check_5ef15016643f_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5ef15016643f_50, and_assoc]
example : (check_5ef15016643f_50 false false false false, check_5ef15016643f_50 false false false true, check_5ef15016643f_50 true false false false) =
    (false, true, true) := by decide

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文
第十九条　经技术审查后，起草单位应当将根据技术审查意见修改完善的地方标准报批稿、编制说明、技术审查意见等材料报送立项的标准化主管部门审核。
省、市（州）人民政府标准化主管部门应当自收到地方标准报批材料之日起三十日内，对制定程序合法性、材料完整性以及编写规范性进行审核。审核通过的，按照有关规定予以编号发布；审核未通过的，退回并说明理由。
日数余量 · 「自收到地方标准报批材料之日起三十日内」
-/
def check_ba6f621dd53e_19 := remaining .day 30
theorem rule_ba6f621dd53e_19 (used : Nat) :
    (∃ r : Int, check_ba6f621dd53e_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ba6f621dd53e_19 .day 29, check_ba6f621dd53e_19 .day 30, check_ba6f621dd53e_19 .day 31, check_ba6f621dd53e_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文
第五十六条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_ba6f621dd53e_56 := reached 20230701
theorem rule_ba6f621dd53e_56 (d : Nat) (h : check_ba6f621dd53e_56 d) (later : Nat) (le : d ≤ later) :
    check_ba6f621dd53e_56 later := reached_later h le
example : ¬ check_ba6f621dd53e_56 20230630 ∧ check_ba6f621dd53e_56 20230701 := by
  unfold check_ba6f621dd53e_56 reached
  decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文
第五十二条　违反本条例规定，森林防火期内，未经批准擅自在森林防火区内野外用火的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款。
罚款区间 · 「二百元以上三千元以下罚款」
-/
def check_016e878c4211_52 := inBand 20000 300000
theorem rule_016e878c4211_52 (fen : Nat) :
    check_016e878c4211_52 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_016e878c4211_52 19999, check_016e878c4211_52 20000, check_016e878c4211_52 300000, check_016e878c4211_52 300001) =
    (false, true, true, false) := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文
第五十三条　违反本条例规定，森林防火区内的有关单位或者个人拒绝接受森林防火检查或者接到森林火灾隐患整改通知书逾期不消除火灾隐患的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处五千元以上一万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_016e878c4211_53 := inBand 20000 200000
theorem rule_016e878c4211_53 (fen : Nat) :
    check_016e878c4211_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_016e878c4211_53 19999, check_016e878c4211_53 20000, check_016e878c4211_53 200000, check_016e878c4211_53 200001) =
    (false, true, true, false) := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文
第五十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处二千元以上五千元以下罚款：
（一）森林防火期内，森林、林木、林地的经营管理单位和个人未设置森林防火警示宣传标志的；
（二）森林高火险期内，未经批准擅自进入森林高火险区活动的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令改正，给予警告，对个人并处二百元以上二千元以下罚款，对单位并处二千元以上五千元以下罚款：」
-/
def check_016e878c4211_54 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_016e878c4211_54 (x1 x2 : Bool) :
    check_016e878c4211_54 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_016e878c4211_54]
example : (check_016e878c4211_54 false false, check_016e878c4211_54 false true, check_016e878c4211_54 true false) =
    (false, true, true) := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文
第五十六条　违反本条例规定，破坏和侵占森林防火设施设备的，由县级以上人民政府林业主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者采取其他补救措施的，由林业主管部门依法申请人民法院强制执行，对个人处二百元以上两千元以下罚款，对单位处一万元以上三万元以下罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「二百元以上两千元以下罚款」
-/
def check_016e878c4211_56 := inBand 20000 200000
theorem rule_016e878c4211_56 (fen : Nat) :
    check_016e878c4211_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_016e878c4211_56 19999, check_016e878c4211_56 20000, check_016e878c4211_56 200000, check_016e878c4211_56 200001) =
    (false, true, true, false) := by decide

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文
第四十条　具有下列情形之一的，当事人可以依法申请行政复议或者提起行政诉讼：
（一）按照本条例的规定申请办理审批手续或者领取有关证件，卫生行政部门不予批准或者发放证件的；
（二）卫生行政部门办理审批、发证手续超过规定期限的；
（三）对于行政处罚决定不服的。
任一情形 · 「具有下列情形之一的，当事人可以依法申请行政复议或者提起行政诉讼：」
-/
def check_ef929c25537b_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ef929c25537b_40 (x1 x2 x3 : Bool) :
    check_ef929c25537b_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ef929c25537b_40, and_assoc]
example : (check_ef929c25537b_40 false false false, check_ef929c25537b_40 false false true, check_ef929c25537b_40 true false false) =
    (false, true, true) := by decide

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文
第五十七条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_a981f432ac65_57 := reached 20260901
theorem rule_a981f432ac65_57 (d : Nat) (h : check_a981f432ac65_57 d) (later : Nat) (le : d ≤ later) :
    check_a981f432ac65_57 later := reached_later h le
example : ¬ check_a981f432ac65_57 20260831 ∧ check_a981f432ac65_57 20260901 := by
  unfold check_a981f432ac65_57 reached
  decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文
第三十六条　违反本条例建筑节能相关规定，有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门按照以下规定处罚：
（一）建设单位明示或者暗示设计单位、施工单位违反民用建筑节能强制性标准进行设计、施工，或者自行采购的墙体材料、保温系统材料、门窗、采暖制冷系统和照明设备，不符合施工图设计文件要求的，责令改正，处二十万元以上三十万元以下罚款；情节严重的，处三十万元以上五十万元以下罚款；
（二）设计单位未按照民用建筑节能强制性标准进行设计的，责令改正，处十万元以上二十万元以下罚款；情节严重的，处二十万元以上三十万元以下罚款，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（三）施工图设计文件审查机构审查通过未达到民用建筑节能强制性标准设计文件的，责令改正，处三万元罚款，并记入信用档案；情节严重的，省人民政府住房和城乡建设主管部门不再将其列入审查机构名录；
（四）施工单位未按照民用建筑节能强制性标准进行施工的，责令改正，处建设项目合同价款百分之二以上百分之四以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（五）工程监理单位未按照民用建筑节能强制性标准实施监理或者在墙体、屋面的保温工程施工时，未采取旁站、巡视和平行检验等形式实施监理的，责令限期改正；逾期未改正的，处十万元以上二十万元以下罚款；情节严重的，处二十万元以上三十万元以下罚款，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（六）房地产开发企业在销售商品房时，未公示或者未在商品房买卖合同、住宅质量保证书和住宅使用说明书中载明所售商品房的能耗指标等基本信息，公示或者载明的所售商品房能源消耗指标与实际能源消耗不符的，责令限期改正；逾期未改正的，处交付使用的房屋销售总额百分之二以下罚款；情节严重的，由颁发资质证书的部门降低资质等级或者吊销资质证书。
任一情形 · 「违反本条例建筑节能相关规定，有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门按照以下规定处罚：」
-/
def check_c31abd5f85ef_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c31abd5f85ef_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c31abd5f85ef_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c31abd5f85ef_36, and_assoc]
example : (check_c31abd5f85ef_36 false false false false false false, check_c31abd5f85ef_36 false false false false false true, check_c31abd5f85ef_36 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文
第四十三条　违反本条例第二十三条规定，在机场净空保护区域内从事禁止活动的，由机场所在地县级以上人民政府责令改正；情节严重的，处二万元以上五万元以下罚款；情节特别严重的，处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_91b31d7a41ce_43 := inBand 2000000 5000000
theorem rule_91b31d7a41ce_43 (fen : Nat) :
    check_91b31d7a41ce_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_91b31d7a41ce_43 1999999, check_91b31d7a41ce_43 2000000, check_91b31d7a41ce_43 5000000, check_91b31d7a41ce_43 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文
第四十四条　违反本条例第三十六条规定，未征得机场管理机构同意在机场内从事相关活动的，由机场管理机构责令改正；拒不改正的，违反第一项、第二项、第三项规定的，处二百元以上五百元以下罚款；违反第四项、第五项规定的，处一千元以上一万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_91b31d7a41ce_44 := inBand 20000 50000
theorem rule_91b31d7a41ce_44 (fen : Nat) :
    check_91b31d7a41ce_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_91b31d7a41ce_44 19999, check_91b31d7a41ce_44 20000, check_91b31d7a41ce_44 50000, check_91b31d7a41ce_44 50001) =
    (false, true, true, false) := by decide

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文
第七十四条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_18a634f3a76b_74 := reached 20261101
theorem rule_18a634f3a76b_74 (d : Nat) (h : check_18a634f3a76b_74 d) (later : Nat) (le : d ≤ later) :
    check_18a634f3a76b_74 later := reached_later h le
example : ¬ check_18a634f3a76b_74 20261031 ∧ check_18a634f3a76b_74 20261101 := by
  unfold check_18a634f3a76b_74 reached
  decide

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文
第二十六条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_948b9a0cbd3d_26 := reached 20240501
theorem rule_948b9a0cbd3d_26 (d : Nat) (h : check_948b9a0cbd3d_26 d) (later : Nat) (le : d ≤ later) :
    check_948b9a0cbd3d_26 later := reached_later h le
example : ¬ check_948b9a0cbd3d_26 20240430 ∧ check_948b9a0cbd3d_26 20240501 := by
  unfold check_948b9a0cbd3d_26 reached
  decide

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文
第十条　省气象主管机构审批迁移一般气象台站及其设施，必须按照国家气象探测环境技术要求进行选址，并在二十个工作日内办理完结。选址符合技术要求的，予以批准；不符合技术要求的，不予批准并在规定的期限内书面通知申请人。
工作日数余量 · 「二十个工作日内」
-/
def check_9f629c603d43_10 := remaining .workday 20
theorem rule_9f629c603d43_10 (used : Nat) :
    (∃ r : Int, check_9f629c603d43_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_9f629c603d43_10 .workday 19, check_9f629c603d43_10 .workday 20, check_9f629c603d43_10 .workday 21, check_9f629c603d43_10 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文
第五十二条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关部门，按照职责权限责令停止违法行为，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任：
（一）在雷电防护装置检测中弄虚作假的；
（二）无资质或者超越资质许可范围从事雷电防护装置检测的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fa80754e2ce7_52 := inBand 5000000 10000000
theorem rule_fa80754e2ce7_52 (fen : Nat) :
    check_fa80754e2ce7_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fa80754e2ce7_52 4999999, check_fa80754e2ce7_52 5000000, check_fa80754e2ce7_52 10000000, check_fa80754e2ce7_52 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文
第五十三条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以处五万元以下的罚款：
（一）擅自向社会发布气象灾害预警信息的；
（二）广播、电视、报纸、电信、网络等媒体未按照要求播发、刊登气象灾害预警信息的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以处五万元以下的罚款：」
-/
def check_fa80754e2ce7_53 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_fa80754e2ce7_53 (x1 x2 x3 : Bool) :
    check_fa80754e2ce7_53 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_fa80754e2ce7_53, and_assoc]
example : (check_fa80754e2ce7_53 false false false, check_fa80754e2ce7_53 false false true, check_fa80754e2ce7_53 true false false) =
    (false, true, true) := by decide

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文
第五十七条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_fa80754e2ce7_57 := reached 20250501
theorem rule_fa80754e2ce7_57 (d : Nat) (h : check_fa80754e2ce7_57 d) (later : Nat) (le : d ≤ later) :
    check_fa80754e2ce7_57 later := reached_later h le
example : ¬ check_fa80754e2ce7_57 20250430 ∧ check_fa80754e2ce7_57 20250501 := by
  unfold check_fa80754e2ce7_57 reached
  decide

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文
第二十八条　违反本条例第十四条规定，危害气象设施的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，对违法单位处1万元以上3万元以下罚款，对违法个人处100元以上500元以下罚款；情节严重的，对违法单位处3万元以上4万元以下罚款，对违法个人处500元以上800元以下罚款；情节特别严重的，对违法单位处4万元以上5万元以下罚款，对违法个人处800元以上1000元以下罚款；造成损害的，依法承担赔偿责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_0821c50c221d_28 := inBand 1000000 3000000
theorem rule_0821c50c221d_28 (fen : Nat) :
    check_0821c50c221d_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0821c50c221d_28 999999, check_0821c50c221d_28 1000000, check_0821c50c221d_28 3000000, check_0821c50c221d_28 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文
第二十九条　违反本条例第十五条、第十六条、第十七条、第十八条、第十九条规定，危害气象探测环境的，由气象主管机构责令停止违法行为，限期拆除或者恢复原状，情节严重的，对违法单位处2万元以上3万元以下罚款，对违法个人处200元以上2000元以下罚款；情节特别严重的，对违法单位处3万元以上5万元以下罚款，对违法个人处2000元以上5000元以下罚款；逾期拒不拆除或者恢复原状的，由气象主管机构依法申请人民法院强制执行；造成损害的，依法承担赔偿责任。
罚款区间 · 「2万元以上3万元以下罚款」
-/
def check_0821c50c221d_29 := inBand 2000000 3000000
theorem rule_0821c50c221d_29 (fen : Nat) :
    check_0821c50c221d_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_0821c50c221d_29 1999999, check_0821c50c221d_29 2000000, check_0821c50c221d_29 3000000, check_0821c50c221d_29 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文
第三十二条　本条例自2016年1月1日起施行。
施行日 · 「本条例自2016年1月1日起施行。」
-/
def check_0821c50c221d_32 := reached 20160101
theorem rule_0821c50c221d_32 (d : Nat) (h : check_0821c50c221d_32 d) (later : Nat) (le : d ≤ later) :
    check_0821c50c221d_32 later := reached_later h le
example : ¬ check_0821c50c221d_32 20151231 ∧ check_0821c50c221d_32 20160101 := by
  unfold check_0821c50c221d_32 reached
  decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第五十四条　违反本条例规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并按照以下标准处罚:
（一）对个人采挖量在三百立方米以下的，处一千元以上五千元以下的罚款；三百立方米至五百立方米的，处五千元以上七千元以下的罚款；五百立方米以上的，处七千元以上一万元以下的罚款；
（二）对单位采挖量在一千立方米以下的，处二万元以上五万元以下的罚款；一千立方米至五千立方米的，处五万元以上十万元以下的罚款；五千立方米以上的，处十万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_090c60e210c8_54 := inBand 100000 500000
theorem rule_090c60e210c8_54 (fen : Nat) :
    check_090c60e210c8_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_090c60e210c8_54 99999, check_090c60e210c8_54 100000, check_090c60e210c8_54 500000, check_090c60e210c8_54 500001) =
    (false, true, true, false) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第五十五条　违反本条例规定，在二十度以上陡坡地开垦种植农作物，或者在禁止开垦、开发的植物保护带内开垦、开发的，由县级以上人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，可以对个人处每平方米一元以上二元以下的罚款，对单位处每平方米二元以上十元以下的罚款。
罚款区间 · 「一元以上二元以下的罚款」
-/
def check_090c60e210c8_55 := inBand 100 200
theorem rule_090c60e210c8_55 (fen : Nat) :
    check_090c60e210c8_55 fen = true ↔ 100 ≤ fen ∧ fen - 100 ≤ 100 :=
  offset_iff 100 200 fen (by decide)
example : (check_090c60e210c8_55 99, check_090c60e210c8_55 100, check_090c60e210c8_55 200, check_090c60e210c8_55 201) =
    (false, true, true, false) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第五十八条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办手续；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分:
（一）依法应当编制水土保持方案的，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）生产建设项目的地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改的水土保持方案未经原审批机关批准的；
（三）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
违反前款各项规定，逾期不补办手续的，按照以下标准处罚:
（一）征占地面积五公顷以下或者挖填土石方总量五万立方米以下的生产建设项目，处五万元的罚款；
（二）征占地面积五公顷以上二十公顷以下或者挖填土石方总量五万立方米以上二十万立方米以下的生产建设项目，处五万元以上十五万元以下的罚款；
（三）征占地面积二十公顷以上五十公顷以下或者挖填土石方总量二十万立方米以上五十万立方米以下的生产建设项目，处十五万元以上三十万元以下的罚款；
（四）征占地面积五十公顷以上或者挖填土石方总量五十万立方米以上的生产建设项目，处三十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_090c60e210c8_58 := inBand 5000000 15000000
theorem rule_090c60e210c8_58 (fen : Nat) :
    check_090c60e210c8_58 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_090c60e210c8_58 4999999, check_090c60e210c8_58 5000000, check_090c60e210c8_58 15000000, check_090c60e210c8_58 15000001) =
    (false, true, true, false) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第五十九条　违反本条例规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由县级以上人民政府水行政主管部门责令停止生产或者使用，直至验收合格，并按照以下标准处罚:
（一）征占地面积五公顷以下或者挖填土石方总量五万立方米以下的生产建设项目，处五万元的罚款；
（二）征占地面积五公顷以上二十公顷以下或者挖填土石方总量五万立方米以上二十万立方米以下的生产建设项目，处五万元以上十五万元以下的罚款；
（三）征占地面积二十公顷以上五十公顷以下或者挖填土石方总量二十万立方米以上五十万立方米以下的生产建设项目，处十五万元以上三十万元以下的罚款；
（四）征占地面积五十公顷以上或者挖填土石方总量五十万立方米以上的生产建设项目，处三十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_090c60e210c8_59 := inBand 5000000 15000000
theorem rule_090c60e210c8_59 (fen : Nat) :
    check_090c60e210c8_59 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_090c60e210c8_59 4999999, check_090c60e210c8_59 5000000, check_090c60e210c8_59 15000000, check_090c60e210c8_59 15000001) =
    (false, true, true, false) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第六十条　违反本条例规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，按照倾倒数量处每立方米十元以上二十元以下的罚款；逾期仍不清理的，县级以上人民政府水行政主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
罚款区间 · 「十元以上二十元以下的罚款」
-/
def check_090c60e210c8_60 := inBand 1000 2000
theorem rule_090c60e210c8_60 (fen : Nat) :
    check_090c60e210c8_60 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_090c60e210c8_60 999, check_090c60e210c8_60 1000, check_090c60e210c8_60 2000, check_090c60e210c8_60 2001) =
    (false, true, true, false) := by decide

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文
第二十一条　有下列情形之一的，使用水文监测资料应当采用最近三十年以上系列：
（一）编制重要规划的；
（二）进行重点建设项目规划、立项、可行性研究、设计等前期工作的；
（三）进行水资源调查评价、建设项目水资源论证、入河排污口设置论证、环境影响评价，水量分配方案、水量调度预案编制，水功能区纳污总量限制指标制订的；
（四）编制防汛、抗旱预案，进行防洪影响评价的；
（五）编制水土保持方案，设计水土保持工程的；
（六）其他使用水文监测资料的。
任一情形 · 「有下列情形之一的，使用水文监测资料应当采用最近三十年以上系列：」
-/
def check_fdf66984b7a3_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fdf66984b7a3_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fdf66984b7a3_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fdf66984b7a3_21, and_assoc]
example : (check_fdf66984b7a3_21 false false false false false false, check_fdf66984b7a3_21 false false false false false true, check_fdf66984b7a3_21 true false false false false false) =
    (false, true, true) := by decide

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文
第三十条　在水网工程管理范围和保护范围内禁止从事下列行为：
（一）在水网工程保护范围内从事影响工程运行、危害工程安全和供水安全的爆破、钻探、采石、挖砂、打井、挖塘、取土、建房、修坟、挖沟、堆放大宗物料等活动；
（二）侵占、毁坏输水渠道（管道）、闸门、专用输电线路、专用通信线路等水网工程设施；
（三）移动、覆盖、涂改、损毁标识标牌；
（四）其他影响工程安全运行的行为。
禁止行为 · 「在水网工程管理范围和保护范围内禁止从事下列行为：」
-/
def check_c24229e3dc52_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c24229e3dc52_30 (x1 x2 x3 x4 : Bool) :
    check_c24229e3dc52_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c24229e3dc52_30, and_assoc]
example : (check_c24229e3dc52_30 false false false false, check_c24229e3dc52_30 false false false true, check_c24229e3dc52_30 true false false false) =
    (false, true, true) := by decide

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文
第四十五条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_c24229e3dc52_45 := reached 20240801
theorem rule_c24229e3dc52_45 (d : Nat) (h : check_c24229e3dc52_45 d) (later : Nat) (le : d ≤ later) :
    check_c24229e3dc52_45 later := reached_later h le
example : ¬ check_c24229e3dc52_45 20240731 ∧ check_c24229e3dc52_45 20240801 := by
  unfold check_c24229e3dc52_45 reached
  decide

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文
第二十九条　取得水能资源开发利用权的单位和个人具有下列情形之一的，由原批准机关依法收回水能资源开发利用权：
（一）自取得水能资源开发利用权之日起，二年以上未开工建设的；
（二）工程开工建设后，非因不可抗力停工二年以上或者超过批准竣工期限三年以上未竣工的；
（三）停产三年未恢复生产的。
任一情形 · 「取得水能资源开发利用权的单位和个人具有下列情形之一的，由原批准机关依法收回水能资源开发利用权：」
-/
def check_a85a2dc4d327_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a85a2dc4d327_29 (x1 x2 x3 : Bool) :
    check_a85a2dc4d327_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a85a2dc4d327_29, and_assoc]
example : (check_a85a2dc4d327_29 false false false, check_a85a2dc4d327_29 false false true, check_a85a2dc4d327_29 true false false) =
    (false, true, true) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文
第三十四条　有下列情形之一的，禁止渡船航行：
（一）乘客与大牲畜混载的；
（二）装载不当影响渡运安全的；
（三）遇有洪水、大雾、大雪、大风、大雨、能见度不良等妨碍渡运安全情形的；
（四）渡船的航行、救生、消防等设备不符合国家规定的。
任一情形 · 「有下列情形之一的，禁止渡船航行：」
-/
def check_b768892dad70_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b768892dad70_34 (x1 x2 x3 x4 : Bool) :
    check_b768892dad70_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b768892dad70_34, and_assoc]
example : (check_b768892dad70_34 false false false false, check_b768892dad70_34 false false false true, check_b768892dad70_34 true false false false) =
    (false, true, true) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文
第三十七条　违反本条例第六条规定，未经许可，擅自从事营业性水路运输的，由县级以上人民政府交通运输主管部门责令停止违法行为，没收违法所得，违法所得三万元以上的，并处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足三万元的，处三万元以上十五万元以下的罚款。
罚款区间 · 「三万元以上十五万元以下的罚款」
-/
def check_b768892dad70_37 := inBand 3000000 15000000
theorem rule_b768892dad70_37 (fen : Nat) :
    check_b768892dad70_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_b768892dad70_37 2999999, check_b768892dad70_37 3000000, check_b768892dad70_37 15000000, check_b768892dad70_37 15000001) =
    (false, true, true, false) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文
第三十八条　违反本条例第八条规定，从事水路运输活动，不使用省级统一票据或者不按规定报送统计数据的，由县级以上人民政府交通运输主管部门责令立即改正，并处三百元以上五百元以下的罚款。
罚款区间 · 「三百元以上五百元以下的罚款」
-/
def check_b768892dad70_38 := inBand 30000 50000
theorem rule_b768892dad70_38 (fen : Nat) :
    check_b768892dad70_38 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_b768892dad70_38 29999, check_b768892dad70_38 30000, check_b768892dad70_38 50000, check_b768892dad70_38 50001) =
    (false, true, true, false) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文
第三十九条　违反本条例第十四条第一款规定，未经批准变更港口岸线使用范围和使用功能的，由县级以上人民政府交通运输主管部门责令限期改正，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_b768892dad70_39 := inBand 1000000 3000000
theorem rule_b768892dad70_39 (fen : Nat) :
    check_b768892dad70_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b768892dad70_39 999999, check_b768892dad70_39 1000000, check_b768892dad70_39 3000000, check_b768892dad70_39 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第四十八条　违反本条例第十三条规定，由县级以上人民政府水行政主管部门责令其纠正违法行为，恢复原状，并按照下列规定予以处罚：
（一）擅自移动、损毁界碑界桩、标识的，可以处一千元以上五千元以下罚款；
（二）损毁河道堤防（包括护坡工程、管理设施等）、护岸、闸坝等水利工程以及防汛通讯、照明、测量等设施的，可以处一万元以上五万元以下罚款。
滥伐、盗伐护堤护岸工程林木的，由县级以上林业和草原主管部门依据有关法律、法规进行处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_01dab53e3469_48 := inBand 100000 500000
theorem rule_01dab53e3469_48 (fen : Nat) :
    check_01dab53e3469_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_01dab53e3469_48 99999, check_01dab53e3469_48 100000, check_01dab53e3469_48 500000, check_01dab53e3469_48 500001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第四十九条　违反本条例第十四条规定，在河道管理范围内有下列行为之一的，由县级以上人民政府水行政主管部门责令其纠正违法行为，恢复原状，并视情节和危害程度，可以处一万元以上五万元以下罚款：
（一）修建围堤、阻水渠道、阻水道路的；
（二）种植树木和高杆农作物、芦苇、杞柳、荻柴的（护堤护岸工程林木除外）
（三）设置拦河渔具的；
（四）弃置矿渣、石渣、煤灰、泥土、粪污、垃圾等的。
对可能导致水体污染的行为，依据水污染防治的法律、法规进行处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01dab53e3469_49 := inBand 1000000 5000000
theorem rule_01dab53e3469_49 (fen : Nat) :
    check_01dab53e3469_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01dab53e3469_49 999999, check_01dab53e3469_49 1000000, check_01dab53e3469_49 5000000, check_01dab53e3469_49 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十条　违反本条例第十五条规定，在堤防和护堤地上开荒种地、开渠、钻探、打井、取土、采石、爆破、挖窖、建房（堤防管理房除外）、存放物料、放牧、葬坟、晒粮、挖筑鱼塘、开展集市贸易（城区堤路结合的堤防除外）、开采地下资源、进行考古发掘以及其他影响堤防安全活动的，由县级以上人民政府水行政主管部门责令其纠正违法行为，恢复原状，采取补救措施，没收非法所得，赔偿损失，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01dab53e3469_50 := inBand 1000000 5000000
theorem rule_01dab53e3469_50 (fen : Nat) :
    check_01dab53e3469_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01dab53e3469_50 999999, check_01dab53e3469_50 1000000, check_01dab53e3469_50 5000000, check_01dab53e3469_50 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十一条　违反本条例第十六条规定，在河道管理范围内，未经批准弃置砂石或者淤泥；爆破、钻探、挖筑鱼塘；在河道滩地存放物料、修建厂房和其他建筑设施；在河道滩地开采地下资源及进行考古发掘；利用河道从事漂流或者其他文化、体育、旅游项目的，由县级以上人民政府水行政主管部门责令其纠正违法行为，恢复原状，采取补救措施，没收非法所得，赔偿损失，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_01dab53e3469_51 := inBand 1000000 5000000
theorem rule_01dab53e3469_51 (fen : Nat) :
    check_01dab53e3469_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_01dab53e3469_51 999999, check_01dab53e3469_51 1000000, check_01dab53e3469_51 5000000, check_01dab53e3469_51 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
