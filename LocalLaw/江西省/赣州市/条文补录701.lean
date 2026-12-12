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

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十九条（节选）　任何单位和个人不得违反法律、法规的规定使用赣南客家围屋保护资金。
普遍禁止
-/
def check_c6344acd3aa4_39 : Rule := ⟨.publicActors, "任何单位和个人", "违反法律、法规的规定使用赣南客家围屋保护资金", true⟩
theorem rule_c6344acd3aa4_39 (xs : List Entry) :
    review check_c6344acd3aa4_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6344acd3aa4_39 x :=
  witness _ _
example : tests check_c6344acd3aa4_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处应当配备专（兼）职果技人员。
乡镇和街道职责
-/
def check_b5b0f644db03_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配备专（兼）职果技人员", false⟩
theorem rule_b5b0f644db03_31 (xs : List Entry) :
    review check_b5b0f644db03_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5b0f644db03_31 x :=
  witness _ _
example : tests check_b5b0f644db03_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当组织本辖区内养犬人做好犬只狂犬病免疫接种，协助有关部门做好养犬登记、监督检查等工作。
乡镇和街道职责
-/
def check_49e04f2055dd_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织本辖区内养犬人做好犬只狂犬病免疫接种，协助有关部门做好养犬登记、监督检查等工作", false⟩
theorem rule_49e04f2055dd_6 (xs : List Entry) :
    review check_49e04f2055dd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49e04f2055dd_6 x :=
  witness _ _
example : tests check_49e04f2055dd_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合有关部门做好本辖区内机动车停车管理工作，指导村（居）民委员会、业主委员会、物业服务人做好机动车停车管理工作。
乡镇和街道职责
-/
def check_c3134cfab60c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合有关部门做好本辖区内机动车停车管理工作，指导村（居）民委员会、业主委员会、物业服务人做好机动车停车管理工作", false⟩
theorem rule_c3134cfab60c_4 (xs : List Entry) :
    review check_c3134cfab60c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c3134cfab60c_4 x :=
  witness _ _
example : tests check_c3134cfab60c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第九条（节选）　村（居）民委员会应当协助开展城市管理工作。
村居委员会职责
-/
def check_cbe634df6daf_9 : Rule := ⟨.committees, "村（居）民委员会", "协助开展城市管理工作", false⟩
theorem rule_cbe634df6daf_9 (xs : List Entry) :
    review check_cbe634df6daf_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbe634df6daf_9 x :=
  witness _ _
example : tests check_cbe634df6daf_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十四条（节选）　县级以上人民政府应当按照城市管理工作目标，依法实施临街建筑物、构筑物的综合改造。
县级以上职责
-/
def check_cbe634df6daf_14 : Rule := ⟨.countyUp, "县级以上人民政府", "按照城市管理工作目标，依法实施临街建筑物、构筑物的综合改造", false⟩
theorem rule_cbe634df6daf_14 (xs : List Entry) :
    review check_cbe634df6daf_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbe634df6daf_14 x :=
  witness _ _
example : tests check_cbe634df6daf_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，做好本行政区域（辖区）内的文明行为促进工作。
乡镇和街道职责
-/
def check_f0eecf66679a_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，做好本行政区域（辖区）内的文明行为促进工作", false⟩
theorem rule_f0eecf66679a_5 (xs : List Entry) :
    review check_f0eecf66679a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0eecf66679a_5 x :=
  witness _ _
example : tests check_f0eecf66679a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第二十六条（节选）　各级人民政府及有关部门、精神文明建设工作机构应当开展文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动，促进全社会文明习惯的养成，提升社会文明程度。
各级职责
-/
def check_f0eecf66679a_26 : Rule := ⟨.localLevels, "各级人民政府及有关部门、精神文明建设工作机构", "开展文明城市、文明村镇、文明单位、文明校园、文明家庭等创建活动，促进全社会文明习惯的养成，提升社会文明程度", false⟩
theorem rule_f0eecf66679a_26 (xs : List Entry) :
    review check_f0eecf66679a_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0eecf66679a_26 x :=
  witness _ _
example : tests check_f0eecf66679a_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当配合相关部门做好辖区内的燃气管理工作。
乡镇和街道职责
-/
def check_0193af348d4b_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合相关部门做好辖区内的燃气管理工作", false⟩
theorem rule_0193af348d4b_4 (xs : List Entry) :
    review check_0193af348d4b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0193af348d4b_4 x :=
  witness _ _
example : tests check_0193af348d4b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十四条（节选）　任何单位和个人不得伪造亲属关系或者使用虚假材料骗取用血优惠待遇。
普遍禁止
-/
def check_393ad164f86e_14 : Rule := ⟨.publicActors, "任何单位和个人", "伪造亲属关系或者使用虚假材料骗取用血优惠待遇", true⟩
theorem rule_393ad164f86e_14 (xs : List Entry) :
    review check_393ad164f86e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_393ad164f86e_14 x :=
  witness _ _
example : tests check_393ad164f86e_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十一条（节选）　各级人民政府及有关部门、人民法院、人民检察院应当依法履职，将矛盾纠纷预防、排查贯穿于重大决策、行政执法、司法诉讼等过程，预防和减少矛盾纠纷的产生。
各级职责
-/
def check_12aaa2da370d_11 : Rule := ⟨.localLevels, "各级人民政府及有关部门、人民法院、人民检察院", "依法履职，将矛盾纠纷预防、排查贯穿于重大决策、行政执法、司法诉讼等过程，预防和减少矛盾纠纷的产生", false⟩
theorem rule_12aaa2da370d_11 (xs : List Entry) :
    review check_12aaa2da370d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12aaa2da370d_11 x :=
  witness _ _
example : tests check_12aaa2da370d_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第四十一条（节选）　各级人民政府应当推进综治中心规范化建设，配备专（兼）职工作人员。
各级职责
-/
def check_12aaa2da370d_41 : Rule := ⟨.localLevels, "各级人民政府", "推进综治中心规范化建设，配备专（兼）职工作人员", false⟩
theorem rule_12aaa2da370d_41 (xs : List Entry) :
    review check_12aaa2da370d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12aaa2da370d_41 x :=
  witness _ _
example : tests check_12aaa2da370d_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十六条（节选）　县级以上人民政府科学技术主管部门应当会同有关部门加强应用场景创新，为推动企业技术创新应用提供条件。
县级以上职责
-/
def check_ebc53005dcdc_26 : Rule := ⟨.countyUp, "县级以上人民政府科学技术主管部门", "会同有关部门加强应用场景创新，为推动企业技术创新应用提供条件", false⟩
theorem rule_ebc53005dcdc_26 (xs : List Entry) :
    review check_ebc53005dcdc_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ebc53005dcdc_26 x :=
  witness _ _
example : tests check_ebc53005dcdc_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
