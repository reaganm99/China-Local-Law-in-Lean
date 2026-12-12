import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当严格落实国家减税降费政策和省、市减轻经营主体负担的措施，
办理程度核对
-/
def check_6933ba02e798_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .quality, "严格", "落实国家减税降费政策和省、市减轻经营主体负担的措施"⟩
theorem rule_6933ba02e798_21 (e : Evidence) :
    review check_6933ba02e798_21 e = .met ↔ fulfilled check_6933ba02e798_21 e :=
  met_iff check_6933ba02e798_21 e
example : tests check_6933ba02e798_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十四条（节选）　政府部门工作人员应当依法履行职责，
行动合法性核对
-/
def check_6933ba02e798_44 : Rule := ⟨"政府部门工作人员", .lawful, "依法", "履行职责"⟩
theorem rule_6933ba02e798_44 (e : Evidence) :
    review check_6933ba02e798_44 e = .met ↔ fulfilled check_6933ba02e798_44 e :=
  met_iff check_6933ba02e798_44 e
example : tests check_6933ba02e798_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十八条（节选）　市、县（市、区）人民政府应当积极参与长三角养老服务一体化发展，
办理程度核对
-/
def check_b2f8fe3a0bd9_58 : Rule := ⟨"市、县（市、区）人民政府", .quality, "积极", "参与长三角养老服务一体化发展"⟩
theorem rule_b2f8fe3a0bd9_58 (e : Evidence) :
    review check_b2f8fe3a0bd9_58 e = .met ↔ fulfilled check_b2f8fe3a0bd9_58 e :=
  met_iff check_b2f8fe3a0bd9_58 e
example : tests check_b2f8fe3a0bd9_58 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十三条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_3cc0e546483a_13 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_3cc0e546483a_13 (e : Evidence) :
    review check_3cc0e546483a_13 e = .met ↔ fulfilled check_3cc0e546483a_13 e :=
  met_iff check_3cc0e546483a_13 e
example : tests check_3cc0e546483a_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十五条（节选）　市、县（市、区）人民政府有关部门应当严格控制项目立项、规划、设计、建设的安全关口。
办理程度核对
-/
def check_0919c8706069_45 : Rule := ⟨"市、县（市、区）人民政府有关部门", .quality, "严格", "控制项目立项、规划、设计、建设的安全关口"⟩
theorem rule_0919c8706069_45 (e : Evidence) :
    review check_0919c8706069_45 e = .met ↔ fulfilled check_0919c8706069_45 e :=
  met_iff check_0919c8706069_45 e
example : tests check_0919c8706069_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十八条（节选）　旅游主管部门、应急管理部门和其他有关部门应当依法履行旅游安全监管职责。
行动合法性核对
-/
def check_823df23ae0bf_38 : Rule := ⟨"旅游主管部门、应急管理部门和其他有关部门", .lawful, "依法", "履行旅游安全监管职责"⟩
theorem rule_823df23ae0bf_38 (e : Evidence) :
    review check_823df23ae0bf_38 e = .met ↔ fulfilled check_823df23ae0bf_38 e :=
  met_iff check_823df23ae0bf_38 e
example : tests check_823df23ae0bf_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当依法将旅游应急管理纳入政府应急管理体系，
行动合法性核对
-/
def check_823df23ae0bf_39 : Rule := ⟨"市、县（市、区）人民政府", .lawful, "依法", "将旅游应急管理纳入政府应急管理体系"⟩
theorem rule_823df23ae0bf_39 (e : Evidence) :
    review check_823df23ae0bf_39 e = .met ↔ fulfilled check_823df23ae0bf_39 e :=
  met_iff check_823df23ae0bf_39 e
