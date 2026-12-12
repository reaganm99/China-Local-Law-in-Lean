import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文
第三十九条　违反本条例第九条规定，人参生产经营者未按要求建立、填写人参种植档案等可供追溯相关信息的，由农业农村、林业主管部门按照各自职责，责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。人参生产经营者未按要求建立、填写人参产品质量档案、经营台账等可供追溯相关信息的，由食品药品、市场监督管理部门按照各自职责，责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181907350630190c8b2f6d94391 := inBand 100000 300000
theorem rule_ff808181907350630190c8b2f6d94391 (fen : Nat) :
    fine_ff808181907350630190c8b2f6d94391 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181907350630190c8b2f6d94391 99999, fine_ff808181907350630190c8b2f6d94391 100000, fine_ff808181907350630190c8b2f6d94391 300000, fine_ff808181907350630190c8b2f6d94391 300001) =
    (false, true, true, false) := by decide

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文
第十一条　城市管理行政执法部门统一制作养犬登记证、智能犬只识别牌、犬只电子识别标识。
禁止伪造、变造或者使用伪造、变造的犬只狂犬病免疫证明、养犬登记证、智能犬只识别牌、犬只电子识别标识。
养犬登记证、智能犬只识别牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十五日内持有效证明到原登记机关申请换发、补发。
期限余量 · 「自损毁或者遗失之日起十五日内」
-/
def left_ff80818199e72d6e019a0477d61b6cfd := remaining .day 15
theorem rule_ff80818199e72d6e019a0477d61b6cfd (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a0477d61b6cfd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72d6e019a0477d61b6cfd .day 14, left_ff80818199e72d6e019a0477d61b6cfd .day 15, left_ff80818199e72d6e019a0477d61b6cfd .day 16, left_ff80818199e72d6e019a0477d61b6cfd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文
第五十五条　违反本条例第三十条、第三十一条规定，由市人民政府生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181927f0931019410d221e14968 := inBand 2000000 10000000
theorem rule_ff808181927f0931019410d221e14968 (fen : Nat) :
    fine_ff808181927f0931019410d221e14968 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181927f0931019410d221e14968 1999999, fine_ff808181927f0931019410d221e14968 2000000, fine_ff808181927f0931019410d221e14968 10000000, fine_ff808181927f0931019410d221e14968 10000001) =
    (false, true, true, false) := by decide

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文
第二十六条　被征收人或者房屋征收部门对评估结果有异议的，自收到评估报告之日起10日内，可以向评估机构提出复核评估申请书，并具体说明对评估报告的异议内容。
评估机构应当自收到复核评估申请书之日起10日内对评估结果进行复核。复核后改变原评估结果的，应当重新出具评估报告；评估结果没有改变的，应当书面告知复核评估申请人。
期限余量 · 「自收到复核评估申请书之日起10日内」
-/
def left_ff80818199e72aa4019a0476c31a5e5c := remaining .day 10
theorem rule_ff80818199e72aa4019a0476c31a5e5c (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a0476c31a5e5c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818199e72aa4019a0476c31a5e5c .day 9, left_ff80818199e72aa4019a0476c31a5e5c .day 10, left_ff80818199e72aa4019a0476c31a5e5c .day 11, left_ff80818199e72aa4019a0476c31a5e5c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文
第六十一条　地方性法规应当在公布之日起十五日内，报送省人民代表大会常务委员会。
期限余量 · 「十五日内」
-/
def left_ff80818199e72aa4019a0475cbc35e46 := remaining .day 15
theorem rule_ff80818199e72aa4019a0475cbc35e46 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a0475cbc35e46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72aa4019a0475cbc35e46 .day 14, left_ff80818199e72aa4019a0475cbc35e46 .day 15, left_ff80818199e72aa4019a0475cbc35e46 .day 16, left_ff80818199e72aa4019a0475cbc35e46 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文
第二十五条　建设工程开工前，建设单位或者个人应当委托具有相应资质的测绘单位进行定位、放线。测绘单位应当按照建设工程规划许可证的要求实地放线。
定位、放线后建设单位或者个人应当持书面申请、定位、放线测量报告等相关材料向城乡规划主管部门申请验线。城乡规划主管部门应当自接到书面申请之日起五个工作日内核验放线情况。地下管线建设工程覆土前，建设单位应当向城乡规划主管部门申请验线，验线合格后方可继续施工。
期限余量 · 「自接到书面申请之日起五个工作日内」
-/
def left_4028abcc61277793016127e12e742014 := remaining .workday 5
theorem rule_4028abcc61277793016127e12e742014 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e12e742014 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e12e742014 .workday 4, left_4028abcc61277793016127e12e742014 .workday 5, left_4028abcc61277793016127e12e742014 .workday 6, left_4028abcc61277793016127e12e742014 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文
第十六条　申请从事供热经营的企业，应当向市城市供热主管部门提出申请。市城市供热主管部门应当自收到申请材料之日起十五日内审查完毕。对符合条件的，作出准予行政许可的决定，依法颁发供热经营许可证；不符合条件的，应当书面向申请人说明理由。
热经营企业需要延续供热经营期限的，应当在有效期届满三十日前向市城市供热主管部门提出申请，市城市供热主管部门应当在有效期届满前作出是否准予延续的决定；逾期未作决定的，视为准予延续。
期限余量 · 「自收到申请材料之日起十五日内」
-/
def left_ff80818187c29b14018824a1d0327734 := remaining .day 15
theorem rule_ff80818187c29b14018824a1d0327734 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b14018824a1d0327734 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818187c29b14018824a1d0327734 .day 14, left_ff80818187c29b14018824a1d0327734 .day 15, left_ff80818187c29b14018824a1d0327734 .day 16, left_ff80818187c29b14018824a1d0327734 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文
第二十四条　城市公共绿地养护单位应当适时养护绿地植物，清理垃圾杂物，保持设施完好，维护公共绿地整洁、美观。
不得随意毁坏城市公共绿地植物和相关设施。
违反第二款规定的，由城市绿化部门责令停止违法行为，可以处五十元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181a1440cda01a175f243315674 := inBand 5000 20000
theorem rule_ff808181a1440cda01a175f243315674 (fen : Nat) :
    fine_ff808181a1440cda01a175f243315674 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181a1440cda01a175f243315674 4999, fine_ff808181a1440cda01a175f243315674 5000, fine_ff808181a1440cda01a175f243315674 20000, fine_ff808181a1440cda01a175f243315674 20001) =
    (false, true, true, false) := by decide

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文
第十条　违反本条例规定焚烧祭祀用品的，由城市管理行政执法部门责令停止违法行为，并处一百元以上五百元以下罚款。
森林防火期内，在森林防火区焚烧祭祀用品的，由林业部门责令停止违法行为，给予警告，对个人并处二百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款。
违反本条例规定，情节严重的，依照《中华人民共和国治安管理处罚法》、《中华人民共和国消防法》等法律予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818199e72aa4019a04778e805e83 := inBand 1000000 5000000
theorem rule_ff80818199e72aa4019a04778e805e83 (fen : Nat) :
    fine_ff80818199e72aa4019a04778e805e83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199e72aa4019a04778e805e83 999999, fine_ff80818199e72aa4019a04778e805e83 1000000, fine_ff80818199e72aa4019a04778e805e83 5000000, fine_ff80818199e72aa4019a04778e805e83 5000001) =
    (false, true, true, false) := by decide

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文
第三十四条　违反本条例第十八条第一款、第二款规定，企业事业单位和其他生产经营者未依法取得排污许可证排放水污染物，超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的，由生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff80818180adcc8a0180d0c41aca6aa9 := inBand 10000000 100000000
theorem rule_ff80818180adcc8a0180d0c41aca6aa9 (fen : Nat) :
    fine_ff80818180adcc8a0180d0c41aca6aa9 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80818180adcc8a0180d0c41aca6aa9 9999999, fine_ff80818180adcc8a0180d0c41aca6aa9 10000000, fine_ff80818180adcc8a0180d0c41aca6aa9 100000000, fine_ff80818180adcc8a0180d0c41aca6aa9 100000001) =
    (false, true, true, false) := by decide

