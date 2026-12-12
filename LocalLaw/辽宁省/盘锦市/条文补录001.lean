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

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第十五条　建（构）筑物的容貌应当符合下列规定：
（一）建（构）筑物外立面应当保持整洁和完好，并按照有关规定定期粉刷、清洗或者整修；
（二）建（构）筑物顶部不得堆放杂物、搭棚设架；
（三）主要街路两侧和重点地区的建（构）筑物的外走廊、阳台外、窗外，不得吊挂、晾晒和摆放有碍城市容貌和环境卫生标准的物品；
（四）封闭建筑物阳台应当符合城市容貌和环境卫生标准。
违反前款第一项规定的，责令限期改正；逾期未改正的，并可处以五百元以上二千元以下罚款。
违反前款第二项、第三项规定的，责令限期改正；逾期未改正的，可以并处五十元以上二百元以下罚款。
违反前款第四项规定的, 责令停止违法行为，限期改正或者拆除，恢复原状；逾期未改正或者未拆除的，依法强制拆除，并可处以一千元以上五千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7431e7d7edf4_15 := inBand 50000 200000
theorem rule_7431e7d7edf4_15 (fen : Nat) :
    check_7431e7d7edf4_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7431e7d7edf4_15 49999, check_7431e7d7edf4_15 50000, check_7431e7d7edf4_15 200000, check_7431e7d7edf4_15 200001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第十六条　在城市道路及其两侧、广场等公共场地不得擅自堆放物品。不得擅自搭建建（构）筑物及其他设施。
违反前款规定擅自堆放物品的，责令限期改正；逾期未改正的，并可处以一百元以上五百元以下罚款；擅自搭建建（构）筑物及其他设施的，责令停止违法行为，限期拆除或者采取其他补救措施；逾期未拆除的，依法强制拆除，并可处以二千元以上一万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_7431e7d7edf4_16 := inBand 10000 50000
theorem rule_7431e7d7edf4_16 (fen : Nat) :
    check_7431e7d7edf4_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_7431e7d7edf4_16 9999, check_7431e7d7edf4_16 10000, check_7431e7d7edf4_16 50000, check_7431e7d7edf4_16 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第十七条　在主要街道和重点地区设置建筑小品、雕塑等建筑景观应当与周围景观相协调，符合城市容貌和环境卫生标准，并按照规定定期维护。出现破旧、污损的，管理单位应当及时修整。
违反前款规定的，责令限期改正；逾期未改正的，并可处以五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_7431e7d7edf4_17 := inBand 50000 200000
theorem rule_7431e7d7edf4_17 (fen : Nat) :
    check_7431e7d7edf4_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7431e7d7edf4_17 49999, check_7431e7d7edf4_17 50000, check_7431e7d7edf4_17 200000, check_7431e7d7edf4_17 200001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第十九条　不得擅自挖掘城市道路。
经批准挖掘的，应当在指定的时间和范围内施工；在挖掘时应当防止影响城市容貌、污染环境，并设置明显的警示标志和安全防护设施；挖掘完工后，应当及时拆除临时设施、清理现场、恢复原状。
违反第一款规定的，责令改正，可以处一万元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
违反第二款规定的，责令改正，可以处一千元以上五千元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_7431e7d7edf4_19 := inBand 1000000 2000000
theorem rule_7431e7d7edf4_19 (fen : Nat) :
    check_7431e7d7edf4_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_7431e7d7edf4_19 999999, check_7431e7d7edf4_19 1000000, check_7431e7d7edf4_19 2000000, check_7431e7d7edf4_19 2000001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十条　新建建（构）筑物临街一侧，需要设置隔离设施的，应当采用透景、半透景围墙、栅栏、绿篱、花坛（池）、草坪等作为分界。
闲置用地、待建用地或者征收区域的临街一侧，应当设置符合城市容貌和环境卫生标准的围挡。
违反第二款规定的，责令改正；逾期未改正的，可以并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7431e7d7edf4_20 := inBand 200000 1000000
theorem rule_7431e7d7edf4_20 (fen : Nat) :
    check_7431e7d7edf4_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7431e7d7edf4_20 199999, check_7431e7d7edf4_20 200000, check_7431e7d7edf4_20 1000000, check_7431e7d7edf4_20 1000001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十一条　主要道路和重点地区的公共场所上空，不得新建架空管线设施，已建的架空管线应当逐步改造或者采取隐蔽措施。
新建、改建或者扩建道路，应当按照城市规划要求将管线设施纳入地下综合管廊或者改为地下管道。
影响城市容貌和环境卫生的废弃杆、管和箱等设施，管理单位应当及时清除。
道路及其周边的排水、供电、邮政、通信、候车亭、岗亭以及休闲健身等公用设施，应当规范设置、保持完好。
违反第三款规定的，责令限期清除；逾期未清除的，依法强制拆除，并可处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_7431e7d7edf4_21 := inBand 50000 100000
theorem rule_7431e7d7edf4_21 (fen : Nat) :
    check_7431e7d7edf4_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7431e7d7edf4_21 49999, check_7431e7d7edf4_21 50000, check_7431e7d7edf4_21 100000, check_7431e7d7edf4_21 100001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十二条　照明设施由设置单位或者管理单位负责日常维护管理，保持整洁完好，正常开闭；照明设施损坏、无法照明的，应当及时维修或者更换。
城市标志性建筑、主次干道沿线建筑、景观河道、商业街区和大型广场等，应当按照城市景观照明建设规划，设置城市景观照明设施。景观照明设施的设置单位或者管理单位应当保持景观照明设施外观完好，功能正常，并按照规定时间使用景观照明设施。
违反第一款、第二款规定的，责令改正；逾期未改正的，并可处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7431e7d7edf4_22 := inBand 100000 500000
theorem rule_7431e7d7edf4_22 (fen : Nat) :
    check_7431e7d7edf4_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7431e7d7edf4_22 99999, check_7431e7d7edf4_22 100000, check_7431e7d7edf4_22 500000, check_7431e7d7edf4_22 500001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十三条　街道两侧和广场周围建（构）筑物内的经营者不得超出门、窗从事店外经营、作业，不得在店外堆放、吊挂、展示、晾晒有碍城市容貌和环境卫生的物品。
