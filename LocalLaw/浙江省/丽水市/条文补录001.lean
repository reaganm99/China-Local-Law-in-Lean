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

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第十三条　经依法批准的传统村落保护发展规划，不得擅自修改。
具有下列情形之一，确需修改保护发展规划的，应当按照原审批程序报送审批：
（一）传统村落保护发展规划所依据的法律、法规或者上位规划发生调整，影响原规划实施的；
（二）因自然灾害或者重大事故等原因，致使传统村落保护发展规划的内容需要作出重大调整的；
（三）因国家、省重大工程建设，确需修改的；
（四）其他经县（市、区）人民政府论证后确需修改的。
任一情形 · 「具有下列情形之一，确需修改保护发展规划的，应当按照原审批程序报送审批：」
-/
def check_7902e4e621f0_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7902e4e621f0_13 (x1 x2 x3 x4 : Bool) :
    check_7902e4e621f0_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7902e4e621f0_13, and_assoc]
example : (check_7902e4e621f0_13 false false false false, check_7902e4e621f0_13 false false false true, check_7902e4e621f0_13 true false false false) =
    (false, true, true) := by decide

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第三十五条　违反本条例第十七条规定，在传统村落核心保护区，改建、重建、修缮和装饰装修建（构）筑物，设置标识、广告等，不符合传统村落保护发展规划要求，并与村落传统风貌不相协调的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处五百元以上五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_7902e4e621f0_35 := inBand 1000000 10000000
theorem rule_7902e4e621f0_35 (fen : Nat) :
    check_7902e4e621f0_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7902e4e621f0_35 999999, check_7902e4e621f0_35 1000000, check_7902e4e621f0_35 10000000, check_7902e4e621f0_35 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第三十六条　违反本条例第二十四条第一项规定，擅自拆除、迁建传统建筑的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上二十万元以下的罚款，对个人并处二万元以上十万元以下的罚款。
违反本条例第二十四条第二项或者第四项规定，破坏传统建筑的整体风貌或者转让传统建筑的构件的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处一万元以上十万元以下的罚款，对个人并处五百元以上五千元以下的罚款。
违反本条例第二十四条第五项规定，在传统建筑上刻划、涂污的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处五十元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_7902e4e621f0_36 := inBand 5000000 20000000
theorem rule_7902e4e621f0_36 (fen : Nat) :
    check_7902e4e621f0_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7902e4e621f0_36 4999999, check_7902e4e621f0_36 5000000, check_7902e4e621f0_36 20000000, check_7902e4e621f0_36 20000001) =
    (false, true, true, false) := by decide

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第三十七条　市、县（市、区）人民政府、有关部门、乡（镇）人民政府、街道办事处及其工作人员在传统村落保护中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）未按照法定程序组织编制或者擅自修改传统村落保护发展规划的；
（二）不依法履行审批职责的；
（三）发现违法行为不依法查处的；
（四）不依法履行监督管理职责的；
（五）其他玩忽职守、徇私舞弊、滥用职权的行为。
任一情形 · 「市、县（市、区）人民政府、有关部门、乡（镇）人民政府、街道办事处及其工作人员在传统村落保护中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_7902e4e621f0_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7902e4e621f0_37 (x1 x2 x3 x4 x5 : Bool) :
    check_7902e4e621f0_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7902e4e621f0_37, and_assoc]
example : (check_7902e4e621f0_37 false false false false false, check_7902e4e621f0_37 false false false false true, check_7902e4e621f0_37 true false false false false) =
    (false, true, true) := by decide

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文
第四十条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_7902e4e621f0_40 := reached 20191101
theorem rule_7902e4e621f0_40 (d : Nat) (h : check_7902e4e621f0_40 d) (later : Nat) (le : d ≤ later) :
    check_7902e4e621f0_40 later := reached_later h le
example : ¬ check_7902e4e621f0_40 20191031 ∧ check_7902e4e621f0_40 20191101 := by
  unfold check_7902e4e621f0_40 reached
  decide

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文
第三十九条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_c473d4a755b9_39 := reached 20231201
theorem rule_c473d4a755b9_39 (d : Nat) (h : check_c473d4a755b9_39 d) (later : Nat) (le : d ≤ later) :
    check_c473d4a755b9_39 later := reached_later h le
example : ¬ check_c473d4a755b9_39 20231130 ∧ check_c473d4a755b9_39 20231201 := by
  unfold check_c473d4a755b9_39 reached
  decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文
第二十条　南明湖区域内禁止下列行为：
（一）炸鱼、毒鱼、电鱼，使用地笼网、绝户网及其他破坏渔业资源和渔业水域生态环境的禁用渔具和方法进行捕鱼；
（二）采砂、采石；
（三）向水体或者沿岸排放、倾倒有毒有害物质、垃圾、动物尸体等废弃物以及不符合排放标准的污水；
（四）擅自占用广场、步道、水域经营；
（五）违反噪声管理有关法律、法规规定进行娱乐健身等活动，干扰他人正常生活；
（六）破坏草坪、绿篱、花卉、树木以及其他损坏植被或者绿化设施的行为；
（七）损毁、擅自拆除或者移动水闸、桥梁、道路、涵洞、堤岸、码头、栏杆、雕塑等设施；
（八）擅自引入、放生外来水生物种；
（九）燃放孔明灯等产生或者使用明火且不可控制的空中漂移物；
（十）进行投饵式水产养殖，新建畜禽养殖场；
（十一）擅自设置、移动、涂改或者损毁界标；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「南明湖区域内禁止下列行为：」
-/
def check_2e6147f04e90_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_2e6147f04e90_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_2e6147f04e90_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_2e6147f04e90_20, and_assoc]
example : (check_2e6147f04e90_20 false false false false false false false false false false false false, check_2e6147f04e90_20 false false false false false false false false false false false true, check_2e6147f04e90_20 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文
第二十四条　在划定的禁止区域内游泳的，由南明湖保护管理部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
在划定的禁止区域内垂钓的，由南明湖保护管理部门没收钓具、渔获物，可以并处五十元以上二百元以下罚款。
违反本条例第二十条第八项规定，擅自引入、放生外来水生物种的，依照《中华人民共和国生态环境法典》第一千二百一十三条的规定予以处罚。
违反本条例第二十条第十项规定，进行投饵式水产养殖的，由南明湖保护管理部门责令停止违法行为，可以处五百元以上五千元以下罚款。
违反本条例第二十条第十一项规定，擅自设置、移动、涂改或者损毁界标的，由南明湖保护管理部门责令改正，恢复原状，可以处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_2e6147f04e90_24 := inBand 50000 500000
theorem rule_2e6147f04e90_24 (fen : Nat) :
    check_2e6147f04e90_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_2e6147f04e90_24 49999, check_2e6147f04e90_24 50000, check_2e6147f04e90_24 500000, check_2e6147f04e90_24 500001) =
    (false, true, true, false) := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文
第二十六条　违反本条例第二十条第九项规定，燃放产生或者使用明火且不可控制的空中漂移物的，由公安机关处五十元以上五百元以下罚款；有发生火灾事故危险且不听劝阻的，由公安机关依照《中华人民共和国治安管理处罚法》第四十三条的规定予以处罚。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_2e6147f04e90_26 := inBand 5000 50000
theorem rule_2e6147f04e90_26 (fen : Nat) :
    check_2e6147f04e90_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_2e6147f04e90_26 4999, check_2e6147f04e90_26 5000, check_2e6147f04e90_26 50000, check_2e6147f04e90_26 50001) =
    (false, true, true, false) := by decide

/- 《丽水市南明湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbd815260b
原文
第二十七条　相关行政主管部门及其工作人员有下列行为之一的，由有权机关依法给予处分：
（一）未按照南明湖保护规划实施建设、管理的；
（二）违反规定作出行政许可的；
（三）发现违法行为不依法查处或者未及时通报有关行政主管部门的；
（四）未认真履行监督管理职能，造成水体污染、生态破坏或者出现安全事故的；
（五）其他未依法履行南明湖保护、监督、管理职责的行为。
任一情形 · 「相关行政主管部门及其工作人员有下列行为之一的，由有权机关依法给予处分：」
-/
def check_2e6147f04e90_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2e6147f04e90_27 (x1 x2 x3 x4 x5 : Bool) :
    check_2e6147f04e90_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2e6147f04e90_27, and_assoc]
example : (check_2e6147f04e90_27 false false false false false, check_2e6147f04e90_27 false false false false true, check_2e6147f04e90_27 true false false false false) =
    (false, true, true) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第十九条　具有下列情形之一的，养犬人应当持养犬登记证以及相关材料向综合行政执法部门办理变更登记或者注销登记：
