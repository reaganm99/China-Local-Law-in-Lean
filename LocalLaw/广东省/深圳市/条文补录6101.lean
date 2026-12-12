import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十四条（节选）　对政府投资项目计划应当重点审查以下内容：（一）政府投资项目计划编制的指导思想是否符合党和国家的路线、方针和政策，是否反映了本市经济生活和社会发展的实际要求；（二）政府投资项目计划编制是否符合《深圳市政府投资项目管理条例》和有关法律法规的规定；
列举前两项分别核对
-/
def check_4900fe93bf39_14 : Rule :=
  ⟨"对政府投资项目计划应当重点审查以下内容", .must, "政府投资项目计划编制的指导思想是否符合党和国家的路线、方针和政策，是否反映了本市经济生活和社会发展的实际要求", "政府投资项目计划编制是否符合《深圳市政府投资项目管理条例》和有关法律法规的规定"⟩
theorem rule_4900fe93bf39_14 (e : Evidence) (i : Position) :
    review check_4900fe93bf39_14 e i = .fulfilled ↔
    e.applies check_4900fe93bf39_14 i (words check_4900fe93bf39_14 i) = .yes ∧
    e.fact check_4900fe93bf39_14 i (words check_4900fe93bf39_14 i) = .yes :=
  positive_iff check_4900fe93bf39_14 e i
example : tests check_4900fe93bf39_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十二条（节选）　保障性住房来源包括：（一）政府投资建设的住房；（二）政府购买、租赁的住房；
列举前两项归类核对
-/
def check_7257f4aa1490_12 : Rule :=
  ⟨"保障性住房来源包括", .member, "政府投资建设的住房", "政府购买、租赁的住房"⟩
theorem rule_7257f4aa1490_12 (e : Evidence) (i : Position) :
    review check_7257f4aa1490_12 e i = .listed ↔
    e.applies check_7257f4aa1490_12 i (words check_7257f4aa1490_12 i) = .yes ∧
    e.fact check_7257f4aa1490_12 i (words check_7257f4aa1490_12 i) = .yes :=
  positive_iff check_7257f4aa1490_12 e i
example : tests check_7257f4aa1490_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第十七条（节选）　授权书是经营者从事相应特许经营业务的证明，应当载明下列事项：（一）授权人、被授权人；（二）特许经营权的内容、区域、期限；
列举前两项分别核对
-/
def check_0549520b35d8_17 : Rule :=
  ⟨"授权书是经营者从事相应特许经营业务的证明，应当载明下列事项", .must, "授权人、被授权人", "特许经营权的内容、区域、期限"⟩
theorem rule_0549520b35d8_17 (e : Evidence) (i : Position) :
    review check_0549520b35d8_17 e i = .fulfilled ↔
    e.applies check_0549520b35d8_17 i (words check_0549520b35d8_17 i) = .yes ∧
    e.fact check_0549520b35d8_17 i (words check_0549520b35d8_17 i) = .yes :=
  positive_iff check_0549520b35d8_17 e i
example : tests check_0549520b35d8_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二十七条（节选）　实施工作方案包括下列内容：（一）根据授权制定相应的处罚实施标准、技术规范、具体实施办法的计划；（二）法规宣传普及工作计划；
列举前两项归类核对
-/
def check_8fc50242d53c_27 : Rule :=
  ⟨"实施工作方案包括下列内容", .member, "根据授权制定相应的处罚实施标准、技术规范、具体实施办法的计划", "法规宣传普及工作计划"⟩
theorem rule_8fc50242d53c_27 (e : Evidence) (i : Position) :
    review check_8fc50242d53c_27 e i = .listed ↔
    e.applies check_8fc50242d53c_27 i (words check_8fc50242d53c_27 i) = .yes ∧
    e.fact check_8fc50242d53c_27 i (words check_8fc50242d53c_27 i) = .yes :=
  positive_iff check_8fc50242d53c_27 e i
example : tests check_8fc50242d53c_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第二条（节选）　本规定所称建筑市场严重违法行为包括：（一）违反安全生产、工程质量管理规定，导致事故发生，或者存在事故隐患拒不整改的；（二）违反工程招标投标管理规定，串通投标的；
列举前两项归类核对
-/
def check_74ddd4c36ca9_2 : Rule :=
  ⟨"本规定所称建筑市场严重违法行为包括", .member, "违反安全生产、工程质量管理规定，导致事故发生，或者存在事故隐患拒不整改的", "违反工程招标投标管理规定，串通投标的"⟩
theorem rule_74ddd4c36ca9_2 (e : Evidence) (i : Position) :
    review check_74ddd4c36ca9_2 e i = .listed ↔
    e.applies check_74ddd4c36ca9_2 i (words check_74ddd4c36ca9_2 i) = .yes ∧
    e.fact check_74ddd4c36ca9_2 i (words check_74ddd4c36ca9_2 i) = .yes :=
  positive_iff check_74ddd4c36ca9_2 e i
