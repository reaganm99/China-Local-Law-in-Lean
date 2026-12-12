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

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第十九条　有下列情形之一的，养犬人应当在三十日内申请办理变更登记或者注销登记：
（一）养犬地、养犬人变更的；
（二）犬只失踪、死亡的；
（三）放弃饲养将犬只送至收容场所的。
任一情形 · 「有下列情形之一的，养犬人应当在三十日内申请办理变更登记或者注销登记：」
-/
def check_16ad97ea7912_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_16ad97ea7912_19 (x1 x2 x3 : Bool) :
    check_16ad97ea7912_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_16ad97ea7912_19, and_assoc]
example : (check_16ad97ea7912_19 false false false, check_16ad97ea7912_19 false false true, check_16ad97ea7912_19 true false false) =
    (false, true, true) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第三十条　犬只收容场所对收容的犬只应当采取必要的免疫、留检等措施，并且登记造册。
经依法登记的走失犬只，犬只收容场所应当及时公布信息，通知养犬人认领。养犬人应当自收到通知之日起十日内到犬只收容场所认领，无正当理由逾期不认领的，视为弃养。
养犬人领回犬只的，应当交纳犬只在收容期间的费用。
日数余量 · 「自收到通知之日起十日内」
-/
def check_16ad97ea7912_30 := remaining .day 10
theorem rule_16ad97ea7912_30 (used : Nat) :
    (∃ r : Int, check_16ad97ea7912_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_16ad97ea7912_30 .day 9, check_16ad97ea7912_30 .day 10, check_16ad97ea7912_30 .day 11, check_16ad97ea7912_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第三十五条　违反本条例第十四条规定，未将犬只进行狂犬病免疫的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村主管部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_16ad97ea7912_35 := inBand 100000 500000
theorem rule_16ad97ea7912_35 (fen : Nat) :
    check_16ad97ea7912_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_16ad97ea7912_35 99999, check_16ad97ea7912_35 100000, check_16ad97ea7912_35 500000, check_16ad97ea7912_35 500001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第三十八条　违反本条例第二十二条规定，占用住宅小区绿地、楼道、房顶等公用区域饲养犬只和虐待、遗弃犬只的，由城市管理执法部门责令改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_16ad97ea7912_38 := inBand 50000 100000
theorem rule_16ad97ea7912_38 (fen : Nat) :
    check_16ad97ea7912_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_16ad97ea7912_38 49999, check_16ad97ea7912_38 50000, check_16ad97ea7912_38 100000, check_16ad97ea7912_38 100001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第四十条　违反本条例第二十四条规定，不听劝阻，携带犬只强行进入禁入场所的，由城市管理执法部门处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_16ad97ea7912_40 := inBand 10000 50000
theorem rule_16ad97ea7912_40 (fen : Nat) :
    check_16ad97ea7912_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_16ad97ea7912_40 9999, check_16ad97ea7912_40 10000, check_16ad97ea7912_40 50000, check_16ad97ea7912_40 50001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第四十一条　违反本条例第二十七条规定，未建立经营诊疗管理制度和相关档案记录的，由农业农村部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_16ad97ea7912_41 := inBand 50000 100000
theorem rule_16ad97ea7912_41 (fen : Nat) :
    check_16ad97ea7912_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_16ad97ea7912_41 49999, check_16ad97ea7912_41 50000, check_16ad97ea7912_41 100000, check_16ad97ea7912_41 100001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第四十二条　违反本条例第二十八条规定，在居民小区、商住楼内设立犬只养殖、销售、诊疗、展览、表演等场所的，由城市管理执法部门收容犬只，并处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_16ad97ea7912_42 := inBand 100000 200000
theorem rule_16ad97ea7912_42 (fen : Nat) :
    check_16ad97ea7912_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_16ad97ea7912_42 99999, check_16ad97ea7912_42 100000, check_16ad97ea7912_42 200000, check_16ad97ea7912_42 200001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文
第十九条　违反本条例规定，餐饮服务经营者未主动对消费者进行防止餐饮浪费提示提醒的，由市场监督管理部门责令改正，给予警告。
违反本条例规定，餐饮服务经营者诱导、误导消费者过量点餐造成明显浪费的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_67362e82c276_19 := inBand 100000 1000000
theorem rule_67362e82c276_19 (fen : Nat) :
    check_67362e82c276_19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_67362e82c276_19 99999, check_67362e82c276_19 100000, check_67362e82c276_19 1000000, check_67362e82c276_19 1000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文
第二十一条　违反本条例规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的,由广播电视、网信等部门按照各自职责责令改正,给予警告;拒不改正或者情节严重的,处一万元以上十万元以下罚款,并可以责令暂停相关业务、停业整顿,对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_67362e82c276_21 := inBand 1000000 10000000
theorem rule_67362e82c276_21 (fen : Nat) :
    check_67362e82c276_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_67362e82c276_21 999999, check_67362e82c276_21 1000000, check_67362e82c276_21 10000000, check_67362e82c276_21 10000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第十四条　市容和环境卫生责任人应当保持责任区内市容和环境卫生整洁；无乱堆乱放，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；按照规定设置环境卫生设施并保持其整洁、完好。
责任人应当对责任区内违反市容和环境卫生管理规定的行为，予以劝阻和制止；被劝阻人拒不改正的，责任人应当报告市容和环境卫生主管部门。
责任人未履行市容和环境卫生责任的，由市容和环境卫生主管部门责令改正；拒不改正的，对个人处一百元以上二百元以下罚款，对单位处一千元以上一万元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_67478a49b90c_14 := inBand 10000 20000
theorem rule_67478a49b90c_14 (fen : Nat) :
    check_67478a49b90c_14 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_67478a49b90c_14 9999, check_67478a49b90c_14 10000, check_67478a49b90c_14 20000, check_67478a49b90c_14 20001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第十五条　禁止任何单位和个人有下列影响市容的行为：
（一）在道路两侧和公共场所堆放物料、搭建建（构）筑物或者其他设施。因建设等特殊需要，在道路两侧和公共场所临时堆放物料，搭建非永久性建（构）筑物或者其他设施的，必须征得市容主管部门同意，占用结束后立即恢复原貌；
（二）在建（构）筑物设施、地面、树木涂写、刻画、张贴、悬挂广告等。因举办会展、节庆、文化、体育、旅游公益宣传等活动确需张贴、悬挂、散发宣传品的，应当经城市管理执法部门批准。举办者应当按照规定张贴、悬挂、散发，并在期满后及时清除；
（三）在道路、广场等公共场地晾晒、吊挂有碍市容的物品；
（四）在城市主次干道的车行道、人行道上清洗车辆；
（五）在道路两侧和公共场所摆摊设点。
违反第一项、第四项、第五项规定的，由市城市管理执法部门责令改正；拒不改正的，可以处一千元以上五千元以下的罚款。
违反第二项、第三项规定的，由市城市管理执法部门责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_67478a49b90c_15 := inBand 100000 500000
theorem rule_67478a49b90c_15 (fen : Nat) :
    check_67478a49b90c_15 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_67478a49b90c_15 99999, check_67478a49b90c_15 100000, check_67478a49b90c_15 500000, check_67478a49b90c_15 500001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第十六条　建（构）筑物和其他设施应当保持整洁、完好、美观，并与周围环境相协调，有关单位和个人应当按照市人民政府的规定，定期对建（构）筑物和其他设施的外立面进行清洗、粉刷或者整修。违反规定的，责令改正；拒不改正的，由市城市管理执法部门处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_67478a49b90c_16 := inBand 100000 500000
theorem rule_67478a49b90c_16 (fen : Nat) :
    check_67478a49b90c_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_67478a49b90c_16 99999, check_67478a49b90c_16 100000, check_67478a49b90c_16 500000, check_67478a49b90c_16 500001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第十八条　临街建（构）筑物的阳台和窗外、门外、屋顶、平台、外走廊，应当保持整洁、美观，不得堆放、张贴、吊挂、晾晒、安装等有碍市容的物品。
临街建（构）筑物安装空调设备，搭建或者封闭阳台，设置遮阳（雨）篷、安全防护网、广告支架等设施，必须符合设置规范并确保安全、整洁、完好，不得有碍市容。
临街的门店不得超出门窗、外墙进行店外经营、作业或者展示商品。
违反第一款、第二款规定的，由市城市管理执法部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
违反第三款规定的，由市城市管理执法部门责令改正；拒不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_67478a49b90c_18 := inBand 5000 20000
theorem rule_67478a49b90c_18 (fen : Nat) :
    check_67478a49b90c_18 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_67478a49b90c_18 4999, check_67478a49b90c_18 5000, check_67478a49b90c_18 20000, check_67478a49b90c_18 20001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二十条　在道路和其他公共场所设置照明、电力、监控、通讯、交通、环境卫生等设施以及检查井盖、沟盖板，应当符合相关设置规划和标准，保持完好和整洁美观。发现污浊、破损、移位、松动、缺失或者存在其他安全隐患的，所有权人或者管理维护单位应当及时清洗、维修、拆除、更换或者补设。违反规定的，由市城市管理执法部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_67478a49b90c_20 := inBand 100000 500000
theorem rule_67478a49b90c_20 (fen : Nat) :
    check_67478a49b90c_20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_67478a49b90c_20 99999, check_67478a49b90c_20 100000, check_67478a49b90c_20 500000, check_67478a49b90c_20 500001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二十三条　临时占道经营者应当遵守下列规定：
（一）在审批机关规定的地点、时段和商品范围内经营；
（二）按规定设置垃圾收集容器，保持周围环境整洁；
（三）不得影响周围居民的正常生活；
（四）不得妨碍行人和车辆通行；
（五）不得危害公共安全。
违反规定的，由市城市管理执法部门责令改正，并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_67478a49b90c_23 := inBand 20000 100000
theorem rule_67478a49b90c_23 (fen : Nat) :
    check_67478a49b90c_23 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_67478a49b90c_23 19999, check_67478a49b90c_23 20000, check_67478a49b90c_23 100000, check_67478a49b90c_23 100001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二十四条　设置户外广告、门头牌匾、标志牌、画廊、橱窗、霓虹灯和灯箱，应当外型美观、用字规范、整洁完好、安全牢固、体现特色。设施破损或者显示不全的，应当及时修复或者更换。
设置大型户外广告，应当符合国家规定的城市容貌标准，征得市容主管部门同意后，按照有关规定办理审批手续。
违反第一款、第二款规定的，由市城市管理执法部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_67478a49b90c_24 := inBand 100000 500000
theorem rule_67478a49b90c_24 (fen : Nat) :
    check_67478a49b90c_24 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_67478a49b90c_24 99999, check_67478a49b90c_24 100000, check_67478a49b90c_24 500000, check_67478a49b90c_24 500001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二十九条　禁止在城市建成区饲养家禽家畜，因教学、科研以及其他特殊需要饲养的除外。镇村饲养的家禽家畜按照规定圈养。
居民饲养宠物不得影响环境卫生。对宠物在道路和其他公共场所产生的粪便，饲养者或管理者应当即时自行清除。
在城市建成区饲养鸽子，应当符合有关管理部门的规定，具备相应的条件，并采取措施防止影响环境卫生和他人正常生活。
违反第一款规定的，由市城市管理执法部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
违反第二款规定的，由市环境卫生主管部门责令改正，并处十元以上一百元以下罚款。法律、法规对动物饲养另有规定的，从其规定。
违反第三款规定的，由市城市管理执法部门责令改正；拒不改正的，处五百元以上二千元以下罚款或予以强制拆除。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_67478a49b90c_29 := inBand 10000 100000
theorem rule_67478a49b90c_29 (fen : Nat) :
    check_67478a49b90c_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_67478a49b90c_29 9999, check_67478a49b90c_29 10000, check_67478a49b90c_29 100000, check_67478a49b90c_29 100001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第三十八条　新建、改建、扩建工程时，施工单位或者建设单位应当按照规定设置水冲式临时厕所、垃圾收集容器和转运设备等环境卫生临时设施。建设工程竣工后，施工单位或者建设单位应当及时清除弃物弃料、临时厕所、垃圾收集容器等环境卫生临时设施。违反规定的，由市建设主管部门责令改正，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_67478a49b90c_38 := inBand 500000 3000000
theorem rule_67478a49b90c_38 (fen : Nat) :
    check_67478a49b90c_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_67478a49b90c_38 499999, check_67478a49b90c_38 500000, check_67478a49b90c_38 3000000, check_67478a49b90c_38 3000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第四十条　公共厕所应当按照规划和标准进行建设，不得在市区设立土厕、旱厕、简厕等不符合设计标准的公共厕所。违反规定的，由市环境卫生主管部门责令改正，对个人处五十元以上二百元以下罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_67478a49b90c_40 := inBand 5000 20000
theorem rule_67478a49b90c_40 (fen : Nat) :
    check_67478a49b90c_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_67478a49b90c_40 4999, check_67478a49b90c_40 5000, check_67478a49b90c_40 20000, check_67478a49b90c_40 20001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第四十一条　公共厕所应当按照有关标准由专人负责维护保洁，保持设施齐全完好，保洁质量达到环境卫生质量要求。
公共厕所必须按规定时间开放，不得随意停用。因特殊情况确需停用的，应当采取其他临时措施。
违反第一款规定的，由市环境卫生主管部门责令改正，并处五十元以上一千元以下罚款。
违反第二款规定的，由市环境卫生主管部门责令改正，对个人处二百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款。
罚款区间 · 「五十元以上一千元以下罚款」
-/
def check_67478a49b90c_41 := inBand 5000 100000
theorem rule_67478a49b90c_41 (fen : Nat) :
    check_67478a49b90c_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_67478a49b90c_41 4999, check_67478a49b90c_41 5000, check_67478a49b90c_41 100000, check_67478a49b90c_41 100001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第四十三条　市容和环境卫生主管部门应当建立健全环境卫生投诉、举报制度，公布电话、网站、信箱和电子邮箱等投诉、举报途径。
市容和环境卫生主管部门或者其他有关部门接到公民、法人和其他组织有关市容和环境卫生的投诉、举报后，应当登记，并在接到投诉、举报之日起十个工作日内予以处理并告知投诉、举报人；不属于本部门职责范围的，应当转交有权处理的部门，并告知投诉、举报人；不符合规定的投诉、举报，不予受理，应当告知投诉、举报人不予受理的理由。
工作日数余量 · 「十个工作日内」
-/
def check_67478a49b90c_43 := remaining .workday 10
theorem rule_67478a49b90c_43 (used : Nat) :
    (∃ r : Int, check_67478a49b90c_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_67478a49b90c_43 .workday 9, check_67478a49b90c_43 .workday 10, check_67478a49b90c_43 .workday 11, check_67478a49b90c_43 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第十二条　建设单位与前期物业服务人应当在住房和城乡建设主管部门、街道办事处、镇人民政府的指导、监督下，共同确认物业服务管理区域，对物业服务管理区域内的共有部分、共用设施设备进行查验，确认现场查验结果，形成查验记录，并向业主公开查验的结果。对于承接查验发现的问题，建设单位应当在三十日内予以整改。
日数余量 · 「三十日内」
-/
def check_7aabbf2f887c_12 := remaining .day 30
theorem rule_7aabbf2f887c_12 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7aabbf2f887c_12 .day 29, check_7aabbf2f887c_12 .day 30, check_7aabbf2f887c_12 .day 31, check_7aabbf2f887c_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第二十二条　筹备组应当开展以下工作，并就其确定的事项在首次业主大会会议召开十五日前在物业服务管理区域内显著位置公示：
（一）确认业主身份、人数及所拥有的专有部分面积；
（二）制定首次业主大会会议召开方案；
（三）拟订管理规约和业主大会议事规则草案；
（四）制定业主委员会委员候选人产生办法，提出业主委员会委员候选人名单；
（五）拟定业主委员会选举办法；
（六）完成召开首次业主大会会议的其他准备工作。
业主大会议事规则，依法应当包括业主大会的议事方式、表决程序，业主委员会的组成、任期、罢免和增补等事项。
业主对公示内容有异议的，筹备组应当研究处理并在首次业主大会会议召开前作出答复。
筹备组应当自成立之日起六十日内，组织召开首次业主大会会议。首次业主大会会议经费由建设单位或者原产权单位承担，无建设单位或者原产权单位的，由全体业主承担。
日数余量 · 「自成立之日起六十日内」
-/
def check_7aabbf2f887c_22 := remaining .day 60
theorem rule_7aabbf2f887c_22 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_7aabbf2f887c_22 .day 59, check_7aabbf2f887c_22 .day 60, check_7aabbf2f887c_22 .day 61, check_7aabbf2f887c_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第二十五条　业主大会会议依法作出的决定，对本物业服务管理区域内的全体业主具有约束力。
业主大会会议的决定应当自作出之日起三日内在物业服务管理区域内显著位置公示。
物业使用人应当依法遵守业主大会会议的决定。物业使用人，是指除业主以外合法占有、使用物业的单位或者个人，包括但是不限于物业的承租人。
日数余量 · 「自作出之日起三日内」
-/
def check_7aabbf2f887c_25 := remaining .day 3
theorem rule_7aabbf2f887c_25 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7aabbf2f887c_25 .day 2, check_7aabbf2f887c_25 .day 3, check_7aabbf2f887c_25 .day 4, check_7aabbf2f887c_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第二十六条　业主委员会由五人以上单数组成，具体人数根据本物业服务管理区域的实际情况确定。
业主委员会委员应当符合下列条件：
（一）遵纪守法、热心公益事业、责任心强、具有一定组织能力的业主；
（二）具有完全民事行为能力；
（三）本人、配偶及其直系亲属与物业服务人无直接的利益关系；
（四）未在为物业服务管理区域提供物业服务机构任职；
（五）未有法律、法规规定的其他不宜担任业主委员会委员的情形。
全部条件 · 「业主委员会委员应当符合下列条件：」
-/
def check_7aabbf2f887c_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_7aabbf2f887c_26 (x1 x2 x3 x4 x5 : Bool) :
    check_7aabbf2f887c_26 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_7aabbf2f887c_26, and_assoc]
example : (check_7aabbf2f887c_26 true true true true true, check_7aabbf2f887c_26 true true true true false, check_7aabbf2f887c_26 false true true true true) =
    (true, false, false) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第二十九条　业主委员会应当自选举产生之日起三十日内，持下列材料向住房和城乡建设主管部门和物业所在地的街道办事处、镇人民政府备案：
（一）首次业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会首次会议记录和会议决定；
（五）业主委员会委员的名单、基本情况。
住房和城乡建设主管部门、物业所在地的街道办事处、镇人民政府对以上材料的真实性、规范性进行核实，符合要求的，五个工作日内予以备案，并解散筹备组。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_7aabbf2f887c_29 := remaining .day 30
theorem rule_7aabbf2f887c_29 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7aabbf2f887c_29 .day 29, check_7aabbf2f887c_29 .day 30, check_7aabbf2f887c_29 .day 31, check_7aabbf2f887c_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十一条　业主委员会会议分为定期会议和临时会议。业主委员会定期会议应当按照业主大会议事规则的规定召开，至少每两个月召开一次；经三分之一以上业主委员会委员提议，业主委员会应当在七日内召开临时会议。
定期会议和临时会议应当有三分之二以上委员参加，委员不得委托他人参会。
业主委员会应当在会议召开五日前将会议议题告知物业所在地的村民委员会、居民委员会，并听取意见和建议。
业主委员会确定的事项应当经过半数委员签字同意。会议结束后三日内，业主委员会应当将会议情况以及确定事项在物业服务管理区域内显著位置公示。
业主委员会主任、副主任无正当理由不召集业主委员会会议的，业主委员会其他委员或者业主可以请求物业所在地的街道办事处、镇人民政府责令限期召集；逾期仍未召集的，由物业所在地的街道办事处、镇人民政府组织召集，并重新推选业主委员会主任、副主任。
日数余量 · 「七日内」
-/
def check_7aabbf2f887c_31 := remaining .day 7
theorem rule_7aabbf2f887c_31 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7aabbf2f887c_31 .day 6, check_7aabbf2f887c_31 .day 7, check_7aabbf2f887c_31 .day 8, check_7aabbf2f887c_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十三条　业主委员会委员有下列情形之一的，委员资格自行终止，由业主委员会向业主公示，并提请业主大会确认：
（一）不再是本物业服务管理区域内业主；
（二）以书面形式向业主委员会提出辞职；
（三）因健康等原因无法履行职责且未提出辞职。
任一情形 · 「业主委员会委员有下列情形之一的，委员资格自行终止，由业主委员会向业主公示，并提请业主大会确认：」
-/
def check_7aabbf2f887c_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7aabbf2f887c_33 (x1 x2 x3 : Bool) :
    check_7aabbf2f887c_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7aabbf2f887c_33, and_assoc]