example : tests check_823df23ae0bf_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五条（节选）　残疾人工作联席会议成员单位应当按照各自职责做好残疾人保障工作，
行动与明示依据核对
-/
def check_2b8fd40a3316_5 : Rule := ⟨"残疾人工作联席会议成员单位", .reference, "按照各自职责", "做好残疾人保障工作"⟩
theorem rule_2b8fd40a3316_5 (e : Evidence) :
    review check_2b8fd40a3316_5 e = .met ↔ fulfilled check_2b8fd40a3316_5 e :=
  met_iff check_2b8fd40a3316_5 e
example : tests check_2b8fd40a3316_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第七条（节选）　残疾人的赡养人、抚养人、扶养人、监护人应当依法履行对残疾人的相关义务和职责。
行动合法性核对
-/
def check_2b8fd40a3316_7 : Rule := ⟨"残疾人的赡养人、抚养人、扶养人、监护人", .lawful, "依法", "履行对残疾人的相关义务和职责"⟩
theorem rule_2b8fd40a3316_7 (e : Evidence) :
    review check_2b8fd40a3316_7 e = .met ↔ fulfilled check_2b8fd40a3316_7 e :=
  met_iff check_2b8fd40a3316_7 e
example : tests check_2b8fd40a3316_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十八条（节选）　图书馆和残疾人集中活动的公共读书场所应当积极创造条件，
办理程度核对
-/
def check_2b8fd40a3316_38 : Rule := ⟨"图书馆和残疾人集中活动的公共读书场所", .quality, "积极", "创造条件"⟩
theorem rule_2b8fd40a3316_38 (e : Evidence) :
    review check_2b8fd40a3316_38 e = .met ↔ fulfilled check_2b8fd40a3316_38 e :=
  met_iff check_2b8fd40a3316_38 e
example : tests check_2b8fd40a3316_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第四十一条（节选）　市、县（市、区）人民政府有关主管部门应当依法保障淮剧表演团体、保护单位和代表性传承人的合法权益，
行动合法性核对
-/
def check_d3e36e1a80fc_41 : Rule := ⟨"市、县（市、区）人民政府有关主管部门", .lawful, "依法", "保障淮剧表演团体、保护单位和代表性传承人的合法权益"⟩
theorem rule_d3e36e1a80fc_41 (e : Evidence) :
    review check_d3e36e1a80fc_41 e = .met ↔ fulfilled check_d3e36e1a80fc_41 e :=
  met_iff check_d3e36e1a80fc_41 e
example : tests check_d3e36e1a80fc_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第二十四条（节选）　监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
行动合法性核对
-/
def check_47ce0af61449_24 : Rule := ⟨"监护人", .lawful, "依法", "履行对被监护人安全、文明使用电梯的监护义务"⟩
theorem rule_47ce0af61449_24 (e : Evidence) :
    review check_47ce0af61449_24 e = .met ↔ fulfilled check_47ce0af61449_24 e :=
  met_iff check_47ce0af61449_24 e
example : tests check_47ce0af61449_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当合理利用革命遗址和纪念设施，
办理程度核对
-/
def check_5af94f86c7f5_31 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "利用革命遗址和纪念设施"⟩
theorem rule_5af94f86c7f5_31 (e : Evidence) :
    review check_5af94f86c7f5_31 e = .met ↔ fulfilled check_5af94f86c7f5_31 e :=
  met_iff check_5af94f86c7f5_31 e
example : tests check_5af94f86c7f5_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第二十五条（节选）　市、县（市、区）人民政府水行政主管部门在流域和区域水资源调度中，应当优先保障饮用水供水。
行动优先性核对
-/
def check_10e8fa9cbdc0_25 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门在流域和区域水资源调度中，", .priority, "优先", "保障饮用水供水"⟩
theorem rule_10e8fa9cbdc0_25 (e : Evidence) :
    review check_10e8fa9cbdc0_25 e = .met ↔ fulfilled check_10e8fa9cbdc0_25 e :=
  met_iff check_10e8fa9cbdc0_25 e
example : tests check_10e8fa9cbdc0_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