从事再生资源回收经营的企业和个体经营者，应当采取围墙、硬质围挡、遮盖等措施，保持收储场所整洁，不得在收储场所之外堆放废旧物品，不得焚烧废旧物品。
经营或者作业设置的排油烟口、排污水口，应当符合设计要求和城市容貌和环境卫生标准。
违反第一款规定的，责令改正；逾期未改正的，可以并处二百元以上五百元以下罚款。
违反第二款、第三款规定的，责令改正；逾期未改正的，处五百元以上两千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_7431e7d7edf4_23 := inBand 20000 50000
theorem rule_7431e7d7edf4_23 (fen : Nat) :
    check_7431e7d7edf4_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_7431e7d7edf4_23 19999, check_7431e7d7edf4_23 20000, check_7431e7d7edf4_23 50000, check_7431e7d7edf4_23 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十四条　不得擅自在城市道路、桥梁、公园、广场、过街天桥和地下通道等公共场地设摊经营。
经批准占用城市道路、广场等公共场地举办商业、文化等活动的，举办单位应当设置临时环境卫生设施，及时清除产生的垃圾等废弃物。活动结束后，应当在规定时间内清除设置的临时设施，恢复原状。
违反第一款规定的，责令改正；逾期未改正的，并可处以五十元以上二百元以下罚款。
违反第二款规定的，责令改正；逾期未改正的，依法强制拆除，并可处以五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7431e7d7edf4_24 := inBand 5000 20000
theorem rule_7431e7d7edf4_24 (fen : Nat) :
    check_7431e7d7edf4_24 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7431e7d7edf4_24 4999, check_7431e7d7edf4_24 5000, check_7431e7d7edf4_24 20000, check_7431e7d7edf4_24 20001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十七条　市、县（区）城乡容貌和环境卫生主管部门应当会同有关部门，根据户外广告设施设置专项规划和城市容貌和环境卫生标准，编制户外广告设施设置技术规范，经本级人民政府批准后公布实施。
设置户外广告牌、门店招牌、标语牌、画廊、橱窗和显示屏幕等，应当符合专项规划和设置技术规范，内容健康、文字规范、外形美观、安全牢固。对陈旧毁损、色彩剥蚀，影响城市容貌和环境卫生的，设置单位应当及时整修、清洗或者更换；对有安全隐患的，应当加固或者拆除。
违反第二款规定的，责令改正；逾期未改正的，依法强制拆除，并可处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7431e7d7edf4_27 := inBand 100000 500000
theorem rule_7431e7d7edf4_27 (fen : Nat) :
    check_7431e7d7edf4_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7431e7d7edf4_27 99999, check_7431e7d7edf4_27 100000, check_7431e7d7edf4_27 500000, check_7431e7d7edf4_27 500001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第二十八条　县（区）城乡容貌和环境卫生行政主管部门、镇人民政府和街道办事处应当在街巷、居住区选择适当地点或者利用信息平台设置公共信息栏，供有关单位和个人发布便民信息，负责维护管理。
禁止在树木、地面、建（构）筑物以及其它设施上刻画、涂写、粘贴、喷涂或者擅自悬挂、张贴宣传品。
违反第二款规定的，责令清除，对具体行为人可以并处一百元以上五百元以下罚款；对发布人可以并处两千元以上一万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_7431e7d7edf4_28 := inBand 10000 50000
theorem rule_7431e7d7edf4_28 (fen : Nat) :
    check_7431e7d7edf4_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_7431e7d7edf4_28 9999, check_7431e7d7edf4_28 10000, check_7431e7d7edf4_28 50000, check_7431e7d7edf4_28 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第三十一条　环境卫生设施的产权单位，应当履行对环境卫生设施的日常管理责任，定期进行检查、维修和更新。
任何单位和个人不得占用、损毁环境卫生设施，不得擅自迁移、拆除、封闭环境卫生设施或者改变环境卫生设施用途。
环境卫生设施确需迁移、拆除、封闭或者改变用途的，应当经城乡容貌和环境卫生行政主管部门批准，按照先建设后拆除的原则进行重建，或者按照重建价格交纳补偿费用。补偿费用应当专款专用，不得挪作他用。
违反第二款规定，责令停止违法行为，限期改正，并可处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7431e7d7edf4_31 := inBand 200000 1000000
theorem rule_7431e7d7edf4_31 (fen : Nat) :
    check_7431e7d7edf4_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7431e7d7edf4_31 199999, check_7431e7d7edf4_31 200000, check_7431e7d7edf4_31 1000000, check_7431e7d7edf4_31 1000001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第三十三条　在城市道路上行驶的车辆，应当保持外观完好、整洁。
运载散体、流体物质的车辆，应当有严实密封的防护设施，不得泄漏、遗撒。
违反第二款规定的，责令立即清除，当事人不能清除的，可以决定立即实施代履行，所需费用由责任人承担，可以并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_7431e7d7edf4_33 := inBand 100000 500000
theorem rule_7431e7d7edf4_33 (fen : Nat) :
    check_7431e7d7edf4_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7431e7d7edf4_33 99999, check_7431e7d7edf4_33 100000, check_7431e7d7edf4_33 500000, check_7431e7d7edf4_33 500001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第三十四条　禁止占用城市道路、公共场地从事机动车辆清洗、维修等经营活动。从事车辆清洗、维修经营活动的，应当具备符合规范要求的经营场所和污水、污泥、废油处理设施，防止污水、废油外流，保持周围环境卫生整洁。
