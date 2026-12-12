import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当配合公安机关等部门做好辖区内养犬管理工作。
乡镇和街道职责
-/
def check_f11c667e11e8_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合公安机关等部门做好辖区内养犬管理工作", false⟩
theorem rule_f11c667e11e8_7 (xs : List Entry) :
    review check_f11c667e11e8_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f11c667e11e8_7 x :=
  witness _ _
example : tests check_f11c667e11e8_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好辖区内国家湿地公园保护管理工作。
乡镇和街道职责
-/
def check_fab9b548bbe1_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好辖区内国家湿地公园保护管理工作", false⟩
theorem rule_fab9b548bbe1_5 (xs : List Entry) :
    review check_fab9b548bbe1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fab9b548bbe1_5 x :=
  witness _ _
example : tests check_fab9b548bbe1_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第十一条（节选）　任何单位和个人不得擅自损毁、破坏、改变、移动界标。
普遍禁止
-/
def check_fab9b548bbe1_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自损毁、破坏、改变、移动界标", true⟩
theorem rule_fab9b548bbe1_11 (xs : List Entry) :
    review check_fab9b548bbe1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fab9b548bbe1_11 x :=
  witness _ _
example : tests check_fab9b548bbe1_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确应对极端天气的专门力量，负责极端天气应对的知识宣传、应急演练、信息传递、隐患排查和应急救援等工作。
乡镇和街道职责
-/
def check_1c19816269e7_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确应对极端天气的专门力量，负责极端天气应对的知识宣传、应急演练、信息传递、隐患排查和应急救援等工作", false⟩
theorem rule_1c19816269e7_4 (xs : List Entry) :
    review check_1c19816269e7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c19816269e7_4 x :=
  witness _ _
example : tests check_1c19816269e7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十一条（节选）　任何单位和个人不得编造、传播虚假和其他误导公众的极端天气预警信息。
普遍禁止
-/
def check_1c19816269e7_11 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播虚假和其他误导公众的极端天气预警信息", true⟩
theorem rule_1c19816269e7_11 (xs : List Entry) :
    review check_1c19816269e7_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c19816269e7_11 x :=
  witness _ _
example : tests check_1c19816269e7_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当指导和督促村（居）民委员会和辖区内有关单位，通过广播、电话、即时通信工具、鸣哨、喊话、逐户告知等方式传达预警信息。
乡镇和街道职责
-/
def check_1c19816269e7_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导和督促村（居）民委员会和辖区内有关单位，通过广播、电话、即时通信工具、鸣哨、喊话、逐户告知等方式传达预警信息", false⟩
theorem rule_1c19816269e7_13 (xs : List Entry) :
    review check_1c19816269e7_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c19816269e7_13 x :=
  witness _ _
example : tests check_1c19816269e7_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第二十一条（节选）　任何单位和个人不得生产、进口、销售、使用不符合环境保护标准的锅炉、窑炉。
普遍禁止
-/
def check_dd849316cd96_21 : Rule := ⟨.publicActors, "任何单位和个人", "生产、进口、销售、使用不符合环境保护标准的锅炉、窑炉", true⟩
theorem rule_dd849316cd96_21 (xs : List Entry) :
    review check_dd849316cd96_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd849316cd96_21 x :=
  witness _ _
example : tests check_dd849316cd96_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第七条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处开展生活垃圾分类管理工作，将生活垃圾分类行为规范纳入村规民约、居民公约。
村居委员会职责
-/
def check_9dc24a9dc065_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处开展生活垃圾分类管理工作，将生活垃圾分类行为规范纳入村规民约、居民公约", false⟩
theorem rule_9dc24a9dc065_7 (xs : List Entry) :
    review check_9dc24a9dc065_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9dc24a9dc065_7 x :=
  witness _ _
example : tests check_9dc24a9dc065_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当对辖区内的生活垃圾分类投放、收集等工作开展经常性检查。
乡镇和街道职责
-/
def check_9dc24a9dc065_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "对辖区内的生活垃圾分类投放、收集等工作开展经常性检查", false⟩
theorem rule_9dc24a9dc065_23 (xs : List Entry) :
    review check_9dc24a9dc065_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9dc24a9dc065_23 x :=
  witness _ _
example : tests check_9dc24a9dc065_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强本辖区内电动自行车停放、充电安全管理，督促辖区居民住宅区、单位落实电动自行车的交通安全和消防安全责任。
乡镇和街道职责
-/
def check_3bd5ade0056f_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强本辖区内电动自行车停放、充电安全管理，督促辖区居民住宅区、单位落实电动自行车的交通安全和消防安全责任", false⟩
theorem rule_3bd5ade0056f_4 (xs : List Entry) :
    review check_3bd5ade0056f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bd5ade0056f_4 x :=
  witness _ _
example : tests check_3bd5ade0056f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好本辖区内电梯安全监督管理和事故应急救援工作，督促电梯使用单位落实安全主体责任。
乡镇和街道职责
-/
def check_8d97717d95e4_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好本辖区内电梯安全监督管理和事故应急救援工作，督促电梯使用单位落实安全主体责任", false⟩
theorem rule_8d97717d95e4_3 (xs : List Entry) :
    review check_8d97717d95e4_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d97717d95e4_3 x :=
  witness _ _
example : tests check_8d97717d95e4_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文节选
第十三条（节选）　任何单位和个人不得损毁、涂改或者擅自移动集中式饮用水水源保护区界标、警示标志、宣传牌等标识和隔离、监控设施设备。
普遍禁止
-/
def check_a0f77e9bab36_13 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动集中式饮用水水源保护区界标、警示标志、宣传牌等标识和隔离、监控设施设备", true⟩
theorem rule_a0f77e9bab36_13 (xs : List Entry) :
    review check_a0f77e9bab36_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0f77e9bab36_13 x :=
  witness _ _
example : tests check_a0f77e9bab36_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
