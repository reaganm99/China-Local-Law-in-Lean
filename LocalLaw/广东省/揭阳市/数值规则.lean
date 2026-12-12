import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第二十条　对在普查中发现或者经单位和个人报告的认为具有保护价值且存在毁损风险的建筑物、构筑物，榕城区人民政府应当自发现或者接到报告之日起七日内组织专家论证，确有保护价值的，应当将其确定为预先保护对象，并立即采取相应的保护措施。
在确定为预先保护对象之前，应当征求建筑物、构筑物的所有权人、代管人或者使用权人以及其他利害关系人的意见。确定为预先保护对象的，榕城区人民政府应当自确定之日起五日内向其所有权人、代管人或者使用权人发出预先保护通知，并在所在地居民委员会的公示栏上公告。
在预先保护期内，预先保护对象所在地街道办事处应当加强日常巡查，任何单位和个人不得损坏或者擅自改造、拆除预先保护对象。因预先保护对有关单位或者个人的合法权益造成损失的，榕城区人民政府应当依法予以补偿。
预先保护的期限为发出预先保护通知之日起最长不超过六个月，期限届满自行失效，具体保护期限由榕城区人民政府征求市人民政府城乡规划、文物保护等有关部门的意见后，结合实际工作需要予以合理确定。
期限余量 · 「自发现或者接到报告之日起七日内」
-/
def left_2c90e5ba6a291d8f016bdb3ab0572fae := remaining .day 7
theorem rule_2c90e5ba6a291d8f016bdb3ab0572fae (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016bdb3ab0572fae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5ba6a291d8f016bdb3ab0572fae .day 6, left_2c90e5ba6a291d8f016bdb3ab0572fae .day 7, left_2c90e5ba6a291d8f016bdb3ab0572fae .day 8, left_2c90e5ba6a291d8f016bdb3ab0572fae .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第三十四条　物业管理委员会应当自成立之日起三十日内向县（市、区）人民政府住房城乡建设主管部门备案，并可以持备案回执刻制印章。
备案事项变更的，应当自变更之日起十五日内书面报告备案单位。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff8081818a1cb546018a6ec2f25e72bd := remaining .day 15
theorem rule_ff8081818a1cb546018a6ec2f25e72bd (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a6ec2f25e72bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb546018a6ec2f25e72bd .day 14, left_ff8081818a1cb546018a6ec2f25e72bd .day 15, left_ff8081818a1cb546018a6ec2f25e72bd .day 16, left_ff8081818a1cb546018a6ec2f25e72bd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第四十六条　违反本条例第二十一条第二款的规定，公共停车场经营者未按照规定报送停车场信息、配建停车场信息管理系统并接入全市停车信息系统的，由市、县（市、区）人民政府公安机关交通管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819dba0be4019dd78d39412cd4 := inBand 100000 500000
theorem rule_ff8081819dba0be4019dd78d39412cd4 (fen : Nat) :
    fine_ff8081819dba0be4019dd78d39412cd4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819dba0be4019dd78d39412cd4 99999, fine_ff8081819dba0be4019dd78d39412cd4 100000, fine_ff8081819dba0be4019dd78d39412cd4 500000, fine_ff8081819dba0be4019dd78d39412cd4 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文
第十三条　各单位组织完成义务植树任务后，应当于七日内向所在地市、县（市、区）绿化委员会报送完成情况，市、县（市、区）绿化委员会应当适时进行检查验收。具体验收办法由市绿化委员会另行制定和公布。
期限余量 · 「七日内」
-/
def left_ff808181927f127601965c7a8325195e := remaining .day 7
theorem rule_ff808181927f127601965c7a8325195e (used : Nat) :
    (∃ r : Int, left_ff808181927f127601965c7a8325195e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f127601965c7a8325195e .day 6, left_ff808181927f127601965c7a8325195e .day 7, left_ff808181927f127601965c7a8325195e .day 8, left_ff808181927f127601965c7a8325195e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文
第三十七条　违反本条例第二十四条规定，车辆运输的液体、散装物品泄漏、遗撒，影响市容的，由市容主管部门责令其纠正违法行为、采取补救措施，可以处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff8081819dba131e019dd78d015c41a9 := inBand 200000 500000
theorem rule_ff8081819dba131e019dd78d015c41a9 (fen : Nat) :
    fine_ff8081819dba131e019dd78d015c41a9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819dba131e019dd78d015c41a9 199999, fine_ff8081819dba131e019dd78d015c41a9 200000, fine_ff8081819dba131e019dd78d015c41a9 500000, fine_ff8081819dba131e019dd78d015c41a9 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第三十二条　违反本条例第二十条规定，拒不执行停止工地土石方作业或者建筑物拆除施工等扬尘管理控制应急措施的，由县级以上人民政府环境保护主管部门处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127f1e2dc31b1 := inBand 1000000 10000000
theorem rule_4028abcc61277793016127f1e2dc31b1 (fen : Nat) :
    fine_4028abcc61277793016127f1e2dc31b1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127f1e2dc31b1 999999, fine_4028abcc61277793016127f1e2dc31b1 1000000, fine_4028abcc61277793016127f1e2dc31b1 10000000, fine_4028abcc61277793016127f1e2dc31b1 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文
第十八条　违反本条例第十三条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808177e75f880178fdbb2d735312 := inBand 1000000 5000000
theorem rule_ff80808177e75f880178fdbb2d735312 (fen : Nat) :
    fine_ff80808177e75f880178fdbb2d735312 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808177e75f880178fdbb2d735312 999999, fine_ff80808177e75f880178fdbb2d735312 1000000, fine_ff80808177e75f880178fdbb2d735312 5000000, fine_ff80808177e75f880178fdbb2d735312 5000001) =
    (false, true, true, false) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第四十七条　违反本条例第十七条的规定，生活垃圾分类投放管理责任人未履行管理责任的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf065401a21087c8b604ef := inBand 100000 1000000
theorem rule_ff808181a1cf065401a21087c8b604ef (fen : Nat) :
    fine_ff808181a1cf065401a21087c8b604ef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1cf065401a21087c8b604ef 99999, fine_ff808181a1cf065401a21087c8b604ef 100000, fine_ff808181a1cf065401a21087c8b604ef 1000000, fine_ff808181a1cf065401a21087c8b604ef 1000001) =
    (false, true, true, false) := by decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第四十九条　违反本条例第四十一条规定，企业事业单位未依法编制有关水污染事故的应急方案，或者突发性环境事件发生后，未及时启动水污染事故的应急方案的，由有管辖权的县级以上人民政府生态环境主管部门责令改正；情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_2c90e5bb692e8155016931e24d3c0a91 := inBand 5000000 10000000
theorem rule_2c90e5bb692e8155016931e24d3c0a91 (fen : Nat) :
    fine_2c90e5bb692e8155016931e24d3c0a91 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5bb692e8155016931e24d3c0a91 4999999, fine_2c90e5bb692e8155016931e24d3c0a91 5000000, fine_2c90e5bb692e8155016931e24d3c0a91 10000000, fine_2c90e5bb692e8155016931e24d3c0a91 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
