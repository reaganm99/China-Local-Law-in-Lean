import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第七条（节选）　自治区人民代表大会常务委员会根据执法检查年度计划，本着精干、效能、便于活动的原则，
多项原则分项复核
-/
def check_f30a440b444a_7 : Rule :=
  ⟨"自治区人民代表大会常务委员会根据执法检查年度计划，", "本着", "精干", "效能", ["便于活动"]⟩
theorem rule_f30a440b444a_7 (e : Evidence) :
    review check_f30a440b444a_7 e = .met ↔ confirmed check_f30a440b444a_7 e :=
  met_iff check_f30a440b444a_7 e
example : tests check_f30a440b444a_7 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第九条（节选）　中小企业发展专项资金向小型微型企业倾斜，资金管理使用坚持公开、透明、规范的原则，
多项原则分项复核
-/
def check_f0133d5db50e_9 : Rule :=
  ⟨"中小企业发展专项资金向小型微型企业倾斜，资金管理使用", "坚持", "公开", "透明", ["规范"]⟩
theorem rule_f0133d5db50e_9 (e : Evidence) :
    review check_f0133d5db50e_9 e = .met ↔ confirmed check_f0133d5db50e_9 e :=
  met_iff check_f0133d5db50e_9 e
example : tests check_f0133d5db50e_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第三条（节选）　冰川保护应当坚持山水林田湖草沙冰一体化保护，尊重冰川生态系统的自然规律，保持冰川原真风貌，遵循科学规划、统一管理、系统保护、合理利用的原则，
多项原则分项复核
-/
def check_3f3efb4dc3c9_3 : Rule :=
  ⟨"冰川保护应当坚持山水林田湖草沙冰一体化保护，尊重冰川生态系统的自然规律，保持冰川原真风貌，", "遵循", "科学规划", "统一管理", ["系统保护", "合理利用"]⟩
theorem rule_3f3efb4dc3c9_3 (e : Evidence) :
    review check_3f3efb4dc3c9_3 e = .met ↔ confirmed check_3f3efb4dc3c9_3 e :=
  met_iff check_3f3efb4dc3c9_3 e
example : tests check_3f3efb4dc3c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第三条（节选）　固体废物污染环境防治实行预防为主、生态优先、系统治理，坚持减量化、资源化、无害化和污染担责原则。
多项原则分项复核
-/
def check_8ec04bb8721f_3 : Rule :=
  ⟨"固体废物污染环境防治实行预防为主、生态优先、系统治理，", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_8ec04bb8721f_3 (e : Evidence) :
    review check_8ec04bb8721f_3 e = .met ↔ confirmed check_8ec04bb8721f_3 e :=
  met_iff check_8ec04bb8721f_3 e
example : tests check_8ec04bb8721f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第四十一条（节选）　征收土地涉及农村村民住宅的，应当在尊重农村村民意愿的前提下，按照先补偿后搬迁、居住条件有改善的原则，
并列原则分项复核
-/
def check_b0e19c782bc7_41 : Rule :=
  ⟨"征收土地涉及农村村民住宅的，应当在尊重农村村民意愿的前提下，", "按照", "先补偿后搬迁", "居住条件有改善", []⟩
theorem rule_b0e19c782bc7_41 (e : Evidence) :
    review check_b0e19c782bc7_41 e = .met ↔ confirmed check_b0e19c782bc7_41 e :=
  met_iff check_b0e19c782bc7_41 e
example : tests check_b0e19c782bc7_41 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_2baa97a9bbce_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_2baa97a9bbce_4 (e : Evidence) :
    review check_2baa97a9bbce_4 e = .met ↔ confirmed check_2baa97a9bbce_4 e :=
  met_iff check_2baa97a9bbce_4 e
example : tests check_2baa97a9bbce_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三条（节选）　保护、培育、利用森林资源应当尊重自然、顺应自然，坚持生态优先、保护优先、保育结合、可持续发展的原则，
多项原则分项复核
-/
def check_e48b5233847f_3 : Rule :=
  ⟨"保护、培育、利用森林资源应当尊重自然、顺应自然，", "坚持", "生态优先", "保护优先", ["保育结合", "可持续发展"]⟩
theorem rule_e48b5233847f_3 (e : Evidence) :
    review check_e48b5233847f_3 e = .met ↔ confirmed check_e48b5233847f_3 e :=
  met_iff check_e48b5233847f_3 e
example : tests check_e48b5233847f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第二十二条（节选）　红十字会应当充分、高效使用捐赠资金，遵循管理费用、募捐成本等最必要原则，
并列原则分项复核
-/
def check_6a78d5be8e88_22 : Rule :=
  ⟨"红十字会应当充分、高效使用捐赠资金，", "遵循", "管理费用", "募捐成本等最必要", []⟩
theorem rule_6a78d5be8e88_22 (e : Evidence) :
    review check_6a78d5be8e88_22 e = .met ↔ confirmed check_6a78d5be8e88_22 e :=
  met_iff check_6a78d5be8e88_22 e
example : tests check_6a78d5be8e88_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第四条（节选）　布达拉宫文化遗产的保护管理应当坚持统筹规划、保护为主、合理利用、加强监管的原则，
多项原则分项复核
-/
def check_bc75d3aab00d_4 : Rule :=
  ⟨"布达拉宫文化遗产的保护管理应当", "坚持", "统筹规划", "保护为主", ["合理利用", "加强监管"]⟩
theorem rule_bc75d3aab00d_4 (e : Evidence) :
    review check_bc75d3aab00d_4 e = .met ↔ confirmed check_bc75d3aab00d_4 e :=
  met_iff check_bc75d3aab00d_4 e
