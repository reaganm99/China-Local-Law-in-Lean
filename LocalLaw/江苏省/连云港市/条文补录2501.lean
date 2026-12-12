import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十六条（节选）　市、东海县人民政府及其有关部门应当充分利用公园、文化馆（站）、博物馆、机场、高铁站、高速公路服务区、港口等公共场所，
办理程度核对
-/
def check_8bf48785989b_26 : Rule := ⟨"市、东海县人民政府及其有关部门", .quality, "充分", "利用公园、文化馆（站）、博物馆、机场、高铁站、高速公路服务区、港口等公共场所"⟩
theorem rule_8bf48785989b_26 (e : Evidence) :
    review check_8bf48785989b_26 e = .met ↔ fulfilled check_8bf48785989b_26 e :=
  met_iff check_8bf48785989b_26 e
example : tests check_8bf48785989b_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第四十七条（节选）　各类公职人员应当依法履行职责，
行动合法性核对
-/
def check_ee3cb8939a94_47 : Rule := ⟨"各类公职人员", .lawful, "依法", "履行职责"⟩
theorem rule_ee3cb8939a94_47 (e : Evidence) :
    review check_ee3cb8939a94_47 e = .met ↔ fulfilled check_ee3cb8939a94_47 e :=
  met_iff check_ee3cb8939a94_47 e
example : tests check_ee3cb8939a94_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第六条（节选）　市、县（区）人民政府应当充分调动社会力量参与养老服务，
办理程度核对
-/
def check_fa42ff21b7f9_6 : Rule := ⟨"市、县（区）人民政府", .quality, "充分", "调动社会力量参与养老服务"⟩
theorem rule_fa42ff21b7f9_6 (e : Evidence) :
    review check_fa42ff21b7f9_6 e = .met ↔ fulfilled check_fa42ff21b7f9_6 e :=
  met_iff check_fa42ff21b7f9_6 e
example : tests check_fa42ff21b7f9_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十三条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_f3d48d5c2350_13 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_f3d48d5c2350_13 (e : Evidence) :
    review check_f3d48d5c2350_13 e = .met ↔ fulfilled check_f3d48d5c2350_13 e :=
  met_iff check_f3d48d5c2350_13 e
example : tests check_f3d48d5c2350_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第四十三条（节选）　市容环卫管理部门和其他有关行政管理部门的执法人员应当依法履行职责，
行动合法性核对
-/
def check_0159163edfa0_43 : Rule := ⟨"市容环卫管理部门和其他有关行政管理部门的执法人员", .lawful, "依法", "履行职责"⟩
theorem rule_0159163edfa0_43 (e : Evidence) :
    review check_0159163edfa0_43 e = .met ↔ fulfilled check_0159163edfa0_43 e :=
  met_iff check_0159163edfa0_43 e
example : tests check_0159163edfa0_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第六条（节选）　国家机关、企业事业单位、其他组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_f27d0c44ca15_6 : Rule := ⟨"国家机关、企业事业单位、其他组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_f27d0c44ca15_6 (e : Evidence) :
    review check_f27d0c44ca15_6 e = .met ↔ fulfilled check_f27d0c44ca15_6 e :=
  met_iff check_f27d0c44ca15_6 e
example : tests check_f27d0c44ca15_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第二十一条（节选）　市、县（区）人民政府应当充分利用地方文化资源，
办理程度核对
-/
def check_1f5b34e1be37_21 : Rule := ⟨"市、县（区）人民政府", .quality, "充分", "利用地方文化资源"⟩
theorem rule_1f5b34e1be37_21 (e : Evidence) :
    review check_1f5b34e1be37_21 e = .met ↔ fulfilled check_1f5b34e1be37_21 e :=
  met_iff check_1f5b34e1be37_21 e
example : tests check_1f5b34e1be37_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十七条（节选）　市、县（区）人民政府应当科学合理设置残疾人教育机构，
办理程度核对
-/
def check_7040f54ed273_17 : Rule := ⟨"市、县（区）人民政府", .quality, "科学合理", "设置残疾人教育机构"⟩
theorem rule_7040f54ed273_17 (e : Evidence) :
    review check_7040f54ed273_17 e = .met ↔ fulfilled check_7040f54ed273_17 e :=
  met_iff check_7040f54ed273_17 e
example : tests check_7040f54ed273_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十八条（节选）　教育、体育、文化广电和旅游等行政部门和残疾人联合会应当积极创造条件，
办理程度核对
-/
def check_7040f54ed273_28 : Rule := ⟨"教育、体育、文化广电和旅游等行政部门和残疾人联合会", .quality, "积极", "创造条件"⟩
theorem rule_7040f54ed273_28 (e : Evidence) :
    review check_7040f54ed273_28 e = .met ↔ fulfilled check_7040f54ed273_28 e :=
  met_iff check_7040f54ed273_28 e