example : tests check_74ddd4c36ca9_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第五十五条（节选）　房屋建筑工程竣工验收应当符合以下条件：（一）完成房屋建筑工程设计文件和合同约定的各项内容；（二）有完整的技术档案和施工管理资料；
列举前两项分别核对
-/
def check_0fff5969e256_55 : Rule :=
  ⟨"房屋建筑工程竣工验收应当符合以下条件", .must, "完成房屋建筑工程设计文件和合同约定的各项内容", "有完整的技术档案和施工管理资料"⟩
theorem rule_0fff5969e256_55 (e : Evidence) (i : Position) :
    review check_0fff5969e256_55 e i = .fulfilled ↔
    e.applies check_0fff5969e256_55 i (words check_0fff5969e256_55 i) = .yes ∧
    e.fact check_0fff5969e256_55 i (words check_0fff5969e256_55 i) = .yes :=
  positive_iff check_0fff5969e256_55 e i
example : tests check_0fff5969e256_55 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第二十四条（节选）　本条例所称经济状况证明包括：（一）民政部门制发的享受最低生活保障的有效证明；（二）申请人及其家庭成员所在工作单位出具的收入证明；
列举前两项归类核对
-/
def check_f5ff2b8418a7_24 : Rule :=
  ⟨"本条例所称经济状况证明包括", .member, "民政部门制发的享受最低生活保障的有效证明", "申请人及其家庭成员所在工作单位出具的收入证明"⟩
theorem rule_f5ff2b8418a7_24 (e : Evidence) (i : Position) :
    review check_f5ff2b8418a7_24 e i = .listed ↔
    e.applies check_f5ff2b8418a7_24 i (words check_f5ff2b8418a7_24 i) = .yes ∧
    e.fact check_f5ff2b8418a7_24 i (words check_f5ff2b8418a7_24 i) = .yes :=
  positive_iff check_f5ff2b8418a7_24 e i
example : tests check_f5ff2b8418a7_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十九条（节选）　委托书包括以下主要内容：（一）委托机关；（二）委托目的和要求；
列举前两项归类核对
-/
def check_ea2de79a9e9e_19 : Rule :=
  ⟨"委托书包括以下主要内容", .member, "委托机关", "委托目的和要求"⟩
theorem rule_ea2de79a9e9e_19 (e : Evidence) (i : Position) :
    review check_ea2de79a9e9e_19 e i = .listed ↔
    e.applies check_ea2de79a9e9e_19 i (words check_ea2de79a9e9e_19 i) = .yes ∧
    e.fact check_ea2de79a9e9e_19 i (words check_ea2de79a9e9e_19 i) = .yes :=
  positive_iff check_ea2de79a9e9e_19 e i
example : tests check_ea2de79a9e9e_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第二十五条（节选）　价格鉴证结论书包括以下主要内容：（一）价格鉴证物品的名称、规格、型号、数量等；（二）价格鉴证依据；
列举前两项归类核对
-/
def check_ea2de79a9e9e_25 : Rule :=
  ⟨"价格鉴证结论书包括以下主要内容", .member, "价格鉴证物品的名称、规格、型号、数量等", "价格鉴证依据"⟩
theorem rule_ea2de79a9e9e_25 (e : Evidence) (i : Position) :
    review check_ea2de79a9e9e_25 e i = .listed ↔
    e.applies check_ea2de79a9e9e_25 i (words check_ea2de79a9e9e_25 i) = .yes ∧
    e.fact check_ea2de79a9e9e_25 i (words check_ea2de79a9e9e_25 i) = .yes :=
  positive_iff check_ea2de79a9e9e_25 e i
example : tests check_ea2de79a9e9e_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十一条（节选）　复核裁定结论书包括以下主要内容：（一）接受复核裁定委托的理由；（二）复核裁定依据；
列举前两项归类核对
-/
def check_ea2de79a9e9e_31 : Rule :=
  ⟨"复核裁定结论书包括以下主要内容", .member, "接受复核裁定委托的理由", "复核裁定依据"⟩
theorem rule_ea2de79a9e9e_31 (e : Evidence) (i : Position) :
    review check_ea2de79a9e9e_31 e i = .listed ↔
    e.applies check_ea2de79a9e9e_31 i (words check_ea2de79a9e9e_31 i) = .yes ∧
    e.fact check_ea2de79a9e9e_31 i (words check_ea2de79a9e9e_31 i) = .yes :=
  positive_iff check_ea2de79a9e9e_31 e i
example : tests check_ea2de79a9e9e_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三条（节选）　本条例所称资源综合利用，包括：（一）对再生资源进行回收利用；（二）对生产和生活过程中产生的废渣、废水（液）、废气、余压、余热进行回收和合理利用；
列举前两项归类核对
-/
def check_b8df6aa54308_3 : Rule :=
  ⟨"本条例所称资源综合利用，包括", .member, "对再生资源进行回收利用", "对生产和生活过程中产生的废渣、废水（液）、废气、余压、余热进行回收和合理利用"⟩
theorem rule_b8df6aa54308_3 (e : Evidence) (i : Position) :
    review check_b8df6aa54308_3 e i = .listed ↔
    e.applies check_b8df6aa54308_3 i (words check_b8df6aa54308_3 i) = .yes ∧
    e.fact check_b8df6aa54308_3 i (words check_b8df6aa54308_3 i) = .yes :=
  positive_iff check_b8df6aa54308_3 e i
example : tests check_b8df6aa54308_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
