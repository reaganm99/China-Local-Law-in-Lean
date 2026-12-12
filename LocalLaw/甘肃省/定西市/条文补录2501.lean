import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第九条（节选）　市人民代表大会常务委员会法制工作机构对征集的立法项目建议应当认真研究、广泛征求意见、科学论证评估，
办理程度核对
-/
def check_fe4c05c628f2_9 : Rule := ⟨"市人民代表大会常务委员会法制工作机构对征集的立法项目建议", .quality, "认真", "研究、广泛征求意见、科学论证评估"⟩
theorem rule_fe4c05c628f2_9 (e : Evidence) :
    review check_fe4c05c628f2_9 e = .met ↔ fulfilled check_fe4c05c628f2_9 e :=
  met_iff check_fe4c05c628f2_9 e
example : tests check_fe4c05c628f2_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第十三条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_fe4c05c628f2_13 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_fe4c05c628f2_13 (e : Evidence) :
    review check_fe4c05c628f2_13 e = .met ↔ fulfilled check_fe4c05c628f2_13 e :=
  met_iff check_fe4c05c628f2_13 e
example : tests check_fe4c05c628f2_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十四条（节选）　市人民代表大会常务委员会会议审议法规案，应当合理确定法规草案的审次和审议周期，
办理程度核对
-/
def check_fe4c05c628f2_34 : Rule := ⟨"市人民代表大会常务委员会会议审议法规案，", .quality, "合理", "确定法规草案的审次和审议周期"⟩
theorem rule_fe4c05c628f2_34 (e : Evidence) :
    review check_fe4c05c628f2_34 e = .met ↔ fulfilled check_fe4c05c628f2_34 e :=
  met_iff check_fe4c05c628f2_34 e
example : tests check_fe4c05c628f2_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第六十一条（节选）　地方性法规应当适时进行清理。
行动时效性核对
-/
def check_fe4c05c628f2_61 : Rule := ⟨"地方性法规", .timing, "适时", "进行清理"⟩
theorem rule_fe4c05c628f2_61 (e : Evidence) :
    review check_fe4c05c628f2_61 e = .met ↔ fulfilled check_fe4c05c628f2_61 e :=
  met_iff check_fe4c05c628f2_61 e
example : tests check_fe4c05c628f2_61 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第二十条（节选）　供热经营企业应当严格执行政府制定的供热价格，
办理程度核对
-/
def check_f61ebcd47d51_20 : Rule := ⟨"供热经营企业", .quality, "严格", "执行政府制定的供热价格"⟩
theorem rule_f61ebcd47d51_20 (e : Evidence) :
    review check_f61ebcd47d51_20 e = .met ↔ fulfilled check_f61ebcd47d51_20 e :=
  met_iff check_f61ebcd47d51_20 e
example : tests check_f61ebcd47d51_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《定西市气象灾害防御若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0
原文节选
第五条（节选）　市、县（区）人民政府有关部门在重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，应当充分考虑气候可行性和气象灾害的风险性，
办理程度核对
-/
def check_4ab5d237a6d7_5 : Rule := ⟨"市、县（区）人民政府有关部门在重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，", .quality, "充分", "考虑气候可行性和气象灾害的风险性"⟩
theorem rule_4ab5d237a6d7_5 (e : Evidence) :
    review check_4ab5d237a6d7_5 e = .met ↔ fulfilled check_4ab5d237a6d7_5 e :=
  met_iff check_4ab5d237a6d7_5 e
example : tests check_4ab5d237a6d7_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