违反前款规定的，责令改正，处五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_7431e7d7edf4_34 := inBand 50000 200000
theorem rule_7431e7d7edf4_34 (fen : Nat) :
    check_7431e7d7edf4_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7431e7d7edf4_34 49999, check_7431e7d7edf4_34 50000, check_7431e7d7edf4_34 200000, check_7431e7d7edf4_34 200001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第三十五条　禁止下列损害环境卫生的行为：
（一）在公共场所随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、玻璃瓶或者其它废弃物；
（二）向道路、河道、雨水管道、绿化带倾倒、排放城市生活垃圾或者其他废弃物；
（三）向车外或者从楼上向地面抛撒物品；
（四）在户外焚烧、抛撒冥纸等祭祀用品；
（五）翻扒、倾倒垃圾收集容器或者收集点内垃圾；
（六）利用喷泉、水池等景观水系进行影响环境卫生的冲洗行为；
（七）在街道上占道冲洗车辆，向城市道路排放洗车污水；
（八）从临街门店向街道遗弃垃圾；
（九）在街道、绿地、广场、垃圾收集器内焚烧各种废弃物、落叶、枯草等，在临街店铺外生火、煮食；
（十）在街道两侧等公共露天场所屠宰家畜家禽；
（十一）长时间堆积清掏出的下水道污泥；
个人有第一款第一项行为的，责令改正，未改正的，可以并处二十元罚款；个人有第一款第二项、第三项、第四项、第五项、第六项、第八项行为之一的，责令停止违法行为，可以并处五十元以上二百元以下罚款；个人有第一款第七项、第九项、第十项、第十一项行为之一的，责令停止违法行为，可以并处一百元以上五百元以下的罚款。
单位有第一款第二项、第七项、第八项、第九项、第十项、第十一项行为之一的，责令停止违法行为，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_7431e7d7edf4_35 := inBand 5000 20000
theorem rule_7431e7d7edf4_35 (fen : Nat) :
    check_7431e7d7edf4_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7431e7d7edf4_35 4999, check_7431e7d7edf4_35 5000, check_7431e7d7edf4_35 20000, check_7431e7d7edf4_35 20001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第三十六条　禁止在市区饲养鸡、鸭、鹅、猪、羊、兔、食用鸽等禽畜，因教学、科研以及其他特殊需要饲养的除外。
饲养信鸽、犬等宠物，应当遵守有关规定，不得影响城市容貌和环境卫生以及居民正常生活。
违反第一款规定的，责令限期处理；逾期未处理的，并可处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_7431e7d7edf4_36 := inBand 20000 100000
theorem rule_7431e7d7edf4_36 (fen : Nat) :
    check_7431e7d7edf4_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7431e7d7edf4_36 19999, check_7431e7d7edf4_36 20000, check_7431e7d7edf4_36 100000, check_7431e7d7edf4_36 100001) =
    (false, true, true, false) := by decide

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文
第四十条　餐厨垃圾产生单位应当委托依法取得生活垃圾经营服务许可的企业收集、运输、处置餐厨垃圾。
餐厨垃圾产生单位应当按照规定单独收集、存放餐厨垃圾。
禁止餐厨垃圾产生单位将餐厨垃圾直接排入排水管网；禁止随意倾倒、抛撒、堆放、处置餐厨垃圾。
违反第一款规定的，将餐厨垃圾交由未依法取得生活垃圾经营服务许可的企业或者个人处理的，责令限期改正；逾期未改正的，由城乡容貌和环境卫生执法部门指定依法取得生活垃圾经营服务许可的企业收集、运输和处置，所需费用由违法行为人承担，可以并处五千元以上二万元以下的罚款。
违反第三款规定的，责令停止违法行为，对单位处五千元以上两万元以下的罚款；对个人处二百元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_7431e7d7edf4_40 := inBand 500000 2000000
theorem rule_7431e7d7edf4_40 (fen : Nat) :
    check_7431e7d7edf4_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7431e7d7edf4_40 499999, check_7431e7d7edf4_40 500000, check_7431e7d7edf4_40 2000000, check_7431e7d7edf4_40 2000001) =
    (false, true, true, false) := by decide

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文
第八条　建设项目附属绿化工程，应当与主体工程同时规划、同时设计，其设计方案应当与主体工程设计方案同时报批。
建设项目附属绿化工程设计方案按照基本建设程序审批时，市、县（区）自然资源主管部门应当征求市、县（区）住房和城乡建设行政主管部门的审查意见，住房和城乡建设行政主管部门应当在三个工作日内予以反馈。
工作日数余量 · 「三个工作日内」
-/
def check_31bcd5be220a_8 := remaining .workday 3
theorem rule_31bcd5be220a_8 (used : Nat) :
    (∃ r : Int, check_31bcd5be220a_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_31bcd5be220a_8 .workday 2, check_31bcd5be220a_8 .workday 3, check_31bcd5be220a_8 .workday 4, check_31bcd5be220a_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文
第二十条　违反本条例第十二条第二项规定的，责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
违反本条例第十二条第三项规定的，责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_31bcd5be220a_20 := inBand 200000 1000000
theorem rule_31bcd5be220a_20 (fen : Nat) :
    check_31bcd5be220a_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_31bcd5be220a_20 199999, check_31bcd5be220a_20 200000, check_31bcd5be220a_20 1000000, check_31bcd5be220a_20 1000001) =
    (false, true, true, false) := by decide

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文
第二十一条　违反本条例第十四条规定的，责令限期改正；逾期未改正的，按照未临时绿化面积处以每平方米五十元以上一百元以下罚款,由住房和城乡建设行政主管部门组织临时绿化，所需费用由土地使用权人承担。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_31bcd5be220a_21 := inBand 5000 10000
theorem rule_31bcd5be220a_21 (fen : Nat) :
    check_31bcd5be220a_21 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_31bcd5be220a_21 4999, check_31bcd5be220a_21 5000, check_31bcd5be220a_21 10000, check_31bcd5be220a_21 10001) =
    (false, true, true, false) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第四十八条　违反本条例第十六条第一款规定，以拒绝进入现场等方式拒不接受生态环境主管部门或者其他负有大气环境保护监督管理职责的部门的监督检查，或者在接受监督检查时弄虚作假的，由市生态环境主管部门或者其他负有大气保护监督职责的部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_cd7a6bbd4b11_48 := inBand 2000000 20000000
