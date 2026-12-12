import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文
第十三条　不可移动文物的保护管理责任人按照下列规定确定：
（一）设置专门机构或者指定机构、专人的，专门机构或者指定的机构、专人为保护管理责任人；
（二）未设置专门机构或者指定机构、专人的，属于国有的，其使用人为保护管理责任人；属于非国有的，其所有权人为保护管理责任人；
（三）无使用人的国有不可移动文物、所有权人不明确的非国有不可移动文物，由所在地县（市、区）人民政府确定保护管理责任人。
县（市、区）文物行政主管部门应当与不可移动文物保护管理责任人签订文物保护管理责任书，明确其保护和管理责任。保护管理责任人发生变更的，应当自变更之日起三十日内报告县（市、区）文物行政主管部门，并重新签订保护管理责任书。
县（市、区）文物行政主管部门应当及时汇总本行政区域内不可移动文物保护管理责任人信息，并向社会公示。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081817e9b1ec8017ed3d5463f4f5a := remaining .day 30
theorem rule_ff8081817e9b1ec8017ed3d5463f4f5a (used : Nat) :
    (∃ r : Int, left_ff8081817e9b1ec8017ed3d5463f4f5a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e9b1ec8017ed3d5463f4f5a .day 29, left_ff8081817e9b1ec8017ed3d5463f4f5a .day 30, left_ff8081817e9b1ec8017ed3d5463f4f5a .day 31, left_ff8081817e9b1ec8017ed3d5463f4f5a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第十一条　中小学校、幼儿园专项规划自批准后三十日内应当在本地主要媒体上向社会公布，公布的内容应当包括规划批准文件、规划文本的主要内容和图纸、相关说明等。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161282a8e126d77 := remaining .day 30
theorem rule_4028abcc612777930161282a8e126d77 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282a8e126d77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282a8e126d77 .day 29, left_4028abcc612777930161282a8e126d77 .day 30, left_4028abcc612777930161282a8e126d77 .day 31, left_4028abcc612777930161282a8e126d77 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文
第三十条　违反本条例第十三条规定，矿产资源开发企业未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物排放的，由生态环境部门责令改正，处以二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06f4c51bb23d7 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a06f4c51bb23d7 (fen : Nat) :
    fine_ff8081819ff54a6401a06f4c51bb23d7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f4c51bb23d7 1999999, fine_ff8081819ff54a6401a06f4c51bb23d7 2000000, fine_ff8081819ff54a6401a06f4c51bb23d7 20000000, fine_ff8081819ff54a6401a06f4c51bb23d7 20000001) =
    (false, true, true, false) := by decide

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文
第五十二条　违反本条例第三十九条第三款规定，在河道管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的，由市、卫河流域县级人民政府水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a06f504be655a0 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a06f504be655a0 (fen : Nat) :
    fine_ff8081819ff541ea01a06f504be655a0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f504be655a0 999999, fine_ff8081819ff541ea01a06f504be655a0 1000000, fine_ff8081819ff541ea01a06f504be655a0 10000000, fine_ff8081819ff541ea01a06f504be655a0 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文
第二十二条　违反本条例第十八条第二款规定，建设单位未制定保护方案或者未按照保护方案施工的，由古树名木主管部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b0192acd7c7905ae7 := inBand 5000000 10000000
theorem rule_ff808181927f0e7b0192acd7c7905ae7 (fen : Nat) :
    fine_ff808181927f0e7b0192acd7c7905ae7 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b0192acd7c7905ae7 4999999, fine_ff808181927f0e7b0192acd7c7905ae7 5000000, fine_ff808181927f0e7b0192acd7c7905ae7 10000000, fine_ff808181927f0e7b0192acd7c7905ae7 10000001) =
    (false, true, true, false) := by decide

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文
第五十一条　违反第二十三条第二款规定，在地面、树木、电线杆、灯杆、建（构）筑物或者其他设施上涂写、刻画的，或者未经批准擅自张贴、悬挂宣传品的，责令限期清理，处以每处（张）五十元以上二百元以下的罚款，最高不超过五千元。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819f12cba7019f45f6b6146aa9 := inBand 5000 20000
theorem rule_ff8081819f12cba7019f45f6b6146aa9 (fen : Nat) :
    fine_ff8081819f12cba7019f45f6b6146aa9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819f12cba7019f45f6b6146aa9 4999, fine_ff8081819f12cba7019f45f6b6146aa9 5000, fine_ff8081819f12cba7019f45f6b6146aa9 20000, fine_ff8081819f12cba7019f45f6b6146aa9 20001) =
    (false, true, true, false) := by decide

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文
第十七条　违反本条例第十二条第二项规定的，由城市管理主管部门责令改正，处每车次二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54ab801a06f4e586046b4 := inBand 20000 200000
theorem rule_ff8081819ff54ab801a06f4e586046b4 (fen : Nat) :
    fine_ff8081819ff54ab801a06f4e586046b4 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f4e586046b4 19999, fine_ff8081819ff54ab801a06f4e586046b4 20000, fine_ff8081819ff54ab801a06f4e586046b4 200000, fine_ff8081819ff54ab801a06f4e586046b4 200001) =
    (false, true, true, false) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第四十条　建立投诉举报制度。城市绿化行政主管部门应当公布投诉举报电话，自接到投诉举报之日起七日内，对城市绿化违法行为进行查处，同时将处理情况反馈投诉举报人。对举报有功的人员，市、县（市、区）人民政府应当给予奖励。
