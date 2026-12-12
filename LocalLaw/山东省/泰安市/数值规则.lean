import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第三十二条　未经批准，供热企业不得擅自停业。确需停业的，应当在当年采暖供热期开始六个月前向有审批权限的部门提出申请。
有审批权限的部门应当会同供热行政主管部门自收到申请之日起二十日内作出是否批准的决定。
经批准停业的供热企业应当对供热范围内相关用户、设施管理以及热费等事宜作出妥善安排，在当年采暖供热期开始三个月前与承接的供热企业完成交接，并向供热行政主管部门提出书面报告。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff808081752b7d430176b7de38ee49e0 := remaining .day 20
theorem rule_ff808081752b7d430176b7de38ee49e0 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176b7de38ee49e0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081752b7d430176b7de38ee49e0 .day 19, left_ff808081752b7d430176b7de38ee49e0 .day 20, left_ff808081752b7d430176b7de38ee49e0 .day 21, left_ff808081752b7d430176b7de38ee49e0 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文
第九条　本市实行犬只免疫制度。养犬人应当在下列时限内，携犬到动物诊疗机构接种狂犬病疫苗：
（一）幼犬自出生满三个月之日起十五日内；
（二）已经免疫的犬只在免疫间隔期满前；
（三）其他犬只，自养犬人取得犬只之日起十五日内。
期限余量 · 「自养犬人取得犬只之日起十五日内」
-/
def left_ff80818182b5a31a0182c4509b8113b3 := remaining .day 15
theorem rule_ff80818182b5a31a0182c4509b8113b3 (used : Nat) :
    (∃ r : Int, left_ff80818182b5a31a0182c4509b8113b3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818182b5a31a0182c4509b8113b3 .day 14, left_ff80818182b5a31a0182c4509b8113b3 .day 15, left_ff80818182b5a31a0182c4509b8113b3 .day 16, left_ff80818182b5a31a0182c4509b8113b3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第三十七条　违反本条例规定，建设项目未达到规定绿地率标准的，责令限期改正；逾期未改正的，由城市管理行政主管部门或综合行政执法部门按不足绿地面积数处每平方米五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808081713927d1017186e51e0c613d := inBand 500000 1000000
theorem rule_ff808081713927d1017186e51e0c613d (fen : Nat) :
    fine_ff808081713927d1017186e51e0c613d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808081713927d1017186e51e0c613d 499999, fine_ff808081713927d1017186e51e0c613d 500000, fine_ff808081713927d1017186e51e0c613d 1000000, fine_ff808081713927d1017186e51e0c613d 1000001) =
    (false, true, true, false) := by decide

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文
第三十七条　违反本条例第二十四条第一款第六项规定，施工单位在本市划定范围内现场搅拌混凝土和露天搅拌砂浆的，由城市管理主管部门责令改正，并处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a023f854047d3b := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a023f854047d3b (fen : Nat) :
    fine_ff8081819ff54a6401a023f854047d3b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a023f854047d3b 999999, fine_ff8081819ff54a6401a023f854047d3b 1000000, fine_ff8081819ff54a6401a023f854047d3b 10000000, fine_ff8081819ff54a6401a023f854047d3b 10000001) =
    (false, true, true, false) := by decide

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文
第二十条　在工程建设和生产活动中发现文物或者疑似文物的，应当立即停止施工、生产，保护现场，同时报告县（市、区）文物行政部门。县（市、区）文物行政部门接到报告后，应当立即赶赴现场，采取保护措施，并在七日内提出处理意见。必要时，可以通知公安机关协助。
依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、私分、藏匿。
期限余量 · 「七日内」
-/
def left_ff808181927f0e7b0195131dc8431df8 := remaining .day 7
theorem rule_ff808181927f0e7b0195131dc8431df8 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0195131dc8431df8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f0e7b0195131dc8431df8 .day 6, left_ff808181927f0e7b0195131dc8431df8 .day 7, left_ff808181927f0e7b0195131dc8431df8 .day 8, left_ff808181927f0e7b0195131dc8431df8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文
第四十五条　违反本条例规定，养老服务组织未按照规定标准提供养老服务的，由民政部门责令限期改正；逾期不改正的，处一千元以上三千元以下的罚款；情节严重的，处三千元以上一万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff808181927f12760192c1b9318e6678 := inBand 100000 300000
theorem rule_ff808181927f12760192c1b9318e6678 (fen : Nat) :
    fine_ff808181927f12760192c1b9318e6678 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181927f12760192c1b9318e6678 99999, fine_ff808181927f12760192c1b9318e6678 100000, fine_ff808181927f12760192c1b9318e6678 300000, fine_ff808181927f12760192c1b9318e6678 300001) =
    (false, true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第二十九条　城市管理行政主管部门应当建立举报投诉制度，及时受理举报投诉，并对举报、投诉人相关信息保密。
任何单位和个人发现户外广告设施和招牌违法设置的，有权向城市管理行政主管部门举报和投诉。城市管理行政主管部门应当自接到举报、投诉之日起五个工作日内进行核查、处理和反馈。
期限余量 · 「自接到举报、投诉之日起五个工作日内」
-/
def left_ff8080816fbc57c10170373bc5054fa9 := remaining .workday 5
theorem rule_ff8080816fbc57c10170373bc5054fa9 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170373bc5054fa9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816fbc57c10170373bc5054fa9 .workday 4, left_ff8080816fbc57c10170373bc5054fa9 .workday 5, left_ff8080816fbc57c10170373bc5054fa9 .workday 6, left_ff8080816fbc57c10170373bc5054fa9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文
第二十八条　违反本条例第二十一条第五款规定，工业间接冷却水、冷凝水未按照规定循环使用或者回收利用的，由县级以上人民政府水行政主管部门或者其他有关部门按照管理权限给予警告，责令限期改正；逾期未改正的，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808181869cda400186a121f0267391 := inBand 10000000 50000000
theorem rule_ff808181869cda400186a121f0267391 (fen : Nat) :
    fine_ff808181869cda400186a121f0267391 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181869cda400186a121f0267391 9999999, fine_ff808181869cda400186a121f0267391 10000000, fine_ff808181869cda400186a121f0267391 50000000, fine_ff808181869cda400186a121f0267391 50000001) =
    (false, true, true, false) := by decide

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文
第十七条　违反本条例第七条、第八条、第九条、第十三条规定，在禁止燃放烟花爆竹的区域、场所、时间内燃放烟花爆竹或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5ba681ce0d401685fff7b8312ee := inBand 10000 50000
theorem rule_2c90e5ba681ce0d401685fff7b8312ee (fen : Nat) :
    fine_2c90e5ba681ce0d401685fff7b8312ee fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5ba681ce0d401685fff7b8312ee 9999, fine_2c90e5ba681ce0d401685fff7b8312ee 10000, fine_2c90e5ba681ce0d401685fff7b8312ee 50000, fine_2c90e5ba681ce0d401685fff7b8312ee 50001) =
    (false, true, true, false) := by decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文
第四十条　违反本条例第二十四条第二款规定，从事开采泰山石等破坏景观、植被、地形地貌的活动，由泰山景区管委会责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下的罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_2c90e5b9617a3e490161db626a930cad := inBand 50000000 100000000
theorem rule_2c90e5b9617a3e490161db626a930cad (fen : Nat) :
    fine_2c90e5b9617a3e490161db626a930cad fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_2c90e5b9617a3e490161db626a930cad 49999999, fine_2c90e5b9617a3e490161db626a930cad 50000000, fine_2c90e5b9617a3e490161db626a930cad 100000000, fine_2c90e5b9617a3e490161db626a930cad 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
