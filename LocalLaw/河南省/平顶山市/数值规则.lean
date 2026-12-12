import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文
第九条　传统村落所在地乡镇人民政府应当自传统村落名录公布之日起一年内，组织编制完成传统村落保护发展规划，报县（市）人民政府审批。
编制保护发展规划应当经村民会议或者村民代表会议讨论同意，由乡镇人民政府进行公示，公示期不少于三十日。
保护发展规划报送审批前，应当按照有关规定报相关部门组织技术审查。
保护发展规划经批准后，传统村落所在地县（市）人民政府应当自批准之日起十日内向社会公布。
期限余量 · 「自批准之日起十日内」
-/
def left_ff8081818d0c93b6018d169fa0e63c03 := remaining .day 10
theorem rule_ff8081818d0c93b6018d169fa0e63c03 (used : Nat) :
    (∃ r : Int, left_ff8081818d0c93b6018d169fa0e63c03 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d0c93b6018d169fa0e63c03 .day 9, left_ff8081818d0c93b6018d169fa0e63c03 .day 10, left_ff8081818d0c93b6018d169fa0e63c03 .day 11, left_ff8081818d0c93b6018d169fa0e63c03 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文
第四十条　违反本条例第二十一条规定，由处理机关责令改正；未按照要求改正的，没收违法所得，可以并处一万元以上五万元以下罚款，并可以对施工单位法定代表人、项目负责人处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819b697249019bb12e2008451f := inBand 1000000 3000000
theorem rule_ff8081819b697249019bb12e2008451f (fen : Nat) :
    fine_ff8081819b697249019bb12e2008451f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819b697249019bb12e2008451f 999999, fine_ff8081819b697249019bb12e2008451f 1000000, fine_ff8081819b697249019bb12e2008451f 3000000, fine_ff8081819b697249019bb12e2008451f 3000001) =
    (false, true, true, false) := by decide

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文
第十五条　社会投资建设的经营性停车场，由投资人自主确定经营管理者。
经营性停车场经营管理者应当自取得营业执照之日起十五日内向市城市管理部门备案。备案内容发生变更的，经营管理者应当自变更之日起三十日内向原备案机关变更备案。经营性停车场终止营业的，经营管理者应当告知原备案机关。
本条例施行前已经投入使用的经营性停车场，经营管理者应当在本条例施行之日起三十日内向市城市管理部门备案。
期限余量 · 「自取得营业执照之日起十五日内」
-/
def left_ff8081819a7c97b2019a80699bf20b5f := remaining .day 15
theorem rule_ff8081819a7c97b2019a80699bf20b5f (used : Nat) :
    (∃ r : Int, left_ff8081819a7c97b2019a80699bf20b5f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819a7c97b2019a80699bf20b5f .day 14, left_ff8081819a7c97b2019a80699bf20b5f .day 15, left_ff8081819a7c97b2019a80699bf20b5f .day 16, left_ff8081819a7c97b2019a80699bf20b5f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文
第三十四条　交通运输主管部门和城市公共汽车客运经营者应当分别建立举报投诉制度，向社会公布举报投诉电话。对举报投诉事项，应当自接到举报投诉之日起七个工作日内调查处理完毕，并将调查处理结果及时反馈举报人、投诉人。
期限余量 · 「自接到举报投诉之日起七个工作日内」
-/
def left_ff808081752b7d43017670e94d900544 := remaining .workday 7
theorem rule_ff808081752b7d43017670e94d900544 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017670e94d900544 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081752b7d43017670e94d900544 .workday 6, left_ff808081752b7d43017670e94d900544 .workday 7, left_ff808081752b7d43017670e94d900544 .workday 8, left_ff808081752b7d43017670e94d900544 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文
第四十六条　违反第十七条规定的，责令立即改正；拒不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a06bef5cec187d := inBand 100000 500000
theorem rule_ff8081819ff54a6401a06bef5cec187d (fen : Nat) :
    fine_ff8081819ff54a6401a06bef5cec187d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a06bef5cec187d 99999, fine_ff8081819ff54a6401a06bef5cec187d 100000, fine_ff8081819ff54a6401a06bef5cec187d 500000, fine_ff8081819ff54a6401a06bef5cec187d 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文
第四十一条　违反本条例第十九条第二款、第二十七条第四款、第三十一条第三款规定，未按照规定进行公示的，责令限期改正；逾期不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54ab801a06bf266ef3baf := inBand 200000 1000000
theorem rule_ff8081819ff54ab801a06bf266ef3baf (fen : Nat) :
    fine_ff8081819ff54ab801a06bf266ef3baf fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06bf266ef3baf 199999, fine_ff8081819ff54ab801a06bf266ef3baf 200000, fine_ff8081819ff54ab801a06bf266ef3baf 1000000, fine_ff8081819ff54ab801a06bf266ef3baf 1000001) =
    (false, true, true, false) := by decide

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文
第三十一条　违反本条例第二十五条第一款规定的，由住房城乡建设部门责令限期改正，逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818ba41cb4018bb19417844b9c := inBand 100000 500000
theorem rule_ff8081818ba41cb4018bb19417844b9c (fen : Nat) :
    fine_ff8081818ba41cb4018bb19417844b9c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818ba41cb4018bb19417844b9c 99999, fine_ff8081818ba41cb4018bb19417844b9c 100000, fine_ff8081818ba41cb4018bb19417844b9c 500000, fine_ff8081818ba41cb4018bb19417844b9c 500001) =
    (false, true, true, false) := by decide

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文
第二十三条　违反本条例第二十条第一款规定，拒不执行停止土石方作业、建筑物、构筑物拆除施工等应对措施的，由住房城乡建设、城市管理、交通运输、水利等负有扬尘污染防治监督管理职责的部门处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a06b89881f465e := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a06b89881f465e (fen : Nat) :
    fine_ff8081819ff541ea01a06b89881f465e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b89881f465e 999999, fine_ff8081819ff541ea01a06b89881f465e 1000000, fine_ff8081819ff541ea01a06b89881f465e 10000000, fine_ff8081819ff541ea01a06b89881f465e 10000001) =
    (false, true, true, false) := by decide

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文
第三十四条　违反本条例第十六条第三款规定，破坏汝瓷文化保护标志的，由公安机关或者文化和旅游主管部门责令恢复原状或者采取其他补救措施，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808181844230ec0184d2351b322711 := inBand 20000 50000
theorem rule_ff808181844230ec0184d2351b322711 (fen : Nat) :
    fine_ff808181844230ec0184d2351b322711 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181844230ec0184d2351b322711 19999, fine_ff808181844230ec0184d2351b322711 20000, fine_ff808181844230ec0184d2351b322711 50000, fine_ff808181844230ec0184d2351b322711 50001) =
    (false, true, true, false) := by decide

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文
第四十一条　违反本条例第三十二条规定的，由水行政主管部门责令限期改正；拒不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06be8661f1836 := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a06be8661f1836 (fen : Nat) :
    fine_ff8081819ff54a6401a06be8661f1836 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06be8661f1836 2999999, fine_ff8081819ff54a6401a06be8661f1836 3000000, fine_ff8081819ff54a6401a06be8661f1836 10000000, fine_ff8081819ff54a6401a06be8661f1836 10000001) =
    (false, true, true, false) := by decide

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文
第三十二条　违反本条例第十九条规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由水行政主管部门责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a06bec9e1249c1 := inBand 5000000 10000000
theorem rule_ff8081819ff541ea01a06bec9e1249c1 (fen : Nat) :
    fine_ff8081819ff541ea01a06bec9e1249c1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06bec9e1249c1 4999999, fine_ff8081819ff541ea01a06bec9e1249c1 5000000, fine_ff8081819ff541ea01a06bec9e1249c1 10000000, fine_ff8081819ff541ea01a06bec9e1249c1 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
