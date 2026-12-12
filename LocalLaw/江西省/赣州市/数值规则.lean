import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文
第十一条　已公布为文物保护单位的赣南客家围屋直接纳入第一类赣南客家围屋保护名录，无须申报。
申报第二类、第三类赣南客家围屋保护名录的，由所在地县级人民政府提出申请，经市人民政府文物主管部门组织赣南客家围屋保护专家委员会提出评估意见后，报市人民政府批准。赣南客家围屋保护名录批准后，市人民政府应当自批准之日起二十日内向社会公布。
县级人民政府申报第二类、第三类赣南客家围屋保护名录前，应当组织县级人民政府文物主管部门和专家进行论证，并征求乡（镇）人民政府、街道办事处、村（居）民委员会以及赣南客家围屋所有人、使用人的意见。
赣南客家围屋评估指标体系，由市人民政府文物主管部门制定。
期限余量 · 「自批准之日起二十日内」
-/
def left_ff808181a1cf04ce01a1ec60db2f6f3c := remaining .day 20
theorem rule_ff808181a1cf04ce01a1ec60db2f6f3c (used : Nat) :
    (∃ r : Int, left_ff808181a1cf04ce01a1ec60db2f6f3c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181a1cf04ce01a1ec60db2f6f3c .day 19, left_ff808181a1cf04ce01a1ec60db2f6f3c .day 20, left_ff808181a1cf04ce01a1ec60db2f6f3c .day 21, left_ff808181a1cf04ce01a1ec60db2f6f3c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文
第三十八条　违反本条例第二十一条第一款规定，未及时对种植范围内的柑橘木虱开展防治，引起柑橘黄龙病疫情扩散，给他人造成损害的，由县级人民政府农业农村主管部门责令限期除治、赔偿损失，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818c0fb653018c13c573ad0bfb := inBand 50000 200000
theorem rule_ff8081818c0fb653018c13c573ad0bfb (fen : Nat) :
    fine_ff8081818c0fb653018c13c573ad0bfb fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818c0fb653018c13c573ad0bfb 49999, fine_ff8081818c0fb653018c13c573ad0bfb 50000, fine_ff8081818c0fb653018c13c573ad0bfb 200000, fine_ff8081818c0fb653018c13c573ad0bfb 200001) =
    (false, true, true, false) := by decide

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文
第二十三条　农村村民取得乡村建设规划许可证和农村宅基地批准书后，应当在开工前向乡（镇）人民政府提供住房设计图纸和书面放线申请。乡（镇）人民政府应当自接到申请之日起三个工作日内，组织乡（镇）、村组相关工作人员和申请人等，按照批准用地和规划许可实地丈量，现场钉桩、放线，确定建房具体位置。
乡（镇）人民政府应当在施工现场设立农村住房建设公示牌，将户主信息、施工方信息、批准的用地面积、房基占地面积、建筑面积、建筑层数和高度、建筑色彩和风格、建筑朝向和四至范围、举报电话等内容予以公示。
期限余量 · 「自接到申请之日起三个工作日内」
-/
def left_ff808181842c261c018538ff6c994235 := remaining .workday 3
theorem rule_ff808181842c261c018538ff6c994235 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018538ff6c994235 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181842c261c018538ff6c994235 .workday 2, left_ff808181842c261c018538ff6c994235 .workday 3, left_ff808181842c261c018538ff6c994235 .workday 4, left_ff808181842c261c018538ff6c994235 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文
第十七条　任何单位和个人不得有下列行为：
（一）擅自在公共停车场、道路临时停车泊位设置地桩、地锁、石墩等固定或者可移动障碍物；
（二）擅自占用无专属使用权的停车泊位从事车辆销售、租赁、维修、清洗等经营活动；
（三）擅自占用人行道、公共场地设置停车场；
（四）擅自改变独立建设、建筑物配建的停车场用途，或者擅自停止独立建设、建筑物配建的停车场使用；
（五）损坏公共停车场、道路临时停车泊位的停车设备、设施；
（六）法律、法规规定的其他行为。
违反前款第一项至第三项规定的，由城市管理部门责令限期改正；逾期未改正的，处五百元以上一千元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808181927f12760192e16bd4024271 := inBand 50000 100000
theorem rule_ff808181927f12760192e16bd4024271 (fen : Nat) :
    fine_ff808181927f12760192e16bd4024271 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181927f12760192e16bd4024271 49999, fine_ff808181927f12760192e16bd4024271 50000, fine_ff808181927f12760192e16bd4024271 100000, fine_ff808181927f12760192e16bd4024271 100001) =
    (false, true, true, false) := by decide

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文
第二十九条　设置店招牌匾应当符合国家、省规定的城市容貌标准和有关技术规范。产权人、经营者或者使用者应当加强对店招牌匾的日常维护，对破损、脱色、字体残缺等影响城市容貌或者存在安全隐患的，自发现之日起十日内予以维修、更新。
期限余量 · 「自发现之日起十日内」
-/
def left_ff808181a1cf065401a1e8afacc36026 := remaining .day 10
theorem rule_ff808181a1cf065401a1e8afacc36026 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf065401a1e8afacc36026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181a1cf065401a1e8afacc36026 .day 9, left_ff808181a1cf065401a1e8afacc36026 .day 10, left_ff808181a1cf065401a1e8afacc36026 .day 11, left_ff808181a1cf065401a1e8afacc36026 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文
第十二条　电动自行车、残疾人机动轮椅车所有人自购车之日起30日内，应当向住所地的县级公安机关交通管理部门申请登记，现场交验车辆并提交下列材料：
（一）所有人身份证明；
（二）购车发票等合法来历证明；
（三）出厂合格证明。
申请残疾人机动轮椅车登记的，还应当提交有效的下肢残疾证明。
本规定实施前购买的、尚未办理登记的电动自行车、残疾人机动轮椅车，应当在本规定实施后三个月内依照第一、二款规定申请登记。
电动自行车、残疾人机动轮椅车在申请办理登记期限届满前，可以凭购车发票等合法来历证明和出厂合格证明，临时上道路行驶。
期限余量 · 「自行车、残疾人机动轮椅车所有人自购车之日起30日内」
-/
def left_ff808181a1cf04ce01a1ec5ef54b6f09 := remaining .day 30
theorem rule_ff808181a1cf04ce01a1ec5ef54b6f09 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf04ce01a1ec5ef54b6f09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181a1cf04ce01a1ec5ef54b6f09 .day 29, left_ff808181a1cf04ce01a1ec5ef54b6f09 .day 30, left_ff808181a1cf04ce01a1ec5ef54b6f09 .day 31, left_ff808181a1cf04ce01a1ec5ef54b6f09 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文
第三十八条　违反本条例规定，城市主要道路清扫方式未采取低尘作业的，或者采用专人清扫道路，不符合市容环境卫生作业规范的，由城市管理部门责令作业单位限期改正；拒不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf000801a1e8b379017f24 := inBand 200000 1000000
theorem rule_ff808181a1cf000801a1e8b379017f24 (fen : Nat) :
    fine_ff808181a1cf000801a1e8b379017f24 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181a1cf000801a1e8b379017f24 199999, fine_ff808181a1cf000801a1e8b379017f24 200000, fine_ff808181a1cf000801a1e8b379017f24 1000000, fine_ff808181a1cf000801a1e8b379017f24 1000001) =
    (false, true, true, false) := by decide

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文
第三十六条　违反本条例规定，水土保持技术服务机构弄虚作假，伪造、篡改、虚报、瞒报数据的，由市、县级人民政府水行政主管部门责令改正，可以处五千元以上五万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081817e008c43017e0fcf48f73afa := inBand 500000 5000000
theorem rule_ff8081817e008c43017e0fcf48f73afa (fen : Nat) :
    fine_ff8081817e008c43017e0fcf48f73afa fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817e008c43017e0fcf48f73afa 499999, fine_ff8081817e008c43017e0fcf48f73afa 500000, fine_ff8081817e008c43017e0fcf48f73afa 5000000, fine_ff8081817e008c43017e0fcf48f73afa 5000001) =
    (false, true, true, false) := by decide

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文
第十五条　燃气经营者停业或者歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地人民政府燃气主管部门报告，经批准后，方可停业或者歇业。
所在地人民政府燃气主管部门在收到燃气经营者提交的申请报告后，应当自受理申请之日起二十日内作出决定，不予批准的，应当书面答复，并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081817ddb134a017ddbe0472001e8 := remaining .day 20
theorem rule_ff8081817ddb134a017ddbe0472001e8 (used : Nat) :
    (∃ r : Int, left_ff8081817ddb134a017ddbe0472001e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817ddb134a017ddbe0472001e8 .day 19, left_ff8081817ddb134a017ddbe0472001e8 .day 20, left_ff8081817ddb134a017ddbe0472001e8 .day 21, left_ff8081817ddb134a017ddbe0472001e8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文
第三十九条　经依法设立的调解组织调解达成调解协议，申请司法确认的，由双方当事人自调解协议生效之日起三十日内，依法向人民法院提出。
鼓励基层人民法院与人民调解委员会联合开辟司法确认快速通道，便利当事人依法申请司法确认。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_ff8081819aedd759019b4f9a632e4fb1 := remaining .day 30
theorem rule_ff8081819aedd759019b4f9a632e4fb1 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b4f9a632e4fb1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd759019b4f9a632e4fb1 .day 29, left_ff8081819aedd759019b4f9a632e4fb1 .day 30, left_ff8081819aedd759019b4f9a632e4fb1 .day 31, left_ff8081819aedd759019b4f9a632e4fb1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文
第十二条　饮用水水源保护区、准保护区的划定或者调整，由市、县人民政府提出方案，报省人民政府批准。
跨县饮用水水源保护区、准保护区的划定或者调整，由相关县人民政府协商后共同提出方案，报省人民政府批准；相关县人民政府协商不成的，由省人民政府有关部门按照法律规定的程序办理。
市、县人民政府应当自饮用水水源保护区、准保护区批准之日起二十日内向社会公布。
期限余量 · 「自饮用水水源保护区、准保护区批准之日起二十日内」
-/
def left_2c90e5b96c128b4c016e1bcf998b572a := remaining .day 20
theorem rule_2c90e5b96c128b4c016e1bcf998b572a (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016e1bcf998b572a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b96c128b4c016e1bcf998b572a .day 19, left_2c90e5b96c128b4c016e1bcf998b572a .day 20, left_2c90e5b96c128b4c016e1bcf998b572a .day 21, left_2c90e5b96c128b4c016e1bcf998b572a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