theorem rule_cd7a6bbd4b11_48 (fen : Nat) :
    check_cd7a6bbd4b11_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cd7a6bbd4b11_48 1999999, check_cd7a6bbd4b11_48 2000000, check_cd7a6bbd4b11_48 20000000, check_cd7a6bbd4b11_48 20000001) =
    (false, true, true, false) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第五十条　违反本条例第三十六条第一款规定，在依法划定的禁烧区域内，露天焚烧秸秆、落叶等产生烟尘污染的物质的，由市生态环境主管部门和市城市管理行政执法部门按照职责责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_cd7a6bbd4b11_50 := inBand 50000 200000
theorem rule_cd7a6bbd4b11_50 (fen : Nat) :
    check_cd7a6bbd4b11_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_cd7a6bbd4b11_50 49999, check_cd7a6bbd4b11_50 50000, check_cd7a6bbd4b11_50 200000, check_cd7a6bbd4b11_50 200001) =
    (false, true, true, false) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第五十一条　违反本条例第三十八条规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由市城市管理行政执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_cd7a6bbd4b11_51 := inBand 500000 5000000
theorem rule_cd7a6bbd4b11_51 (fen : Nat) :
    check_cd7a6bbd4b11_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cd7a6bbd4b11_51 499999, check_cd7a6bbd4b11_51 500000, check_cd7a6bbd4b11_51 5000000, check_cd7a6bbd4b11_51 5000001) =
    (false, true, true, false) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第五十二条　违反本条例第三十九条第二款规定，在禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市城市管理行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款。
罚款区间 · 「五百元以上二万元以下的罚款」
-/
def check_cd7a6bbd4b11_52 := inBand 50000 2000000
theorem rule_cd7a6bbd4b11_52 (fen : Nat) :
    check_cd7a6bbd4b11_52 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_cd7a6bbd4b11_52 49999, check_cd7a6bbd4b11_52 50000, check_cd7a6bbd4b11_52 2000000, check_cd7a6bbd4b11_52 2000001) =
    (false, true, true, false) := by decide

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文
第五十五条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_cd7a6bbd4b11_55 := reached 20230501
theorem rule_cd7a6bbd4b11_55 (d : Nat) (h : check_cd7a6bbd4b11_55 d) (later : Nat) (le : d ≤ later) :
    check_cd7a6bbd4b11_55 later := reached_later h le
example : ¬ check_cd7a6bbd4b11_55 20230430 ∧ check_cd7a6bbd4b11_55 20230501 := by
  unfold check_cd7a6bbd4b11_55 reached
  decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第二十五条　违反本条例第六条第二款规定，建设单位未按照规定设置永久性标牌的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8dc7d9afe504_25 := inBand 1000000 3000000
theorem rule_8dc7d9afe504_25 (fen : Nat) :
    check_8dc7d9afe504_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8dc7d9afe504_25 999999, check_8dc7d9afe504_25 1000000, check_8dc7d9afe504_25 3000000, check_8dc7d9afe504_25 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第二十六条　违反本条例第七条规定，勘察单位勘探、测试、测量和试验原始记录不真实、准确、完整或者签署不齐全的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8dc7d9afe504_26 := inBand 1000000 3000000
theorem rule_8dc7d9afe504_26 (fen : Nat) :
    check_8dc7d9afe504_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8dc7d9afe504_26 999999, check_8dc7d9afe504_26 1000000, check_8dc7d9afe504_26 3000000, check_8dc7d9afe504_26 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第二十八条　违反本条例第十条第四款、第五款规定，监理单位未要求施工单位立即停工整改，或者施工单位拒不停工整改时监理单位未向工程所在地住房和城乡建设或者有关行业主管部门报告的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8dc7d9afe504_28 := inBand 1000000 3000000
theorem rule_8dc7d9afe504_28 (fen : Nat) :
    check_8dc7d9afe504_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8dc7d9afe504_28 999999, check_8dc7d9afe504_28 1000000, check_8dc7d9afe504_28 3000000, check_8dc7d9afe504_28 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第二十九条　违反本条例第十一条规定，工程质量检测单位未按照有关法律法规、工程建设标准开展检测的，或者未按照规定期限将发现检测结果不合格的内容报告住房和城乡建设或者有关行业主管部门的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
工程质量检测单位出具虚假检测报告，篡改或者伪造检测报告的，给予警告，并处3万元罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究其刑事责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8dc7d9afe504_29 := inBand 1000000 3000000
theorem rule_8dc7d9afe504_29 (fen : Nat) :
    check_8dc7d9afe504_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8dc7d9afe504_29 999999, check_8dc7d9afe504_29 1000000, check_8dc7d9afe504_29 3000000, check_8dc7d9afe504_29 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第三十条　违反本条例第十三条规定，预拌混凝土生产单位有下列情形之一的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款：
（一）未对配合比进行设计或者未按照配合比通知单生产的；
（二）使用未经检验或者检验不合格的原材料的；
（三）供应未经验收或者验收不合格的预拌混凝土的；
（四）未向采购方提供真实、有效的质量证明文件的。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8dc7d9afe504_30 := inBand 1000000 3000000
theorem rule_8dc7d9afe504_30 (fen : Nat) :
    check_8dc7d9afe504_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8dc7d9afe504_30 999999, check_8dc7d9afe504_30 1000000, check_8dc7d9afe504_30 3000000, check_8dc7d9afe504_30 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第三十一条　违反本条例第十五条第三款规定，建设单位未经联合验收合格后交付使用的，责令限期改正，处20万元以上50万元以下罚款。
