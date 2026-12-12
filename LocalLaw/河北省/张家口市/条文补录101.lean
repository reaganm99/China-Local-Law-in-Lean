import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文
第十二条　张家口堡实行保护名录登记制度。
桥西区人民政府应当定期进行保护名录普查，并根据普查情况组织专家咨询委员会论证，依据相关认定标准，提出保护名录名单向社会公示，公示时间不少于30日。
公示结束后，报请市人民政府核准并公布。
任何单位和个人发现具有保护价值但尚未列入保护名录的保护对象，均有权利和义务提出列入保护名录建议。
对列入保护名录的保护对象，由相关保护管理部门分级、分类建立数字及纸质档案，并设立保护标志，任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
数量下限 · 「不少于30日」
-/
def check_31bb5a12b321_12 := floorMet 30
theorem rule_31bb5a12b321_12 (actual : Nat) : check_31bb5a12b321_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_31bb5a12b321_12 29, check_31bb5a12b321_12 30, check_31bb5a12b321_12 31) = (false, true, true) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第七条　市、县自然资源和规划行政主管部门在组织编制城市总体规划时应当充分考虑城市绿化建设用地的均衡分布及绿化建设的可行性，城市绿地与广场用地占城市建设用地总面积应当不低于百分之十三。
市、县人民政府应当组织自然资源和规划行政主管部门和城市园林绿化行政主管部门在城市总体规划审批后一年内完成城市绿地系统规划编制或修编，并经本级人民政府批准后实施。县城市绿地系统规划应当组织专家进行评审，经县人民政府批准后实施。批准后的城市绿地系统规划应当向社会公布，接受公众监督。
比例下限 · 「不低于百分之十三」
-/
def check_61063d1d4b35_7 := fractionMin 13 100
theorem rule_61063d1d4b35_7 (total part : Nat) :
    check_61063d1d4b35_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 13 * total - 100 * part = 0 :=
  fraction_min_gap 13 100 total part
example : (check_61063d1d4b35_7 100 12, check_61063d1d4b35_7 100 13, check_61063d1d4b35_7 100 14, check_61063d1d4b35_7 0 0, check_61063d1d4b35_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第二十八条　需要临时占用城市绿化用地的，应当由行政审批部门征求城市园林绿化行政主管部门意见后审核批准，由绿地养护管理单位监督实施。临时占用期限一般不得超过一年；因特殊需要超过一年的，应当重新办理审批手续。
临时占用绿地期满后，占用单位应当清场退地并恢复绿地原状。临时占用绿地内原有树木的移植、绿地占用后的恢复由占用方委托专业绿化单位进行施工建设。
数量上限 · 「不得超过一年」
-/
def check_61063d1d4b35_28 := ceilingMet 1
theorem rule_61063d1d4b35_28 (actual : Nat) : check_61063d1d4b35_28 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_61063d1d4b35_28 0, check_61063d1d4b35_28 1, check_61063d1d4b35_28 2) = (true, true, false) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文
第三十一条　违反本条例第十一条第一款规定，在城市山体保护红线范围内进行开发建设，致使林木受到毁坏的，由县级以上人民政府城市管理综合行政执法部门责令停止违法行为，限期补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上三倍以下的罚款;情节严重的，可以处毁坏林木价值三倍以上五倍以下的罚款。
拒不补种树木或者补种不符合规定的，由县级以上人民政府城市管理综合行政执法部门委托专业绿化单位代为补种，所需费用由违法者承担。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_61063d1d4b35_31 := scaledBand 1 3
theorem rule_61063d1d4b35_31 (base paid : Nat) :
    check_61063d1d4b35_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_61063d1d4b35_31 101 100, check_61063d1d4b35_31 101 101, check_61063d1d4b35_31 101 303, check_61063d1d4b35_31 101 304, check_61063d1d4b35_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文
