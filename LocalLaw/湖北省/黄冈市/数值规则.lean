import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《黄冈市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562
原文
第六十二条　市人民代表大会及其常务委员会制定的法规应当自公布之日起七日内，将有关备案材料送省人民代表大会常务委员会。
期限余量 · 「自公布之日起七日内」
-/
def left_ff80818199e72d6e019a71f1db270562 := remaining .day 7
theorem rule_ff80818199e72d6e019a71f1db270562 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a71f1db270562 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818199e72d6e019a71f1db270562 .day 6, left_ff80818199e72d6e019a71f1db270562 .day 7, left_ff80818199e72d6e019a71f1db270562 .day 8, left_ff80818199e72d6e019a71f1db270562 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文
第十七条　业主委员会根据业主大会的决定或者授权，讨论、决定住宅小区物业服务和管理公共事项，应当召开业主委员会会议，并于会议召开七日前在住宅小区内显著位置公布会议议程，听取业主的意见和建议。
业主委员会决定事项，应当经全体委员半数以上签字同意，并将决定自作出之日起三日内在住宅小区内显著位置予以公布。
业主委员会委员不履行委员职责、损害业主共同利益或者有其他可能影响其公正履行职责行为的，街道办事处、乡镇人民政府应当约谈并责令限期改正；逾期不改正的，责令其暂停履行职责，由业主大会决定终止其资格。
期限余量 · 「自作出之日起三日内」
-/
def left_ff8081818f19d612018f93f5ce325c4e := remaining .day 3
theorem rule_ff8081818f19d612018f93f5ce325c4e (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f93f5ce325c4e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081818f19d612018f93f5ce325c4e .day 2, left_ff8081818f19d612018f93f5ce325c4e .day 3, left_ff8081818f19d612018f93f5ce325c4e .day 4, left_ff8081818f19d612018f93f5ce325c4e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文
第十五条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理变更或者注销登记：
（一）养犬地、养犬人变更的；
（二）犬只死亡、失踪的；
（三）放弃饲养并将犬只送交犬只收容留检场所的；
（四）法律、法规规定的其他情形。
期限余量 · 「自相关事项发生之日起十五日内」
-/
def left_ff8081818c24e05b018cf72d378a1557 := remaining .day 15
theorem rule_ff8081818c24e05b018cf72d378a1557 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018cf72d378a1557 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24e05b018cf72d378a1557 .day 14, left_ff8081818c24e05b018cf72d378a1557 .day 15, left_ff8081818c24e05b018cf72d378a1557 .day 16, left_ff8081818c24e05b018cf72d378a1557 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文
第六十条　违反本条例规定，养老机构暂停或者终止服务，未妥善安置老年人的，由民政部门责令限期改正；拒不改正或者情节严重的，处一万元以上三万元以下罚款；侵害老年人人身、财产权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181971b86bf0197c8f879f62711 := inBand 1000000 3000000
theorem rule_ff808181971b86bf0197c8f879f62711 (fen : Nat) :
    fine_ff808181971b86bf0197c8f879f62711 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181971b86bf0197c8f879f62711 999999, fine_ff808181971b86bf0197c8f879f62711 1000000, fine_ff808181971b86bf0197c8f879f62711 3000000, fine_ff808181971b86bf0197c8f879f62711 3000001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文
第四十六条　违反本条例第十九条、第二十三条第一项、第二项、第三项、第二十五条规定的，由交通运输部门责令改正；拒不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181971b89730197c8f7f53e20a6 := inBand 1000000 5000000
theorem rule_ff808181971b89730197c8f7f53e20a6 (fen : Nat) :
    fine_ff808181971b89730197c8f7f53e20a6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181971b89730197c8f7f53e20a6 999999, fine_ff808181971b89730197c8f7f53e20a6 1000000, fine_ff808181971b89730197c8f7f53e20a6 5000000, fine_ff808181971b89730197c8f7f53e20a6 5000001) =
    (false, true, true, false) := by decide

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文
第三十三条　违反第十条规定的，责令停止违法行为，处五十元以上一千元以下罚款。
罚款区间 · 「五十元以上一千元以下罚款」
-/
def fine_2c90e5b965c6ae1301661381887d0153 := inBand 5000 100000
theorem rule_2c90e5b965c6ae1301661381887d0153 (fen : Nat) :
    fine_2c90e5b965c6ae1301661381887d0153 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (fine_2c90e5b965c6ae1301661381887d0153 4999, fine_2c90e5b965c6ae1301661381887d0153 5000, fine_2c90e5b965c6ae1301661381887d0153 100000, fine_2c90e5b965c6ae1301661381887d0153 100001) =
    (false, true, true, false) := by decide

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文
第三十七条　违反本条例第七条第四项规定，在禁止吸烟的场所吸烟不听劝阻的，由卫生健康主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808176f4df370176f9c6db9a060a := inBand 5000 20000
theorem rule_ff80808176f4df370176f9c6db9a060a (fen : Nat) :
    fine_ff80808176f4df370176f9c6db9a060a fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808176f4df370176f9c6db9a060a 4999, fine_ff80808176f4df370176f9c6db9a060a 5000, fine_ff80808176f4df370176f9c6db9a060a 20000, fine_ff80808176f4df370176f9c6db9a060a 20001) =
    (false, true, true, false) := by decide

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文
第二十一条　电梯投入使用前或者投入使用后三十日内，电梯使用管理单位或者加装人应当向市场监督管理部门申请使用登记，取得使用登记证书。登记标志应当置于电梯的显著位置。
期限余量 · 「三十日内」
-/
def left_ff808181927f12760196767e8c536da0 := remaining .day 30
theorem rule_ff808181927f12760196767e8c536da0 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196767e8c536da0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760196767e8c536da0 .day 29, left_ff808181927f12760196767e8c536da0 .day 30, left_ff808181927f12760196767e8c536da0 .day 31, left_ff808181927f12760196767e8c536da0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文
第三十二条　违反本条例第十六条规定，畜禽养殖场、养殖专业户未采取措施防止排放恶臭气体的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a047521eaa3308 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a047521eaa3308 (fen : Nat) :
    fine_ff8081819ff54a6401a047521eaa3308 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a047521eaa3308 999999, fine_ff8081819ff54a6401a047521eaa3308 1000000, fine_ff8081819ff54a6401a047521eaa3308 10000000, fine_ff8081819ff54a6401a047521eaa3308 10000001) =
    (false, true, true, false) := by decide

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文
第三十二条　违反本条例第十九条第一项规定的，由生态环境主管部门、自然资源主管部门按照职责分工，责令停止违法行为，没收违法所得，限期拆除并恢复原状，所需费用由违法者承担，并处五十万元以上五百万元以下罚款，对直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十九条第四项规定的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县级以上人民政府批准，责令拆除或者关闭；在饮用水水源地保护区范围内从事本条例第十九条第四项行为的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报县级以上人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a04751cb3e32fb := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a04751cb3e32fb (fen : Nat) :
    fine_ff8081819ff54a6401a04751cb3e32fb fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a04751cb3e32fb 2999999, fine_ff8081819ff54a6401a04751cb3e32fb 3000000, fine_ff8081819ff54a6401a04751cb3e32fb 10000000, fine_ff8081819ff54a6401a04751cb3e32fb 10000001) =
    (false, true, true, false) := by decide

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文
第二十七条　自用或者向他人提供违法建(构)筑物作为生产、经营场所的，由查处机关责令改正，没收违法所得，并处五千元以上二万元以下罚款;情节严重的，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_2c90e5b9617a3e490161d18c5c370958 := inBand 2000000 10000000
theorem rule_2c90e5b9617a3e490161d18c5c370958 (fen : Nat) :
    fine_2c90e5b9617a3e490161d18c5c370958 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_2c90e5b9617a3e490161d18c5c370958 1999999, fine_2c90e5b9617a3e490161d18c5c370958 2000000, fine_2c90e5b9617a3e490161d18c5c370958 10000000, fine_2c90e5b9617a3e490161d18c5c370958 10000001) =
    (false, true, true, false) := by decide

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文
第二十六条　违反本条例第十七条规定的，按下列规定处理：
（一）违反第一项的，由公安机关依据《中华人民共和国治安管理处罚法》的相关规定予以处罚；
（二）违反第二项、第三项的，由文物主管部门责令改正，给予警告；造成文物损坏或者其他严重后果的，对单位处五十万元以上五百万元以下的罚款，对个人处五万元以上五十万元以下的罚款，责令承担相关文物修缮和复原费用，由原发证机关降低资质等级；情节严重的，对单位可以处五百万元以上一千万元以下的罚款，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181971b86bf0197c8f836f32709 := inBand 5000000 50000000
theorem rule_ff808181971b86bf0197c8f836f32709 (fen : Nat) :
    fine_ff808181971b86bf0197c8f836f32709 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181971b86bf0197c8f836f32709 4999999, fine_ff808181971b86bf0197c8f836f32709 5000000, fine_ff808181971b86bf0197c8f836f32709 50000000, fine_ff808181971b86bf0197c8f836f32709 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