罚款区间 · 「20万元以上50万元以下罚款」
-/
def check_8dc7d9afe504_31 := inBand 20000000 50000000
theorem rule_8dc7d9afe504_31 (fen : Nat) :
    check_8dc7d9afe504_31 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_8dc7d9afe504_31 19999999, check_8dc7d9afe504_31 20000000, check_8dc7d9afe504_31 50000000, check_8dc7d9afe504_31 50000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第三十二条　违反本条例第二十一条第一款规定，建设单位未在工程质量保修范围和保修期限内履行质量保修义务的，责令限期改正；逾期未改正的，处10万元以上50万元以下罚款，并对质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def check_8dc7d9afe504_32 := inBand 10000000 50000000
theorem rule_8dc7d9afe504_32 (fen : Nat) :
    check_8dc7d9afe504_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8dc7d9afe504_32 9999999, check_8dc7d9afe504_32 10000000, check_8dc7d9afe504_32 50000000, check_8dc7d9afe504_32 50000001) =
    (false, true, true, false) := by decide

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文
第三十三条　违反本条例第二十二条第三款规定，建设单位和施工单位未按照技术标准、设计要求制定维修方案后组织实施，或者未对维修质量进行检查和验收的，责令限期改正；逾期未改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_8dc7d9afe504_33 := inBand 1000000 3000000
theorem rule_8dc7d9afe504_33 (fen : Nat) :
    check_8dc7d9afe504_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8dc7d9afe504_33 999999, check_8dc7d9afe504_33 1000000, check_8dc7d9afe504_33 3000000, check_8dc7d9afe504_33 3000001) =
    (false, true, true, false) := by decide

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文
第三十三条　违反本条例第十一条第四项规定，不听劝阻的，由接到报警的公安机关给予警告；警告后不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_94ed7415319b_33 := inBand 20000 50000
theorem rule_94ed7415319b_33 (fen : Nat) :
    check_94ed7415319b_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_94ed7415319b_33 19999, check_94ed7415319b_33 20000, check_94ed7415319b_33 50000, check_94ed7415319b_33 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文
第十一条　有下列情形之一的，公安机关交通管理部门应当及时撤销道路停车泊位：
（一）道路交通状况发生变化，道路停车泊位已经影响车辆、行人通行的；
（二）道路周边的公共停车场能够满足停车需求的；
（三）因城市基础设施建设或者其他公共项目建设需要的；
（四）道路停车泊位使用率过低的；
（五）其他需要撤销的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当及时撤销道路停车泊位：」
-/
def check_0fe9c2265cb7_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0fe9c2265cb7_11 (x1 x2 x3 x4 x5 : Bool) :
    check_0fe9c2265cb7_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0fe9c2265cb7_11, and_assoc]
example : (check_0fe9c2265cb7_11 false false false false false, check_0fe9c2265cb7_11 false false false false true, check_0fe9c2265cb7_11 true false false false false) =
    (false, true, true) := by decide

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文
第二十三条　违反本条例第十九条第（三）项规定，妨碍机动车停放和行人通行的，车行道范围内由公安机关交通管理部门、人行道及其他公共区域由城市管理行政执法部门责令停止违法行为，并恢复原状，可以按照每个地桩、地锁或者障碍物对违法者处二百元以上五百元以下罚款；致使通行的人员、车辆及其他财产遭受损失的，依法承担赔偿责任。
有前款行为，影响道路交通安全活动的，公安机关交通管理部门可以责令停止违法行为，迅速恢复交通。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_0fe9c2265cb7_23 := inBand 20000 50000
theorem rule_0fe9c2265cb7_23 (fen : Nat) :
    check_0fe9c2265cb7_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_0fe9c2265cb7_23 19999, check_0fe9c2265cb7_23 20000, check_0fe9c2265cb7_23 50000, check_0fe9c2265cb7_23 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文
第二十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_0fe9c2265cb7_27 := reached 20241201
theorem rule_0fe9c2265cb7_27 (d : Nat) (h : check_0fe9c2265cb7_27 d) (later : Nat) (le : d ≤ later) :
    check_0fe9c2265cb7_27 later := reached_later h le
example : ¬ check_0fe9c2265cb7_27 20241130 ∧ check_0fe9c2265cb7_27 20241201 := by
  unfold check_0fe9c2265cb7_27 reached
  decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第二十一条　公民在医疗卫生机构死亡的，医疗卫生机构应当及时联系殡仪馆，协助遗属、有关人员安排遗体接运事宜。
禁止在医疗卫生机构内销售殡葬用品和开展有偿殡仪服务活动。
违反第二款规定，由卫生健康、民政部门责令限期改正，给予警告；有违法所得的，没收违法所得，可以并处两千元以上两万元以下罚款。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def check_dad7e0fe9aa0_21 := inBand 200000 2000000
theorem rule_dad7e0fe9aa0_21 (fen : Nat) :
    check_dad7e0fe9aa0_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_dad7e0fe9aa0_21 199999, check_dad7e0fe9aa0_21 200000, check_dad7e0fe9aa0_21 2000000, check_dad7e0fe9aa0_21 2000001) =
    (false, true, true, false) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第二十七条　遗体应当自运至殡仪馆后七日内火化。因检验、鉴定等原因确需延期火化的，丧事承办人应当到殡仪馆办理延期火化手续。
