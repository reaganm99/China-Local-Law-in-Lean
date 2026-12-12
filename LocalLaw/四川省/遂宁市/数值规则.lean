import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文
第二十九条　场内经营者违反本条例第十九条第四项规定，使用不合格的计量器具，造成消费者损失的，由市场监管部门责令赔偿损失，没收计量器具和违法所得，可并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff808181857bca5e01859b31f2d75c66 := inBand 20000 200000
theorem rule_ff808181857bca5e01859b31f2d75c66 (fen : Nat) :
    fine_ff808181857bca5e01859b31f2d75c66 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181857bca5e01859b31f2d75c66 19999, fine_ff808181857bca5e01859b31f2d75c66 20000, fine_ff808181857bca5e01859b31f2d75c66 200000, fine_ff808181857bca5e01859b31f2d75c66 200001) =
    (false, true, true, false) := by decide

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文
第十五条　独立、配建、临时机动车公共停车场在投入使用后二十个工作日内，经营者或者管理者应当到住房和城乡建设部门备案。
备案应当提供下列材料：
（一）经营者或者管理者的基本信息：姓名或者名称、居民身份证号码或者统一社会信用代码、联系方式；
（二）场地合法使用材料；
（三）停车场的基本信息：位置、面积、泊位类型、泊位数量、平面示意图；
（四）独立选址或者建筑物配建建设的机动车停车场，应当提供建设工程验收材料；机械式停车设备应当提供特种设备监督检验合格材料；
（五）车辆停放和服务、安全保障措施、设施维护保养责任等管理制度和突发事件应急预案。
报送资料规范、齐全的，县（市、区）住房和城乡建设部门应当向停车场经营者或者管理者出具备案证明。
备案事项发生变化的，经营者或者管理者应当自变更之日起二十个工作日内向原备案机关进行变更备案。停止停车服务的，经营者或者管理者应当提前二十个工作日告知原备案机关并同步向社会公示，拆除停车场标志标识。
期限余量 · 「自变更之日起二十个工作日内」
-/
def left_ff808181927f0e7b0192b31f8f8a7536 := remaining .workday 20
theorem rule_ff808181927f0e7b0192b31f8f8a7536 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192b31f8f8a7536 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181927f0e7b0192b31f8f8a7536 .workday 19, left_ff808181927f0e7b0192b31f8f8a7536 .workday 20, left_ff808181927f0e7b0192b31f8f8a7536 .workday 21, left_ff808181927f0e7b0192b31f8f8a7536 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文
第三十七条　管理责任人违反本条例第十九条第一项、第四项、第六项规定，未公示不同类别生活垃圾投放时间、地点和方式，或者未建立管理台账并如实记录，或者未及时劝阻不按规定分类投放生活垃圾行为的，由城管执法部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a0427d73be0e9a := inBand 50000 200000
theorem rule_ff8081819ff54a6401a0427d73be0e9a (fen : Nat) :
    fine_ff8081819ff54a6401a0427d73be0e9a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0427d73be0e9a 49999, fine_ff8081819ff54a6401a0427d73be0e9a 50000, fine_ff8081819ff54a6401a0427d73be0e9a 200000, fine_ff8081819ff54a6401a0427d73be0e9a 200001) =
    (false, true, true, false) := by decide

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文
第四十七条　申请电动车登记，应当向公安机关交通管理部门交验车辆，并按照要求提供相关材料。
公安机关交通管理部门自受理之日起二个工作日内办结。核发号牌、行驶证时，应当宣传道路交通安全常识。
公安机关交通管理部门除了收取号牌、行驶证的工本费外，不得收取其他任何费用。
鼓励电动车所有人或者管理人投保第三者责任保险、人身伤害保险和财产损失保险。
期限余量 · 「自受理之日起二个工作日内」
-/
def left_ff8081819ff54ab801a0427dc0735481 := remaining .workday 2
theorem rule_ff8081819ff54ab801a0427dc0735481 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0427dc0735481 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081819ff54ab801a0427dc0735481 .workday 1, left_ff8081819ff54ab801a0427dc0735481 .workday 2, left_ff8081819ff54ab801a0427dc0735481 .workday 3, left_ff8081819ff54ab801a0427dc0735481 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文
第三十七条　互联网租赁自行车在机动车道、绿道、绿地、隔离带、无障碍设施等禁止停放的区域停放，妨碍车辆、行人通行或者妨碍市容的，由城市管理综合行政执法部门责令使用人改正；拒不改正的，处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80808175265dd40175641749e82f1c := inBand 2000 5000
theorem rule_ff80808175265dd40175641749e82f1c (fen : Nat) :
    fine_ff80808175265dd40175641749e82f1c fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80808175265dd40175641749e82f1c 1999, fine_ff80808175265dd40175641749e82f1c 2000, fine_ff80808175265dd40175641749e82f1c 5000, fine_ff80808175265dd40175641749e82f1c 5001) =
    (false, true, true, false) := by decide

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文
第二十九条　违反本条例第二十七条第一项、第三项规定，由城管执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不采取补救措施或者造成严重后果的，按照下列规定处罚，并依法赔偿损失。
（一）危害市政道路中海绵城市设施的，处五百元以上二万元以下罚款；
（二）危害市政园林绿地中海绵城市设施的，处二千元以上五千元以下罚款；
（三）危害市政排水设施中海绵城市设施的，对个人处二万元以上五万元以下罚款，对单位处十万元以上二十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a0427dad5160f5 := inBand 2000000 5000000
theorem rule_ff8081819ff541ea01a0427dad5160f5 (fen : Nat) :
    fine_ff8081819ff541ea01a0427dad5160f5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0427dad5160f5 1999999, fine_ff8081819ff541ea01a0427dad5160f5 2000000, fine_ff8081819ff541ea01a0427dad5160f5 5000000, fine_ff8081819ff541ea01a0427dad5160f5 5000001) =
    (false, true, true, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第十一条　建设单位应当在办理预售许可或者现房销售前，将首次业主大会会议筹备经费交至街道办事处（乡镇人民政府）指定的专用账户，供业主大会筹备组使用。街道办事处（乡镇人民政府）应当自收取筹备经费之日起三个工作日内将收取情况抄送县（市、区）住房城乡建设主管部门。
筹备经费按物业服务区域内每套房屋四十元的标准计算确定，但是最低不得少于二万元，最高不得超过八万元。
期限余量 · 「自收取筹备经费之日起三个工作日内」
-/
def left_ff808181989c88400198a7a022ec064f := remaining .workday 3
theorem rule_ff808181989c88400198a7a022ec064f (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a7a022ec064f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181989c88400198a7a022ec064f .workday 2, left_ff808181989c88400198a7a022ec064f .workday 3, left_ff808181989c88400198a7a022ec064f .workday 4, left_ff808181989c88400198a7a022ec064f .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文
第三十二条　违反本条例第二十一条第四项规定，由交通运输主管部门责令驶离，可以处二万元以上十万元以下的罚款；情节严重的，可以处十万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0427d4f61547a := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a0427d4f61547a (fen : Nat) :
    fine_ff8081819ff54ab801a0427d4f61547a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0427d4f61547a 1999999, fine_ff8081819ff54ab801a0427d4f61547a 2000000, fine_ff8081819ff54ab801a0427d4f61547a 10000000, fine_ff8081819ff54ab801a0427d4f61547a 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
