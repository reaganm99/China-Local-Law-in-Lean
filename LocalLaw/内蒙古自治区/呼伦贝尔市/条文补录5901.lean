import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第三条（节选）　历史建筑的保护应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，培育和践行社会主义核心价值观，遵循统筹规划、严格保护、科学管理、合理利用的原则，
多项原则分项复核
-/
def check_52afc730ab25_3 : Rule :=
  ⟨"历史建筑的保护应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，培育和践行社会主义核心价值观，", "遵循", "统筹规划", "严格保护", ["科学管理", "合理利用"]⟩
theorem rule_52afc730ab25_3 (e : Evidence) :
    review check_52afc730ab25_3 e = .met ↔ confirmed check_52afc730ab25_3 e :=
  met_iff check_52afc730ab25_3 e
example : tests check_52afc730ab25_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第三条（节选）　祭祀管理工作应当坚持以铸牢中华民族共同体意识为工作主线，坚持教育引导、综合治理、疏堵结合的原则，
多项原则分项复核
-/
def check_d0747b4b4e1d_3 : Rule :=
  ⟨"祭祀管理工作应当坚持以铸牢中华民族共同体意识为工作主线，", "坚持", "教育引导", "综合治理", ["疏堵结合"]⟩
theorem rule_d0747b4b4e1d_3 (e : Evidence) :
    review check_d0747b4b4e1d_3 e = .met ↔ confirmed check_d0747b4b4e1d_3 e :=
  met_iff check_d0747b4b4e1d_3 e
example : tests check_d0747b4b4e1d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第三条（节选）　樟子松及其生存环境的保护，应当坚持生态优先、绿色发展理念，坚持政府主导、部门主管、公众参与和保护优先、科学监管、合理利用的原则。
多项原则分项复核
-/
def check_4df1c9f4b6f0_3 : Rule :=
  ⟨"樟子松及其生存环境的保护，应当坚持生态优先、绿色发展理念，", "坚持", "政府主导", "部门主管", ["公众参与和保护优先", "科学监管", "合理利用"]⟩
theorem rule_4df1c9f4b6f0_3 (e : Evidence) :
    review check_4df1c9f4b6f0_3 e = .met ↔ confirmed check_4df1c9f4b6f0_3 e :=
  met_iff check_4df1c9f4b6f0_3 e
example : tests check_4df1c9f4b6f0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三条（节选）　电梯安全管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循安全第一、预防为主、综合治理、权责明确、便民高效的原则。
多项原则分项复核
-/
def check_cfd7fc1dd184_3 : Rule :=
  ⟨"电梯安全管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "安全第一", "预防为主", ["综合治理", "权责明确", "便民高效"]⟩
theorem rule_cfd7fc1dd184_3 (e : Evidence) :
    review check_cfd7fc1dd184_3 e = .met ↔ confirmed check_cfd7fc1dd184_3 e :=
  met_iff check_cfd7fc1dd184_3 e
example : tests check_cfd7fc1dd184_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第四条（节选）　绿色矿山建设应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府主导、部门协作、分类指导、企业主建、社会监督的原则。
多项原则分项复核
-/
def check_9440267c77ff_4 : Rule :=
  ⟨"绿色矿山建设应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "坚持", "政府主导", "部门协作", ["分类指导", "企业主建", "社会监督"]⟩
theorem rule_9440267c77ff_4 (e : Evidence) :
    review check_9440267c77ff_4 e = .met ↔ confirmed check_9440267c77ff_4 e :=
  met_iff check_9440267c77ff_4 e
example : tests check_9440267c77ff_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第三条（节选）　集中式饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，坚持科学规划、预防为主、生态优先、绿色发展、系统治理、确保安全、分级负责、属地管理的原则。
多项原则分项复核
-/
def check_0e6a442b04a8_3 : Rule :=
  ⟨"集中式饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "坚持", "科学规划", "预防为主", ["生态优先", "绿色发展", "系统治理", "确保安全", "分级负责", "属地管理"]⟩
theorem rule_0e6a442b04a8_3 (e : Evidence) :
    review check_0e6a442b04a8_3 e = .met ↔ confirmed check_0e6a442b04a8_3 e :=
  met_iff check_0e6a442b04a8_3 e
example : tests check_0e6a442b04a8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
