import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文
第十五条　在依法划定的架空电力线路保护区内违法种植或者自然生长的树木、竹子等高杆植物可能危及供电设施安全的，供电设施产权人应当书面通知高杆植物产权人或者管理人排除妨碍。高杆植物产权人或者管理人自通知有效送达之日起十日内拒不排除的，可以由供电设施产权人依法予以修剪或者砍伐，并且不予补偿。确需修剪或者迁移重点保护野生植物、古树名木的，应当依法办理有关手续。
发生下列紧急情形，供电设施产权人在通知林业、城乡管理综合执法或者交通运输等有关部门后可以对高杆植物先行修剪、砍伐或者采取其他必要的安全处理措施，自采取措施之日起十日内告知高杆植物产权人或者管理人，并依法向有关部门补办手续：
（一）生产作业、交通事故致使高杆植物倾斜或者倒伏，危及供电设施安全；
（二）高杆植物与架空电力线路安全距离不足，即将或者已经造成放电、碰线、大面积停电等安全事故；
（三）火灾、自然灾害或者突发事件造成高杆植物危及供电设施安全；
（四）其他因紧急抢险救灾确需修剪、迁移或者砍伐高杆植物的情况。
期限余量 · 「自通知有效送达之日起十日内」
-/
def left_ff808181927f0e7b0194de2691a209b6 := remaining .day 10
theorem rule_ff808181927f0e7b0194de2691a209b6 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0194de2691a209b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b0194de2691a209b6 .day 9, left_ff808181927f0e7b0194de2691a209b6 .day 10, left_ff808181927f0e7b0194de2691a209b6 .day 11, left_ff808181927f0e7b0194de2691a209b6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文
第十四条　养犬人登记的住所地址和联系方式发生变更的，应当在发生变更之日起三十日内通过养犬管理服务系统或者登记办理点更新登记信息。
已登记的犬只出售、赠与、丢失或者死亡的，养犬人应当自犬只出售、赠与、丢失或者死亡之日起三十日内办理养犬登记注销手续。
期限余量 · 「自犬只出售、赠与、丢失或者死亡之日起三十日内」
-/
def left_ff8081818f19d70e018f4d26dbcd0863 := remaining .day 30
theorem rule_ff8081818f19d70e018f4d26dbcd0863 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f4d26dbcd0863 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d70e018f4d26dbcd0863 .day 29, left_ff8081818f19d70e018f4d26dbcd0863 .day 30, left_ff8081818f19d70e018f4d26dbcd0863 .day 31, left_ff8081818f19d70e018f4d26dbcd0863 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文
第十八条　历史文化名城、历史文化街区和历史建筑保护规划报送审批前，组织编制机关应当公示保护规划草案，征求有关部门和公众的意见，并组织专家进行论证；必要时，举行听证。保护规划草案公示时间不得少于三十日。
保护规划应当自批准之日起三十日内，在政府网站、新闻媒体或者专门场所公布。保护规划经依法批准后不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。
期限余量 · 「自批准之日起三十日内」
-/
def left_4028abcc61277793016127f145c2310c := remaining .day 30
theorem rule_4028abcc61277793016127f145c2310c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f145c2310c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f145c2310c .day 29, left_4028abcc61277793016127f145c2310c .day 30, left_4028abcc61277793016127f145c2310c .day 31, left_4028abcc61277793016127f145c2310c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文
第三十条　禁止损坏公共环境卫生设施及其附属设施。违反规定的，责令恢复原状或者采取其他补救措施，可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff808181a1cf065401a20b11a8885ee5 := inBand 50000 500000
theorem rule_ff808181a1cf065401a20b11a8885ee5 (fen : Nat) :
    fine_ff808181a1cf065401a20b11a8885ee5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff808181a1cf065401a20b11a8885ee5 49999, fine_ff808181a1cf065401a20b11a8885ee5 50000, fine_ff808181a1cf065401a20b11a8885ee5 500000, fine_ff808181a1cf065401a20b11a8885ee5 500001) =
    (false, true, true, false) := by decide

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文
第二十条　违反本条例第十一条规定，绿化作业单位未按照要求采取扬尘污染防治措施的，由城乡管理和综合执法部门责令改正；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181a1cf065401a20b1de3f45fe6 := inBand 500000 2000000
theorem rule_ff808181a1cf065401a20b1de3f45fe6 (fen : Nat) :
    fine_ff808181a1cf065401a20b1de3f45fe6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b1de3f45fe6 499999, fine_ff808181a1cf065401a20b1de3f45fe6 500000, fine_ff808181a1cf065401a20b1de3f45fe6 2000000, fine_ff808181a1cf065401a20b1de3f45fe6 2000001) =
    (false, true, true, false) := by decide

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文
第三十五条　违反本条例规定，擅自移动或者破坏罗浮山风景名胜区的界碑、界桩的，由风景名胜区管理机构责令改正、赔偿损失，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_2c90e5bb6200722a01633d3d7fb542b1 := inBand 100000 500000
theorem rule_2c90e5bb6200722a01633d3d7fb542b1 (fen : Nat) :
    fine_2c90e5bb6200722a01633d3d7fb542b1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5bb6200722a01633d3d7fb542b1 99999, fine_2c90e5bb6200722a01633d3d7fb542b1 100000, fine_2c90e5bb6200722a01633d3d7fb542b1 500000, fine_2c90e5bb6200722a01633d3d7fb542b1 500001) =
    (false, true, true, false) := by decide

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文
第二十六条　违反本条例第十八条规定的，由县级以上人民政府生态环境主管部门责令停止违法行为，处二十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff808181a1cf04ce01a20b18305163e8 := inBand 20000000 50000000
theorem rule_ff808181a1cf04ce01a20b18305163e8 (fen : Nat) :
    fine_ff808181a1cf04ce01a20b18305163e8 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20b18305163e8 19999999, fine_ff808181a1cf04ce01a20b18305163e8 20000000, fine_ff808181a1cf04ce01a20b18305163e8 50000000, fine_ff808181a1cf04ce01a20b18305163e8 50000001) =
    (false, true, true, false) := by decide

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文
第十五条　违反本条例第十条规定，由市、县（区）农业农村主管部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081818a1cb546018a6ecf52667365 := inBand 50000 200000
theorem rule_ff8081818a1cb546018a6ecf52667365 (fen : Nat) :
    fine_ff8081818a1cb546018a6ecf52667365 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818a1cb546018a6ecf52667365 49999, fine_ff8081818a1cb546018a6ecf52667365 50000, fine_ff8081818a1cb546018a6ecf52667365 200000, fine_ff8081818a1cb546018a6ecf52667365 200001) =
    (false, true, true, false) := by decide

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文
第二十七条　违反本条例第十二条规定，擅自移动或者破坏惠州西湖风景名胜区的界碑、界桩或者边界标志的，由城市管理综合执法部门责令改正、赔偿损失，可以处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808081736ba7420174206c1bc46e2a := inBand 100000 500000
theorem rule_ff808081736ba7420174206c1bc46e2a (fen : Nat) :
    fine_ff808081736ba7420174206c1bc46e2a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081736ba7420174206c1bc46e2a 99999, fine_ff808081736ba7420174206c1bc46e2a 100000, fine_ff808081736ba7420174206c1bc46e2a 500000, fine_ff808081736ba7420174206c1bc46e2a 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
