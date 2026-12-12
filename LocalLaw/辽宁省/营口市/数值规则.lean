import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文
第十三条　市、县（市）区水行政主管部门负责征收水资源费。核定地热水取水量确定水资源费缴纳数额后，向取水单位和个人送达水资源费缴纳通知单，取水单位和个人应当自收到缴纳通知单之日起7日内办理缴纳手续，足额缴纳水资源费。
期限余量 · 「自收到缴纳通知单之日起7日内」
-/
def left_ff80818182ee3ce70182fd391fb92d33 := remaining .day 7
theorem rule_ff80818182ee3ce70182fd391fb92d33 (used : Nat) :
    (∃ r : Int, left_ff80818182ee3ce70182fd391fb92d33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818182ee3ce70182fd391fb92d33 .day 6, left_ff80818182ee3ce70182fd391fb92d33 .day 7, left_ff80818182ee3ce70182fd391fb92d33 .day 8, left_ff80818182ee3ce70182fd391fb92d33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文
第五十六条　违反本条例规定，有下列行为之一的，由城市管理综合行政执法主管部门责令改正，可以处二万元以上十万元以下罚款；情节严重的，城市供水单位可以依照《城市供水条例》的有关规定停止供水；涉嫌犯罪的，依法移送司法机关处理：
（一）擅自将自建供水管网与城市公共供水管网连接的；
（二）产生或者使用有毒有害物质的用户，将其生产用水管网与城市供水管网直接连接的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818a1cb546018a3c45ac077a7d := inBand 2000000 10000000
theorem rule_ff8081818a1cb546018a3c45ac077a7d (fen : Nat) :
    fine_ff8081818a1cb546018a3c45ac077a7d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818a1cb546018a3c45ac077a7d 1999999, fine_ff8081818a1cb546018a3c45ac077a7d 2000000, fine_ff8081818a1cb546018a3c45ac077a7d 10000000, fine_ff8081818a1cb546018a3c45ac077a7d 10000001) =
    (false, true, true, false) := by decide

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文
第二十三条　热用户应当在供热期开始前向供热单位一次性全额交纳当年供热期的热费，双方另有约定的，从其约定。热用户未按时或者未按约定交纳热费的，供热单位可以停止供热。停止供热的，供热单位应当于供热期开始后二十日内采取停供措施，热用户应当承担供热期开始到停供阶段的热费。
期限余量 · 「二十日内」
-/
def left_ff8081818a22132f018a3c4aeb89096f := remaining .day 20
theorem rule_ff8081818a22132f018a3c4aeb89096f (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a3c4aeb89096f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818a22132f018a3c4aeb89096f .day 19, left_ff8081818a22132f018a3c4aeb89096f .day 20, left_ff8081818a22132f018a3c4aeb89096f .day 21, left_ff8081818a22132f018a3c4aeb89096f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文
第三十条　禁止饲养鸡、鸭、鹅、猪、羊、兔、鸽子等禽畜，因教学、科研以及其他特殊需要饲养的除外。
违反前款规定的，责令其限期处理或者予以没收，并可处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081818f19d612018fa59a0a47357a := inBand 10000 100000
theorem rule_ff8081818f19d612018fa59a0a47357a (fen : Nat) :
    fine_ff8081818f19d612018fa59a0a47357a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081818f19d612018fa59a0a47357a 9999, fine_ff8081818f19d612018fa59a0a47357a 10000, fine_ff8081818f19d612018fa59a0a47357a 100000, fine_ff8081818f19d612018fa59a0a47357a 100001) =
    (false, true, true, false) := by decide

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文
第五十六条　违反本条例第三十一条规定，排污单位未采取密闭、围挡、遮盖、清扫、洒水、集中收集、吸附、分解等措施，控制、减少粉尘和气态污染物排放的，由市、县（市）区生态环境主管部门责令改正，处五万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff80808171ba0ccc0171c9b1b2bd0ed4 := inBand 5000000 20000000
theorem rule_ff80808171ba0ccc0171c9b1b2bd0ed4 (fen : Nat) :
    fine_ff80808171ba0ccc0171c9b1b2bd0ed4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff80808171ba0ccc0171c9b1b2bd0ed4 4999999, fine_ff80808171ba0ccc0171c9b1b2bd0ed4 5000000, fine_ff80808171ba0ccc0171c9b1b2bd0ed4 20000000, fine_ff80808171ba0ccc0171c9b1b2bd0ed4 20000001) =
    (false, true, true, false) := by decide

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文
第三十一条　家政服务机构违反本条例第七条规定，未公示服务项目、收费标准和投诉监督电话的，由市场监督管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817e008c43017e2ef6518b799e := inBand 100000 500000
theorem rule_ff8081817e008c43017e2ef6518b799e (fen : Nat) :
    fine_ff8081817e008c43017e2ef6518b799e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817e008c43017e2ef6518b799e 99999, fine_ff8081817e008c43017e2ef6518b799e 100000, fine_ff8081817e008c43017e2ef6518b799e 500000, fine_ff8081817e008c43017e2ef6518b799e 500001) =
    (false, true, true, false) := by decide

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文
第二十二条　违反本条例第十五条第三款规定，危害气象设施的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，并对单位处一万元以上五万元以下罚款，对个人处一百元以上一千元以下罚款；造成损害的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
挤占、干扰依法设立的气象无线电台（站）、频率的，依照无线电管理相关法律法规的规定处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f127601933e1d8b560963 := inBand 1000000 5000000
theorem rule_ff808181927f127601933e1d8b560963 (fen : Nat) :
    fine_ff808181927f127601933e1d8b560963 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f127601933e1d8b560963 999999, fine_ff808181927f127601933e1d8b560963 1000000, fine_ff808181927f127601933e1d8b560963 5000000, fine_ff808181927f127601933e1d8b560963 5000001) =
    (false, true, true, false) := by decide

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文
第十二条　实行重点水污染物排放总量控制制度。市和县（市）区人民政府应当根据省人民政府核定的重点水污染物排放总量控制指标，削减和控制本行政区域的重点水污染物排放总量，确保完成总量控制目标。
县（市）区生态环境主管部门应当按照上级人民政府重点水污染物排放总量控制计划的要求，结合本行政区域实际情况，拟定本行政区域重点水污染物排放总量控制实施方案，报本级人民政府批准后组织实施，并在批准后十五日内报市生态环境主管部门备案。
未达到国家、省、市确定的水环境质量改善目标要求的河流、河段，县（市）区人民政府应依法制定限期达标规划，采取措施按期达标。限期达标规划应当报市人民政府备案，并向社会公开。
期限余量 · 「十五日内」
-/
def left_ff808181983198da01983f8cef515a43 := remaining .day 15
theorem rule_ff808181983198da01983f8cef515a43 (used : Nat) :
    (∃ r : Int, left_ff808181983198da01983f8cef515a43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181983198da01983f8cef515a43 .day 14, left_ff808181983198da01983f8cef515a43 .day 15, left_ff808181983198da01983f8cef515a43 .day 16, left_ff808181983198da01983f8cef515a43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文
第十八条　物业管理委员会自成立之日起三十日内应当将成立情况书面告知物业所在地县（市）区物业行政主管部门。
物业管理委员会应于业主委员会依法成立之日起解散，并于七日内与业主委员会办理相关资料及财物移交手续。
期限余量 · 「自成立之日起三十日内」
-/
def left_ff8081817c26c8b2017c5906adf841bc := remaining .day 30
theorem rule_ff8081817c26c8b2017c5906adf841bc (used : Nat) :
    (∃ r : Int, left_ff8081817c26c8b2017c5906adf841bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817c26c8b2017c5906adf841bc .day 29, left_ff8081817c26c8b2017c5906adf841bc .day 30, left_ff8081817c26c8b2017c5906adf841bc .day 31, left_ff8081817c26c8b2017c5906adf841bc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文
第三十八条　违反本条例第二十四条第一款规定，擅自迁移、拆除辽河老街历史文化街区保护范围内的不可移动文物的，由文物主管部门责令改正，造成严重后果的，处50万元罚款。
违反本条例第二十四条第二款规定，擅自拆除不可移动文物、历史建筑以外的建筑物、构筑物或者其他设施的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处5万元以上10万元以下的罚款，对个人并处1万元以上5万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff80808176d83e4a0176dfca60250baa := inBand 1000000 5000000
theorem rule_ff80808176d83e4a0176dfca60250baa (fen : Nat) :
    fine_ff80808176d83e4a0176dfca60250baa fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808176d83e4a0176dfca60250baa 999999, fine_ff80808176d83e4a0176dfca60250baa 1000000, fine_ff80808176d83e4a0176dfca60250baa 5000000, fine_ff80808176d83e4a0176dfca60250baa 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