（一）养犬人地址、联系方式等变更的，应当自变更之日起十日内办理变更登记；
（二）养犬人将犬只转让或者赠与他人的，受让人应当符合本条例规定的条件，并在十日内办理变更登记；
（三）养犬人死亡，继承人继续饲养犬只的，应当符合本条例规定的条件，并在三十日内办理变更登记；
（四）放弃饲养犬只且无法自行妥善处置的，应当将犬只送交犬只收容留检场所，并在十日内办理注销登记；
（五）饲养的犬只死亡或者丢失的，应当自犬只死亡或者确定丢失之日起十日内办理注销登记。
养犬登记证、犬牌遗失或者损毁的，养犬人应当在十五日内申请补发。
日数余量 · 「自变更之日起十日内」
-/
def check_839a5fcdf7d8_19 := remaining .day 10
theorem rule_839a5fcdf7d8_19 (used : Nat) :
    (∃ r : Int, check_839a5fcdf7d8_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_839a5fcdf7d8_19 .day 9, check_839a5fcdf7d8_19 .day 10, check_839a5fcdf7d8_19 .day 11, check_839a5fcdf7d8_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第二十九条　违反本规定第十二条或者第十八条规定，未按照规定办理养犬登记或者延续登记的，由综合行政执法部门责令改正，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款；拒不改正的，没收犬只。
违反本规定第十九条第一款规定，未按照规定办理养犬变更登记或者注销登记的，由综合行政执法部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_839a5fcdf7d8_29 := inBand 20000 100000
theorem rule_839a5fcdf7d8_29 (fen : Nat) :
    check_839a5fcdf7d8_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_839a5fcdf7d8_29 19999, check_839a5fcdf7d8_29 20000, check_839a5fcdf7d8_29 100000, check_839a5fcdf7d8_29 100001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十条　违反本规定第十三条规定，养犬超过限养数量的，由综合行政执法部门责令改正，每超养一只处五百元以上一千元以下罚款；拒不改正的，没收其超过限养数量的犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_839a5fcdf7d8_30 := inBand 50000 100000
theorem rule_839a5fcdf7d8_30 (fen : Nat) :
    check_839a5fcdf7d8_30 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_839a5fcdf7d8_30 49999, check_839a5fcdf7d8_30 50000, check_839a5fcdf7d8_30 100000, check_839a5fcdf7d8_30 100001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十二条　违反本规定第十五条第二款规定，未配备封闭安全防护设施或者未安排专人管理的，由综合行政执法部门责令改正，可以处一千元以上五千元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_839a5fcdf7d8_32 := inBand 100000 500000
theorem rule_839a5fcdf7d8_32 (fen : Nat) :
    check_839a5fcdf7d8_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_839a5fcdf7d8_32 99999, check_839a5fcdf7d8_32 100000, check_839a5fcdf7d8_32 500000, check_839a5fcdf7d8_32 500001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十三条　违反本规定第二十一条第二款第一项规定，未采取有效措施造成犬只自行外出的，由综合行政执法部门责令改正，对个人可以处二百元以上五百元以下罚款，对单位处一千元以上五千元以下罚款。
违反本规定第二十一条第二款第二项规定，单位饲养的犬只被携带外出的，由综合行政执法部门责令改正，可以处五百元以上一千元以下罚款。
违反本规定第二十一条第二款第三项、第五项或者第二十五条第四款规定，未采取有效措施即时制止犬只吠叫干扰他人生产生活或者在人群聚集场所放任犬只追逐嬉闹干扰他人，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下罚款，对单位可以处二千元以上二万元以下罚款。
违反本规定第二十一条第二款第四项规定，未采取有效约束措施致使犬只伤害他人的，由公安机关依照《中华人民共和国治安管理处罚法》第八十九条第三款的规定予以处罚。造成他人损害的，依法承担赔偿责任。
违反本规定第二十一条第二款第六项规定，在公共通道、楼道、楼顶、绿地、地下室等公共区域饲养犬只的，由综合行政执法部门责令改正，可以处二百元以上二千元以下罚款；拒不改正的，没收犬只。
违反本规定第二十一条第二款第七项规定，遗弃犬只的，由综合行政执法部门没收犬只，并处五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_839a5fcdf7d8_33 := inBand 20000 50000
theorem rule_839a5fcdf7d8_33 (fen : Nat) :
    check_839a5fcdf7d8_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_839a5fcdf7d8_33 19999, check_839a5fcdf7d8_33 20000, check_839a5fcdf7d8_33 50000, check_839a5fcdf7d8_33 50001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十四条　违反本规定第二十二条第一项规定，未为犬只佩戴犬牌的，由综合行政执法部门责令改正，可以处二十元以上五十元以下罚款。
违反本规定第二十二条第二项或者第三项规定，未有效管控犬只，或者将犬只交由非完全民事行为能力人携带外出的，由综合行政执法部门责令改正，可以处二十元以上二百元以下罚款；情节严重的，处二百元以上二千元以下罚款，可以并处没收犬只。
违反本规定第二十二条第五项规定，未即时清除犬只粪便、呕吐物的，由综合行政执法部门责令改正，处五十元罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_839a5fcdf7d8_34 := inBand 2000 5000
theorem rule_839a5fcdf7d8_34 (fen : Nat) :
    check_839a5fcdf7d8_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_839a5fcdf7d8_34 1999, check_839a5fcdf7d8_34 2000, check_839a5fcdf7d8_34 5000, check_839a5fcdf7d8_34 5001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十五条　违反本规定第二十三条规定，携带犬只进入犬只禁入场所、区域，或者在临时禁止携带犬只进入的区域和时间内遛犬的，由有关所有权人、使用权人、管理人予以劝阻；不听劝阻的，由综合行政执法部门责令改正；拒不改正的，处二十元以上二百元以下罚款；情节严重的，处二百元以上二千元以下罚款，可以并处没收犬只。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_839a5fcdf7d8_35 := inBand 2000 20000
theorem rule_839a5fcdf7d8_35 (fen : Nat) :
    check_839a5fcdf7d8_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_839a5fcdf7d8_35 1999, check_839a5fcdf7d8_35 2000, check_839a5fcdf7d8_35 20000, check_839a5fcdf7d8_35 20001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十六条　违反本规定第二十四条第二款规定，个人接收寄养犬只超过规定数量的，由综合行政执法部门责令接收人改正，处二百元以上五百元以下罚款；拒不改正的，没收犬只。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_839a5fcdf7d8_36 := inBand 20000 50000
theorem rule_839a5fcdf7d8_36 (fen : Nat) :
    check_839a5fcdf7d8_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_839a5fcdf7d8_36 19999, check_839a5fcdf7d8_36 20000, check_839a5fcdf7d8_36 50000, check_839a5fcdf7d8_36 50001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十七条　违反本规定第二十五条第三款规定，销售大型犬的，由公安机关处警告；警告后不改正的，处五千元以下罚款，可以并处没收犬只。销售烈性犬的，由公安机关依照《中华人民共和国治安管理处罚法》第八十九条第二款的规定予以处罚。
违反本规定第二十五条第四款规定，从事犬只经营活动中产生异味影响他人生产生活或者影响市容环境卫生的，由综合行政执法部门责令改正，可以处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_839a5fcdf7d8_37 := inBand 20000 50000
theorem rule_839a5fcdf7d8_37 (fen : Nat) :
    check_839a5fcdf7d8_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_839a5fcdf7d8_37 19999, check_839a5fcdf7d8_37 20000, check_839a5fcdf7d8_37 50000, check_839a5fcdf7d8_37 50001) =
    (false, true, true, false) := by decide

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文
第三十八条　负有养犬管理职责的部门及其工作人员有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分：
（一）对违法养犬行为的举报未依法进行处理的；
（二）未按照规定为养犬人办理养犬登记的；
（三）未及时捕杀狂犬和疑似狂犬的；
（四）未按规定开展犬只捕捉、收容的；
（五）其他不依法履行管理职责的。
任一情形 · 「负有养犬管理职责的部门及其工作人员有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_839a5fcdf7d8_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_839a5fcdf7d8_38 (x1 x2 x3 x4 x5 : Bool) :
    check_839a5fcdf7d8_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_839a5fcdf7d8_38, and_assoc]
example : (check_839a5fcdf7d8_38 false false false false false, check_839a5fcdf7d8_38 false false false false true, check_839a5fcdf7d8_38 true false false false false) =
    (false, true, true) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十条　市容环境卫生责任区域责任人应当履行下列责任：