期限余量 · 「自接到投诉举报之日起七日内」
-/
def left_ff8081819b697220019b9cbcab04376d := remaining .day 7
theorem rule_ff8081819b697220019b9cbcab04376d (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b9cbcab04376d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819b697220019b9cbcab04376d .day 6, left_ff8081819b697220019b9cbcab04376d .day 7, left_ff8081819b697220019b9cbcab04376d .day 8, left_ff8081819b697220019b9cbcab04376d .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文
第三十五条　违反本条例第二十七条第三款规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶、树枝、枯草等产生烟尘污染的物质的，由市、县（市、区）人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54a6401a06f49d1c623c0 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a06f49d1c623c0 (fen : Nat) :
    fine_ff8081819ff54a6401a06f49d1c623c0 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f49d1c623c0 49999, fine_ff8081819ff54a6401a06f49d1c623c0 50000, fine_ff8081819ff54a6401a06f49d1c623c0 200000, fine_ff8081819ff54a6401a06f49d1c623c0 200001) =
    (false, true, true, false) := by decide

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文
第三十八条　居民住宅区的物业服务企业或者管理单位违反本条例第十七条第一款第一项、第三项规定的，由消防救援机构责令限期改正；逾期不改正的，处以二千元以上五千元以下罚款。
居民住宅区的物业服务企业或者管理单位违反本条例第十七条第一款第二项、第五项规定，由乡镇人民政府、街道办事处责令限期改正；逾期不改正的，处以二千元以上五千元以下罚款。
居民住宅区的物业服务企业或者管理单位违反本条例第十七条第一款第四项规定，未在管理区域内的安全出口、疏散通道、消防车通道、消防设施等附近设置消防安全标志的，由乡镇人民政府、街道办事处责令限期改正；逾期不改正的，处以五千元以上二万元以下罚款；情节严重的，处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819f12cdb7019f45f753bf080b := inBand 2000000 5000000
theorem rule_ff8081819f12cdb7019f45f753bf080b (fen : Nat) :
    fine_ff8081819f12cdb7019f45f753bf080b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819f12cdb7019f45f753bf080b 1999999, fine_ff8081819f12cdb7019f45f753bf080b 2000000, fine_ff8081819f12cdb7019f45f753bf080b 5000000, fine_ff8081819f12cdb7019f45f753bf080b 5000001) =
    (false, true, true, false) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第十四条　城市管理行政主管部门应当对大型户外广告设置人提交的申请材料进行审查。
申请材料不齐全或者不符合法定形式的，城市管理行政主管部门应当一次性告知申请人需要补正的全部材料；材料齐全的，城市管理行政主管部门应当自受理之日起三个工作日内作出决定。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_ff80808177e75f880177f639510e0d7e := remaining .workday 3
theorem rule_ff80808177e75f880177f639510e0d7e (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880177f639510e0d7e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808177e75f880177f639510e0d7e .workday 2, left_ff80808177e75f880177f639510e0d7e .workday 3, left_ff80808177e75f880177f639510e0d7e .workday 4, left_ff80808177e75f880177f639510e0d7e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文
第三十二条　实施政务服务“好差评”制度。“好差评”覆盖全部政务服务事项、评价对象和服务渠道。评价结果应当公开。
市、县（市）、区人民政府及其政务服务部门应当建立差评调查核实、督促整改和反馈机制。对实名差评事项，政务服务部门应当在一个工作日内回访核实。对于情况清楚、诉求合理的事项，立即整改；对于情况复杂、一时难以解决的事项，限期整改，必要时，由督查部门督促整改。整改情况及时向申请人反馈。
政务服务管理部门应当对实名差评整改情况进行跟踪回访、监督检查。
期限余量 · 「一个工作日内」
-/
def left_ff8081818d1708e0018d1a5d7acd0851 := remaining .workday 1
theorem rule_ff8081818d1708e0018d1a5d7acd0851 (used : Nat) :
    (∃ r : Int, left_ff8081818d1708e0018d1a5d7acd0851 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818d1708e0018d1a5d7acd0851 .workday 0, left_ff8081818d1708e0018d1a5d7acd0851 .workday 1, left_ff8081818d1708e0018d1a5d7acd0851 .workday 2, left_ff8081818d1708e0018d1a5d7acd0851 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文
第三十九条　违反本条例第十九条规定的，由水行政主管部门责令纠正违法行为、赔偿损失、采取补救措施，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181842c261c0184ec2ec5bf59c8 := inBand 1000000 5000000
theorem rule_ff808181842c261c0184ec2ec5bf59c8 (fen : Nat) :
    fine_ff808181842c261c0184ec2ec5bf59c8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181842c261c0184ec2ec5bf59c8 999999, fine_ff808181842c261c0184ec2ec5bf59c8 1000000, fine_ff808181842c261c0184ec2ec5bf59c8 5000000, fine_ff808181842c261c0184ec2ec5bf59c8 5000001) =
    (false, true, true, false) := by decide

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文
第四十条　违反本条例第三十二条第二款规定的，由集中供热主管部门责令限期改正，对单位处一万元以上五万元以下罚款，对个人处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b0192acce80fc5a87 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b0192acce80fc5a87 (fen : Nat) :
    fine_ff808181927f0e7b0192acce80fc5a87 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b0192acce80fc5a87 999999, fine_ff808181927f0e7b0192acce80fc5a87 1000000, fine_ff808181927f0e7b0192acce80fc5a87 5000000, fine_ff808181927f0e7b0192acce80fc5a87 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
