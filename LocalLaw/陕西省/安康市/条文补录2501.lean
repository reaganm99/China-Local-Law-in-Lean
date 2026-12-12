import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十五条（节选）　市12345热线工作人员接听服务对象来电时，应当认真听取服务对象陈述，
办理程度核对
-/
def check_59eb8441898c_15 : Rule := ⟨"市12345热线工作人员接听服务对象来电时，", .quality, "认真", "听取服务对象陈述"⟩
theorem rule_59eb8441898c_15 (e : Evidence) :
    review check_59eb8441898c_15 e = .met ↔ fulfilled check_59eb8441898c_15 e :=
  met_iff check_59eb8441898c_15 e
example : tests check_59eb8441898c_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第七条（节选）　餐饮行业协会、商会应当依法制定、实施反餐饮浪费等相关团体标准和行业自律规范，
行动合法性核对
-/
def check_c455d5cc0af8_7 : Rule := ⟨"餐饮行业协会、商会", .lawful, "依法", "制定、实施反餐饮浪费等相关团体标准和行业自律规范"⟩
theorem rule_c455d5cc0af8_7 (e : Evidence) :
    review check_c455d5cc0af8_7 e = .met ↔ fulfilled check_c455d5cc0af8_7 e :=
  met_iff check_c455d5cc0af8_7 e
example : tests check_c455d5cc0af8_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五十一条（节选）　市人民代表大会常务委员会编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_3ecba978946f_51 : Rule := ⟨"市人民代表大会常务委员会编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_3ecba978946f_51 (e : Evidence) :
    review check_3ecba978946f_51 e = .met ↔ fulfilled check_3ecba978946f_51 e :=
  met_iff check_3ecba978946f_51 e
example : tests check_3ecba978946f_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第五条（节选）　防汛指挥机构成员单位应当按照各自职责落实暴雨灾害预警与响应措施，
行动与明示依据核对
-/
def check_4936727d4114_5 : Rule := ⟨"防汛指挥机构成员单位", .reference, "按照各自职责", "落实暴雨灾害预警与响应措施"⟩
theorem rule_4936727d4114_5 (e : Evidence) :
    review check_4936727d4114_5 e = .met ↔ fulfilled check_4936727d4114_5 e :=
  met_iff check_4936727d4114_5 e
example : tests check_4936727d4114_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十三条（节选）　属于重大公共建设项目的，还应当按照规定履行重大行政决策程序。
行动与明示依据核对
-/
def check_f31e7a2909a0_13 : Rule := ⟨"属于重大公共建设项目的，还", .reference, "按照规定", "履行重大行政决策程序"⟩
theorem rule_f31e7a2909a0_13 (e : Evidence) :
    review check_f31e7a2909a0_13 e = .met ↔ fulfilled check_f31e7a2909a0_13 e :=
  met_iff check_f31e7a2909a0_13 e
example : tests check_f31e7a2909a0_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第十四条（节选）　在凤堰梯田保护区域内进行生产建设项目，建设单位应当严格执行依法批准的水土保持方案。
办理程度核对
-/
def check_f31e7a2909a0_14 : Rule := ⟨"在凤堰梯田保护区域内进行生产建设项目，建设单位", .quality, "严格", "执行依法批准的水土保持方案"⟩
theorem rule_f31e7a2909a0_14 (e : Evidence) :
    review check_f31e7a2909a0_14 e = .met ↔ fulfilled check_f31e7a2909a0_14 e :=
  met_iff check_f31e7a2909a0_14 e
example : tests check_f31e7a2909a0_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十二条（节选）　凤堰梯田保护区域内的殡葬活动应当依法规范管理。
行动合法性核对
-/
def check_f31e7a2909a0_22 : Rule := ⟨"凤堰梯田保护区域内的殡葬活动", .lawful, "依法", "规范管理"⟩
theorem rule_f31e7a2909a0_22 (e : Evidence) :
    review check_f31e7a2909a0_22 e = .met ↔ fulfilled check_f31e7a2909a0_22 e :=
  met_iff check_f31e7a2909a0_22 e
example : tests check_f31e7a2909a0_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当逐步建立以产业生态化和生态产业化为主体的生态经济体系，
办理程度核对
-/
def check_5d7e0c0b3893_31 : Rule := ⟨"市、县（市、区）人民政府", .quality, "逐步", "建立以产业生态化和生态产业化为主体的生态经济体系"⟩
theorem rule_5d7e0c0b3893_31 (e : Evidence) :
    review check_5d7e0c0b3893_31 e = .met ↔ fulfilled check_5d7e0c0b3893_31 e :=
  met_iff check_5d7e0c0b3893_31 e
example : tests check_5d7e0c0b3893_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当合理利用旅游资源，
办理程度核对
-/
def check_5d7e0c0b3893_38 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "利用旅游资源"⟩
theorem rule_5d7e0c0b3893_38 (e : Evidence) :
    review check_5d7e0c0b3893_38 e = .met ↔ fulfilled check_5d7e0c0b3893_38 e :=
  met_iff check_5d7e0c0b3893_38 e
example : tests check_5d7e0c0b3893_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第十三条（节选）　市、县（市、区）人民政府应当合理利用自然资源和人文资源，
办理程度核对
-/
def check_4bfbf97d6eb8_13 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "利用自然资源和人文资源"⟩
theorem rule_4bfbf97d6eb8_13 (e : Evidence) :
    review check_4bfbf97d6eb8_13 e = .met ↔ fulfilled check_4bfbf97d6eb8_13 e :=
  met_iff check_4bfbf97d6eb8_13 e
example : tests check_4bfbf97d6eb8_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十八条（节选）　其保护范围和建设控制地带内应当严格控制项目建设和工程施工，
办理程度核对
-/
def check_279066df337a_18 : Rule := ⟨"其保护范围和建设控制地带内", .quality, "严格", "控制项目建设和工程施工"⟩
theorem rule_279066df337a_18 (e : Evidence) :
    review check_279066df337a_18 e = .met ↔ fulfilled check_279066df337a_18 e :=
  met_iff check_279066df337a_18 e
example : tests check_279066df337a_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十条（节选）　党校（行政学院）、干部教育培训机构应当合理利用红色文化遗存组织开展教学活动，
办理程度核对
-/
def check_279066df337a_30 : Rule := ⟨"党校（行政学院）、干部教育培训机构", .quality, "合理", "利用红色文化遗存组织开展教学活动"⟩
theorem rule_279066df337a_30 (e : Evidence) :
    review check_279066df337a_30 e = .met ↔ fulfilled check_279066df337a_30 e :=
  met_iff check_279066df337a_30 e
example : tests check_279066df337a_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
