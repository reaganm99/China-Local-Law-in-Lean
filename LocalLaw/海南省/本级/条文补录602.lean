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

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第五条（节选）　不属于职责范围内的，应当及时通报铁路运输企业或者铁路监督管理机构依法处理。
分句条件义务
-/
def check_bdadb3aadfc6_5 : Branch := ⟨.d, "不属于职责范围内的", "", "及时通报铁路运输企业或者铁路监督管理机构依法处理", ""⟩
theorem rule_bdadb3aadfc6_5 (e) :
    evaluate check_bdadb3aadfc6_5 e = .opposed ↔ Violated check_bdadb3aadfc6_5 e :=
  conflict_iff _ _
example : tests check_bdadb3aadfc6_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十八条（节选）　道路与高速铁路立体交叉、并行的，应当提高安全防撞设施等级，并设置畅通的排水设施。
条件下的两项义务
-/
def check_bdadb3aadfc6_18 : Branch := ⟨.dd, "道路与高速铁路立体交叉、并行的", "", "提高安全防撞设施等级", "设置畅通的排水设施"⟩
theorem rule_bdadb3aadfc6_18 (e) :
    evaluate check_bdadb3aadfc6_18 e = .opposed ↔ Violated check_bdadb3aadfc6_18 e :=
  conflict_iff _ _
example : tests check_bdadb3aadfc6_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十五条（节选）　患者被送达院内医疗急救机构后，急救人员应当与接诊医师、护士交接患者病情、初步诊疗及用药情况等信息，并按照规定填写、保存病情交接单。
条件下的两项义务
-/
def check_8e86b1c274aa_15 : Branch := ⟨.dd, "患者被送达院内医疗急救机构后", "急救人员", "与接诊医师、护士交接患者病情、初步诊疗及用药情况等信息", "按照规定填写、保存病情交接单"⟩
theorem rule_8e86b1c274aa_15 (e) :
    evaluate check_8e86b1c274aa_15 e = .opposed ↔ Violated check_8e86b1c274aa_15 e :=
  conflict_iff _ _
example : tests check_8e86b1c274aa_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二十七条（节选）　在平等协商期间，用人单位及其职工应当维护本单位正常的生产、工作秩序，不得采取任何影响生产、工作秩序和社会稳定的行为。
条件下的义务与禁止
-/
def check_c4ae13643224_27 : Branch := ⟨.db, "在平等协商期间", "用人单位及其职工", "维护本单位正常的生产、工作秩序", "采取任何影响生产、工作秩序和社会稳定的行为"⟩
theorem rule_c4ae13643224_27 (e) :
    evaluate check_c4ae13643224_27 e = .opposed ↔ Violated check_c4ae13643224_27 e :=
  conflict_iff _ _
example : tests check_c4ae13643224_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第七条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_9eab14b58129_7 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_9eab14b58129_7 (e) :
    evaluate check_9eab14b58129_7 e = .opposed ↔ Violated check_9eab14b58129_7 e :=
  conflict_iff _ _
example : tests check_9eab14b58129_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第二十七条（节选）　确实无法避开的，市、县、自治县人民政府及其相关部门应当按照规定采取相应的安全防护措施。
分句条件义务
-/
def check_b5843ebd5bd0_27 : Branch := ⟨.d, "确实无法避开的", "市、县、自治县人民政府及其相关部门", "按照规定采取相应的安全防护措施", ""⟩
theorem rule_b5843ebd5bd0_27 (e) :
    evaluate check_b5843ebd5bd0_27 e = .opposed ↔ Violated check_b5843ebd5bd0_27 e :=
  conflict_iff _ _
example : tests check_b5843ebd5bd0_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十三条（节选）　县级以上人民政府环境保护、水务等主管部门发现饮用水水源的水质未达到国家规定标准的，应当及时向本级人民政府报告；
分句条件义务
-/
def check_b5843ebd5bd0_33 : Branch := ⟨.d, "县级以上人民政府环境保护、水务等主管部门发现饮用水水源的水质未达到国家规定标准的", "", "及时向本级人民政府报告", ""⟩
theorem rule_b5843ebd5bd0_33 (e) :
    evaluate check_b5843ebd5bd0_33 e = .opposed ↔ Violated check_b5843ebd5bd0_33 e :=
  conflict_iff _ _
example : tests check_b5843ebd5bd0_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十八条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_b5843ebd5bd0_38 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_b5843ebd5bd0_38 (e) :
    evaluate check_b5843ebd5bd0_38 e = .opposed ↔ Violated check_b5843ebd5bd0_38 e :=
  conflict_iff _ _
example : tests check_b5843ebd5bd0_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