丧事承办人不办理遗体火化手续的、无法联系到丧事承办人的、遗体身份不明的，由医疗卫生机构或者公安机关出具死亡证明后，对丧事承办人不办理遗体火化手续的，殡仪馆、相关部门应当书面通知丧事承办人限期办理；对无法联系到丧事承办人和遗体身份不明的，殡仪馆、相关部门应当在本市主要媒体公告六十日，公告期限届满仍不办理或者无人认领的，经公安机关基因生物检材取样保存后，将遗体火化，骨灰寄存在殡仪馆。
患有传染性疾病死亡人员的遗体，按照《中华人民共和国传染病防治法》等法律、法规的规定处理。
无人认领的遗体接运、火化等基本殡葬服务费用由殡仪馆所属同级人民政府承担。
日数余量 · 「七日内」
-/
def check_dad7e0fe9aa0_27 := remaining .day 7
theorem rule_dad7e0fe9aa0_27 (used : Nat) :
    (∃ r : Int, check_dad7e0fe9aa0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_dad7e0fe9aa0_27 .day 6, check_dad7e0fe9aa0_27 .day 7, check_dad7e0fe9aa0_27 .day 8, check_dad7e0fe9aa0_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第三十条　办理丧事和从事祭祀活动应当遵守法律、法规和社会公德，禁止下列行为：
（一）在城区殡仪场所外搭设灵棚；
（二）高音播放或者吹奏哀乐妨碍他人正常工作和生活；
（三）燃放鞭炮、炮车鸣放电子礼炮；
（四）抛撒纸钱；
（五）使用封建迷信殡葬用品和绢花、塑料花；
（六）焚烧一次性花圈。
违反第一项、第二项规定，由市城市管理行政执法部门或者县人民政府范围内具有相关行政处罚权的部门责令停止违法行为；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反第三项规定，由公安机关责令停止燃放，处一百元以上五百元以下罚款；阻碍公安机关执行职务的，依法给予治安管理处罚。
违反第四项规定，由市城市管理行政执法部门或者县人民政府范围内具有相关行政处罚权的部门责令停止违法行为，可以处五十元以上二百元以下罚款。
违反第五项、第六项规定，在殡仪馆、公墓等殡葬设施范围内，由民政部门责令停止违法行为；拒不改正的，予以没收，可以并处五百元以上一千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_dad7e0fe9aa0_30 := inBand 10000 50000
theorem rule_dad7e0fe9aa0_30 (fen : Nat) :
    check_dad7e0fe9aa0_30 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_dad7e0fe9aa0_30 9999, check_dad7e0fe9aa0_30 10000, check_dad7e0fe9aa0_30 50000, check_dad7e0fe9aa0_30 50001) =
    (false, true, true, false) := by decide

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文
第三十三条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_dad7e0fe9aa0_33 := reached 20210501
theorem rule_dad7e0fe9aa0_33 (d : Nat) (h : check_dad7e0fe9aa0_33 d) (later : Nat) (le : d ≤ later) :
    check_dad7e0fe9aa0_33 later := reached_later h le
example : ¬ check_dad7e0fe9aa0_33 20210430 ∧ check_dad7e0fe9aa0_33 20210501 := by
  unfold check_dad7e0fe9aa0_33 reached
  decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第二十五条　纳入湿地生态红线范围的湿地，禁止占用、征收或者改变用途。
涉及公共利益重点建设项目需要占用、征收湿地生态红线范围以外的湿地或者改变用途的，用地单位依法办理相关手续，并提交湿地保护与恢复方案。有关部门在办理相关手续时，应当征求林业行政主管部门意见。林业行政主管部门应当在二十个工作日内出具相关意见。林业行政主管部门出具的意见应当作为有关部门办理行政许可的重要依据。
工作日数余量 · 「二十个工作日内」
-/
def check_5cacc39e9402_25 := remaining .workday 20
theorem rule_5cacc39e9402_25 (used : Nat) :
    (∃ r : Int, check_5cacc39e9402_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5cacc39e9402_25 .workday 19, check_5cacc39e9402_25 .workday 20, check_5cacc39e9402_25 .workday 21, check_5cacc39e9402_25 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第二十六条　因依法批准的建设项目施工确需临时占用湿地的，用地单位应当依法办理相关手续，并提交湿地临时占用方案，明确湿地占用范围、期限、用途、相应的保护措施以及使用期满后的恢复方案等。有关部门在办理湿地临时占用相关手续时，应当征求林业行政主管部门意见，林业行政主管部门应当在二十个工作日内出具相关意见。林业行政主管部门出具的意见应当作为有关部门办理行政许可的重要依据。
临时占用湿地的期限不超过二年。临时占用湿地期限届满后，用地单位应当按照湿地恢复方案及时恢复湿地。
经批准临时占用湿地的，不得修筑永久性建筑物、构筑物，不得改变湿地生态系统的基本功能。
工作日数余量 · 「二十个工作日内」
-/
def check_5cacc39e9402_26 := remaining .workday 20
theorem rule_5cacc39e9402_26 (used : Nat) :
    (∃ r : Int, check_5cacc39e9402_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5cacc39e9402_26 .workday 19, check_5cacc39e9402_26 .workday 20, check_5cacc39e9402_26 .workday 21, check_5cacc39e9402_26 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第二十八条　禁止任何单位和个人从事下列行为：
（一）破坏或擅自改变湿地保护界标，破坏湿地监测设备、设施；
（二）超出允许范围在湿地放牧、割苇、割草；
（三）擅自排放湿地水资源或者截断湿地水系与外围水系联系；
（四）擅自在湿地挖塘、挖沟、筑坝、烧荒、取土、钻探打井；
（五）擅自围（开）垦或者填埋湿地；
（六）排放污水、有毒有害物质，或者倾倒固体废物；
（七）在候鸟主要繁殖、栖息地捡拾鸟卵或者非法收售鸟卵；
（八）猎捕保护的野生动物、破坏候鸟等野生动物繁殖、栖息地或者鱼类洄游通道；
（九）擅自向湿地引入外来物种；
（十）其他破坏湿地的行为。
禁止行为 · 「禁止任何单位和个人从事下列行为：」
-/
def check_5cacc39e9402_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_5cacc39e9402_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_5cacc39e9402_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_5cacc39e9402_28, and_assoc]
example : (check_5cacc39e9402_28 false false false false false false false false false false, check_5cacc39e9402_28 false false false false false false false false false true, check_5cacc39e9402_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第三十一条　违反本条例第二十六条第二款、第三款规定，临时占用湿地期限届满后，用地单位未按照湿地恢复方案及时恢复的，或者在临时占用湿地上修筑永久性建筑物、构筑物的，由林业行政主管部门会同有关部门责令限期恢复，并处一万元以上五万元以下的罚款；逾期未恢复的，处以未恢复湿地每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5cacc39e9402_31 := inBand 1000000 5000000
theorem rule_5cacc39e9402_31 (fen : Nat) :
    check_5cacc39e9402_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5cacc39e9402_31 999999, check_5cacc39e9402_31 1000000, check_5cacc39e9402_31 5000000, check_5cacc39e9402_31 5000001) =
    (false, true, true, false) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第三十二条　违反本条例规定，有下列行为之一的，由林业行政主管部门会同有关部门给予处罚：
（一）破坏湿地保护设施或监测设备的，责令停止违法行为，限期恢复，并处五千元以上一万元以下的罚款；
（二）擅自钻探打井、填埋湿地或者取土的，责令停止违法行为，限期恢复，并处三万元以上十万元以下的罚款；造成严重后果的，并处十万元以上五十万元以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由林业行政主管部门会同有关部门给予处罚：」
-/
def check_5cacc39e9402_32 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_5cacc39e9402_32 (x1 x2 : Bool) :
    check_5cacc39e9402_32 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_5cacc39e9402_32]
