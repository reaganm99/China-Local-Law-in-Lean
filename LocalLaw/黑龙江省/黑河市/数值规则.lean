import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文
第六十七条　市人民政府制定的规章，应当自公布之日起30日内报送常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
期限余量 · 「自公布之日起30日内」
-/
def left_ff808181927f12760196a368e63308b8 := remaining .day 30
theorem rule_ff808181927f12760196a368e63308b8 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196a368e63308b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196a368e63308b8 .day 29, left_ff808181927f12760196a368e63308b8 .day 30, left_ff808181927f12760196a368e63308b8 .day 31, left_ff808181927f12760196a368e63308b8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文
第三十二条　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当在常务委员会举行会议的二十日前，将专项工作报告送交有关专门委员会或者常务委员会工作机构征求意见；有关专门委员会或者常务委员会工作机构应当于五日内反馈意见。市人民政府、市监察委员会、市中级人民法院、市人民检察院对专项工作报告修改后，应当在常务委员会举行会议的十日前送交常务委员会办公室。
期限余量 · 「五日内」
-/
def left_ff80818198a7ecd40198dff96bcd2043 := remaining .day 5
theorem rule_ff80818198a7ecd40198dff96bcd2043 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198dff96bcd2043 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818198a7ecd40198dff96bcd2043 .day 4, left_ff80818198a7ecd40198dff96bcd2043 .day 5, left_ff80818198a7ecd40198dff96bcd2043 .day 6, left_ff80818198a7ecd40198dff96bcd2043 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文
第二十七条　违反本条例规定，广播电视台（站）、融媒体中心、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等餐饮浪费的节目或者音视频信息的，由文化广电、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181844232f70184ac9d1b2d420f := inBand 1000000 10000000
theorem rule_ff808181844232f70184ac9d1b2d420f (fen : Nat) :
    fine_ff808181844232f70184ac9d1b2d420f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181844232f70184ac9d1b2d420f 999999, fine_ff808181844232f70184ac9d1b2d420f 1000000, fine_ff808181844232f70184ac9d1b2d420f 10000000, fine_ff808181844232f70184ac9d1b2d420f 10000001) =
    (false, true, true, false) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文
第二十一条　违反本办法规定，有下列行为之一的，由供热主管部门按照下列规定予以处罚：
（一）供热单位未按照规定时间退还热费或者擅自将应退还热费抵交下一个供热期热费的，责令限期退还，并处以应退还热费三倍至五倍的罚款。
（二）热用户停热后擅自接热的，责令限期改正；逾期未改正的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808181927f0e7b0196a33047c5253d := inBand 500000 1000000
theorem rule_ff808181927f0e7b0196a33047c5253d (fen : Nat) :
    fine_ff808181927f0e7b0196a33047c5253d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0196a33047c5253d 499999, fine_ff808181927f0e7b0196a33047c5253d 500000, fine_ff808181927f0e7b0196a33047c5253d 1000000, fine_ff808181927f0e7b0196a33047c5253d 1000001) =
    (false, true, true, false) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文
第三十条　户外广告、标识设施应当内容健康，符合国家通用语言文字规范。图案、文字、灯光显示不全或者出现污损、破旧的，应当及时修复、更换或者拆除。广告设施临时空置的，应当及时装饰或者以公益广告填充。
户外广告、标识设施需要延期设置的，应当在有效期届满三十日前提出申请。逾期未申请或者未取得延期设置许可的，设置人应当自有效期届满之日起七日内自行拆除，恢复其附着体原貌。
期限余量 · 「自有效期届满之日起七日内」
-/
def left_2c90e5bb617a3f0f0161d0bb8a3908ad := remaining .day 7
theorem rule_2c90e5bb617a3f0f0161d0bb8a3908ad (used : Nat) :
    (∃ r : Int, left_2c90e5bb617a3f0f0161d0bb8a3908ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5bb617a3f0f0161d0bb8a3908ad .day 6, left_2c90e5bb617a3f0f0161d0bb8a3908ad .day 7, left_2c90e5bb617a3f0f0161d0bb8a3908ad .day 8, left_2c90e5bb617a3f0f0161d0bb8a3908ad .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文
第三十五条　违反本条例规定有下列行为的，按照下列规定予以处罚：
（一）在当地人民政府禁止的区域焚烧祭祀品的，由城市管理部门处以一百元以上二百元以下的罚款。
（二）行人不按照交通信号灯指示通行的，由公安机关交通管理部门处以警告或者二十元的罚款。
（三）机动车占用人行道（停车泊位除外）停放的，由公安机关交通管理部门责令其立即驶离；驾驶人不在现场或者虽在现场但拒绝驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门处以一百元的罚款。
（四）在楼道等公共区域堆放物品的，由城市管理部门处以五十元以上二百元以下的罚款。
（五）在楼道等公共区域饲养家禽家畜的，由城市管理部门责令限期改正；逾期不改正的，处以每只五十元的罚款。
（六）在建筑物外墙、楼道、电梯等公共区域乱喷涂、乱刻画、乱张贴的，由城市管理部门责令清除，并处以每处二百元以上五百元以下的罚款。
（七）未办理养犬登记的，由公安机关责令限期改正；逾期未改正的，处以每只五百元的罚款。
（八）携带犬只出户未束犬链的，携带犬只进入禁入场所和公共交通工具的，由公安机关处以二百元的罚款。
（九）犬只排放粪便未及时清除的，由城市管理部门责令清除；拒不清除的，处以一百元的罚款。
（十）在禁止吸烟场所（区域）吸烟的，由卫生健康主管部门、场所（区域）的相应监督管理部门责令改正，并处以五十元的罚款；拒不改正的，处以一百元的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff80808174a08a160174b9ca29d30bfb := inBand 10000 20000
theorem rule_ff80808174a08a160174b9ca29d30bfb (fen : Nat) :
    fine_ff80808174a08a160174b9ca29d30bfb fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff80808174a08a160174b9ca29d30bfb 9999, fine_ff80808174a08a160174b9ca29d30bfb 10000, fine_ff80808174a08a160174b9ca29d30bfb 20000, fine_ff80808174a08a160174b9ca29d30bfb 20001) =
    (false, true, true, false) := by decide

/- 《黑河市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af
原文
第二十三条　违反本条例规定，擅自拆除、覆盖、移动、改动，或者损坏饮用水水源保护区地理界标、警示标志、隔离防护设施或者监控监测设备的，由生态环境主管部门责令改正，对单位处五千元以上二万元以下的罚款，对个人处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181927f12760196a3313c9b04af := inBand 100000 500000
theorem rule_ff808181927f12760196a3313c9b04af (fen : Nat) :
    fine_ff808181927f12760196a3313c9b04af fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f12760196a3313c9b04af 99999, fine_ff808181927f12760196a3313c9b04af 100000, fine_ff808181927f12760196a3313c9b04af 500000, fine_ff808181927f12760196a3313c9b04af 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