example : tests check_bc75d3aab00d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四条（节选）　平安建设工作坚持中国共产党的领导，坚持以人民为中心，坚持统筹安全和发展，坚持系统治理、依法治理、综合治理、源头治理和专项治理的原则。
多项原则分项复核
-/
def check_80f33d97f99c_4 : Rule :=
  ⟨"平安建设工作坚持中国共产党的领导，坚持以人民为中心，坚持统筹安全和发展，", "坚持", "系统治理", "依法治理", ["综合治理", "源头治理和专项治理"]⟩
theorem rule_80f33d97f99c_4 (e : Evidence) :
    review check_80f33d97f99c_4 e = .met ↔ confirmed check_80f33d97f99c_4 e :=
  met_iff check_80f33d97f99c_4 e
example : tests check_80f33d97f99c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三条（节选）　无线电管理工作应当坚持党的领导、政府主导、分工负责、科学管理、保护资源、保障安全、促进发展的原则。
多项原则分项复核
-/
def check_0bb85db506d1_3 : Rule :=
  ⟨"无线电管理工作应当", "坚持", "党的领导", "政府主导", ["分工负责", "科学管理", "保护资源", "保障安全", "促进发展"]⟩
theorem rule_0bb85db506d1_3 (e : Evidence) :
    review check_0bb85db506d1_3 e = .met ↔ confirmed check_0bb85db506d1_3 e :=
  met_iff check_0bb85db506d1_3 e
example : tests check_0bb85db506d1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二条（节选）　村民委员会的选举坚持公平、公正、公开直接选举的原则，
多项原则分项复核
-/
def check_86caae73d734_2 : Rule :=
  ⟨"村民委员会的选举", "坚持", "公平", "公正", ["公开直接选举"]⟩
theorem rule_86caae73d734_2 (e : Evidence) :
    review check_86caae73d734_2 e = .met ↔ confirmed check_86caae73d734_2 e :=
  met_iff check_86caae73d734_2 e
example : tests check_86caae73d734_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三条（节选）　流动人口服务管理工作，坚持以人为本、公平对待、优化服务、合理引导、依法管理、以居住地服务管理为主的原则。
多项原则分项复核
-/
def check_485bb695aa8b_3 : Rule :=
  ⟨"流动人口服务管理工作，", "坚持", "以人为本", "公平对待", ["优化服务", "合理引导", "依法管理", "以居住地服务管理为主"]⟩
theorem rule_485bb695aa8b_3 (e : Evidence) :
    review check_485bb695aa8b_3 e = .met ↔ confirmed check_485bb695aa8b_3 e :=
  met_iff check_485bb695aa8b_3 e
example : tests check_485bb695aa8b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第二十六条（节选）　涉案财物价格认定复核工作实行分级管理、属地管辖、逐级复核的原则。
多项原则分项复核
-/
def check_d7f4c34d8333_26 : Rule :=
  ⟨"涉案财物价格认定复核工作", "实行", "分级管理", "属地管辖", ["逐级复核"]⟩
theorem rule_d7f4c34d8333_26 (e : Evidence) :
    review check_d7f4c34d8333_26 e = .met ↔ confirmed check_d7f4c34d8333_26 e :=
  met_iff check_d7f4c34d8333_26 e
example : tests check_d7f4c34d8333_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第三条（节选）　网络信息安全工作坚持中国共产党的领导，坚持总体国家安全观，坚持社会主义核心价值观，坚持铸牢中华民族共同体意识，坚持积极利用、科学发展、依法管理、确保安全的原则。
多项原则分项复核
-/
def check_40f5add89353_3 : Rule :=
  ⟨"网络信息安全工作坚持中国共产党的领导，坚持总体国家安全观，坚持社会主义核心价值观，坚持铸牢中华民族共同体意识，", "坚持", "积极利用", "科学发展", ["依法管理", "确保安全"]⟩
theorem rule_40f5add89353_3 (e : Evidence) :
    review check_40f5add89353_3 e = .met ↔ confirmed check_40f5add89353_3 e :=
  met_iff check_40f5add89353_3 e
example : tests check_40f5add89353_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第三条（节选）　防雷减灾工作，实行安全第一、预防为主、防治结合、统一规划、统一部署、统一管理的原则。
多项原则分项复核
-/
def check_67c3ed3cee5e_3 : Rule :=
  ⟨"防雷减灾工作，", "实行", "安全第一", "预防为主", ["防治结合", "统一规划", "统一部署", "统一管理"]⟩
theorem rule_67c3ed3cee5e_3 (e : Evidence) :
    review check_67c3ed3cee5e_3 e = .met ↔ confirmed check_67c3ed3cee5e_3 e :=
  met_iff check_67c3ed3cee5e_3 e
example : tests check_67c3ed3cee5e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三条（节选）　预算审查监督工作应当坚持党的领导，坚持依法实施、公开透明、全面规范、突出重点、注重实效的原则。
多项原则分项复核
-/
def check_fff913ea8e78_3 : Rule :=
  ⟨"预算审查监督工作应当坚持党的领导，", "坚持", "依法实施", "公开透明", ["全面规范", "突出重点", "注重实效"]⟩
theorem rule_fff913ea8e78_3 (e : Evidence) :
    review check_fff913ea8e78_3 e = .met ↔ confirmed check_fff913ea8e78_3 e :=
  met_iff check_fff913ea8e78_3 e
example : tests check_fff913ea8e78_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