（一）保持市容整洁有序，无违反规定停车、设摊、搭建、涂写、刻画、吊挂、堆放物品等行为；
（二）保持环境卫生清洁，无暴露垃圾、粪便、污水、渣土和引发病媒生物孳生的其他污染源，无露天焚烧垃圾或者违反规定露天焚烧树叶、秸秆；
（三）按照规定设置环境卫生设施，保持其整洁、完好；
（四）法律、法规规定的其他市容环境卫生责任。
市容环境卫生责任人可以自行履行上述责任，也可以委托服务单位履行。
市容环境卫生责任人对在责任区域内发生的损害市容环境卫生的行为，应当予以劝阻、制止；对不听从劝阻的，应当向城市管理行政执法部门报告。城市管理行政执法部门应当及时依法查处；对不属于其职责范围的，应当及时移交有关行政主管部门依法处理。本条例另有规定的，依照规定。
市容环境卫生责任人未履行第一款责任的，责令改正，对单位可以处五百元以上五千元以下的罚款，情节严重的，处五千元以上三万元以下的罚款；对个人可以处五十元以上二百元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a584eab4605a_10 := inBand 50000 500000
theorem rule_a584eab4605a_10 (fen : Nat) :
    check_a584eab4605a_10 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a584eab4605a_10 49999, check_a584eab4605a_10 50000, check_a584eab4605a_10 500000, check_a584eab4605a_10 500001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十二条　建筑物、构筑物和其他设施的外立面应当保持整洁、完好、美观，其造型、装饰等应当符合城市容貌标准，与建筑物使用功能及周围的环境相协调，体现城市特色。
主要街道和重点区域的建筑物、构筑物外立面污损、破损，影响市容，建筑物、构筑物的所有者、管理者或者使用者未及时整修的，责令限期改正；逾期不改正的，处五十元以上五百元以下的罚款。
主要街道和重点区域的建筑物、构筑物外立面存在脱落危险，影响市容和公共安全的，建筑物、构筑物的所有者、管理者或者使用者应当采取措施排除危险，并及时整修。责任人未履行上述责任的，责令限期改正；逾期不改正的，对单位处五百元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款，并可由市容环境卫生行政主管部门委托专业机构代为整修，所需费用由责任人承担。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_a584eab4605a_12 := inBand 5000 50000
theorem rule_a584eab4605a_12 (fen : Nat) :
    check_a584eab4605a_12 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_a584eab4605a_12 4999, check_a584eab4605a_12 5000, check_a584eab4605a_12 50000, check_a584eab4605a_12 50001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十三条　主要街道和重点区域的建筑物、构筑物临街一侧需要设置隔离设施的，应当采用透景围墙或者栅栏、绿篱、花坛（池）、草坪等形式，并保持整洁、美观。
收储用地或者待建用地应当在临街一侧设置围墙、围挡或者临时绿化带，其外观应当与周边环境相协调。
违反本条规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a584eab4605a_13 := inBand 50000 500000
theorem rule_a584eab4605a_13 (fen : Nat) :
    check_a584eab4605a_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a584eab4605a_13 49999, check_a584eab4605a_13 50000, check_a584eab4605a_13 500000, check_a584eab4605a_13 500001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十四条　市政公用设施应当符合城市容貌标准，并保持整洁、完好、正位；出现污损、破损、移位或者丢失的，产权单位或者管理单位应当及时清洗、维修、正位、拆除或者更换。
路牌、门牌、公共环境卫生设施指示标志应当保持整洁、完好；出现污损、缺失的，管理单位应当及时予以清洗、补缺或者更新。
违反本条第一款规定的，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_a584eab4605a_14 := inBand 50000 300000
theorem rule_a584eab4605a_14 (fen : Nat) :
    check_a584eab4605a_14 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_a584eab4605a_14 49999, check_a584eab4605a_14 50000, check_a584eab4605a_14 300000, check_a584eab4605a_14 300001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十五条　电力、通讯、电视、广播等管线布设应当符合城市容貌标准，采取管线下地等方式隐蔽敷设，保持规范、有序；现有管线布设不符合城市容貌标准的，管线产权单位应当按照各级人民政府的规划进行改造。
禁止在道路上空以及住宅楼之间设置架空管线；确需设置架空管线的，应当经市政工程行政主管部门批准。
违反本条第二款规定的，责令限期改正；逾期不改正的，对单位处二千元以上二万元以下的罚款，对个人处五十元以上五百元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a584eab4605a_15 := inBand 200000 2000000
theorem rule_a584eab4605a_15 (fen : Nat) :
    check_a584eab4605a_15 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a584eab4605a_15 199999, check_a584eab4605a_15 200000, check_a584eab4605a_15 2000000, check_a584eab4605a_15 2000001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十六条　任何单位和个人未经批准不得挖掘城市道路。
经批准挖掘城市道路的，施工方应当在挖掘现场设置明显标志和安全防围设施，并注明批准部门、建设单位、施工单位及工程完工时间等。挖掘工程完工后，施工方应当及时拆除临时设施、清理现场、恢复原状。
新建、扩建、改建的城市道路交付使用后五年内，大修的城市道路竣工后三年内不得挖掘；因公共建设工程等特殊情况确需挖掘的，应当报市、县（市、区）人民政府批准并向社会公布。
违反本条第一款规定的，责令停止违法行为，限期改正，并可处五千元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
违反本条第二款规定的，责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_a584eab4605a_16 := inBand 500000 2000000
theorem rule_a584eab4605a_16 (fen : Nat) :
    check_a584eab4605a_16 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a584eab4605a_16 499999, check_a584eab4605a_16 500000, check_a584eab4605a_16 2000000, check_a584eab4605a_16 2000001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十七条　县（市、区）、镇人民政府可以在不影响群众生活、交通通行以及市容环境卫生的情形下，确定特定区域和时间、摊位数量、经营种类，允许经营者临时经营。临时性经营场所的设立，应当及时向社会公布。
临时经营区域的经营者不按照规定的场所、时间、种类经营的，责令改正；拒不改正的，可以处五十元以上五百元以下的罚款；违反相关法律法规情节严重的，责令退出临时经营区域。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_a584eab4605a_17 := inBand 5000 50000
theorem rule_a584eab4605a_17 (fen : Nat) :
    check_a584eab4605a_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_a584eab4605a_17 4999, check_a584eab4605a_17 5000, check_a584eab4605a_17 50000, check_a584eab4605a_17 50001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十八条　经批准设置的户外广告，未及时完成广告内容的发布，影响市容的，责令限期改正；逾期不改正的，广告设施申请人应当设置公益广告并承担所需费用。
违反前款规定，在规定的时间内未完成广告内容的发布又不设置公益广告的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a584eab4605a_18 := inBand 50000 500000
theorem rule_a584eab4605a_18 (fen : Nat) :
    check_a584eab4605a_18 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a584eab4605a_18 49999, check_a584eab4605a_18 50000, check_a584eab4605a_18 500000, check_a584eab4605a_18 500001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第十九条　禁止在道路上空及住宅楼之间悬挂广告横幅，禁止设置跨街型户外广告。
任何单位和个人不得擅自在公共场所散发、悬挂宣传品和广告，不得擅自在建筑物、构筑物、公共设施及树木等处刻画、涂写、张贴宣传品和广告。
违反本条第一款规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
违反本条第二款规定的，责令改正；拒不改正的，可以处五十元以上三百元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a584eab4605a_19 := inBand 50000 500000
theorem rule_a584eab4605a_19 (fen : Nat) :
    check_a584eab4605a_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a584eab4605a_19 49999, check_a584eab4605a_19 50000, check_a584eab4605a_19 500000, check_a584eab4605a_19 500001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十一条　停车供需矛盾突出的住宅小区、单位可以依法对小区公共区域、单位专有区域进行改造，用于增设停车泊位或者立体机械停车设施。
任何单位和个人不得擅自改变规划确定的停车场（库）用途。
任何单位和个人不得设置车挡、地桩、地锁等障碍物占用公共停车泊位。
停放在城市道路、城市人行道、公共停车泊位、公园、广场等公共场所超过三个月，影响市容和环境卫生的车辆，公安机关交通管理部门或者城市管理行政执法部门应当根据职责分工，责令车辆所有人或者使用人在十日内驶离；逾期不驶离或者无法联系车辆所有人、使用人的，由公安机关交通管理部门或者城市管理行政执法部门将车辆转移至指定场所，并告知车辆所有人申领。
鼓励单位和个人向社会提供停车场所，可以合理收取停车费用，停车场所收费应当明码标价。
违反本条第三款规定的，责令拆除；拒不拆除的，处五百元以上二千元以下的罚款；当事人不拆除的，可以代为拆除，所需费用由违法行为人承担。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_a584eab4605a_21 := inBand 50000 200000
theorem rule_a584eab4605a_21 (fen : Nat) :
    check_a584eab4605a_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a584eab4605a_21 49999, check_a584eab4605a_21 50000, check_a584eab4605a_21 200000, check_a584eab4605a_21 200001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十二条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）不即时清除所饲养动物排放的粪便；
