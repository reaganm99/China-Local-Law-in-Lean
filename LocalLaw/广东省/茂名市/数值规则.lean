import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文
第四十九条　违反本条例第十一条规定，私自采伐化州柚良种繁育基地种质资源的，由农业农村主管部门处五千元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181a1cf065401a20b9c86a86a62 := inBand 500000 5000000
theorem rule_ff808181a1cf065401a20b9c86a86a62 (fen : Nat) :
    fine_ff808181a1cf065401a20b9c86a86a62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181a1cf065401a20b9c86a86a62 499999, fine_ff808181a1cf065401a20b9c86a86a62 500000, fine_ff808181a1cf065401a20b9c86a86a62 5000000, fine_ff808181a1cf065401a20b9c86a86a62 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文
第五十条　违反本条例第二十四条第一款规定，负责危险化学品装卸作业的企业或者单位超载充装的，由交通运输、应急管理或者住房城乡建设主管部门责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808081752b7d430176215a88274c34 := inBand 1000000 3000000
theorem rule_ff808081752b7d430176215a88274c34 (fen : Nat) :
    fine_ff808081752b7d430176215a88274c34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081752b7d430176215a88274c34 999999, fine_ff808081752b7d430176215a88274c34 1000000, fine_ff808081752b7d430176215a88274c34 3000000, fine_ff808081752b7d430176215a88274c34 3000001) =
    (false, true, true, false) := by decide

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文
第四十条　违反本条例第二十五条第二款规定，擅自移动、毁坏古荔枝树保护标志和保护设施的，由古荔枝树主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处一万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a1cf000801a20b99abca1bd8 := inBand 1000000 10000000
theorem rule_ff808181a1cf000801a20b99abca1bd8 (fen : Nat) :
    fine_ff808181a1cf000801a20b99abca1bd8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a1cf000801a20b99abca1bd8 999999, fine_ff808181a1cf000801a20b99abca1bd8 1000000, fine_ff808181a1cf000801a20b99abca1bd8 10000000, fine_ff808181a1cf000801a20b99abca1bd8 10000001) =
    (false, true, true, false) := by decide

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文
第二十九条　任何单位和个人不得在城市建筑物、设施以及树木上涂写、刻画，不得擅自张挂、张贴和设置临时标语、彩旗、气球。
单位和个人因重大庆典、节日或者其他特殊情况确需张挂、张贴横幅、标语等宣传品的，应当经市、区（县级市）市容和环境卫生主管部门或者其他有关部门批准，到期后及时清理。
单位和个人擅自张挂、张贴宣传品或者涂写、刻画，市容和环境卫生主管部门应当核实并通知有关单位和个人限期整改；逾期不整改的，可以书面提请通讯企业对其中的通讯号码进行处理。有关通讯企业应当自接到书面提请之日起五日内予以处理。
期限余量 · 「自接到书面提请之日起五日内」
-/
def left_ff808181a1cf065401a20b92f59469cd := remaining .day 5
theorem rule_ff808181a1cf065401a20b92f59469cd (used : Nat) :
    (∃ r : Int, left_ff808181a1cf065401a20b92f59469cd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181a1cf065401a20b92f59469cd .day 4, left_ff808181a1cf065401a20b92f59469cd .day 5, left_ff808181a1cf065401a20b92f59469cd .day 6, left_ff808181a1cf065401a20b92f59469cd .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文
第三十三条　违反本条例第十三条第五项规定，行人跨越道路隔离设施的，由公安机关交通管理部门处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff808181a1cf04ce01a20ba81cc46f08 := inBand 2000 5000
theorem rule_ff808181a1cf04ce01a20ba81cc46f08 (fen : Nat) :
    fine_ff808181a1cf04ce01a20ba81cc46f08 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20ba81cc46f08 1999, fine_ff808181a1cf04ce01a20ba81cc46f08 2000, fine_ff808181a1cf04ce01a20ba81cc46f08 5000, fine_ff808181a1cf04ce01a20ba81cc46f08 5001) =
    (false, true, true, false) := by decide

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文
第二十一条　违反本条例第九条规定，新业态经营场所使用不符合消防技术标准的室内装修材料的，由消防救援机构责令限期改正；逾期不改正的，责令停止使用，对单位处五千元以上五万元以下罚款，并对直接负责的主管人员和其他直接责任人员处五百元以上二千元以下罚款；对个体工商户处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818198a7eafa01990833e4282606 := inBand 500000 5000000
theorem rule_ff80818198a7eafa01990833e4282606 (fen : Nat) :
    fine_ff80818198a7eafa01990833e4282606 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818198a7eafa01990833e4282606 499999, fine_ff80818198a7eafa01990833e4282606 500000, fine_ff80818198a7eafa01990833e4282606 5000000, fine_ff80818198a7eafa01990833e4282606 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文