/- 《通化市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda
原文
第九条　市人民政府确定的重大公共活动，确需在主城区举办焰火活动的，主办单位应当提交符合《烟花爆竹安全管理条例》规定的材料，向市公安机关提出许可申请。市公安机关应当自受理之日起二十日内对提交的有关材料进行审查，对符合条件的，核发燃放许可证件；对不符合条件的，应当说明理由。
市人民政府将许可燃放的时间、地点向社会公告。
期限余量 · 「自受理之日起二十日内」
-/
def left_ff80818199e72d6e019a047723b56cda := remaining .day 20
theorem rule_ff80818199e72d6e019a047723b56cda (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a047723b56cda .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818199e72d6e019a047723b56cda .day 19, left_ff80818199e72d6e019a047723b56cda .day 20, left_ff80818199e72d6e019a047723b56cda .day 21, left_ff80818199e72d6e019a047723b56cda .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文
第二十五条　网络信息内容服务平台违反本办法第十九条第二款规定，拒绝、阻碍有关部门依法实施的监督检查，或者未按照有关部门的要求对法律、行政法规禁止发布或者传输的信息采取停止传输、消除等处置措施的，由有关主管部门责令改正；拒不改正或者情节严重的，处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f0e7b01966a78b8f863dc := inBand 1000000 10000000
theorem rule_ff808181927f0e7b01966a78b8f863dc (fen : Nat) :
    fine_ff808181927f0e7b01966a78b8f863dc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b01966a78b8f863dc 999999, fine_ff808181927f0e7b01966a78b8f863dc 1000000, fine_ff808181927f0e7b01966a78b8f863dc 10000000, fine_ff808181927f0e7b01966a78b8f863dc 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