（四）乱倒污水、污油，乱扔动物尸体；
（五）乱倒垃圾、粪便或者将责任区内的垃圾等废弃物清扫或者堆放至公共场所；
（六）违反规定焚烧树叶、秸秆，或者在露天场所、垃圾收集容器内焚烧塑料制品、垃圾等废弃物；
（七）法律、法规规定的其他影响城市环境卫生的行为。
违反前款第一项、第三项规定的，处五十元的罚款；个人违反前款第四项规定的，处一百元以上一千元以下的罚款；违反前款第二项、第五项规定的，依照《中华人民共和国生态环境法典》第一千一百六十九条的规定予以处罚；违反前款第六项规定的，依照《中华人民共和国生态环境法典》第一千一百三十一条、第一千一百六十九条的规定予以处罚。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_a584eab4605a_22 := inBand 10000 100000
theorem rule_a584eab4605a_22 (fen : Nat) :
    check_a584eab4605a_22 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a584eab4605a_22 9999, check_a584eab4605a_22 10000, check_a584eab4605a_22 100000, check_a584eab4605a_22 100001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十三条　建设工程施工现场和建筑垃圾消纳场所、中转场所，应当依照有关规定设置围挡、车辆清洗设施，进出口路面应当采取措施，防止尘土飞扬、污水流溢、污染环境。
建设工程竣工验收后，施工单位应在六十日内清理和平整场地。
违反本条第一款规定的，由住房城乡建设主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
违反本条第二款规定的，由住房城乡建设主管部门责令改正；逾期不改正的，处一千元以上五千元以下的罚款；施工单位未在规定期限内清理和平整场地的，可以代为清除、平整，所需费用由违法行为人承担。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a584eab4605a_23 := inBand 1000000 10000000
theorem rule_a584eab4605a_23 (fen : Nat) :
    check_a584eab4605a_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a584eab4605a_23 999999, check_a584eab4605a_23 1000000, check_a584eab4605a_23 10000000, check_a584eab4605a_23 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十四条　从事新区开发、旧区改建和住宅小区开发建设的单位，机关、团体、部队、学校、医院、企事业单位以及公共场所经营管理单位，应当按照城市卫生设施配备标准以及生活垃圾分类的要求，设置统一标识的垃圾容器以及其他配套的环境卫生设施，保持设施整洁、完好。
市、县（市、区）人民政府应当加强公共厕所、建筑垃圾消纳场所和中转场所建设。
违反本条第一款规定，责令限期改正；逾期不改正的，可以代为设置，所需费用由违法行为人承担，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_a584eab4605a_24 := inBand 50000 300000
theorem rule_a584eab4605a_24 (fen : Nat) :
    check_a584eab4605a_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_a584eab4605a_24 49999, check_a584eab4605a_24 50000, check_a584eab4605a_24 300000, check_a584eab4605a_24 300001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十五条　在公共场所举办活动，组织者负责活动区域的市容和环境卫生，按照要求设置环境卫生设施，及时清除产生的垃圾等废弃物。举办活动结束后，应当及时拆除设置的设施、恢复原状。
违反前款规定的，责令组织者改正或者拆除，并可处五百元以上五千元以下的罚款。组织者拒不改正或者拆除的，可以代为清理或者拆除，所需费用由组织者承担。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_a584eab4605a_25 := inBand 50000 500000
theorem rule_a584eab4605a_25 (fen : Nat) :
    check_a584eab4605a_25 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a584eab4605a_25 49999, check_a584eab4605a_25 50000, check_a584eab4605a_25 500000, check_a584eab4605a_25 500001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十六条　城市道路上行驶的车辆应当保持外观整洁、美观、完好。
在道路上运输砂石、渣土、水泥等散装货物和废旧金属、液体、垃圾、粪便等的车辆，应当采取密封、覆盖、清洗、包扎等措施，不得泄漏、遗撒或者带泥运行。
违反本条第二款规定，发生泄漏、遗撒或者带泥运行的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，代为清除，所需费用由违法行为人承担，并由公安机关交通管理部门责令停止行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_a584eab4605a_26 := inBand 200000 2000000
theorem rule_a584eab4605a_26 (fen : Nat) :
    check_a584eab4605a_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a584eab4605a_26 199999, check_a584eab4605a_26 200000, check_a584eab4605a_26 2000000, check_a584eab4605a_26 2000001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第二十七条　住宅小区配置的树木、绿篱、花坛（池）、草坪等绿化设施及其区域，应当保持其整洁、美观，不得损毁或者擅自改变用途。
住宅小区公共区域内不得随意堆放物品。因堆放物品影响环境卫生或者通行的，住宅小区的责任人应当及时进行劝阻；对不听从劝阻或者需要紧急处置的，可以合理采取挪移、搬离等排除妨碍的应急措施。
违反本条第一款规定，损毁绿化设施的，责令限期改正、恢复原状；造成损失的，依法承担赔偿责任，并可处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_a584eab4605a_27 := inBand 10000 100000
theorem rule_a584eab4605a_27 (fen : Nat) :
    check_a584eab4605a_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a584eab4605a_27 9999, check_a584eab4605a_27 10000, check_a584eab4605a_27 100000, check_a584eab4605a_27 100001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第三十二条　噪声敏感建筑物集中区域内，禁止晚上十点至次日早晨六点进行产生噪声的施工作业，但是抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外。因特殊需要必须连续施工作业的，应当向工程所在地相应的住房城乡建设、交通运输、水利等建设工程主管部门提出。建设工程主管部门会同生态环境主管部门核定后出具连续施工作业证明。建设方或者施工方应当至少在施工前二十四小时向附近单位和居民公告。
已竣工交付使用的住宅楼内，禁止法定休息日、节假日的全天，以及工作日的中午十二点至下午两点、晚上六点至次日早晨八点进行产生噪声的装修作业。在其他时段内进行装修作业的，应当采取措施防止、减轻干扰周边居民正常生活。
违反本条第一款规定，未取得连续施工作业证明，在噪声敏感建筑物集中区域夜间进行产生噪声的建筑施工作业的，责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上五千元以下的罚款；拒不改正的，可以责令暂停施工。
违反本条第二款规定的，由公安机关依照《中华人民共和国生态环境法典》第一千一百九十条的规定予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a584eab4605a_32 := inBand 1000000 10000000
theorem rule_a584eab4605a_32 (fen : Nat) :
    check_a584eab4605a_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a584eab4605a_32 999999, check_a584eab4605a_32 1000000, check_a584eab4605a_32 10000000, check_a584eab4605a_32 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文
第三十三条　高考、中考等特定活动期间的声音控制时段和区域由市、县（市、区）人民政府决定，并提前向社会公告。
未遵守市、县（市、区）人民政府在高考、中考等特殊时段有关声音控制规定，造成噪声污染，法律、法规、规章已经作出行政处罚规定但未明确行政处罚主体的，由生态环境主管部门依照有关规定予以处罚；法律、法规、规章未作出行政处罚规定的，由生态环境主管部门责令改正；拒不改正的，对单位处五千元以上五万元以下的罚款，对个人处五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_a584eab4605a_33 := inBand 500000 5000000
theorem rule_a584eab4605a_33 (fen : Nat) :
    check_a584eab4605a_33 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_a584eab4605a_33 499999, check_a584eab4605a_33 500000, check_a584eab4605a_33 5000000, check_a584eab4605a_33 5000001) =
    (false, true, true, false) := by decide

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文
第十三条　在遗址保护范围内禁止下列行为：
（一）刻划、涂污或者以其他方式故意损坏文物；
（二）盗掘、非法采集瓷器、瓷片和窑具等文物；
（三）改变遗址环境地形地貌现状的采石、采砂、挖建沟渠池塘、平整土丘和深翻土地等行为；
（四）损毁文物保护设施；
（五）其他损害遗址保护的行为。
禁止行为 · 「在遗址保护范围内禁止下列行为：」
-/
def check_81adc6cd3826_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_81adc6cd3826_13 (x1 x2 x3 x4 x5 : Bool) :
    check_81adc6cd3826_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_81adc6cd3826_13, and_assoc]
