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

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第十二条（节选）　市人民政府、市人民代表大会专门委员会对所提出的年度立法项目进行调整的，应当提交书面报告，并向主任会议说明。
条件下的两项义务
-/
def check_e95efa563557_12 : Branch := ⟨.dd, "市人民政府、市人民代表大会专门委员会对所提出的年度立法项目进行调整的", "", "提交书面报告", "向主任会议说明"⟩
theorem rule_e95efa563557_12 (e) :
    evaluate check_e95efa563557_12 e = .opposed ↔ Violated check_e95efa563557_12 e :=
  conflict_iff _ _
example : tests check_e95efa563557_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第二十条（节选）　市人民政府有关部门在起草法规草案过程中，市人民代表大会专门委员会、常务委员会法制工作机构应当了解法规起草情况，并参与调查研究和论证工作。
条件下的两项义务
-/
def check_e95efa563557_20 : Branch := ⟨.dd, "市人民政府有关部门在起草法规草案过程中", "市人民代表大会专门委员会、常务委员会法制工作机构", "了解法规起草情况", "参与调查研究和论证工作"⟩
theorem rule_e95efa563557_20 (e) :
    evaluate check_e95efa563557_20 e = .opposed ↔ Violated check_e95efa563557_20 e :=
  conflict_iff _ _
example : tests check_e95efa563557_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第四十五条（节选）　对有关专门委员会的审议意见没有采纳的，应当向有关专门委员会反馈。
分句条件义务
-/
def check_e95efa563557_45 : Branch := ⟨.d, "对有关专门委员会的审议意见没有采纳的", "", "向有关专门委员会反馈", ""⟩
theorem rule_e95efa563557_45 (e) :
    evaluate check_e95efa563557_45 e = .opposed ↔ Violated check_e95efa563557_45 e :=
  conflict_iff _ _
example : tests check_e95efa563557_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第五十四条（节选）　地方性法规公布后，常务委员会应当按照有关备案的规定，将地方性法规文本及有关材料报送省人民代表大会常务委员会。
分句条件义务
-/
def check_e95efa563557_54 : Branch := ⟨.d, "地方性法规公布后", "常务委员会", "按照有关备案的规定，将地方性法规文本及有关材料报送省人民代表大会常务委员会", ""⟩
theorem rule_e95efa563557_54 (e) :
    evaluate check_e95efa563557_54 e = .opposed ↔ Violated check_e95efa563557_54 e :=
  conflict_iff _ _
example : tests check_e95efa563557_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第十九条（节选）　携带未在本市登记的犬只进入本市重点管理区域的，应当持有有效犬只免疫证明；
分句条件义务
-/
def check_703164445cdc_19 : Branch := ⟨.d, "携带未在本市登记的犬只进入本市重点管理区域的", "", "持有有效犬只免疫证明", ""⟩
theorem rule_703164445cdc_19 (e) :
    evaluate check_703164445cdc_19 e = .opposed ↔ Violated check_703164445cdc_19 e :=
  conflict_iff _ _
example : tests check_703164445cdc_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
