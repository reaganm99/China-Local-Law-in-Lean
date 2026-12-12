import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第二十九条（节选）　市人民政府有关部门在起草地方性法规草案过程中，市人民代表大会有关专门委员会、常务委员会法制工作机构应当了解地方性法规起草情况，并参与调查研究和论证工作。
条件下的两项义务
-/
def check_d623301e6458_29 : Branch := ⟨.dd, "市人民政府有关部门在起草地方性法规草案过程中", "市人民代表大会有关专门委员会、常务委员会法制工作机构", "了解地方性法规起草情况", "参与调查研究和论证工作"⟩
theorem rule_d623301e6458_29 (e) :
    evaluate check_d623301e6458_29 e = .opposed ↔ Violated check_d623301e6458_29 e :=
  conflict_iff _ _
example : tests check_d623301e6458_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十四条（节选）　任何单位和个人不得擅自改变公园用地性质，不得擅自占用公园用地。
两项禁止
-/
def check_8541475737e4_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变公园用地性质", "擅自占用公园用地"⟩
theorem rule_8541475737e4_14 (e) :
    evaluate check_8541475737e4_14 e = .opposed ↔ Violated check_8541475737e4_14 e :=
  conflict_iff _ _
example : tests check_8541475737e4_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第二十八条（节选）　可能影响游人游览安全的，应当采取有效的安全保障措施并设置符合国家标准的安全警示标识；
分句条件义务
-/
def check_8541475737e4_28 : Branch := ⟨.d, "可能影响游人游览安全的", "", "采取有效的安全保障措施并设置符合国家标准的安全警示标识", ""⟩
theorem rule_8541475737e4_28 (e) :
    evaluate check_8541475737e4_28 e = .opposed ↔ Violated check_8541475737e4_28 e :=
  conflict_iff _ _
example : tests check_8541475737e4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第三十八条（节选）　造成损失的，应当恢复原状或承担赔偿责任。
分句条件义务
-/
def check_8541475737e4_38 : Branch := ⟨.d, "造成损失的", "", "恢复原状或承担赔偿责任", ""⟩
theorem rule_8541475737e4_38 (e) :
    evaluate check_8541475737e4_38 e = .opposed ↔ Violated check_8541475737e4_38 e :=
  conflict_iff _ _
example : tests check_8541475737e4_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十一条（节选）　客流集中的公共场所周边道路具备条件的，公安机关交通管理部门应当设置临时落客区，并明示临时停靠时间。
条件下的两项义务
-/
def check_db33760e3529_11 : Branch := ⟨.dd, "客流集中的公共场所周边道路具备条件的", "公安机关交通管理部门", "设置临时落客区", "明示临时停靠时间"⟩
theorem rule_db33760e3529_11 (e) :
    evaluate check_db33760e3529_11 e = .opposed ↔ Violated check_db33760e3529_11 e :=
  conflict_iff _ _
example : tests check_db33760e3529_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十八条（节选）　任何单位和个人不得擅自改变停车设施用途、改变规划确定的停车泊位数量，不得故意毁坏、移动、涂改机动车停车设施设备及其交通标志、标线等配套设施。
两项禁止
-/
def check_db33760e3529_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变停车设施用途、改变规划确定的停车泊位数量", "故意毁坏、移动、涂改机动车停车设施设备及其交通标志、标线等配套设施"⟩
theorem rule_db33760e3529_18 (e) :
    evaluate check_db33760e3529_18 e = .opposed ↔ Violated check_db33760e3529_18 e :=
  conflict_iff _ _
example : tests check_db33760e3529_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第二十四条（节选）　任何单位和个人不得在住宅小区内停放道路运输车辆，不得擅自在住宅小区公共停车泊位及其他公共区域设置地桩、地锁以及其他障碍物。
两项禁止
-/
def check_db33760e3529_24 : Branch := ⟨.bb, "", "任何单位和个人", "在住宅小区内停放道路运输车辆", "擅自在住宅小区公共停车泊位及其他公共区域设置地桩、地锁以及其他障碍物"⟩
theorem rule_db33760e3529_24 (e) :
    evaluate check_db33760e3529_24 e = .opposed ↔ Violated check_db33760e3529_24 e :=
  conflict_iff _ _
example : tests check_db33760e3529_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