example : (check_81adc6cd3826_13 false false false false false, check_81adc6cd3826_13 false false false false true, check_81adc6cd3826_13 true false false false false) =
    (false, true, true) := by decide

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文
第四十二条　违反本条例第十五条第三款规定，擅自拆除居家养老服务用房的，由民政部门责令限期改正；逾期不改正的，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_30d928cca349_42 := inBand 5000000 50000000
theorem rule_30d928cca349_42 (fen : Nat) :
    check_30d928cca349_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_30d928cca349_42 4999999, check_30d928cca349_42 5000000, check_30d928cca349_42 50000000, check_30d928cca349_42 50000001) =
    (false, true, true, false) := by decide

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文
第四十三条　违反本条例第三十七条第三款规定，居家养老服务机构或者其他养老服务组织安排未取得有效健康证明的护理人员从事老年人照护服务的，由民政部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业。
违反本条例第三十七条第四款规定，居家养老服务机构及其从业人员侵害老年人合法权益的，由民政部门责令改正，予以警告；情节严重的，对机构处三千元以上三万元以下罚款；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；造成老年人人身伤害或者财产损失的，依法承担民事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_30d928cca349_43 := inBand 500000 5000000
theorem rule_30d928cca349_43 (fen : Nat) :
    check_30d928cca349_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_30d928cca349_43 499999, check_30d928cca349_43 500000, check_30d928cca349_43 5000000, check_30d928cca349_43 5000001) =
    (false, true, true, false) := by decide

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文
第四十五条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_30d928cca349_45 := reached 20230301
theorem rule_30d928cca349_45 (d : Nat) (h : check_30d928cca349_45 d) (later : Nat) (le : d ≤ later) :
    check_30d928cca349_45 later := reached_later h le
example : ¬ check_30d928cca349_45 20230228 ∧ check_30d928cca349_45 20230301 := by
  unfold check_30d928cca349_45 reached
  decide

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文
第二十条　违反本规定第十条、第十一条、第十二条、第十三条或者第十四条规定，未采取有效的扬尘污染防治措施的，由本规定第五条规定的负有扬尘污染防治监督管理职责的部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_dcc52cd1a220_20 := inBand 1000000 10000000
theorem rule_dcc52cd1a220_20 (fen : Nat) :
    check_dcc52cd1a220_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_dcc52cd1a220_20 999999, check_dcc52cd1a220_20 1000000, check_dcc52cd1a220_20 10000000, check_dcc52cd1a220_20 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第二十六条　违反本条例第十一条第三项规定，机动车行驶过程中驾驶人向车外抛撒物品的，由公安机关交通管理部门处五十元以上二百元以下罚款；乘车人向车外抛撒物品的，由公安机关交通管理部门处警告或者五十元罚款。
违反本条例第十一条第三项规定，从建筑物、构筑物向外抛撒物品的，由该建筑物、构筑物的物业服务企业、产权人或者经营管理单位予以劝阻；拒不听从劝阻的，由综合行政执法部门责令改正，处二百元以上二千元以下罚款；违反治安管理的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7526da03158f_26 := inBand 5000 20000
theorem rule_7526da03158f_26 (fen : Nat) :
    check_7526da03158f_26 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7526da03158f_26 4999, check_7526da03158f_26 5000, check_7526da03158f_26 20000, check_7526da03158f_26 20001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第二十八条　违反本条例第十三条第二项规定，影响其他车辆通行或者致使积水飞溅行人的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
非机动车驾驶人违反本条例第十三条第三项规定，经过人行横道时不礼让行人的，由公安机关交通管理部门处警告或者五十元罚款。
违反本条例第十三条第四项规定，电动自行车驾驶人或者搭载人未佩戴或者未正确佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元以上五十元以下罚款。
违反本条例第十三条第五项规定，影响车辆或者行人正常通行的，由公安机关交通管理部门处警告或者十元以上五十元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_7526da03158f_28 := inBand 2000 20000
theorem rule_7526da03158f_28 (fen : Nat) :
    check_7526da03158f_28 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_7526da03158f_28 1999, check_7526da03158f_28 2000, check_7526da03158f_28 20000, check_7526da03158f_28 20001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第二十九条　违反本条例第十四条第二项规定，在公共交通工具内，在幼儿园、中小学校等未成年人集中活动场所，在医疗和卫生保健机构等禁止吸烟区域吸烟的，分别由当地交通运输、教育、卫生健康等行政主管部门责令改正，可以处五十元以上二百元以下罚款。
前款规定禁烟区的单位对违反规定的吸烟行为不予劝阻、制止，不及时报告的，由该单位的行政主管部门予以警告，可以并处五百元以上五千元以下罚款。其中，互联网上网服务营业场所经营单位对其营业场所内的吸烟行为不予制止的，由公安机关、文化行政部门依照《互联网上网服务营业场所管理条例》的规定予以处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7526da03158f_29 := inBand 5000 20000
theorem rule_7526da03158f_29 (fen : Nat) :
    check_7526da03158f_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7526da03158f_29 4999, check_7526da03158f_29 5000, check_7526da03158f_29 20000, check_7526da03158f_29 20001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第三十一条　违反本条例第十五条第（五）项规定，在市、县（市、区）人民政府公告确定的禁止垂钓区域钓鱼的，由渔业行政主管部门责令改正，可以处五十元以上二百元以下罚款，法律法规已有规定的除外。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7526da03158f_31 := inBand 5000 20000
theorem rule_7526da03158f_31 (fen : Nat) :
    check_7526da03158f_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7526da03158f_31 4999, check_7526da03158f_31 5000, check_7526da03158f_31 20000, check_7526da03158f_31 20001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第三十二条　违反本条例第十六条规定，互联网租赁车辆的经营单位不及时清理随意停放在人行道或者绿地上的互联网租赁车辆的，由综合行政执法部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7526da03158f_32 := inBand 200000 2000000
theorem rule_7526da03158f_32 (fen : Nat) :
    check_7526da03158f_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7526da03158f_32 199999, check_7526da03158f_32 200000, check_7526da03158f_32 2000000, check_7526da03158f_32 2000001) =
    (false, true, true, false) := by decide

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文
第三十六条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_7526da03158f_36 := reached 20201101
theorem rule_7526da03158f_36 (d : Nat) (h : check_7526da03158f_36 d) (later : Nat) (le : d ≤ later) :
    check_7526da03158f_36 later := reached_later h le
example : ¬ check_7526da03158f_36 20201031 ∧ check_7526da03158f_36 20201101 := by
  unfold check_7526da03158f_36 reached
  decide

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文
第十五条　已取得烟花爆竹经营许可证的从事烟花爆竹批发的企业、零售经营者，违反本规定第三条规定经营烟花爆竹的，由应急管理部门责令停止违法行为，没收违法经营的烟花爆竹以及违法所得，对从事烟花爆竹批发的企业并处二万元以上五万元以下的罚款，对零售经营者并处二千元以上二万元以下的罚款。
违反本规定第十条第二款规定，从事烟花爆竹批发的企业、零售经营者超过烟花爆竹经营许可证规定的烟花爆竹种类或者经营期限经营烟花爆竹的，由应急管理部门责令停止违法行为，没收违法经营的烟花爆竹以及违法所得，并处二万元以上十万元以下的罚款。
违反本规定第十条第三款规定，从事烟花爆竹批发的企业未按照规定建立经营档案或者留存备查的，由应急管理部门责令限期改正；逾期未改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_270a9c4cfc08_15 := inBand 2000000 5000000
theorem rule_270a9c4cfc08_15 (fen : Nat) :
    check_270a9c4cfc08_15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_270a9c4cfc08_15 1999999, check_270a9c4cfc08_15 2000000, check_270a9c4cfc08_15 5000000, check_270a9c4cfc08_15 5000001) =
    (false, true, true, false) := by decide

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文
第十六条　违反本规定第三条、第四条或者第十二条第一款规定燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；其中，从事婚庆、殡葬等服务的单位和个人开展经营活动中提供燃放烟花爆竹服务的，处一千元以上五千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_270a9c4cfc08_16 := inBand 10000 50000
theorem rule_270a9c4cfc08_16 (fen : Nat) :
    check_270a9c4cfc08_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_270a9c4cfc08_16 9999, check_270a9c4cfc08_16 10000, check_270a9c4cfc08_16 50000, check_270a9c4cfc08_16 50001) =
    (false, true, true, false) := by decide

/- 《丽水市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bc00a9260e
原文
第十七条　违反本规定第九条第二款规定，污损、破坏禁止燃放烟花爆竹警示标志的，由公安机关责令改正，可以处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_270a9c4cfc08_17 := inBand 10000 50000
theorem rule_270a9c4cfc08_17 (fen : Nat) :
    check_270a9c4cfc08_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_270a9c4cfc08_17 9999, check_270a9c4cfc08_17 10000, check_270a9c4cfc08_17 50000, check_270a9c4cfc08_17 50001) =
    (false, true, true, false) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第九条　符合业主大会成立条件的，街道办事处、乡（镇）人民政府应当在收到建设单位或者业主提出筹备业主大会的书面报告之日起六十日内，指导业主成立业主大会筹备组（以下简称筹备组），筹备召开首次业主大会会议。县（市、区）物业主管部门应当对业主筹备召开首次业主大会会议给予业务指导。
