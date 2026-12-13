import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三条（节选）　人口与计划生育工作坚持以人为本、均衡发展、法治保障、统筹推进的原则。
多项原则分项复核
-/
def check_d5e54530b5b8_3 : Rule :=
  ⟨"人口与计划生育工作", "坚持", "以人为本", "均衡发展", ["法治保障", "统筹推进"]⟩
theorem rule_d5e54530b5b8_3 (e : Evidence) :
    review check_d5e54530b5b8_3 e = .met ↔ confirmed check_d5e54530b5b8_3 e :=
  met_iff check_d5e54530b5b8_3 e
example : tests check_d5e54530b5b8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第三条（节选）　固体废物污染环境防治坚持源头防治优先，遵循减量化、资源化、无害化和污染担责原则。
多项原则分项复核
-/
def check_81eb94a0b204_3 : Rule :=
  ⟨"固体废物污染环境防治坚持源头防治优先，", "遵循", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_81eb94a0b204_3 (e : Evidence) :
    review check_81eb94a0b204_3 e = .met ↔ confirmed check_81eb94a0b204_3 e :=
  met_iff check_81eb94a0b204_3 e
example : tests check_81eb94a0b204_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第二十七条（节选）　市容环境卫生行政主管部门应当按照不影响市容环境卫生、安全、道路通行和方便居民生活的原则，
多项原则分项复核
-/
def check_788d88d6087e_27 : Rule :=
  ⟨"市容环境卫生行政主管部门应当", "按照", "不影响市容环境卫生", "安全", ["道路通行和方便居民生活"]⟩
theorem rule_788d88d6087e_27 (e : Evidence) :
    review check_788d88d6087e_27 e = .met ↔ confirmed check_788d88d6087e_27 e :=
  met_iff check_788d88d6087e_27 e
example : tests check_788d88d6087e_27 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十七条（节选）　非税收入收缴的代理银行，应当由县级以上人民政府财政部门按照公开、公平、公正和方便缴款的原则，
多项原则分项复核
-/
def check_fbc7bc9088fc_17 : Rule :=
  ⟨"非税收入收缴的代理银行，应当由县级以上人民政府财政部门", "按照", "公开", "公平", ["公正和方便缴款"]⟩
theorem rule_fbc7bc9088fc_17 (e : Evidence) :
    review check_fbc7bc9088fc_17 e = .met ↔ confirmed check_fbc7bc9088fc_17 e :=
  met_iff check_fbc7bc9088fc_17 e
example : tests check_fbc7bc9088fc_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第四条（节选）　机动车和非道路移动机械排放污染防治坚持源头防控、标本兼治、综合治理、突出重点、联防联控的原则。
多项原则分项复核
-/
def check_5131b4984288_4 : Rule :=
  ⟨"机动车和非道路移动机械排放污染防治", "坚持", "源头防控", "标本兼治", ["综合治理", "突出重点", "联防联控"]⟩
theorem rule_5131b4984288_4 (e : Evidence) :
    review check_5131b4984288_4 e = .met ↔ confirmed check_5131b4984288_4 e :=
  met_iff check_5131b4984288_4 e
example : tests check_5131b4984288_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第八条（节选）　自治区人民政府畜牧兽医主管部门应当会同环境保护、城乡规划、民族事务等主管部门，依据自治区空间规划，按照合理布局、适当集中、有利流通、方便群众、保护环境的原则，
多项原则分项复核
-/
def check_1c587638c036_8 : Rule :=
  ⟨"自治区人民政府畜牧兽医主管部门应当会同环境保护、城乡规划、民族事务等主管部门，依据自治区空间规划，", "按照", "合理布局", "适当集中", ["有利流通", "方便群众", "保护环境"]⟩
theorem rule_1c587638c036_8 (e : Evidence) :
    review check_1c587638c036_8 e = .met ↔ confirmed check_1c587638c036_8 e :=
  met_iff check_1c587638c036_8 e
example : tests check_1c587638c036_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
