import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文
第六十一条　市人民代表大会及其常务委员会制定的地方性法规经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
地方性法规公布后，法规文本以及草案的说明、修改情况的汇报、审议结果的报告等，应当及时在常务委员会公报上全文刊载。法规文本应当自通过之日起10个工作日内在《鹤岗日报》、鹤岗人大微信公众号等媒体上刊载。
在常务委员会公报上刊登的地方性法规文本为标准文本。
期限余量 · 「自通过之日起10个工作日内」
-/
def left_ff808181968021090196a361a0684b2a := remaining .workday 10
theorem rule_ff808181968021090196a361a0684b2a (used : Nat) :
    (∃ r : Int, left_ff808181968021090196a361a0684b2a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181968021090196a361a0684b2a .workday 9, left_ff808181968021090196a361a0684b2a .workday 10, left_ff808181968021090196a361a0684b2a .workday 11, left_ff808181968021090196a361a0684b2a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文
第三十一条　违反本条例第二十四条规定，由公园广场行政主管部门责令改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816e885374016e91e5303770fd := inBand 5000 20000
theorem rule_ff8080816e885374016e91e5303770fd (fen : Nat) :
    fine_ff8080816e885374016e91e5303770fd fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816e885374016e91e5303770fd 4999, fine_ff8080816e885374016e91e5303770fd 5000, fine_ff8080816e885374016e91e5303770fd 20000, fine_ff8080816e885374016e91e5303770fd 20001) =
    (false, true, true, false) := by decide

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文
第二十四条　擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾的，由环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a143c8a1166cda := inBand 10000 100000
theorem rule_ff8081819ff54ab801a143c8a1166cda (fen : Nat) :
    fine_ff8081819ff54ab801a143c8a1166cda fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a143c8a1166cda 9999, fine_ff8081819ff54ab801a143c8a1166cda 10000, fine_ff8081819ff54ab801a143c8a1166cda 100000, fine_ff8081819ff54ab801a143c8a1166cda 100001) =
    (false, true, true, false) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文
第五十一条　在乡、镇、村庄规划区内进行乡镇企业、乡村公共设施、公益事业和农村村民个人住宅建设的，建设工程竣工后，建设单位或者个人应当向城乡规划主管部门申请规划条件核实，城乡规划主管部门会同乡、镇人民政府自受理申请之日起十五日内完成规划条件核实工作。经核实符合规划条件的，应当出具建设工程规划条件核实确认书。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_2c90e5bb6200722a0164ac4a60c60487 := remaining .day 15
theorem rule_2c90e5bb6200722a0164ac4a60c60487 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6200722a0164ac4a60c60487 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb6200722a0164ac4a60c60487 .day 14, left_2c90e5bb6200722a0164ac4a60c60487 .day 15, left_2c90e5bb6200722a0164ac4a60c60487 .day 16, left_2c90e5bb6200722a0164ac4a60c60487 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文
第二十四条　违反本条例第二十一条第一项至第三项规定的，由消防救援机构责令改正；拒不改正，对高层民用建筑内经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款，对其他民用建筑内单位和个人处警告或者五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818198a7eafa0198dff3c8530579 := inBand 200000 1000000
theorem rule_ff80818198a7eafa0198dff3c8530579 (fen : Nat) :
    fine_ff80818198a7eafa0198dff3c8530579 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818198a7eafa0198dff3c8530579 199999, fine_ff80818198a7eafa0198dff3c8530579 200000, fine_ff80818198a7eafa0198dff3c8530579 1000000, fine_ff80818198a7eafa0198dff3c8530579 1000001) =
    (false, true, true, false) := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文
第三十条　违反本条例第十八条第三款规定，擅自移动、损毁界桩和公示牌的，由水行政主管部门责令改正，并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a143c812de6cd1 := inBand 20000 100000
theorem rule_ff8081819ff54ab801a143c812de6cd1 (fen : Nat) :
    fine_ff8081819ff54ab801a143c812de6cd1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a143c812de6cd1 19999, fine_ff8081819ff54ab801a143c812de6cd1 20000, fine_ff8081819ff54ab801a143c812de6cd1 100000, fine_ff8081819ff54ab801a143c812de6cd1 100001) =
    (false, true, true, false) := by decide

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文
第二十五条　违反本条例规定，航行、停泊汽柴油等燃料动力船舶的，由交通运输管理或农业农村行政主管部门责令驶离，仍不驶离或者多次停泊的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a143c72a5c6467 := inBand 200000 1000000
theorem rule_ff808181a0bc9b0a01a143c72a5c6467 (fen : Nat) :
    fine_ff808181a0bc9b0a01a143c72a5c6467 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a143c72a5c6467 199999, fine_ff808181a0bc9b0a01a143c72a5c6467 200000, fine_ff808181a0bc9b0a01a143c72a5c6467 1000000, fine_ff808181a0bc9b0a01a143c72a5c6467 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
