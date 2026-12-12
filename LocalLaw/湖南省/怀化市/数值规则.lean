import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文
第二十三条　违反本条例第十三条第一项至第四项规定的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，对单位并处十万元以上五十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十三条第五项规定的，由住房和城乡建设主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处二百元以下罚款；情节严重的，处二百元以上一千元以下的罚款。
乡（镇）按照有关法律规定开展相对集中行政处罚权工作的，由乡（镇）人民政府行使本条例规定的行政处罚权。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808172b5f6e30172bfdc4c2d0566 := inBand 1000000 5000000
theorem rule_ff80808172b5f6e30172bfdc4c2d0566 (fen : Nat) :
    fine_ff80808172b5f6e30172bfdc4c2d0566 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808172b5f6e30172bfdc4c2d0566 999999, fine_ff80808172b5f6e30172bfdc4c2d0566 1000000, fine_ff80808172b5f6e30172bfdc4c2d0566 5000000, fine_ff80808172b5f6e30172bfdc4c2d0566 5000001) =
    (false, true, true, false) := by decide

/- 《怀化市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921
原文
第七条　利用业主的共有部分产生的收入，管理人应当在银行开立专用账户进行管理，并自开立之日起十日内向住房和城乡建设主管部门备案，任何单位和个人不得挪用、侵占。
利用业主的共有部分产生的收入,建设单位、物业服务企业可以扣除不高于百分之二十的管理成本，但是业主的共同决定另有规定的除外。
利用业主的共有部分产生的收入和使用情况应当接受业主监督。管理人应当于每年三月底前在物业服务区域显著位置和物业服务信息平台，公示上一年度共有收入及使用情况，公示期不少于三十日。
期限余量 · 「自开立之日起十日内」
-/
def left_ff8081817e9b1ec8017f01a378d81921 := remaining .day 10
theorem rule_ff8081817e9b1ec8017f01a378d81921 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b1ec8017f01a378d81921 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817e9b1ec8017f01a378d81921 .day 9, left_ff8081817e9b1ec8017f01a378d81921 .day 10, left_ff8081817e9b1ec8017f01a378d81921 .day 11, left_ff8081817e9b1ec8017f01a378d81921 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文
第三十一条　违反本条例第二十三条规定，驾驶车辆擅自进入城市公园，或者未按照公园管理单位的规定行驶、停放的，由城市管理主管部门给予警告，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80818191d616940191ee90e1b556c7 := inBand 5000 20000
theorem rule_ff80818191d616940191ee90e1b556c7 (fen : Nat) :
    fine_ff80818191d616940191ee90e1b556c7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80818191d616940191ee90e1b556c7 4999, fine_ff80818191d616940191ee90e1b556c7 5000, fine_ff80818191d616940191ee90e1b556c7 20000, fine_ff80818191d616940191ee90e1b556c7 20001) =
    (false, true, true, false) := by decide

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文
第四十二条　违反本条例第二十五条规定，燃放人不即时清理残屑的，责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff541ea01a0b207feb34ec3 := inBand 10000 50000
theorem rule_ff8081819ff541ea01a0b207feb34ec3 (fen : Nat) :
    fine_ff8081819ff541ea01a0b207feb34ec3 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a0b207feb34ec3 9999, fine_ff8081819ff541ea01a0b207feb34ec3 10000, fine_ff8081819ff541ea01a0b207feb34ec3 50000, fine_ff8081819ff541ea01a0b207feb34ec3 50001) =
    (false, true, true, false) := by decide

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文
第二十八条　违反本条例第十三条扬尘污染防治规定的，由城市管理主管部门责令改正，处二千元以上一万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0b20a03e3379b := inBand 200000 1000000
theorem rule_ff8081819ff54a6401a0b20a03e3379b (fen : Nat) :
    fine_ff8081819ff54a6401a0b20a03e3379b fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0b20a03e3379b 199999, fine_ff8081819ff54a6401a0b20a03e3379b 200000, fine_ff8081819ff54a6401a0b20a03e3379b 1000000, fine_ff8081819ff54a6401a0b20a03e3379b 1000001) =
    (false, true, true, false) := by decide

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文
第三十一条　违反本条例第二十二条第三款规定，停车设施经营者或者管理者未按规定配建停车诱导设施并接入智慧停车公共服务信息系统的，由公安机关交通管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081817d283644017d30d260a615e6 := inBand 200000 1000000
theorem rule_ff8081817d283644017d30d260a615e6 (fen : Nat) :
    fine_ff8081817d283644017d30d260a615e6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817d283644017d30d260a615e6 199999, fine_ff8081817d283644017d30d260a615e6 200000, fine_ff8081817d283644017d30d260a615e6 1000000, fine_ff8081817d283644017d30d260a615e6 1000001) =
    (false, true, true, false) := by decide

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文
第十条　村庄规划应当经乡（镇）人民代表大会审查，报上一级人民政府审批。乡（镇）人民政府应当自村庄规划批准后二十日内，采用"规划图表+管制规则"等形式，将规划主要内容与村民建房审批服务流程一并在村委会村务公开栏和村民聚居点长期公布。
经批准的村庄规划，应当严格执行。确需修改的，依照制定程序组织修改，报原审批机关批准。
期限余量 · 「二十日内」
-/
def left_ff80808175265dd40176a7724d3f25bb := remaining .day 20
theorem rule_ff80808175265dd40176a7724d3f25bb (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176a7724d3f25bb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80808175265dd40176a7724d3f25bb .day 19, left_ff80808175265dd40176a7724d3f25bb .day 20, left_ff80808175265dd40176a7724d3f25bb .day 21, left_ff80808175265dd40176a7724d3f25bb .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文
第十五条　违反本规定第七条第四款规定，拒不按规定开展柑橘木虱防治，清除柑橘黄龙病病苗或者病树的，由市、县（市、区）人民政府农业农村主管部门责令限期进行防治或者清除，处二千元以上一万元以下罚款。
乡镇人民政府、街道办事处应当督促限期清除病苗或者病树；逾期未清除的，应当采取应急处置措施进行清除。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819c230ed9019c417c529b34c9 := inBand 200000 1000000
theorem rule_ff8081819c230ed9019c417c529b34c9 (fen : Nat) :
    fine_ff8081819c230ed9019c417c529b34c9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819c230ed9019c417c529b34c9 199999, fine_ff8081819c230ed9019c417c529b34c9 200000, fine_ff8081819c230ed9019c417c529b34c9 1000000, fine_ff8081819c230ed9019c417c529b34c9 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