筹备组由业主和建设单位、街道办事处、乡（镇）人民政府、居（村）民委员会的人员组成，建设单位未派员参加筹备组的，不影响筹备组的成立。
筹备组一般由五至十三名单数成员组成，其中业主人数不低于筹备组总人数的百分之五十。参加筹备组的业主由街道办事处、乡（镇）人民政府或者居（村）民委员会组织业主推荐或者自荐产生。筹备组组长由街道办事处、乡（镇）人民政府或者居（村）民委员会的人员担任。
筹备组应当自成立之日起三日内，将成员名单在物业管理区域内显著位置公示，公示时间不得少于七日。业主对成员名单有异议的，由街道办事处、乡（镇）人民政府协调解决。
日数余量 · 「六十日内」
-/
def check_515ba591fc22_9 := remaining .day 60
theorem rule_515ba591fc22_9 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_515ba591fc22_9 .day 59, check_515ba591fc22_9 .day 60, check_515ba591fc22_9 .day 61, check_515ba591fc22_9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第十二条　首次业主大会会议的筹备经费由建设单位按照物业总建筑面积每平方米一元且总额不少于五万元的标准承担。建设单位应当在房屋竣工验收前，将筹备经费存入街道办事处、乡（镇）人民政府以竞争性方式选择产生的银行账户。
筹备经费应当独立建账、专款专用，主要用于首次业主大会筹备及会议期间所需的办公用品、资料印刷、会务、交通、通讯等必要支出。
筹备组成立后，可以编制筹备经费支出预算，经筹备组全体成员签字后书面向街道办事处、乡（镇）人民政府申请预支筹备经费，预支额度一般不超过筹备经费总额的百分之六十。街道办事处、乡（镇）人民政府应当在接到申请后三个工作日内，核实并划拨筹备经费预支款。
首次业主大会会议召开后，筹备组应当向全体业主公示筹备经费的使用情况，预支经费的应当及时申请核销。筹备经费结余部分的使用由业主大会决定。
工作日数余量 · 「三个工作日内」
-/
def check_515ba591fc22_12 := remaining .workday 3
theorem rule_515ba591fc22_12 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_515ba591fc22_12 .workday 2, check_515ba591fc22_12 .workday 3, check_515ba591fc22_12 .workday 4, check_515ba591fc22_12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第十三条　首次业主大会会议应当自筹备组成立之日起九十日内召开，表决通过业主大会议事规则、管理规约，选举产生业主委员会。
筹备组应当自业主委员会产生之日起十日内向业主委员会移交全部资料和筹备经费余额，移交完毕后筹备组自动解散。
首次业主大会会议未能表决通过业主大会议事规则、管理规约的，筹备组的工作期限延长九十日；到期仍未表决通过的，筹备组予以解散，由街道办事处、乡（镇）人民政府指导业主另行成立筹备组筹备首次业主大会会议。
首次业主大会会议未能选举产生业主委员会或者业主委员会成员人数低于业主大会议事规则规定人数下限的，应当决定补选并延长筹备组工作期限。到期仍未能选举产生业主委员会的，筹备组予以解散。
日数余量 · 「自筹备组成立之日起九十日内」
-/
def check_515ba591fc22_13 := remaining .day 90
theorem rule_515ba591fc22_13 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_515ba591fc22_13 .day 89, check_515ba591fc22_13 .day 90, check_515ba591fc22_13 .day 91, check_515ba591fc22_13 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第十六条　下列事项由业主共同决定，不得授权业主委员会行使：
（一）制定或者修改管理规约、业主大会议事规则；
（二）选举业主委员会或者更换业主委员会成员；
（三）制定共有物业和共有资金的管理与使用办法；
（四）确定或者变更物业管理方式、服务内容、服务标准和收费方案，确定其他公摊费用的收取标准；
（五）选聘、解聘物业服务人；
（六）使用物业专项维修资金；
（七）筹集物业专项维修资金；
（八）改建、重建建筑物及其附属设施；
（九）改变共有物业的用途或者利用共有部分从事经营活动；
（十）物业管理区域内有关共有和共同管理权利的其他重大事项。
业主共同决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第七项至第九项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主大会的决定应当自作出之日起三日内予以公示，并同时报送居（村）民委员会。
物业未全部交付的，业主委员会应当将业主大会决定的事项书面告知建设单位。建设单位交付相关物业时，应当向业主书面告知业主大会决定的事项。
日数余量 · 「自作出之日起三日内」
-/
def check_515ba591fc22_16 := remaining .day 3
theorem rule_515ba591fc22_16 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_515ba591fc22_16 .day 2, check_515ba591fc22_16 .day 3, check_515ba591fc22_16 .day 4, check_515ba591fc22_16 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第二十三条　业主委员会委员不得有下列行为：
（一）阻挠、妨碍业主大会行使职权或者拒不执行业主大会决定；
（二）擅自动用物业专项维修资金、业主共有收益，或者侵占、挪用业主共有财物；
（三）利用职务上的便利，索取或者非法收受物业服务企业、有利害关系的单位或者个人提供的利益或者报酬，接受减免物业服务费用或者其他费用，或者牟取可能妨碍公正履行职务的其他利益；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）与本业主委员会订立商业合同或者进行交易；
（六）向为本物业管理区域提供服务的物业服务企业承揽业务、销售商品；
（七）违反业主大会议事规则或者未经业主大会授权与物业服务企业签订物业服务合同，或者违规使用业主大会或者业主委员会印章；
（八）弄虚作假，隐瞒事实真相，转移、隐匿、篡改、毁弃或者拖延、拒绝提供有关资料；
（九）其他损害业主共同利益或者可能妨碍公正履职的行为。
禁止行为 · 「业主委员会委员不得有下列行为：」
-/
def check_515ba591fc22_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_515ba591fc22_23 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_515ba591fc22_23 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_515ba591fc22_23, and_assoc]
example : (check_515ba591fc22_23 false false false false false false false false false, check_515ba591fc22_23 false false false false false false false false true, check_515ba591fc22_23 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第二十五条　业主委员会应当按照业主大会议事规则规定以及业主大会决定召开会议。经三分之一以上业主委员会委员提议，应当在七日内召开业主委员会会议。
业主委员会会议由主任召集和主持。主任因故不能履行职责时，由副主任召集和主持。主任、副主任无正当理由不召集业主委员会会议的，由街道办事处、乡（镇）人民政府指定一名委员召集和主持业主委员会会议。
业主委员会会议应当有过半数委员出席，作出决定时应当经全体委员过半数签字同意。业主委员会委员不得委托代理人参加会议。候补委员有权列席业主委员会会议，但不具有表决权。
业主委员会应当建立会议记录制度。会议记录须由出席会议的业主委员会委员签字。业主委员会应当妥善保管会议记录。
业主委员会在职权范围内作出的决定，对全体业主具有约束力，并应当在作出决定之日起三日内，将会议情况以及决定事项予以公示。
日数余量 · 「七日内」
-/
def check_515ba591fc22_25 := remaining .day 7
theorem rule_515ba591fc22_25 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_515ba591fc22_25 .day 6, check_515ba591fc22_25 .day 7, check_515ba591fc22_25 .day 8, check_515ba591fc22_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第三十五条　建设单位组织项目工程验收和分户验收时，应当邀请物业服务企业参加。
物业服务人承接物业时，应当按照有关规定对物业共用部位、共用设施设备进行现场检查和验收。在现场查验过程中和办理承接手续时，可以聘请相关专业机构协助，邀请县（市、区）物业主管部门、街道办事处、乡（镇）人民政府、部分业主参加，并接受其监督。物业承接查验的费用由建设单位承担，但前期物业服务合同另有约定的除外。
建设单位应当依法向物业服务人移交物业承接查验资料两份，其中一份由物业服务人建立档案、妥善保管，另一份在业主委员会成立后十日内向其移交。
日数余量 · 「十日内」
-/
def check_515ba591fc22_35 := remaining .day 10
theorem rule_515ba591fc22_35 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_515ba591fc22_35 .day 9, check_515ba591fc22_35 .day 10, check_515ba591fc22_35 .day 11, check_515ba591fc22_35 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第三十八条　物业服务人应当在物业服务合同签订或者变更之日起十五日内将物业服务合同报县（市、区）物业主管部门备案。
物业服务人应当按照物业服务合同的约定提供相应的服务，并遵守下列规定：
（一）按照物业服务合同的约定提供相应服务并指派项目负责人负责物业服务项目的运营和管理；
（二）提供的物业服务符合国家、省和本市规定的技术标准、规范；
（三）及时向业主、非业主使用人告知安全合理使用物业的注意事项；
（四）定期听取业主的意见和建议，改进和完善服务；
（五）制定安全防范应急预案，及时采取措施应对突发事件，并按照有关规定及时向有关行政机关以及专业经营单位报告；
（六）建立和落实消防安全管理制度；
（七）协助行政机关做好物业管理区域内的管理工作；
（八）接受居（村）民委员会监督指导，配合做好社区管理相关工作；
（九）法律、法规规定的其他事项。
鼓励有条件的物业服务人向业主提供养老、托幼、家政、文化、体育等物业服务合同约定以外的服务项目，并按照有关规定申请相应优惠扶持政策。县级人民政府相关主管部门和街道办事处、乡（镇）人民政府、居（村）民委员会应当予以指导、协助。
日数余量 · 「十五日内」
-/
def check_515ba591fc22_38 := remaining .day 15
theorem rule_515ba591fc22_38 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_515ba591fc22_38 .day 14, check_515ba591fc22_38 .day 15, check_515ba591fc22_38 .day 16, check_515ba591fc22_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第四十二条　业主转让、出租物业或者设立居住权时，应当将管理规约、物业服务费标准等事项告知受让人、承租人或者居住权人，并就物业服务费的结算作出约定，在办理物业产权转移登记手续或者签订出租、居住权设立合同后三十日内，将物业转让、出租或者设立居住权的相关情况告知物业服务人和业主委员会。
日数余量 · 「三十日内」
-/
def check_515ba591fc22_42 := remaining .day 30
theorem rule_515ba591fc22_42 (used : Nat) :
    (∃ r : Int, check_515ba591fc22_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_515ba591fc22_42 .day 29, check_515ba591fc22_42 .day 30, check_515ba591fc22_42 .day 31, check_515ba591fc22_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第四十六条　物业服务人及其工作人员不得有下列行为：
（一）骗取、挪用或者侵占物业专项维修资金和其他业主共有资金；
（二）擅自改变物业服务用房、共有物业用途；
（三）擅自利用共有物业进行经营；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）损害业主利益以及法律、法规禁止的其他行为。
禁止行为 · 「物业服务人及其工作人员不得有下列行为：」
-/
def check_515ba591fc22_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_515ba591fc22_46 (x1 x2 x3 x4 x5 : Bool) :
    check_515ba591fc22_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_515ba591fc22_46, and_assoc]
example : (check_515ba591fc22_46 false false false false false, check_515ba591fc22_46 false false false false true, check_515ba591fc22_46 true false false false false) =
    (false, true, true) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第五十五条　建设单位违反本条例第十条和第三十五条第三款规定，未按照规定提供或者移交相关资料的，由县（市、区）物业主管部门责令限期改正；逾期未改正的，对建设单位予以通报，处三万元以上十万元以下的罚款。
建设单位违反本条例第三十二条第二款规定，未按照规定将前期物业服务合同、临时管理规约报县（市、区）物业主管部门备案的，由县（市、区）物业主管部门责令限期改正；逾期未改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_515ba591fc22_55 := inBand 3000000 10000000
theorem rule_515ba591fc22_55 (fen : Nat) :
    check_515ba591fc22_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_515ba591fc22_55 2999999, check_515ba591fc22_55 3000000, check_515ba591fc22_55 10000000, check_515ba591fc22_55 10000001) =
    (false, true, true, false) := by decide

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文
第五十六条　物业服务人违反本条例规定，有下列情形之一的，由县（市、区）物业主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下的罚款：
（一）违反本条例第三十六条第二款规定，未将承接查验结果在物业管理区域内显著位置公告的；
（二）违反本条例第三十八条第一款规定，未按照规定将物业服务合同备案的；
（三）违反本条例第三十九条规定，未按照规定公布相关信息的；
物业服务人违反本条例第四十三条和第四十四条规定，未按照规定退出物业管理项目和移交相关资金、资料、物品的，由县（市、区）物业主管部门责令限期退出和移交；逾期未退出和移交的，责令退还逾期所收取的物业服务费，并处五万元以上十万元以下的罚款。
物业服务人违反本条例第四十六条第一项规定，骗取、挪用或者侵占物业专项维修资金和其他业主共有资金的，由县（市、区）物业主管部门追回骗取、挪用或者侵占的资金，给予警告，没收违法所得，可以并处骗取、挪用或者侵占数额二倍的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_515ba591fc22_56 := inBand 500000 5000000
theorem rule_515ba591fc22_56 (fen : Nat) :
    check_515ba591fc22_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_515ba591fc22_56 499999, check_515ba591fc22_56 500000, check_515ba591fc22_56 5000000, check_515ba591fc22_56 5000001) =
    (false, true, true, false) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第十四条　电梯安装、改造、重大修理完成并经监督检验合格后，电梯施工单位应当在三十日内将随机文件、技术资料、钥匙等移交给电梯使用单位，办理交付手续，并在完成交付使用前采取措施防止电梯被他人使用。
