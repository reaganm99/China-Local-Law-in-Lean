import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十四条（节选）　市、旗县人民政府根据本地农村经济社会发展水平，按照因地制宜、切实可行的原则，
并列原则分项复核
-/
def check_4e29d5ce8ad7_14 : Rule :=
  ⟨"市、旗县人民政府根据本地农村经济社会发展水平，", "按照", "因地制宜", "切实可行", []⟩
theorem rule_4e29d5ce8ad7_14 (e : Evidence) :
    review check_4e29d5ce8ad7_14 e = .met ↔ confirmed check_4e29d5ce8ad7_14 e :=
  met_iff check_4e29d5ce8ad7_14 e
example : tests check_4e29d5ce8ad7_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第四条（节选）　岱海黄旗海保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持生态优先、科学规划、系统治理、依法管理和永续发展的原则。
多项原则分项复核
-/
def check_2eef9ef52d6b_4 : Rule :=
  ⟨"岱海黄旗海保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "坚持", "生态优先", "科学规划", ["系统治理", "依法管理和永续发展"]⟩
theorem rule_2eef9ef52d6b_4 (e : Evidence) :
    review check_2eef9ef52d6b_4 e = .met ↔ confirmed check_2eef9ef52d6b_4 e :=
  met_iff check_2eef9ef52d6b_4 e
example : tests check_2eef9ef52d6b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第三条（节选）　治理货物运输车辆超限超载工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循政府主导、部门联动、社会监督、长效治理的原则。
多项原则分项复核
-/
def check_bdf1d6c99213_3 : Rule :=
  ⟨"治理货物运输车辆超限超载工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "政府主导", "部门联动", ["社会监督", "长效治理"]⟩
theorem rule_bdf1d6c99213_3 (e : Evidence) :
    review check_bdf1d6c99213_3 e = .met ↔ confirmed check_bdf1d6c99213_3 e :=
  met_iff check_bdf1d6c99213_3 e
example : tests check_bdf1d6c99213_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第三条（节选）　物业管理相关活动应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循党建引领、政府组织、属地管理、业主自治、专业服务的原则。
多项原则分项复核
-/
def check_2220f4bfd8f0_3 : Rule :=
  ⟨"物业管理相关活动应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "党建引领", "政府组织", ["属地管理", "业主自治", "专业服务"]⟩
theorem rule_2220f4bfd8f0_3 (e : Evidence) :
    review check_2220f4bfd8f0_3 e = .met ↔ confirmed check_2220f4bfd8f0_3 e :=
  met_iff check_2220f4bfd8f0_3 e
example : tests check_2220f4bfd8f0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第三条（节选）　粉尘污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，坚持统筹规划、源头防控、防治结合、区域治理协同、损害担责的原则。
多项原则分项复核
-/
def check_0caaa235db99_3 : Rule :=
  ⟨"粉尘污染防治坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，以改善大气环境质量为目标，", "坚持", "统筹规划", "源头防控", ["防治结合", "区域治理协同", "损害担责"]⟩
theorem rule_0caaa235db99_3 (e : Evidence) :
    review check_0caaa235db99_3 e = .met ↔ confirmed check_0caaa235db99_3 e :=
  met_iff check_0caaa235db99_3 e
example : tests check_0caaa235db99_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第二十一条（节选）　本市与呼和浩特市、包头市、鄂尔多斯市实施污染联防联控联治，按照统一规划、统一标准、统一监测、统一防治措施的原则，
多项原则分项复核
-/
def check_0caaa235db99_21 : Rule :=
  ⟨"本市与呼和浩特市、包头市、鄂尔多斯市实施污染联防联控联治，", "按照", "统一规划", "统一标准", ["统一监测", "统一防治措施"]⟩
theorem rule_0caaa235db99_21 (e : Evidence) :
    review check_0caaa235db99_21 e = .met ↔ confirmed check_0caaa235db99_21 e :=
  met_iff check_0caaa235db99_21 e
example : tests check_0caaa235db99_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第四条（节选）　辉腾锡勒草原保护工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循自然恢复为主的方针，坚持生态优先、严格保护、科学规划、合理利用的原则。
多项原则分项复核
-/
def check_7453f5508b8e_4 : Rule :=
  ⟨"辉腾锡勒草原保护工作，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循自然恢复为主的方针，", "坚持", "生态优先", "严格保护", ["科学规划", "合理利用"]⟩
theorem rule_7453f5508b8e_4 (e : Evidence) :
    review check_7453f5508b8e_4 e = .met ↔ confirmed check_7453f5508b8e_4 e :=
  met_iff check_7453f5508b8e_4 e
example : tests check_7453f5508b8e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
