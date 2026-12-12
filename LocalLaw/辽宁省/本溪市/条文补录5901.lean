import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第二十五条（节选）　城市旧区改建，应遵循加强维护、合理利用、调整布局、逐步改善的原则，
多项原则分项复核
-/
def check_2665932de1b0_25 : Rule :=
  ⟨"城市旧区改建，应", "遵循", "加强维护", "合理利用", ["调整布局", "逐步改善"]⟩
theorem rule_2665932de1b0_25 (e : Evidence) :
    review check_2665932de1b0_25 e = .met ↔ confirmed check_2665932de1b0_25 e :=
  met_iff check_2665932de1b0_25 e
example : tests check_2665932de1b0_25 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十四条（节选）　城市排水遵循雨水、污水分流排放原则。
并列原则分项复核
-/
def check_e302e78354fc_34 : Rule :=
  ⟨"城市排水", "遵循", "雨水", "污水分流排放", []⟩
theorem rule_e302e78354fc_34 (e : Evidence) :
    review check_e302e78354fc_34 e = .met ↔ confirmed check_e302e78354fc_34 e :=
  met_iff check_e302e78354fc_34 e
example : tests check_e302e78354fc_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文节选
第三条（节选）　气象灾害防御工作应当遵循以人为本、预防为主、防抗结合、统筹规划、分工合作、分级负责的原则。
多项原则分项复核
-/
def check_85c3ef75d930_3 : Rule :=
  ⟨"气象灾害防御工作应当", "遵循", "以人为本", "预防为主", ["防抗结合", "统筹规划", "分工合作", "分级负责"]⟩
theorem rule_85c3ef75d930_3 (e : Evidence) :
    review check_85c3ef75d930_3 e = .met ↔ confirmed check_85c3ef75d930_3 e :=
  met_iff check_85c3ef75d930_3 e
example : tests check_85c3ef75d930_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第三条（节选）　水污染防治应当实行城乡统筹、流域管理，坚持预防为主、防治结合、综合治理、生态补偿的原则，
多项原则分项复核
-/
def check_cc71a3922a2c_3 : Rule :=
  ⟨"水污染防治应当实行城乡统筹、流域管理，", "坚持", "预防为主", "防治结合", ["综合治理", "生态补偿"]⟩
theorem rule_cc71a3922a2c_3 (e : Evidence) :
    review check_cc71a3922a2c_3 e = .met ↔ confirmed check_cc71a3922a2c_3 e :=
  met_iff check_cc71a3922a2c_3 e
example : tests check_cc71a3922a2c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第四条（节选）　红色资源保护和传承遵循尊重史实、分类保护、科学规划、合理利用的工作原则。
多项原则分项复核
-/
def check_1358dffe842e_4 : Rule :=
  ⟨"红色资源保护和传承", "遵循", "尊重史实", "分类保护", ["科学规划", "合理利用的工作"]⟩
theorem rule_1358dffe842e_4 (e : Evidence) :
    review check_1358dffe842e_4 e = .met ↔ confirmed check_1358dffe842e_4 e :=
  met_iff check_1358dffe842e_4 e
example : tests check_1358dffe842e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文节选
第十三条（节选）　采矿权人在综合开发利用共伴生矿产资源时，应按照减量化、再利用、资源化的原则，
多项原则分项复核
-/
def check_04824f619835_13 : Rule :=
  ⟨"采矿权人在综合开发利用共伴生矿产资源时，应", "按照", "减量化", "再利用", ["资源化"]⟩
theorem rule_04824f619835_13 (e : Evidence) :
    review check_04824f619835_13 e = .met ↔ confirmed check_04824f619835_13 e :=
  met_iff check_04824f619835_13 e
example : tests check_04824f619835_13 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪市野生鱼类保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8fb3d9d24d9
原文节选
第三条（节选）　野生鱼类保护坚持保护优先、严格监管、规范经营的原则。
多项原则分项复核
-/
def check_cb6c914ff5f0_3 : Rule :=
  ⟨"野生鱼类保护", "坚持", "保护优先", "严格监管", ["规范经营"]⟩
theorem rule_cb6c914ff5f0_3 (e : Evidence) :
    review check_cb6c914ff5f0_3 e = .met ↔ confirmed check_cb6c914ff5f0_3 e :=
  met_iff check_cb6c914ff5f0_3 e
example : tests check_cb6c914ff5f0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第七条（节选）　环城森林公园坚持统一规划、严格保护、合理利用和兼顾生态、社会、经济效益的原则。
多项原则分项复核
-/
def check_98ce71ba8d75_7 : Rule :=
  ⟨"环城森林公园", "坚持", "统一规划", "严格保护", ["合理利用和兼顾生态", "社会", "经济效益"]⟩
theorem rule_98ce71ba8d75_7 (e : Evidence) :
    review check_98ce71ba8d75_7 e = .met ↔ confirmed check_98ce71ba8d75_7 e :=
  met_iff check_98ce71ba8d75_7 e
example : tests check_98ce71ba8d75_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
