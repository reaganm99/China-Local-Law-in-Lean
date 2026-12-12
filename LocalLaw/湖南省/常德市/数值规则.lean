import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《常德市住宅小区电动车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef3ca444afc
原文
第四条　物业服务企业未对住宅小区内不当充电行为进行劝阻和制止，或者未及时履行报告义务的，由消防救援机构予以警告，责令立即改正；拒不改正的，并处一千元以上五千元以下罚款。
单位和个人违反本规定为电动车充电的，由消防救援机构予以警告，责令立即改正；拒不改正的，没收充电设备；情节严重的，对经营性单位并处二千元以上一万元以下罚款，对非经营性单位并处五百元以上一千元以下罚款，对个人并处一百元以上五百元以下罚款。
消防救援机构可以将本规定中的行政处罚权委托有关乡镇人民政府、街道办事处实施。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181831d241801833ef3ca444afc := inBand 100000 500000
theorem rule_ff808181831d241801833ef3ca444afc (fen : Nat) :
    fine_ff808181831d241801833ef3ca444afc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181831d241801833ef3ca444afc 99999, fine_ff808181831d241801833ef3ca444afc 100000, fine_ff808181831d241801833ef3ca444afc 500000, fine_ff808181831d241801833ef3ca444afc 500001) =
    (false, true, true, false) := by decide

/- 《常德市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa2996a3904
原文
第十五条　单位和个人发现流浪犬只，可以将其送交犬只收容救助机构或者向所在地乡镇人民政府、街道办事处报告。
犬只收容救助机构对收容的犬只，自接受之日起十五日内能查明养犬人的，应当立即通知养犬人认领，养犬人应当承担犬只收容期间所产生的相关费用；无法查明或者逾期无人认领的，视为弃养犬只；收容的犬只，可以由符合条件的养犬人领养。
期限余量 · 「自接受之日起十五日内」
-/
def left_ff8081817e00906b017e0fa2996a3904 := remaining .day 15
theorem rule_ff8081817e00906b017e0fa2996a3904 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e0fa2996a3904 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817e00906b017e0fa2996a3904 .day 14, left_ff8081817e00906b017e0fa2996a3904 .day 15, left_ff8081817e00906b017e0fa2996a3904 .day 16, left_ff8081817e00906b017e0fa2996a3904 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文
第十八条　乡镇人民政府应当自收到申请之日起五个工作日内组织审核和现场踏勘。通过全面审查，对符合批准条件的，应当向申请人核发农村宅基地批准书和乡村建设规划许可证；对不符合批准条件的，应当出具不予批准决定书并说明理由。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff80808176f4de080176f95fb1990382 := remaining .workday 5
theorem rule_ff80808176f4de080176f95fb1990382 (used : Nat) :
    (∃ r : Int, left_ff80808176f4de080176f95fb1990382 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808176f4de080176f95fb1990382 .workday 4, left_ff80808176f4de080176f95fb1990382 .workday 5, left_ff80808176f4de080176f95fb1990382 .workday 6, left_ff80808176f4de080176f95fb1990382 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文
第三十条　施工单位违反本条例第十四条规定，未及时清除施工便道、施工围堰以及其他施工设施和废弃物的，由城市管理部门责令限期改正，可以处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0610792580516 := inBand 2000000 5000000
theorem rule_ff8081819ff541ea01a0610792580516 (fen : Nat) :
    fine_ff8081819ff541ea01a0610792580516 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0610792580516 1999999, fine_ff8081819ff541ea01a0610792580516 2000000, fine_ff8081819ff541ea01a0610792580516 5000000, fine_ff8081819ff541ea01a0610792580516 5000001) =
    (false, true, true, false) := by decide

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
原文
第八条　实行非道路移动机械登记制度。非道路移动机械所有人或者使用人应当在三十日内到生态环境部门申请编码登记。
使用非道路移动机械不得超过标准向大气排放污染物，不得排放明显可见的黑烟。
市、县（市、区）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
期限余量 · 「三十日内」
-/
def left_ff8081819ff54a6401a0610709ce45f0 := remaining .day 30
theorem rule_ff8081819ff54a6401a0610709ce45f0 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0610709ce45f0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a0610709ce45f0 .day 29, left_ff8081819ff54a6401a0610709ce45f0 .day 30, left_ff8081819ff54a6401a0610709ce45f0 .day 31, left_ff8081819ff54a6401a0610709ce45f0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文
第二十一条　违反本条例第十三条规定，使用共享单车、共享汽车等公共租赁交通工具，未按规定停放的，由城市管理和综合执法部门责令改正，可以处二十元罚款。共享单车、共享汽车等公共租赁交通工具经营者未按规定检测、维护和清理车辆的，由城市管理和综合执法部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817e008c43017e0f9db85c397f := inBand 200000 1000000
theorem rule_ff8081817e008c43017e0f9db85c397f (fen : Nat) :
    fine_ff8081817e008c43017e0f9db85c397f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817e008c43017e0f9db85c397f 199999, fine_ff8081817e008c43017e0f9db85c397f 200000, fine_ff8081817e008c43017e0f9db85c397f 1000000, fine_ff8081817e008c43017e0f9db85c397f 1000001) =
    (false, true, true, false) := by decide

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文
第三十一条　违反本条例第十九条第三款规定，餐饮经营者、餐饮配送服务提供者或者旅馆经营单位主动向消费者提供一次性筷子、叉子、勺子、洗漱用品的，由市场监督管理部门责令改正，给予警告；情节严重的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181831d241801833ef715ee50ce := inBand 100000 1000000
theorem rule_ff808181831d241801833ef715ee50ce (fen : Nat) :
    fine_ff808181831d241801833ef715ee50ce fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181831d241801833ef715ee50ce 99999, fine_ff808181831d241801833ef715ee50ce 100000, fine_ff808181831d241801833ef715ee50ce 1000000, fine_ff808181831d241801833ef715ee50ce 1000001) =
    (false, true, true, false) := by decide

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文
第十一条　在饮用水水源一级保护区有以下行为的，按照下列规定处理：
（一）停泊与保护水源无关的船舶的，由生态环境部门或者乡镇人民政府、街道办事处责令立即驶离，可以处二万元以上五万元以下的罚款。
（二）组织进行旅游、垂钓的，由生态环境部门或者乡镇人民政府、街道办事处责令停止违法行为，处二万元以上十万元以下的罚款。个人游泳、垂钓的，由生态环境部门或者乡镇人民政府、街道办事处责令停止违法行为，可以处五百元以下的罚款。
（三）清洗车辆、洗涤衣物的，由乡镇人民政府、街道办事处责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181869cd8610187031c7ea425ee := inBand 2000000 5000000
theorem rule_ff808181869cd8610187031c7ea425ee (fen : Nat) :
    fine_ff808181869cd8610187031c7ea425ee fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181869cd8610187031c7ea425ee 1999999, fine_ff808181869cd8610187031c7ea425ee 2000000, fine_ff808181869cd8610187031c7ea425ee 5000000, fine_ff808181869cd8610187031c7ea425ee 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
