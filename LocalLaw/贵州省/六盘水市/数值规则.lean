import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文
第二十条　违反本条例第十一条第一款规定的，由县级以上人民政府林业主管部门按照下列规定予以处罚，造成损失的，依法承担民事责任：
（一）违反第一项规定的，给予警告，责令停止违法行为；情节严重的，并处以一百元以上五百元以下罚款。
（二）违反第二项规定在景区内采摘杜鹃花的，给予警告，责令停止违法行为；情节严重的，并处以每朵五十元罚款。擅自砍伐、移植杜鹃树木的，责令停止违法行为，有违法所得的，没收违法所得，并处以一万元以上五万元以下罚款；情节严重的，并处以五万元以上十万元以下罚款。
（三）违反第三项规定擅自采集泥炭藓、金发藓或者揭取草皮的，处以五百元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款。开采泥炭、腐殖土的，没收违法所得，并按照采挖泥炭、腐殖土体积，处以每立方米二千元以上一万元以下罚款。
（四）违反第六项规定的，给予警告，责令停止违法行为；情节严重或者造成严重后果的，并处以一千元以上一万元以下罚款。
（五）违反第九项规定的，给予警告，不听劝阻的，处以一百元以上五百元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b0192c29f6f6c3f96 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b0192c29f6f6c3f96 (fen : Nat) :
    fine_ff808181927f0e7b0192c29f6f6c3f96 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b0192c29f6f6c3f96 999999, fine_ff808181927f0e7b0192c29f6f6c3f96 1000000, fine_ff808181927f0e7b0192c29f6f6c3f96 5000000, fine_ff808181927f0e7b0192c29f6f6c3f96 5000001) =
    (false, true, true, false) := by decide

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文
第二十二条　违反本条例第十九条规定的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状，可处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a06611698d149d := inBand 10000 100000
theorem rule_ff8081819ff54ab801a06611698d149d (fen : Nat) :
    fine_ff8081819ff54ab801a06611698d149d fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a06611698d149d 9999, fine_ff8081819ff54ab801a06611698d149d 10000, fine_ff8081819ff54ab801a06611698d149d 100000, fine_ff8081819ff54ab801a06611698d149d 100001) =
    (false, true, true, false) := by decide

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文
第三十一条　管廊建设单位违反本条例第二十一条第一款规定，未按规定移交管廊或者相关工程档案的，由建设行政主管部门责令限期改正，可以处以警告或者1万元以上5万元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081818def544c018e315d4b676ba7 := inBand 1000000 5000000
theorem rule_ff8081818def544c018e315d4b676ba7 (fen : Nat) :
    fine_ff8081818def544c018e315d4b676ba7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818def544c018e315d4b676ba7 999999, fine_ff8081818def544c018e315d4b676ba7 1000000, fine_ff8081818def544c018e315d4b676ba7 5000000, fine_ff8081818def544c018e315d4b676ba7 5000001) =
    (false, true, true, false) := by decide

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文
第二十条　违反本条例第十五条第四项规定擅自移动、损毁城市山体保护标识的，由县级人民政府城市综合执法部门责令改正，可处一百元以上五千元以下的罚款。
违反本条例规定的其他行为，法律、法规有处罚规定的，从其规定。
罚款区间 · 「一百元以上五千元以下的罚款」
-/
def fine_ff8081819ff54a6401a066147eac6d72 := inBand 10000 500000
theorem rule_ff8081819ff54a6401a066147eac6d72 (fen : Nat) :
    fine_ff8081819ff54a6401a066147eac6d72 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a066147eac6d72 9999, fine_ff8081819ff54a6401a066147eac6d72 10000, fine_ff8081819ff54a6401a066147eac6d72 500000, fine_ff8081819ff54a6401a066147eac6d72 500001) =
    (false, true, true, false) := by decide

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文
第四十二条　违反本条例第三十二条规定，将已分类投放的生活垃圾混合收集或者混合运输的，由县级以上人民政府环境卫生主管部门责令限期改正，可处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06612ff3d14bc := inBand 500000 3000000
theorem rule_ff8081819ff54ab801a06612ff3d14bc (fen : Nat) :
    fine_ff8081819ff54ab801a06612ff3d14bc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06612ff3d14bc 499999, fine_ff8081819ff54ab801a06612ff3d14bc 500000, fine_ff8081819ff54ab801a06612ff3d14bc 3000000, fine_ff8081819ff54ab801a06612ff3d14bc 3000001) =
    (false, true, true, false) := by decide

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文
第二十六条　违反本条例第二十条规定，未进行编码登记或者未按照规定悬挂号牌的非道路移动机械的，由生态环境主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54a6401a06613adbe6d67 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a06613adbe6d67 (fen : Nat) :
    fine_ff8081819ff54a6401a06613adbe6d67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a06613adbe6d67 49999, fine_ff8081819ff54a6401a06613adbe6d67 50000, fine_ff8081819ff54a6401a06613adbe6d67 200000, fine_ff8081819ff54a6401a06613adbe6d67 200001) =
    (false, true, true, false) := by decide

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文
第十五条　建设单位或者个人不得擅自变更乡村建设规划许可的内容。确需变更的，应当向原审批发证机关提出书面申请。原审批发证机关应当自受理申请之日起15个工作日内，对变更的内容进行审查。对拟同意的，应当出具书面意见并办理变更手续；对不同意的，应当书面说明理由。
期限余量 · 「自受理申请之日起15个工作日内」
-/
def left_ff80818190734f1d01908089b60e7093 := remaining .workday 15
theorem rule_ff80818190734f1d01908089b60e7093 (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d01908089b60e7093 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818190734f1d01908089b60e7093 .workday 14, left_ff80818190734f1d01908089b60e7093 .workday 15, left_ff80818190734f1d01908089b60e7093 .workday 16, left_ff80818190734f1d01908089b60e7093 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文
第四十条　违反本条例第三十六条规定的，由县级以上人民政府城市管理行政主管部门责令限期整改，逾期不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff541ea01a06610b31823e5 := inBand 5000 20000
theorem rule_ff8081819ff541ea01a06610b31823e5 (fen : Nat) :
    fine_ff8081819ff541ea01a06610b31823e5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a06610b31823e5 4999, fine_ff8081819ff541ea01a06610b31823e5 5000, fine_ff8081819ff541ea01a06610b31823e5 20000, fine_ff8081819ff541ea01a06610b31823e5 20001) =
    (false, true, true, false) := by decide

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文
第三十四条　违反本条例第二十一条第一款规定，未经公安机关批准，装载危险化学品、有毒有害物质、油类的交通工具进入集中式饮用水水源保护区的，由公安机关责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0661211fc6d50 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a0661211fc6d50 (fen : Nat) :
    fine_ff8081819ff54a6401a0661211fc6d50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0661211fc6d50 4999999, fine_ff8081819ff54a6401a0661211fc6d50 5000000, fine_ff8081819ff54a6401a0661211fc6d50 10000000, fine_ff8081819ff54a6401a0661211fc6d50 10000001) =
    (false, true, true, false) := by decide

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文
第二十六条　违反本条例第十九条第一项规定擅自采挖、损毁多星韭的，由县级以上人民政府林业行政主管部门予以警告，责令停止违法行为，有违法所得的，没收违法所得；情节严重的，处每株十元以上一百元以下的罚款；擅自移植、运输多星韭，有违法所得的，没收违法所得，并处每株五十元以上五百元以下的罚款。
违反第十九条第四项规定的，由县级以上人民政府自然资源行政主管部门没收所采挖、销售、购买的石景和违法所得，并处五万元以上十五万元以下的罚款。
违反本条例第十九条第六项规定的，由县级以上人民政府林业行政主管部门责令停止违法行为、恢复原状或者采取补救措施，可处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a0661538062426 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a0661538062426 (fen : Nat) :
    fine_ff8081819ff541ea01a0661538062426 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a0661538062426 99999, fine_ff8081819ff541ea01a0661538062426 100000, fine_ff8081819ff541ea01a0661538062426 500000, fine_ff8081819ff541ea01a0661538062426 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