example : (check_5cacc39e9402_32 false false, check_5cacc39e9402_32 false true, check_5cacc39e9402_32 true false) =
    (false, true, true) := by decide

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文
第三十五条　本条例自2017 年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_5cacc39e9402_35 := reached 20170501
theorem rule_5cacc39e9402_35 (d : Nat) (h : check_5cacc39e9402_35 d) (later : Nat) (le : d ≤ later) :
    check_5cacc39e9402_35 later := reached_later h le
example : ¬ check_5cacc39e9402_35 20170430 ∧ check_5cacc39e9402_35 20170501 := by
  unfold check_5cacc39e9402_35 reached
  decide

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文
第十二条　未经许可举办焰火晚会及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6a568b347129_12 := inBand 1000000 5000000
theorem rule_6a568b347129_12 (fen : Nat) :
    check_6a568b347129_12 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6a568b347129_12 999999, check_6a568b347129_12 1000000, check_6a568b347129_12 5000000, check_6a568b347129_12 5000001) =
    (false, true, true, false) := by decide

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文
第十五条　本规定自2023年9月1日起施行。
施行日 · 「本规定自2023年9月1日起施行。」
-/
def check_6a568b347129_15 := reached 20230901
theorem rule_6a568b347129_15 (d : Nat) (h : check_6a568b347129_15 d) (later : Nat) (le : d ≤ later) :
    check_6a568b347129_15 later := reached_later h le
example : ¬ check_6a568b347129_15 20230831 ∧ check_6a568b347129_15 20230901 := by
  unfold check_6a568b347129_15 reached
  decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第十二条　住宅小区有下列情形之一的，可以成立物业管理委员会作为临时机构，代行业主委员会职责：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但未成立，经物业所在地的街道办事处（镇人民政府）指导后仍不能成立的；
（三）业主委员会不履行职责达一年以上、无法正常开展工作，需要调整或者重新选举业主委员会，经物业所在地的街道办事处（镇人民政府）指导后仍不能选举产生新一届业主委员会的。
任一情形 · 「住宅小区有下列情形之一的，可以成立物业管理委员会作为临时机构，代行业主委员会职责：」
-/
def check_7ec2117abf3f_12 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7ec2117abf3f_12 (x1 x2 x3 : Bool) :
    check_7ec2117abf3f_12 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7ec2117abf3f_12, and_assoc]
example : (check_7ec2117abf3f_12 false false false, check_7ec2117abf3f_12 false false true, check_7ec2117abf3f_12 true false false) =
    (false, true, true) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第十五条　物业管理委员会应当依法履行职责。
物业管理委员会代行业主委员会职责期间，街道办事处（镇人民政府）对能够成立业主大会的，应当指导成立业主大会；能够选举产生业主委员会的，应当指导选举产生业主委员会。
物业管理委员会应当自业主委员会依法备案之日起解散，并于七日内与业主委员会办理相关资料及财物移交手续。
日数余量 · 「七日内」
-/
def check_7ec2117abf3f_15 := remaining .day 7
theorem rule_7ec2117abf3f_15 (used : Nat) :
    (∃ r : Int, check_7ec2117abf3f_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7ec2117abf3f_15 .day 6, check_7ec2117abf3f_15 .day 7, check_7ec2117abf3f_15 .day 8, check_7ec2117abf3f_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第二十条　物业服务企业应当自物业交接后三十日内，持下列文件向物业所在地区（县）住房和城乡建设行政主管部门办理备案：
（一）物业服务合同（前期物业服务合同）；
（二）管理规约（临时管理规约）；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验记录；
（六）交接记录；
（七）其他与承接查验有关的文件。
符合备案条件的，区（县）住房和城乡建设行政主管部门应当向物业服务企业出具物业管理项目备案证明。
物业服务企业应当在备案后十五日内将备案情况，在物业管理区域内显著位置进行不少于七日的公示。
日数余量 · 「三十日内」
-/
def check_7ec2117abf3f_20 := remaining .day 30
theorem rule_7ec2117abf3f_20 (used : Nat) :
    (∃ r : Int, check_7ec2117abf3f_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7ec2117abf3f_20 .day 29, check_7ec2117abf3f_20 .day 30, check_7ec2117abf3f_20 .day 31, check_7ec2117abf3f_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第三十八条　违反本条例第二十二条规定，物业服务企业未在规定时间内移交有关资料的，由城市管理行政执法部门责令限期改正，予以警告；逾期不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7ec2117abf3f_38 := inBand 5000000 10000000
theorem rule_7ec2117abf3f_38 (fen : Nat) :
    check_7ec2117abf3f_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7ec2117abf3f_38 4999999, check_7ec2117abf3f_38 5000000, check_7ec2117abf3f_38 10000000, check_7ec2117abf3f_38 10000001) =
    (false, true, true, false) := by decide

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文
第四十条　本条例自2019 年 5月1日起施行。
施行日 · 「本条例自2019年5月1日起施行。」
-/
def check_7ec2117abf3f_40 := reached 20190501
theorem rule_7ec2117abf3f_40 (d : Nat) (h : check_7ec2117abf3f_40 d) (later : Nat) (le : d ≤ later) :
    check_7ec2117abf3f_40 later := reached_later h le
example : ¬ check_7ec2117abf3f_40 20190430 ∧ check_7ec2117abf3f_40 20190501 := by
  unfold check_7ec2117abf3f_40 reached
  decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十三条　违反本条例第九条规定，生活垃圾分类管理责任人未建立生活垃圾管理台账的，责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_89320eefb500_33 := inBand 50000 500000
theorem rule_89320eefb500_33 (fen : Nat) :
    check_89320eefb500_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_89320eefb500_33 49999, check_89320eefb500_33 50000, check_89320eefb500_33 500000, check_89320eefb500_33 500001) =
    (false, true, true, false) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十四条　违反本条例第十一条规定，责令改正；拒不改正的，个人处二十元以上二百元以下罚款；单位处五百元以上五千元以下罚款。