电梯使用单位应当接收前款规定的随机文件、技术资料并将其存入电梯安全技术档案。
建筑工程的建设单位、施工单位不得将乘客电梯用于建筑材料、建筑垃圾的运载等工程建设施工作业。
日数余量 · 「三十日内」
-/
def check_3a127ea42977_14 := remaining .day 30
theorem rule_3a127ea42977_14 (used : Nat) :
    (∃ r : Int, check_3a127ea42977_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3a127ea42977_14 .day 29, check_3a127ea42977_14 .day 30, check_3a127ea42977_14 .day 31, check_3a127ea42977_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第二十条　电梯维护保养单位发现电梯出现故障、发生异常情况或者存在事故隐患的，应当及时告知电梯使用单位，并配合电梯使用单位采取有效安全措施。
电梯维护保养单位发现有下列情形之一的，应当立即告知电梯使用单位停止使用电梯，配合电梯使用单位采取有效安全措施，并向电梯所在地市场监督管理部门报告：
（一）电梯存在严重事故隐患的；
（二）使用未经检验、检测或者经检验不合格、经检测较严重不符合安全要求的电梯的；
（三）使用已经报停、报废的电梯的；
（四）违规进行电梯改造、修理的；
（五）其他严重危及电梯安全运行的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当立即告知电梯使用单位停止使用电梯，配合电梯使用单位采取有效安全措施，并向电梯所在地市场监督管理部门报告：」
-/
def check_3a127ea42977_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3a127ea42977_20 (x1 x2 x3 x4 x5 : Bool) :
    check_3a127ea42977_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3a127ea42977_20, and_assoc]
example : (check_3a127ea42977_20 false false false false false, check_3a127ea42977_20 false false false false true, check_3a127ea42977_20 true false false false false) =
    (false, true, true) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第二十二条　实施电梯检验、检测的有关单位发现电梯存在事故隐患的，应当及时告知电梯使用单位和电梯维护保养单位采取相应措施。
实施电梯检验、检测的有关单位发现有下列情形之一的，应当立即告知电梯使用单位停止使用电梯，并向电梯所在地市场监督管理部门报告：
（一）电梯存在严重事故隐患的；
（二）电梯经检验不合格、经检测较严重不符合安全要求的；
（三）电梯使用单位未按照要求对检验、检测中发现的问题进行整改的；
（四）其他严重危及电梯安全运行的情形。
任一情形 · 「实施电梯检验、检测的有关单位发现有下列情形之一的，应当立即告知电梯使用单位停止使用电梯，并向电梯所在地市场监督管理部门报告：」
-/
def check_3a127ea42977_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3a127ea42977_22 (x1 x2 x3 x4 : Bool) :
    check_3a127ea42977_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3a127ea42977_22, and_assoc]
example : (check_3a127ea42977_22 false false false false, check_3a127ea42977_22 false false false true, check_3a127ea42977_22 true false false false) =
    (false, true, true) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第二十九条　电梯使用单位违反本规定第十七条第四项规定，未保持紧急报警或者运行监测设施正常有效的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3a127ea42977_29 := inBand 1000000 3000000
theorem rule_3a127ea42977_29 (fen : Nat) :
    check_3a127ea42977_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3a127ea42977_29 999999, check_3a127ea42977_29 1000000, check_3a127ea42977_29 3000000, check_3a127ea42977_29 3000001) =
    (false, true, true, false) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第三十条　电梯乘用人违反本规定第十八条第一款第六项规定，未采取安全防护、防洒漏措施运送建筑垃圾、装修材料或者大件物品的，由市场监督管理部门责令改正；拒不改正的，处五百元以下罚款。
