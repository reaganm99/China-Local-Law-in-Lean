import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文
第十四条　在市人民政府规定的街道的临街建筑物外立面应当保持整洁、完好，屋顶、阳台、平台、外走廊及窗外不得堆放、吊挂影响市容的物品。
违反前款规定，在建筑物屋顶、阳台、平台、外走廊及窗外堆放、吊挂影响市容物品的，责令改正或者限期清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a0478d4b1a3875 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a0478d4b1a3875 (fen : Nat) :
    fine_ff8081819ff54a6401a0478d4b1a3875 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a0478d4b1a3875 4999, fine_ff8081819ff54a6401a0478d4b1a3875 5000, fine_ff8081819ff54a6401a0478d4b1a3875 20000, fine_ff8081819ff54a6401a0478d4b1a3875 20001) =
    (false, true, true, false) := by decide

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文
第二十八条　场内经营者违反本条例第二十二条第五项规定，违规占道经营的，由城市管理行政执法部门予以警告、责令改正；拒不改正的，可以对个人处五十元以上二百元以下罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80818191d616940191df012c261d0f := inBand 5000 20000
theorem rule_ff80818191d616940191df012c261d0f (fen : Nat) :
    fine_ff80818191d616940191df012c261d0f fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80818191d616940191df012c261d0f 4999, fine_ff80818191d616940191df012c261d0f 5000, fine_ff80818191d616940191df012c261d0f 20000, fine_ff80818191d616940191df012c261d0f 20001) =
    (false, true, true, false) := by decide

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文
第三十二条　违反本条例第十九条第一款规定的，由城市管理行政执法部门责令改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a0478d269c7958 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a0478d269c7958 (fen : Nat) :
    fine_ff8081819ff54ab801a0478d269c7958 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0478d269c7958 499999, fine_ff8081819ff54ab801a0478d269c7958 500000, fine_ff8081819ff54ab801a0478d269c7958 2000000, fine_ff8081819ff54ab801a0478d269c7958 2000001) =
    (false, true, true, false) := by decide

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文
第二十九条　违反本条例第十九条规定，破坏机动车停车设施的，责令恢复原状或者赔偿损失，处二百元以上五百元以下罚款；在机动车停车设施内设置障碍妨碍他人停车的，责令限期改正，按每个停车位二百元处罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808081752b7d430175643fae9a33d2 := inBand 20000 50000
theorem rule_ff808081752b7d430175643fae9a33d2 (fen : Nat) :
    fine_ff808081752b7d430175643fae9a33d2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808081752b7d430175643fae9a33d2 19999, fine_ff808081752b7d430175643fae9a33d2 20000, fine_ff808081752b7d430175643fae9a33d2 50000, fine_ff808081752b7d430175643fae9a33d2 50001) =
    (false, true, true, false) := by decide

/- 《资阳市安岳石刻保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d
原文
第二十八条　违反本条例第十六条、第十七条规定，在安岳石刻建设控制地带或者保护范围内有下列行为的，按照下列规定予以处罚：
（一）在安岳石刻建设控制地带内擅自开山、采矿、采石、挖沙、取土的，由国土资源主管部门依法给予处罚；造成安岳石刻历史风貌破坏的，由文物主管部门责令停止违法行为，没收违法所得，处五万元以上五十万元以下罚款。在安岳石刻保护范围内实施上述行为的，由文物主管部门责令停止违法行为，没收违法所得，处两千元以上一万元以下罚款；造成严重后果的，处五万元以上五十万元以下罚款。
（二）在安岳石刻建设控制地带或者保护范围内违法排放废气、废水、废渣等污染物或者倾倒、堆放、焚烧垃圾的，由环境保护、环境卫生主管部门依法给予处罚。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167ee8ca2ef4b6d := inBand 200000 1000000
theorem rule_2c90e5ba65c68cf70167ee8ca2ef4b6d (fen : Nat) :
    fine_2c90e5ba65c68cf70167ee8ca2ef4b6d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167ee8ca2ef4b6d 199999, fine_2c90e5ba65c68cf70167ee8ca2ef4b6d 200000, fine_2c90e5ba65c68cf70167ee8ca2ef4b6d 1000000, fine_2c90e5ba65c68cf70167ee8ca2ef4b6d 1000001) =
    (false, true, true, false) := by decide

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文
第二十一条　业主大会、业主委员会应当依法履行职责，不得作出与物业管理无关的决定，不得从事与物业管理无关的活动。
业主大会、业主委员会作出的决定违反法律法规的，物业所在地的街道办事处（乡镇人民政府）或者住房和城乡建设主管部门自收到投诉或者发现之日起三十日内，应当责令限期改正或者撤销，并通告全体业主。
期限余量 · 「自收到投诉或者发现之日起三十日内」
-/
def left_ff808181844230ec01855cc8662a66fd := remaining .day 30
theorem rule_ff808181844230ec01855cc8662a66fd (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01855cc8662a66fd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181844230ec01855cc8662a66fd .day 29, left_ff808181844230ec01855cc8662a66fd .day 30, left_ff808181844230ec01855cc8662a66fd .day 31, left_ff808181844230ec01855cc8662a66fd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
