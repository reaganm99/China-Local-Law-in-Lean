import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文
第二十八条　市、县（区）人民政府应当组织有关部门编制证明事项清单，并向社会公布。新证明事项实施或者原有证明事项取消之日起七个工作日内，应当及时完成清单更新。清单之外，政府部门、公用企业事业单位和服务机构不得索要证明。
期限余量 · 「七个工作日内」
-/
def left_ff80818199e72aa4019a101276ff2bef := remaining .workday 7
theorem rule_ff80818199e72aa4019a101276ff2bef (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a101276ff2bef .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818199e72aa4019a101276ff2bef .workday 6, left_ff80818199e72aa4019a101276ff2bef .workday 7, left_ff80818199e72aa4019a101276ff2bef .workday 8, left_ff80818199e72aa4019a101276ff2bef .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文
第十六条　全民健身场地设施应当符合国家体育设施建设标准和有关质量标准、安全标准等，符合无障碍环境建设要求。
公共体育场地设施管理单位应当自公共体育场地设施竣工验收合格之日起三十日内，将该场地设施的名称、地址、服务项目、收费标准等内容报所在地县（区）人民政府体育主管部门备案。
期限余量 · 「自公共体育场地设施竣工验收合格之日起三十日内」
-/
def left_ff8081819aedd494019b356bfe890b46 := remaining .day 30
theorem rule_ff8081819aedd494019b356bfe890b46 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b356bfe890b46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd494019b356bfe890b46 .day 29, left_ff8081819aedd494019b356bfe890b46 .day 30, left_ff8081819aedd494019b356bfe890b46 .day 31, left_ff8081819aedd494019b356bfe890b46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文
第十四条　在重点管理区，养犬人应当自取得狂犬病免疫证明之日起十五日内，携犬只到公安机关或者其委托的其他行政机关办理养犬登记。
逐步实现犬只的狂犬病免疫接种与养犬登记发证在同一场所办理。
期限余量 · 「自取得狂犬病免疫证明之日起十五日内」
-/
def left_4028abcc612777930161282ceeab7016 := remaining .day 15
theorem rule_4028abcc612777930161282ceeab7016 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ceeab7016 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282ceeab7016 .day 14, left_4028abcc612777930161282ceeab7016 .day 15, left_4028abcc612777930161282ceeab7016 .day 16, left_4028abcc612777930161282ceeab7016 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文
第三十七条　违反本条例第十八条第四款规定，将危险废物提供或者委托给无许可证的单位或者其他生产经营者从事相关活动的，由生态环境主管部门责令改正，没收违法所得，并处二十万元以上二百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0239b56066619 := inBand 20000000 200000000
theorem rule_ff8081819ff541ea01a0239b56066619 (fen : Nat) :
    fine_ff8081819ff541ea01a0239b56066619 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0239b56066619 19999999, fine_ff8081819ff541ea01a0239b56066619 20000000, fine_ff8081819ff541ea01a0239b56066619 200000000, fine_ff8081819ff541ea01a0239b56066619 200000001) =
    (false, true, true, false) := by decide

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文
第四十五条　除依法不得公开的内容外，市、县城乡规划主管部门应当将以下城乡规划信息，自形成或者批准之日起二十日内向社会公开：
（一）经依法批准的城乡规划；
（二）经依法批准修改的城乡规划；
（三）规划许可的条件、程序和作出的许可决定；
（四）城乡规划实施的监督检查情况以及处理结果；
（五）其他应当主动公开的信息。
期限余量 · 「自形成或者批准之日起二十日内」
-/
def left_4028abcc612777930161281eaa6a6005 := remaining .day 20
theorem rule_4028abcc612777930161281eaa6a6005 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281eaa6a6005 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161281eaa6a6005 .day 19, left_4028abcc612777930161281eaa6a6005 .day 20, left_4028abcc612777930161281eaa6a6005 .day 21, left_4028abcc612777930161281eaa6a6005 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文
第二十八条　城市供水专业经营单位应当在营业场所以及通过其他便民方式公示用水办理程序、服务规范、收费项目和标准，并提供用水量、水价、水费以及相关事项的查询服务，用户对查询结果有异议的，城市供水专业经营单位应当自收到异议之日起三个工作日内予以处理并答复。
用户改变用水类别、扩大用水范围、变更户名、停止用水的，应当提前二十日向城市供水专业经营单位提出申请，城市供水专业经营单位自接到申请之日起三个工作日内，办理相关手续。
期限余量 · 「自接到申请之日起三个工作日内」
-/
def left_ff808081736ba74201742dd5860a7533 := remaining .workday 3
theorem rule_ff808081736ba74201742dd5860a7533 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201742dd5860a7533 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808081736ba74201742dd5860a7533 .workday 2, left_ff808081736ba74201742dd5860a7533 .workday 3, left_ff808081736ba74201742dd5860a7533 .workday 4, left_ff808081736ba74201742dd5860a7533 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文
第四十七条　违反本条例规定，储油库、加油站、油罐车等所配备的油气回收装置未进行定期检测的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0238d986565e5 := inBand 2000000 20000000
theorem rule_ff8081819ff541ea01a0238d986565e5 (fen : Nat) :
    fine_ff8081819ff541ea01a0238d986565e5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0238d986565e5 1999999, fine_ff8081819ff541ea01a0238d986565e5 2000000, fine_ff8081819ff541ea01a0238d986565e5 20000000, fine_ff8081819ff541ea01a0238d986565e5 20000001) =
    (false, true, true, false) := by decide

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文
第四十九条　违反本条例第十八条第一款的规定，在警戒区、桥梁水域等区域停泊的，由海事管理机构责令改正，对违法船舶的所有人、经营人或者管理人处二万元以上二十万元以下的罚款，对船长、责任船员处二千元以上二万元以下的罚款，暂扣船员适任证书三个月至十二个月；情节严重的，吊销船长、责任船员的船员适任证书。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081818c24df58018caf515b290380 := inBand 2000000 20000000
theorem rule_ff8081818c24df58018caf515b290380 (fen : Nat) :
    fine_ff8081818c24df58018caf515b290380 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081818c24df58018caf515b290380 1999999, fine_ff8081818c24df58018caf515b290380 2000000, fine_ff8081818c24df58018caf515b290380 20000000, fine_ff8081818c24df58018caf515b290380 20000001) =
    (false, true, true, false) := by decide

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文
第三十六条　违反本条例第十六条规定，破坏自然岸线保护范围内地形地貌、景观，改变自然岸线属性的，由负有生态环境保护监督管理职责的部门、机构责令改正，处每米五百元以上一万元以下的罚款。
罚款区间 · 「五百元以上一万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0238f1f7d5d85 := inBand 50000 1000000
theorem rule_ff8081819ff54ab801a0238f1f7d5d85 (fen : Nat) :
    fine_ff8081819ff54ab801a0238f1f7d5d85 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0238f1f7d5d85 49999, fine_ff8081819ff54ab801a0238f1f7d5d85 50000, fine_ff8081819ff54ab801a0238f1f7d5d85 1000000, fine_ff8081819ff54ab801a0238f1f7d5d85 1000001) =
    (false, true, true, false) := by decide

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文
第三十八条　违反本条例规定，排干自然湿地或者永久性截断自然湿地水源的，由市、县（区）林业主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff80818199e72d6e019a1027006c51e4 := inBand 5000000 50000000
theorem rule_ff80818199e72d6e019a1027006c51e4 (fen : Nat) :
    fine_ff80818199e72d6e019a1027006c51e4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818199e72d6e019a1027006c51e4 4999999, fine_ff80818199e72d6e019a1027006c51e4 5000000, fine_ff80818199e72d6e019a1027006c51e4 50000000, fine_ff80818199e72d6e019a1027006c51e4 50000001) =
    (false, true, true, false) := by decide

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文
第三十九条　违反本条例第二十八条第三款规定，对未按照规定配备或者擅自停止使用、拆除预防控制蚊、蝇、蟑螂、鼠和其他病媒生物的设施设备以及废弃物存放专用设施设备的公共场所经营者，由县级以上人民政府卫生健康主管部门责令限期改正；逾期不改的，给予警告，并处以一千元以上一万元以下罚款；对拒绝监督的，处以一万元以上三万元以下罚款；情节严重的，可以依法责令停业整顿，直至吊销卫生许可证。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818c24da9e018caf65b28c2854 := inBand 1000000 3000000
theorem rule_ff8081818c24da9e018caf65b28c2854 (fen : Nat) :
    fine_ff8081818c24da9e018caf65b28c2854 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24da9e018caf65b28c2854 999999, fine_ff8081818c24da9e018caf65b28c2854 1000000, fine_ff8081818c24da9e018caf65b28c2854 3000000, fine_ff8081818c24da9e018caf65b28c2854 3000001) =
    (false, true, true, false) := by decide

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文
第三十七条　管理责任人违反本条例第十九条第二项、第四项规定的，由生活垃圾分类管理主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a023977f185da9 := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a023977f185da9 (fen : Nat) :
    fine_ff8081819ff54ab801a023977f185da9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a023977f185da9 99999, fine_ff8081819ff54ab801a023977f185da9 100000, fine_ff8081819ff54ab801a023977f185da9 1000000, fine_ff8081819ff54ab801a023977f185da9 1000001) =
    (false, true, true, false) := by decide

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文
第六十一条　违反本条例规定，采矿权人因采矿造成矿山地质环境破坏或者土地损毁的，由自然资源和规划部门责令限期修复；逾期不修复或者修复不符合要求，经催告不履行或者修复不符合要求且在合理期限内经整改仍不符合要求的，由自然资源和规划部门会同有关部门组织修复，所需费用由采矿权人承担，处十五万元以上五十万元以下的罚款；情节严重的，由原发证部门吊销采矿许可证。
罚款区间 · 「十五万元以上五十万元以下的罚款」
-/
def fine_ff808181907351a50190ca04ace854cc := inBand 15000000 50000000
theorem rule_ff808181907351a50190ca04ace854cc (fen : Nat) :
    fine_ff808181907351a50190ca04ace854cc fen = true ↔ 15000000 ≤ fen ∧ fen - 15000000 ≤ 35000000 :=
  offset_iff 15000000 50000000 fen (by decide)
example : (fine_ff808181907351a50190ca04ace854cc 14999999, fine_ff808181907351a50190ca04ace854cc 15000000, fine_ff808181907351a50190ca04ace854cc 50000000, fine_ff808181907351a50190ca04ace854cc 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
