import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文
第十条　本市实行狂犬病全面免疫制度。
养犬人应当自幼犬出生满九十日起十五日内或者饲养之日起十五日内，为犬只免疫接种狂犬病疫苗。在免疫有效期届满前，再次为犬只免疫接种狂犬病疫苗。
一般管理区内，乡镇人民政府、街道办事处应当按照便民原则，组织犬只狂犬病免疫工作；养犬人也可以到动物诊疗机构进行犬只免疫。
农业农村主管部门应当按照方便接种、合理分布的原则，确定接种狂犬病疫苗的动物诊疗机构，并向社会公布。
期限余量 · 「自幼犬出生满九十日起十五日内或者饲养之日起十五日内」
-/
def left_ff8081819073506301912ae62b483a7f := remaining .day 15
theorem rule_ff8081819073506301912ae62b483a7f (used : Nat) :
    (∃ r : Int, left_ff8081819073506301912ae62b483a7f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819073506301912ae62b483a7f .day 14, left_ff8081819073506301912ae62b483a7f .day 15, left_ff8081819073506301912ae62b483a7f .day 16, left_ff8081819073506301912ae62b483a7f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文
第二十二条　市场开办者违反本条例第十五、十六条规定，有下列情形之一的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）未建立或者落实食品安全管理制度的；
（二）未按照规定配备或者培训食品安全专业技术人员、食品安全管理人员的；
（三）未制定食品安全事故处置方案的；
（四）未建立或者及时更新入场经营者档案，或者档案信息保存期限少于入场经营者停止经营后六个月的；
（五）未查验入场经营者身份信息、食用农产品产地证明或者购货凭证、合格证明文件，并记录或者保存相关信息凭证的；
（六）未经抽样检验或者快速检测合格，允许无产地证明或者购货凭证、合格证明文件的食用农产品入场销售的；
（七）未按照要求对不同类别的食用农产品实行分区经营的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081817cdb0404017cde4baef3110c := inBand 500000 3000000
theorem rule_ff8081817cdb0404017cde4baef3110c (fen : Nat) :
    fine_ff8081817cdb0404017cde4baef3110c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081817cdb0404017cde4baef3110c 499999, fine_ff8081817cdb0404017cde4baef3110c 500000, fine_ff8081817cdb0404017cde4baef3110c 3000000, fine_ff8081817cdb0404017cde4baef3110c 3000001) =
    (false, true, true, false) := by decide

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文
第三十一条　违反本条例第二十条规定，擅自在合浦汉墓群的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167a788b24c1f4f := inBand 5000000 50000000
theorem rule_2c90e5bb65c68cfd0167a788b24c1f4f (fen : Nat) :
    fine_2c90e5bb65c68cfd0167a788b24c1f4f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167a788b24c1f4f 4999999, fine_2c90e5bb65c68cfd0167a788b24c1f4f 5000000, fine_2c90e5bb65c68cfd0167a788b24c1f4f 50000000, fine_2c90e5bb65c68cfd0167a788b24c1f4f 50000001) =
    (false, true, true, false) := by decide

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文
第三十条　违反本条例第十八条规定，因修剪树木导致树木损坏的，由综合行政执法部门责令停止侵害，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80808177e75f8801784364a8515f20 := inBand 100000 1000000
theorem rule_ff80808177e75f8801784364a8515f20 (fen : Nat) :
    fine_ff80808177e75f8801784364a8515f20 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808177e75f8801784364a8515f20 99999, fine_ff80808177e75f8801784364a8515f20 100000, fine_ff80808177e75f8801784364a8515f20 1000000, fine_ff80808177e75f8801784364a8515f20 1000001) =
    (false, true, true, false) := by decide

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文
第二十七条　违反本条例第十六条第一款规定，在建设工程、水下作业及其他生产活动中，发现海丝史迹不立即停工、不保护现场的，由海丝史迹所在地人民政府文物行政部门责令停工，限期改正；逾期不改正的，处五万元以上十万元以下罚款。对海丝史迹造成损坏的，责令赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8080816f8ed853016f8f33a08d0079 := inBand 5000000 10000000
theorem rule_ff8080816f8ed853016f8f33a08d0079 (fen : Nat) :
    fine_ff8080816f8ed853016f8f33a08d0079 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8080816f8ed853016f8f33a08d0079 4999999, fine_ff8080816f8ed853016f8f33a08d0079 5000000, fine_ff8080816f8ed853016f8f33a08d0079 10000000, fine_ff8080816f8ed853016f8f33a08d0079 10000001) =
    (false, true, true, false) := by decide

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文
第四十二条　违反本条例第二十六条规定，进入斜阳岛的，由自然保护区管理机构责令改正，可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_2c90e5bb65c68cfd0166533bd9fd0356 := inBand 50000 500000
theorem rule_2c90e5bb65c68cfd0166533bd9fd0356 (fen : Nat) :
    fine_2c90e5bb65c68cfd0166533bd9fd0356 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0166533bd9fd0356 49999, fine_2c90e5bb65c68cfd0166533bd9fd0356 50000, fine_2c90e5bb65c68cfd0166533bd9fd0356 500000, fine_2c90e5bb65c68cfd0166533bd9fd0356 500001) =
    (false, true, true, false) := by decide

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文
第二十四条　违反本条例第十六条规定，采矿权人未依法履行矿山地质环境保护和治理恢复义务，由市、县（区）人民政府矿产资源行政主管部门责令限期治理；逾期不治理的，可以处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff80808172b5f24f0172cc3a5d180c24 := inBand 2000000 20000000
theorem rule_ff80808172b5f24f0172cc3a5d180c24 (fen : Nat) :
    fine_ff80808172b5f24f0172cc3a5d180c24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80808172b5f24f0172cc3a5d180c24 1999999, fine_ff80808172b5f24f0172cc3a5d180c24 2000000, fine_ff80808172b5f24f0172cc3a5d180c24 20000000, fine_ff80808172b5f24f0172cc3a5d180c24 20000001) =
    (false, true, true, false) := by decide

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文
第三十条　违反本条例第十一条第二款规定，擅自设置、移动、涂改或者损毁重点历史文化街区保护标识、介绍牌的，由市、县人民政府城乡规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5bb67fb081801680c30adf3004c := inBand 1000000 5000000
theorem rule_2c90e5bb67fb081801680c30adf3004c (fen : Nat) :
    fine_2c90e5bb67fb081801680c30adf3004c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb67fb081801680c30adf3004c 999999, fine_2c90e5bb67fb081801680c30adf3004c 1000000, fine_2c90e5bb67fb081801680c30adf3004c 5000000, fine_2c90e5bb67fb081801680c30adf3004c 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