依据前款规定应受到处罚的个人，可以申请参加与生活垃圾分类工作相关的社会服务，相关行政执法部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，可以依法从轻、减轻或者不予处罚。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_89320eefb500_34 := inBand 2000 20000
theorem rule_89320eefb500_34 (fen : Nat) :
    check_89320eefb500_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_89320eefb500_34 1999, check_89320eefb500_34 2000, check_89320eefb500_34 20000, check_89320eefb500_34 20001) =
    (false, true, true, false) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十五条　违反本条例第十二条第一项、第二项规定的，责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_89320eefb500_35 := inBand 100000 1000000
theorem rule_89320eefb500_35 (fen : Nat) :
    check_89320eefb500_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_89320eefb500_35 99999, check_89320eefb500_35 100000, check_89320eefb500_35 1000000, check_89320eefb500_35 1000001) =
    (false, true, true, false) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十七条　违反本条例第十七条第一项、第二项、第四项、第六项、第七项规定的，责令改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_89320eefb500_37 := inBand 1000000 10000000
theorem rule_89320eefb500_37 (fen : Nat) :
    check_89320eefb500_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_89320eefb500_37 999999, check_89320eefb500_37 1000000, check_89320eefb500_37 10000000, check_89320eefb500_37 10000001) =
    (false, true, true, false) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十八条　违反本条例第十九条第一项、第三项、第四项规定的，责令改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_89320eefb500_38 := inBand 1000000 10000000
theorem rule_89320eefb500_38 (fen : Nat) :
    check_89320eefb500_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_89320eefb500_38 999999, check_89320eefb500_38 1000000, check_89320eefb500_38 10000000, check_89320eefb500_38 10000001) =
    (false, true, true, false) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第三十九条　违反本条例第二十一条第一项、第二项、第三项规定的，责令改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_89320eefb500_39 := inBand 1000000 10000000
theorem rule_89320eefb500_39 (fen : Nat) :
    check_89320eefb500_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_89320eefb500_39 999999, check_89320eefb500_39 1000000, check_89320eefb500_39 10000000, check_89320eefb500_39 10000001) =
    (false, true, true, false) := by decide

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文
第四十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_89320eefb500_42 := reached 20210701
theorem rule_89320eefb500_42 (d : Nat) (h : check_89320eefb500_42 d) (later : Nat) (le : d ≤ later) :
    check_89320eefb500_42 later := reached_later h le
example : ¬ check_89320eefb500_42 20210630 ∧ check_89320eefb500_42 20210701 := by
  unfold check_89320eefb500_42 reached
  decide

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文
第十一条　增加用水计划应当同时符合下列条件：
（一）生产经营发展需要；
（二）已经采取相应的节水措施；
（三）水的重复利用率、用水定额达到规定的行业标准；
（四）法律、法规规定的其他条件。
全部条件 · 「增加用水计划应当同时符合下列条件：」
-/
def check_53638b5fc022_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_53638b5fc022_11 (x1 x2 x3 x4 : Bool) :
    check_53638b5fc022_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_53638b5fc022_11, and_assoc]
example : (check_53638b5fc022_11 true true true true, check_53638b5fc022_11 true true true false, check_53638b5fc022_11 false true true true) =
    (true, false, false) := by decide

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文
第三十一条　违反本条例第六条第四款规定，用水户擅自改变用水性质的，责令限期改正，处一千元以上一万元以下罚款；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_53638b5fc022_31 := inBand 100000 1000000
theorem rule_53638b5fc022_31 (fen : Nat) :
    check_53638b5fc022_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_53638b5fc022_31 99999, check_53638b5fc022_31 100000, check_53638b5fc022_31 1000000, check_53638b5fc022_31 1000001) =
    (false, true, true, false) := by decide

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文
第三十二条　违反本条例第七条第二款规定，非居民用水户拒不缴纳超计划、超定额累进加价水费的，责令限期改正；逾期未改正的，处一万元以上五万元以下罚款，并按照相关规定录入公共信用信息系统。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_53638b5fc022_32 := inBand 1000000 5000000
theorem rule_53638b5fc022_32 (fen : Nat) :
    check_53638b5fc022_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_53638b5fc022_32 999999, check_53638b5fc022_32 1000000, check_53638b5fc022_32 5000000, check_53638b5fc022_32 5000001) =
    (false, true, true, false) := by decide

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文
第三十五条　违反本条例第二十五条第一款、第二款规定，未配套建设节水设施，擅自投入使用的，责令限期改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_53638b5fc022_35 := inBand 5000000 10000000
theorem rule_53638b5fc022_35 (fen : Nat) :
    check_53638b5fc022_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_53638b5fc022_35 4999999, check_53638b5fc022_35 5000000, check_53638b5fc022_35 10000000, check_53638b5fc022_35 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