电梯乘用人违反本规定第十八条第一款第八项规定，使用公众聚集场所、住宅的乘客电梯运载电动摩托车、电动自行车或者其蓄电池的，由消防救援机构责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3a127ea42977_30 := inBand 20000 100000
theorem rule_3a127ea42977_30 (fen : Nat) :
    check_3a127ea42977_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3a127ea42977_30 19999, check_3a127ea42977_30 20000, check_3a127ea42977_30 100000, check_3a127ea42977_30 100001) =
    (false, true, true, false) := by decide

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文
第三十一条　电梯维护保养单位有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：
（一）违反本规定第十九条第五项规定，设置技术障碍影响电梯安全运行的，责令改正，处一万元以上三万元以下罚款；
（二）违反本规定第十九条第六项规定，转包、分包或者变相转包、分包维护保养业务的，责令改正，处三万元以上十万元以下罚款。
任一情形 · 「电梯维护保养单位有下列情形之一的，由市场监督管理部门按照下列规定予以处罚：」
-/
def check_3a127ea42977_31 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3a127ea42977_31 (x1 x2 : Bool) :
    check_3a127ea42977_31 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3a127ea42977_31]
example : (check_3a127ea42977_31 false false, check_3a127ea42977_31 false true, check_3a127ea42977_31 true false) =
    (false, true, true) := by decide

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文
第十三条　核心保护区内禁止下列行为：
（一）擅自在耕地上建房、采石、采矿、挖砂、取土等，破坏种植条件；
（二）毁林开垦，损毁、闲置、荒芜耕地；
（三）破坏“十三闸”等水利设施；
（四）擅自引进和投放外来物种，破坏当地生态系统；
（五）擅自移动、涂改、损毁标志、界桩；
（六）法律、法规规定的其他破坏青田稻鱼共生系统的行为。
禁止行为 · 「核心保护区内禁止下列行为：」
-/
def check_5fe519a4b377_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5fe519a4b377_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5fe519a4b377_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5fe519a4b377_13, and_assoc]
example : (check_5fe519a4b377_13 false false false false false false, check_5fe519a4b377_13 false false false false false true, check_5fe519a4b377_13 true false false false false false) =
    (false, true, true) := by decide

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文
第三十四条　本条例自2025年6月5日起施行。
施行日 · 「本条例自2025年6月5日起施行。」
-/
def check_5fe519a4b377_34 := reached 20250605
theorem rule_5fe519a4b377_34 (d : Nat) (h : check_5fe519a4b377_34 d) (later : Nat) (le : d ≤ later) :
    check_5fe519a4b377_34 later := reached_later h le
example : ¬ check_5fe519a4b377_34 20250604 ∧ check_5fe519a4b377_34 20250605 := by
  unfold check_5fe519a4b377_34 reached
  decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文
第十九条　在革命遗址保护范围内禁止下列行为：
（一）刻划、涂污革命遗址；
（二）刻划、涂污、损毁或者擅自移动、拆除革命遗址保护标志；
（三）损毁或者擅自拆除革命遗址保护设施；
（四）生产、储存易燃、易爆、易腐蚀等危害革命遗址安全的物品；
（五）实施采石、钻探、挖掘等危害或者损害革命遗址的作业；
（六）其他损坏或者损毁革命遗址的行为。
禁止行为 · 「在革命遗址保护范围内禁止下列行为：」
-/
def check_73fbb7c1012e_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_73fbb7c1012e_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_73fbb7c1012e_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_73fbb7c1012e_19, and_assoc]
example : (check_73fbb7c1012e_19 false false false false false false, check_73fbb7c1012e_19 false false false false false true, check_73fbb7c1012e_19 true false false false false false) =
    (false, true, true) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文
第三十四条　违反本条例第十九条第一项至第三项规定的，由文化（文物）行政主管部门责令改正，可以处二百元以下的罚款。
违反本条例第十九条第五项、第六项规定的，由文化（文物）行政主管部门责令改正，可以处二百元以上二千元以下的罚款；造成革命遗址损坏或者损毁的，对单位处五万元以上三十万元以下的罚款，对个人处五千元以上五万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_73fbb7c1012e_34 := inBand 20000 200000
theorem rule_73fbb7c1012e_34 (fen : Nat) :
    check_73fbb7c1012e_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_73fbb7c1012e_34 19999, check_73fbb7c1012e_34 20000, check_73fbb7c1012e_34 200000, check_73fbb7c1012e_34 200001) =
    (false, true, true, false) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文
第三十六条　违反本条例第二十四条规定，保护管理人对革命遗址进行可能涉及主体结构和革命历史风貌的修缮，未及时报告，或者不按照文化（文物）行政主管部门指导意见进行修缮的，由文化（文物）行政主管部门责令限期改正；造成革命历史风貌破坏、主体结构改变等严重后果的，对单位处二万元以上二十万元以下的罚款，对个人处二千元以上二万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_73fbb7c1012e_36 := inBand 2000000 20000000
theorem rule_73fbb7c1012e_36 (fen : Nat) :
    check_73fbb7c1012e_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_73fbb7c1012e_36 1999999, check_73fbb7c1012e_36 2000000, check_73fbb7c1012e_36 20000000, check_73fbb7c1012e_36 20000001) =
    (false, true, true, false) := by decide

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文
第三十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_73fbb7c1012e_38 := reached 20211001
theorem rule_73fbb7c1012e_38 (d : Nat) (h : check_73fbb7c1012e_38 d) (later : Nat) (le : d ≤ later) :
    check_73fbb7c1012e_38 later := reached_later h le
example : ¬ check_73fbb7c1012e_38 20210930 ∧ check_73fbb7c1012e_38 20211001 := by
  unfold check_73fbb7c1012e_38 reached
  decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文
第十七条　在饮用水水源一级保护区内，除饮用水水源二级保护区内禁止的行为外，还禁止下列行为：
（一）旅游、游泳、垂钓、野炊，在饮用水水体洗涤；
（二）从事住宿或者餐饮经营等活动；
（三）法律、法规规定的其他禁止性行为以及其他可能污染水源的活动。
禁止行为 · 「在饮用水水源一级保护区内，除饮用水水源二级保护区内禁止的行为外，还禁止下列行为：」
-/
def check_e73df4ca2105_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e73df4ca2105_17 (x1 x2 x3 : Bool) :
    check_e73df4ca2105_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e73df4ca2105_17, and_assoc]
example : (check_e73df4ca2105_17 false false false, check_e73df4ca2105_17 false false true, check_e73df4ca2105_17 true false false) =
    (false, true, true) := by decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文
第二十五条　市、县（市、区）人民政府应当加强对原水输送管道的规范化建设和管理，根据原水输送管道所在地的环境条件、水质状况、水质安全保护需要，在原水输送管道外围划定一定区域的保护管理范围，并设立警示标志。
在原水输送管道保护管理范围内，禁止下列行为：
（一）擅自从输水管道中取水；
（二）堆放、倾倒、排放有毒有害物质；
（三）进行爆破、挖沟、挖塘、取土、采石、采砂、采矿等危害输水管道安全的行为；
（四）在输水埋设管道上方地面种植深根植物；
（五）损坏输水管道设施和设备；
（六）其他可能危害输水管道安全的行为。
禁止行为 · 「在原水输送管道保护管理范围内，禁止下列行为：」
-/
def check_e73df4ca2105_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e73df4ca2105_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e73df4ca2105_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e73df4ca2105_25, and_assoc]
example : (check_e73df4ca2105_25 false false false false false false, check_e73df4ca2105_25 false false false false false true, check_e73df4ca2105_25 true false false false false false) =
    (false, true, true) := by decide

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文
第三十条　各级人民政府和有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由有权机关依法给予处分：
（一）未按照规定审批、核准建设项目以及其他行政许可事项的；
（二）未按照规定设置地理界标、警示标志和隔离防护设施的；
（三）未按照规定开展饮用水水源巡查、水质监测、综合评估和信息发布的；
（四）未按照规定及时处置饮用水水源水质下降或者污染事故，造成严重后果的；
（五）发现违法行为或者对违法行为的举报不及时查处，或者包庇、纵容违法行为的；
（六）在禁止区域内进行宜耕后备土地资源开发的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员，由有权机关依法给予处分：」
-/
def check_e73df4ca2105_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e73df4ca2105_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e73df4ca2105_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e73df4ca2105_30, and_assoc]
example : (check_e73df4ca2105_30 false false false false false false false, check_e73df4ca2105_30 false false false false false false true, check_e73df4ca2105_30 true false false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