第三十条　乡镇企业、乡村公共设施、公益事业建设工程开工前，建设单位或者个人应当向自然资源主管部门申请验线。自然资源主管部门应当自受理申请之日起十个工作日内进行验线。未经验线，建设工程不得开工。
乡村建设项目竣工后，建设单位或者个人应当就建设工程是否符合乡村建设规划许可的内容，向自然资源主管部门申请核实。
期限余量 · 「自然资源主管部门应当自受理申请之日起十个工作日内」
-/
def left_ff808181927f127601967ff13dd03d8c := remaining .workday 10
theorem rule_ff808181927f127601967ff13dd03d8c (used : Nat) :
    (∃ r : Int, left_ff808181927f127601967ff13dd03d8c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f127601967ff13dd03d8c .workday 9, left_ff808181927f127601967ff13dd03d8c .workday 10, left_ff808181927f127601967ff13dd03d8c .workday 11, left_ff808181927f127601967ff13dd03d8c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文
第二十条　违反本条例第七条规定，森林、林木、林地的经营单位或者个人未及时报告火情的，由县级以上人民政府林业主管部门、应急管理部门按照职责分工责令改正，对单位处二万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款；拒不改正的，对单位处五万元以上二十万元以下罚款，对个人处二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181a1cf000801a20ba234b11c42 := inBand 100000 1000000
theorem rule_ff808181a1cf000801a20ba234b11c42 (fen : Nat) :
    fine_ff808181a1cf000801a20ba234b11c42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1cf000801a20ba234b11c42 99999, fine_ff808181a1cf000801a20ba234b11c42 100000, fine_ff808181a1cf000801a20ba234b11c42 1000000, fine_ff808181a1cf000801a20ba234b11c42 1000001) =
    (false, true, true, false) := by decide

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文
第三十九条　违反本条例第二十二条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安部门责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181a1cf04ce01a20bad23de6f30 := inBand 1000000 5000000
theorem rule_ff808181a1cf04ce01a20bad23de6f30 (fen : Nat) :
    fine_ff808181a1cf04ce01a20bad23de6f30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20bad23de6f30 999999, fine_ff808181a1cf04ce01a20bad23de6f30 1000000, fine_ff808181a1cf04ce01a20bad23de6f30 5000000, fine_ff808181a1cf04ce01a20bad23de6f30 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文
第三十七条　违反本条例第二十三条第二项规定，生活垃圾未按规定在转运站密闭存放，或者存放时间超过十二小时的，由城市管理和综合执法部门责令限期改正，可以处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181a1cf04ce01a20ba59f5a6ef3 := inBand 500000 5000000
theorem rule_ff808181a1cf04ce01a20ba59f5a6ef3 (fen : Nat) :
    fine_ff808181a1cf04ce01a20ba59f5a6ef3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20ba59f5a6ef3 499999, fine_ff808181a1cf04ce01a20ba59f5a6ef3 500000, fine_ff808181a1cf04ce01a20ba59f5a6ef3 5000000, fine_ff808181a1cf04ce01a20ba59f5a6ef3 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文
第四十一条　违反本条例第二十八条第一款规定，对畜禽养殖废弃物进行能源化利用，经处理排放的污水超过省规定的水污染物排放标准和本市的重点水污染物排放总量控制指标的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1cf000801a20b96452f1ba2 := inBand 10000000 100000000
theorem rule_ff808181a1cf000801a20b96452f1ba2 (fen : Nat) :
    fine_ff808181a1cf000801a20b96452f1ba2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a1cf000801a20b96452f1ba2 9999999, fine_ff808181a1cf000801a20b96452f1ba2 10000000, fine_ff808181a1cf000801a20b96452f1ba2 100000000, fine_ff808181a1cf000801a20b96452f1ba2 100000001) =
    (false, true, true, false) := by decide

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文
第五十一条　违反本条例第三十条规定，破坏生态公园地质遗迹及其风貌的，由自然资源主管部门责令停止违法行为，采取措施予以补救，并可以处二万元以上五万元以下的罚款；造成损失的，由责任单位和责任人承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181a1cf04ce01a20b9f6e766ebb := inBand 2000000 5000000
theorem rule_ff808181a1cf04ce01a20b9f6e766ebb (fen : Nat) :
    fine_ff808181a1cf04ce01a20b9f6e766ebb fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a20b9f6e766ebb 1999999, fine_ff808181a1cf04ce01a20b9f6e766ebb 2000000, fine_ff808181a1cf04ce01a20b9f6e766ebb 5000000, fine_ff808181a1cf04ce01a20b9f6e766ebb 5000001) =
    (false, true, true, false) := by decide

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文
第三十九条　违反本条例第十八条第二款规定，毁坏或者擅自采伐林木的，由林业主管部门依法予以处罚。
违反本条例第十八条第三款规定，种植速生桉的，由林业主管部门责令限期改正，对个人处五百元以上五千元以下罚款，对单位或者承包经营者处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181a1cf000801a20b8e5a151b28 := inBand 500000 5000000
theorem rule_ff808181a1cf000801a20b8e5a151b28 (fen : Nat) :
    fine_ff808181a1cf000801a20b8e5a151b28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181a1cf000801a20b8e5a151b28 499999, fine_ff808181a1cf000801a20b8e5a151b28 500000, fine_ff808181a1cf000801a20b8e5a151b28 5000000, fine_ff808181a1cf000801a20b8e5a151b28 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