第十二条　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位应按照法律、法规规定设置安全生产管理机构，配备专职安全生产管理人员。
其他生产经营单位从业人员超过一百人的，应当独立设立安全生产管理机构，按照不低于从业人员数量百分之一并且不少于三人配备专职安全生产管理人员；从业人员三十人至一百人的，应当配备不少于二人的专职安全生产管理人员；从业人员三十人以下的，应当配备兼职安全生产管理人员，或者委托服务机构参与安全管理。生产经营单位安全管理机构不得与其他机构合并设置。
数量下限 · 「不少于三人」
-/
def check_6bddf5aebdfd_12 := floorMet 3
theorem rule_6bddf5aebdfd_12 (actual : Nat) : check_6bddf5aebdfd_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_6bddf5aebdfd_12 2, check_6bddf5aebdfd_12 3, check_6bddf5aebdfd_12 4) = (false, true, true) := by decide

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文
第十二条　因建设工程等特殊需要确需临时占用湿地的，应当经怀来县人民政府有关湿地保护管理部门批准。
临时占用湿地的期限不得超过二年，不得修筑永久性建筑物。占用期满后，用地单位应当按照有关标准进行生态修复。
数量上限 · 「不得超过二年」
-/
def check_9c9a72f5d49e_12 := ceilingMet 2
theorem rule_9c9a72f5d49e_12 (actual : Nat) : check_9c9a72f5d49e_12 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9c9a72f5d49e_12 1, check_9c9a72f5d49e_12 2, check_9c9a72f5d49e_12 3) = (true, true, false) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文
第十七条　快递企业停止经营的，应当提前10日向社会公告，书面告知所在地邮政管理机构，交回快递业务经营许可证，依法妥善处理尚未投递的快件。
快递企业或者其分支机构因不可抗力或者其他特殊原因暂停快递服务的，应当及时向所在地邮政管理机构报告，向社会公告暂停服务的原因和期限，依法妥善处理尚未投递的快件。
提前量 · 「提前10日」
-/
def check_8b7e3df0e11c_17 := leadDifference 10
theorem rule_8b7e3df0e11c_17 (actual : Nat) : check_8b7e3df0e11c_17 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_8b7e3df0e11c_17 9, check_8b7e3df0e11c_17 10, check_8b7e3df0e11c_17 11) = (-1, 0, 1) := by decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文
第四十四条　违反本条例第三十条第一款规定，未经许可从事河道采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，并处违法开采砂石价值二倍以上四倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上四倍以下的罚款」
-/
def check_2d43a677dec4_44 := scaledBand 2 4
theorem rule_2d43a677dec4_44 (base paid : Nat) :
    check_2d43a677dec4_44 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_2d43a677dec4_44 101 201, check_2d43a677dec4_44 101 202, check_2d43a677dec4_44 101 404, check_2d43a677dec4_44 101 405, check_2d43a677dec4_44 0 0) =
    (false, true, true, false, false) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第五十二条　物业服务合同期限届满前六个月，业主委员会应当组织业主共同决定续聘或者另聘物业服务人，并将决定书面告知原物业服务人。原物业服务人接受续聘的，双方应当在物业服务合同届满前重新签订物业服务合同。物业服务人不接受续聘的，应当提前九十日书面告知业主或者业主委员会。
物业服务合同期限届满、业主没有共同作出续聘或者另聘物业服务人决定，物业服务人按照原合同继续提供服务的，原合同权利义务延续。在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方。
提前量 · 「提前九十日」
-/
def check_499e39475d2a_52 := leadDifference 90
theorem rule_499e39475d2a_52 (actual : Nat) : check_499e39475d2a_52 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_499e39475d2a_52 89, check_499e39475d2a_52 90, check_499e39475d2a_52 91) = (-1, 0, 1) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第五十三条　业主大会依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同，决定解聘的，应当提前六十日书面通知物业服务人。
依据前款规定解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
提前量 · 「提前六十日」
-/
def check_499e39475d2a_53 := leadDifference 60
theorem rule_499e39475d2a_53 (actual : Nat) : check_499e39475d2a_53 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_499e39475d2a_53 59, check_499e39475d2a_53 60, check_499e39475d2a_53 61) = (-1, 0, 1) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文
第六十五条　本市建立应急物业服务机制。物业管理区域突发失管状态时，街道办事处（乡镇人民政府）应当组织有关单位确定应急物业服务人，提供供水、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处（乡镇人民政府）应当将服务内容、服务期限、服务费用等相关内容在物业管理区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处（乡镇人民政府）应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_499e39475d2a_65 := ceilingMet 6
theorem rule_499e39475d2a_65 (actual : Nat) : check_499e39475d2a_65 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_499e39475d2a_65 5, check_499e39475d2a_65 6, check_499e39475d2a_65 7) = (true, true, false) := by decide

end LocalLaw.Supplement