example : tests check_7040f54ed273_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第十条（节选）　市、县（区）、乡（镇）人民政府和街道办事处以及开发区（园区）、风景名胜区管理机构，应当按照国家、省有关规定设立河长制工作办公室。
行动与明示依据核对
-/
def check_57a5cf561ff8_10 : Rule := ⟨"市、县（区）、乡（镇）人民政府和街道办事处以及开发区（园区）、风景名胜区管理机构，", .reference, "按照国家、省有关规定", "设立河长制工作办公室"⟩
theorem rule_57a5cf561ff8_10 (e : Evidence) :
    review check_57a5cf561ff8_10 e = .met ↔ fulfilled check_57a5cf561ff8_10 e :=
  met_iff check_57a5cf561ff8_10 e
example : tests check_57a5cf561ff8_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第十一条（节选）　海域使用权人应当依法缴纳海域使用金。
行动合法性核对
-/
def check_a6b684cc7f61_11 : Rule := ⟨"海域使用权人", .lawful, "依法", "缴纳海域使用金"⟩
theorem rule_a6b684cc7f61_11 (e : Evidence) :
    review check_a6b684cc7f61_11 e = .met ↔ fulfilled check_a6b684cc7f61_11 e :=
  met_iff check_a6b684cc7f61_11 e
example : tests check_a6b684cc7f61_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第四十条（节选）　市场监督管理部门、消防救援机构应当根据各自职责加强生产和流通领域、使用领域消防产品的监督检查，
行动与明示依据核对
-/
def check_e341f0e8bb79_40 : Rule := ⟨"市场监督管理部门、消防救援机构", .reference, "根据各自职责", "加强生产和流通领域、使用领域消防产品的监督检查"⟩
theorem rule_e341f0e8bb79_40 (e : Evidence) :
    review check_e341f0e8bb79_40 e = .met ↔ fulfilled check_e341f0e8bb79_40 e :=
  met_iff check_e341f0e8bb79_40 e
example : tests check_e341f0e8bb79_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第二十八条（节选）　市、县（区）人民政府应当逐步建立滨海湿地生态效益补偿机制，
办理程度核对
-/
def check_d34e704fd617_28 : Rule := ⟨"市、县（区）人民政府", .quality, "逐步", "建立滨海湿地生态效益补偿机制"⟩
theorem rule_d34e704fd617_28 (e : Evidence) :
    review check_d34e704fd617_28 e = .met ↔ fulfilled check_d34e704fd617_28 e :=
  met_iff check_d34e704fd617_28 e
example : tests check_d34e704fd617_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十六条（节选）　公共绿地、公益林地土壤改良应当优先使用厨余垃圾资源化利用产品。
行动优先性核对
-/
def check_27144837d422_36 : Rule := ⟨"公共绿地、公益林地土壤改良", .priority, "优先", "使用厨余垃圾资源化利用产品"⟩
theorem rule_27144837d422_36 (e : Evidence) :
    review check_27144837d422_36 e = .met ↔ fulfilled check_27144837d422_36 e :=
  met_iff check_27144837d422_36 e
example : tests check_27144837d422_36 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第六条（节选）　集中式饮用水水源所在地以及输水河流、渠道沿线乡镇（街道）应当依法做好本地集中式饮用水水源保护工作。
行动合法性核对
-/
def check_52b7c05a78a8_6 : Rule := ⟨"集中式饮用水水源所在地以及输水河流、渠道沿线乡镇（街道）", .lawful, "依法", "做好本地集中式饮用水水源保护工作"⟩
theorem rule_52b7c05a78a8_6 (e : Evidence) :
    review check_52b7c05a78a8_6 e = .met ↔ fulfilled check_52b7c05a78a8_6 e :=
  met_iff check_52b7c05a78a8_6 e
example : tests check_52b7c05a78a8_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第七条（节选）　编制石化产业基地总体发展规划，应当依法征求专家和公众意见，
行动合法性核对
-/
def check_b1fcfe8310a3_7 : Rule := ⟨"编制石化产业基地总体发展规划，", .lawful, "依法", "征求专家和公众意见"⟩
theorem rule_b1fcfe8310a3_7 (e : Evidence) :
    review check_b1fcfe8310a3_7 e = .met ↔ fulfilled check_b1fcfe8310a3_7 e :=
  met_iff check_b1fcfe8310a3_7 e
example : tests check_b1fcfe8310a3_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