example : (check_7aabbf2f887c_33 false false false, check_7aabbf2f887c_33 false false true, check_7aabbf2f887c_33 true false false) =
    (false, true, true) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十四条　业主委员会成员不足时，可以按业主大会议事规则完成增补，业主委员会成员不足总数二分之一的，或者业主委员会拒不履行职责的，物业所在地的街道办事处、镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
因物业服务管理区域调整，新合并进入的区域，按照物业专有面积所占比例增补业主委员会委员，并进行公示。
业主委员会的名称、委员、业主大会议事规则和管理规约发生变更的，业主委员会或者物业管理委员会应当在三十日内向街道办事处、镇人民政府办理变更备案手续。
因物业服务管理区域调整、房屋灭失等客观原因致使业主大会、业主委员会无法存续的，街道办事处、镇人民政府应当办理业主大会、业主委员会注销手续，并公告其印章作废。
日数余量 · 「三十日内」
-/
def check_7aabbf2f887c_34 := remaining .day 30
theorem rule_7aabbf2f887c_34 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7aabbf2f887c_34 .day 29, check_7aabbf2f887c_34 .day 30, check_7aabbf2f887c_34 .day 31, check_7aabbf2f887c_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十五条　业主委员会任期届满前六个月，应当书面报告街道办事处、镇人民政府。街道办事处、镇人民政府应当在收到书面报告之日起六十日内组建换届小组，并在业主委员会任期届满前，由换届小组组织召开业主大会会议选举产生新一届业主委员会。业主委员会未按规定提出申请的，街道办事处、镇人民政府应当督促其履行职责。
街道办事处、镇人民政府也可以应业主书面要求组建换届小组。
换届小组依照筹备组的人员构成组建。
日数余量 · 「六十日内」
-/
def check_7aabbf2f887c_35 := remaining .day 60
theorem rule_7aabbf2f887c_35 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_7aabbf2f887c_35 .day 59, check_7aabbf2f887c_35 .day 60, check_7aabbf2f887c_35 .day 61, check_7aabbf2f887c_35 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第四十条　未成立业主大会的，物业管理委员会于成立之日向物业所在地的街道办事处、镇人民政府备案。
成立业主大会但是尚未成立业主委员会的，物业管理委员会自成立之日起三十日内，持下列材料向物业所在地的街道办事处、镇人民政府申请备案：
（一）业主大会会议记录和会议决定；
（二）业主大会议事规则；
（三）管理规约。
物业所在地的街道办事处、镇人民政府对以上材料进行核实，符合要求的，五个工作日内予以备案。
日数余量 · 「自成立之日起三十日内」
-/
def check_7aabbf2f887c_40 := remaining .day 30
theorem rule_7aabbf2f887c_40 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7aabbf2f887c_40 .day 29, check_7aabbf2f887c_40 .day 30, check_7aabbf2f887c_40 .day 31, check_7aabbf2f887c_40 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第四十一条　物业管理委员会会议由主任或者由主任委托副主任召集和主持，三分之一以上委员提出召开物业管理委员会会议的，主任应当组织召开会议。
会议应当有过半数委员且过半数业主代表委员参加，业主代表委员不能委托代理人参加会议。
物业管理委员会按照本条例第三十条确定的事项应当经过半数委员签字同意。会议结束后三日内，物业管理委员会应当将会议情况以及确定事项在物业服务管理区域内显著位置公示十个工作日。
日数余量 · 「三日内」
-/
def check_7aabbf2f887c_41 := remaining .day 3
theorem rule_7aabbf2f887c_41 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7aabbf2f887c_41 .day 2, check_7aabbf2f887c_41 .day 3, check_7aabbf2f887c_41 .day 4, check_7aabbf2f887c_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第四十三条　已成立业主大会、选举产生业主委员会，并按照规定备案的，或者因物业服务管理区域调整、房屋灭失等其他客观原因致使物业管理委员会无法存续的，街道办事处、镇人民政府应当在三十日内解散物业管理委员会，并在物业服务管理区域内显著位置公示。
日数余量 · 「三十日内」
-/
def check_7aabbf2f887c_43 := remaining .day 30
theorem rule_7aabbf2f887c_43 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7aabbf2f887c_43 .day 29, check_7aabbf2f887c_43 .day 30, check_7aabbf2f887c_43 .day 31, check_7aabbf2f887c_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第四十六条　业主委员会或者物业管理委员会应当代表业主与业主共同选聘的物业服务人签订书面合同，就物业服务管理事项、服务质量、服务费用、双方的权利义务、维修资金的管理与使用、物业服务用房、合同期限、违约责任等内容进行约定。
物业服务合同签订或者变更之日起十五日内，物业服务人应当将物业服务合同报住房和城乡建设主管部门备案。
日数余量 · 「十五日内」
-/
def check_7aabbf2f887c_46 := remaining .day 15
theorem rule_7aabbf2f887c_46 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7aabbf2f887c_46 .day 14, check_7aabbf2f887c_46 .day 15, check_7aabbf2f887c_46 .day 16, check_7aabbf2f887c_46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第五十七条　业主共同决定解聘物业服务人的，物业服务人应当自接到通知之日起三十日内履行下列交接义务，并退出物业服务管理区域：
（一）移交物业共有部分；
（二）移交本条例第十四条、第五十一条规定的档案和资料；
（三）结清预收、代收的有关费用；
（四）物业服务合同约定的其他事项。
原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。原物业服务人拒不移交有关资料或者财物的，或者拒不退出物业服务管理区域的，业主委员会或者物业管理委员会可以向住房和城乡建设主管部门、街道办事处和镇人民政府报告。
原物业服务人应当在办理交接至退出物业服务管理区域期间，维持正常的物业服务管理秩序。
新物业服务人不得强行接管物业，按照约定承接物业时，应当对共有部位、共用设施设备进行查验，并与相关供能运营单位签订供水、排水、供热、供电、垃圾清运等书面协议。
日数余量 · 「自接到通知之日起三十日内」
-/
def check_7aabbf2f887c_57 := remaining .day 30
theorem rule_7aabbf2f887c_57 (used : Nat) :
    (∃ r : Int, check_7aabbf2f887c_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7aabbf2f887c_57 .day 29, check_7aabbf2f887c_57 .day 30, check_7aabbf2f887c_57 .day 31, check_7aabbf2f887c_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第七十条　建设单位有下列行为之一的，由住房和城乡建设主管部门按照以下规定予以查处：
（一）违反本条例第十三条规定，在物业服务管理区域内不按照规定配置必要的物业服务管理用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款。
（二）违反本条例第十四条规定，不移交有关资料的，责令限期改正，逾期仍不移交有关资料的，予以通报，处一万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_7aabbf2f887c_70 := inBand 10000000 50000000
theorem rule_7aabbf2f887c_70 (fen : Nat) :
    check_7aabbf2f887c_70 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_7aabbf2f887c_70 9999999, check_7aabbf2f887c_70 10000000, check_7aabbf2f887c_70 50000000, check_7aabbf2f887c_70 50000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第七十一条　物业服务人有下列行为之一的，由有关主管部门按照下列规定予以查处：
（一）违反本条例第四十八条第八项规定，泄露业主个人信息的，由有关部门依法处理。
（二）违反本条例第四十九条规定，将一个物业服务管理区域内的全部物业服务一并委托给他人的，由住房和城乡建设主管部门责令限期改正，处委托合同价款百分之三十以上百分之五十以下的罚款。委托所得收益，用于物业服务管理区域内物业共有部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用；给业主造成损失的，依法承担赔偿责任。
（三）违反本条例第五十五条规定，擅自利用物业共有部分、共用设施设备进行经营的，由住房和城乡建设主管部门责令限期改正，给予警告，并对个人处一千元以上一万元以下的罚款；对单位处五万元以上二十万元以下的罚款；所得收益，用于物业服务管理区域内物业共有部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
（四）违反本条例第五十七条规定，拒不移交有关资料的，由住房和城乡建设主管部门责令限期改正；逾期仍不移交有关资料的，予以通报，处一万元以上十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_7aabbf2f887c_71 := inBand 100000 1000000
theorem rule_7aabbf2f887c_71 (fen : Nat) :
    check_7aabbf2f887c_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7aabbf2f887c_71 99999, check_7aabbf2f887c_71 100000, check_7aabbf2f887c_71 1000000, check_7aabbf2f887c_71 1000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第七十二条　业主、物业使用人在物业服务管理区域内有下列行为之一的，由有关主管部门按照下列规定予以查处：
（一）违反本条例第六十三条第一款第一项规定的，由住房和城乡建设主管部门责令改正，处五万元以上十万元以下的罚款。造成损失的，依法承担赔偿责任。
（二）违反本条例第六十三条第一款第二项至第四项规定的，由住房和城乡建设主管部门责令限期改正，给予警告，对个人处一千元以上一万元以下的罚款；对单位处五万元以上二十万元以下的罚款；所得收益，用于物业服务管理区域内物业共有部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
（三）违反本条例第六十三条第一款第五项至第十四项规定的，由有关部门依法查处。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_7aabbf2f887c_72 := inBand 5000000 10000000
theorem rule_7aabbf2f887c_72 (fen : Nat) :
    check_7aabbf2f887c_72 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_7aabbf2f887c_72 4999999, check_7aabbf2f887c_72 5000000, check_7aabbf2f887c_72 10000000, check_7aabbf2f887c_72 10000001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文
第四十条　违反本条例第三十二条规定，擅自占用城市绿化用地的，由城管执法部门责令限期退还，恢复原状，可以并处按照占用的城市绿化用地面积每平方米二百元以上一千元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_8abb29f24d27_40 := inBand 20000 100000
theorem rule_8abb29f24d27_40 (fen : Nat) :
    check_8abb29f24d27_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8abb29f24d27_40 19999, check_8abb29f24d27_40 20000, check_8abb29f24d27_40 100000, check_8abb29f24d27_40 100001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文
第四十一条　违反本条例第三十四条规定的，由城管执法部门责令停止侵害，可以并处五十元以上五百元以下的罚款；造成损失的，应当承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_8abb29f24d27_41 := inBand 5000 50000
theorem rule_8abb29f24d27_41 (fen : Nat) :
    check_8abb29f24d27_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_8abb29f24d27_41 4999, check_8abb29f24d27_41 5000, check_8abb29f24d27_41 50000, check_8abb29f24d27_41 50001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文
第四十二条　违反本条例第三十五条规定，擅自砍伐城市树木的，由城管执法部门责令停止侵害，可以并处五百元以上五千元以下的罚款；造成损失的，应当承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_8abb29f24d27_42 := inBand 50000 500000
theorem rule_8abb29f24d27_42 (fen : Nat) :
    check_8abb29f24d27_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8abb29f24d27_42 49999, check_8abb29f24d27_42 50000, check_8abb29f24d27_42 500000, check_8abb29f24d27_42 500001) =
    (false, true, true, false) := by decide

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文
第十一条　黑山岩画是不可再生文化遗存，在本体上禁止下列行为：
（一）盗窃、买卖、哄抢、私分或非法占有黑山岩画；
（二）刻划、涂绘、损坏、撬砸、故意踩踏画面；
（三）在岩画石面进行任何的损害石面的行为；
（四）未经批准擅自脱模复制、拓印；
（五）其他损害岩画本体及其所依附的岩石、崖壁的行为。
禁止行为 · 「黑山岩画是不可再生文化遗存，在本体上禁止下列行为：」
-/
def check_15c215a38152_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_15c215a38152_11 (x1 x2 x3 x4 x5 : Bool) :
    check_15c215a38152_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_15c215a38152_11, and_assoc]
example : (check_15c215a38152_11 false false false false false, check_15c215a38152_11 false false false false true, check_15c215a38152_11 true false false false false) =
    (false, true, true) := by decide

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文
第二十三条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_15c215a38152_23 := reached 20200501
theorem rule_15c215a38152_23 (d : Nat) (h : check_15c215a38152_23 d) (later : Nat) (le : d ≤ later) :
    check_15c215a38152_23 later := reached_later h le
example : ¬ check_15c215a38152_23 20200430 ∧ check_15c215a38152_23 20200501 := by
  unfold check_15c215a38152_23 reached
  decide

end LocalLaw.Supplement
