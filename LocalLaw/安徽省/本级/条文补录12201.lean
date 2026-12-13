import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《安徽省人民代表大会及其常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bea140abc
原文节选
第一条（节选）　为加强人民代表大会制度建设，健全社会主义民主法制，密切地方国家权力机关与人民群众的联系，便于公民了解省人民代表大会及其常务委员会（以下简称省人大及其常委会）行使地方国家权力的工作情况，根据《安徽省人民代表大会议事规则》的有关规定，制定本办法。
制定目的与明列依据核对
-/
def check_0d81353fb96d_1 : Rule :=
  ⟨["加强人民代表大会制度建设", "健全社会主义民主法制", "密切地方国家权力机关与人民群众的联系", "便于公民了解省人民代表大会及其常务委员会（以下简称省人大及其常委会）行使地方国家权力的工作情况"], some "根据《安徽省人民代表大会议事规则》的有关规定", none⟩
theorem rule_0d81353fb96d_1 (e : Review) :
    linked check_0d81353fb96d_1 e = true ↔ e.sameVersion = true ∧ check_0d81353fb96d_1.goals ≠ [] ∧
      (∀ g ∈ check_0d81353fb96d_1.goals, e.supported g = true) ∧
      (∀ s, check_0d81353fb96d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0d81353fb96d_1.background = some s → e.identified s = true) :=
  linked_iff check_0d81353fb96d_1 e
set_option maxRecDepth 4096 in
example : tests check_0d81353fb96d_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第一条（节选）　为了做好省人民代表大会常务委员会任免地方国家机关工作人员的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》和相关法律，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_71f958398023_1 : Rule :=
  ⟨["做好省人民代表大会常务委员会任免地方国家机关工作人员的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》和相关法律", some "结合本省实际"⟩
theorem rule_71f958398023_1 (e : Review) :
    linked check_71f958398023_1 e = true ↔ e.sameVersion = true ∧ check_71f958398023_1.goals ≠ [] ∧
      (∀ g ∈ check_71f958398023_1.goals, e.supported g = true) ∧
      (∀ s, check_71f958398023_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_71f958398023_1.background = some s → e.identified s = true) :=
  linked_iff check_71f958398023_1 e
set_option maxRecDepth 4096 in
example : tests check_71f958398023_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，推进长三角政务服务“一网通办”，更好满足企业和个人办事需求，促进市场化、法治化、国际化一流营商环境建设，推动经济社会高质量发展，根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_d681ea955b8e_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "推进长三角政务服务“一网通办”", "更好满足企业和个人办事需求", "促进市场化、法治化、国际化一流营商环境建设", "推动经济社会高质量发展"], some "根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》", some "结合本省实际"⟩
theorem rule_d681ea955b8e_1 (e : Review) :
    linked check_d681ea955b8e_1 e = true ↔ e.sameVersion = true ∧ check_d681ea955b8e_1.goals ≠ [] ∧
      (∀ g ∈ check_d681ea955b8e_1.goals, e.supported g = true) ∧
      (∀ s, check_d681ea955b8e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d681ea955b8e_1.background = some s → e.identified s = true) :=
  linked_iff check_d681ea955b8e_1 e
set_option maxRecDepth 4096 in
example : tests check_d681ea955b8e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
原文节选
第一条（节选）　为增强全民绿化意识，推动全民义务植树运动的开展，加速我省国土绿化进程，根据五届全国人大四次会议《关于开展全民义务植树运动的决议》和《中华人民共和国森林法》等有关法律、法规，结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_79391f39f5c7_1 : Rule :=
  ⟨["增强全民绿化意识", "推动全民义务植树运动的开展", "加速我省国土绿化进程"], some "根据五届全国人大四次会议《关于开展全民义务植树运动的决议》和《中华人民共和国森林法》等有关法律、法规", some "结合我省实际"⟩
theorem rule_79391f39f5c7_1 (e : Review) :
    linked check_79391f39f5c7_1 e = true ↔ e.sameVersion = true ∧ check_79391f39f5c7_1.goals ≠ [] ∧
      (∀ g ∈ check_79391f39f5c7_1.goals, e.supported g = true) ∧
      (∀ s, check_79391f39f5c7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_79391f39f5c7_1.background = some s → e.identified s = true) :=
  linked_iff check_79391f39f5c7_1 e
set_option maxRecDepth 4096 in
example : tests check_79391f39f5c7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第一条（节选）　为了加强农作物种子管理，保护和利用种质资源，保证种子质量，规范种子选育、生产、经营和使用行为，维护种子选育者、生产者、经营者和使用者的合法权益，促进农业结构调整和农业生产的发展，根据《中华人民共和国种子法》（以下简称《种子法》）等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_13d312b14424_1 : Rule :=
  ⟨["加强农作物种子管理", "保护和利用种质资源", "保证种子质量", "规范种子选育、生产、经营和使用行为", "维护种子选育者、生产者、经营者和使用者的合法权益", "促进农业结构调整和农业生产的发展"], some "根据《中华人民共和国种子法》（以下简称《种子法》）等法律、行政法规", some "结合本省实际"⟩
theorem rule_13d312b14424_1 (e : Review) :
    linked check_13d312b14424_1 e = true ↔ e.sameVersion = true ∧ check_13d312b14424_1.goals ≠ [] ∧
      (∀ g ∈ check_13d312b14424_1.goals, e.supported g = true) ∧
      (∀ s, check_13d312b14424_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_13d312b14424_1.background = some s → e.identified s = true) :=
  linked_iff check_13d312b14424_1 e
set_option maxRecDepth 4096 in
example : tests check_13d312b14424_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第一条（节选）　为了加强凌家滩遗址的保护，继承优秀传统文化，让文化遗产惠及人民群众，根据《中华人民共和国文物保护法》等有关法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a3468dc7078a_1 : Rule :=
  ⟨["加强凌家滩遗址的保护", "继承优秀传统文化", "让文化遗产惠及人民群众"], some "根据《中华人民共和国文物保护法》等有关法律、行政法规", some "结合实际"⟩
theorem rule_a3468dc7078a_1 (e : Review) :
    linked check_a3468dc7078a_1 e = true ↔ e.sameVersion = true ∧ check_a3468dc7078a_1.goals ≠ [] ∧
      (∀ g ∈ check_a3468dc7078a_1.goals, e.supported g = true) ∧
      (∀ s, check_a3468dc7078a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3468dc7078a_1.background = some s → e.identified s = true) :=
  linked_iff check_a3468dc7078a_1 e
set_option maxRecDepth 4096 in
example : tests check_a3468dc7078a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第一条（节选）　为规范城市房地产交易行为，维护房地产市场秩序，保障房地产交易当事人的合法权益，根据《中华人民共和国城市房地产管理法》第四章和国务院《城市房地产开发经营管理条例》等有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3134aba95732_1 : Rule :=
  ⟨["规范城市房地产交易行为", "维护房地产市场秩序", "保障房地产交易当事人的合法权益"], some "根据《中华人民共和国城市房地产管理法》第四章和国务院《城市房地产开发经营管理条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_3134aba95732_1 (e : Review) :
    linked check_3134aba95732_1 e = true ↔ e.sameVersion = true ∧ check_3134aba95732_1.goals ≠ [] ∧
      (∀ g ∈ check_3134aba95732_1.goals, e.supported g = true) ∧
      (∀ s, check_3134aba95732_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3134aba95732_1.background = some s → e.identified s = true) :=
  linked_iff check_3134aba95732_1 e
set_option maxRecDepth 4096 in
example : tests check_3134aba95732_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第一条（节选）　为了对基本农田实行特殊保护，稳定耕地面积，促进农业生产和国民经济持续、快速、健康发展，根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国农业法》和国务院《基本农田保护条例》以及有关法律、法规的规定，结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_65c0a827f5db_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "稳定耕地面积", "促进农业生产和国民经济持续、快速、健康发展"], some "根据《中华人民共和国土地管理法》（以下简称《土地管理法》）、《中华人民共和国农业法》和国务院《基本农田保护条例》以及有关法律、法规的规定", some "结合我省实际"⟩
theorem rule_65c0a827f5db_1 (e : Review) :
    linked check_65c0a827f5db_1 e = true ↔ e.sameVersion = true ∧ check_65c0a827f5db_1.goals ≠ [] ∧
      (∀ g ∈ check_65c0a827f5db_1.goals, e.supported g = true) ∧
      (∀ s, check_65c0a827f5db_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65c0a827f5db_1.background = some s → e.identified s = true) :=
  linked_iff check_65c0a827f5db_1 e
set_option maxRecDepth 4096 in
example : tests check_65c0a827f5db_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省实施《中华人民共和国产品质量法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761cf0d35d402e
原文节选
第一条（节选）　为了实施《中华人民共和国产品质量法》，结合本省实际，制定本规定。
制定目的与本地前提核对
-/
def check_2ddd2eea2da8_1 : Rule :=
  ⟨["实施《中华人民共和国产品质量法》"], none, some "结合本省实际"⟩
theorem rule_2ddd2eea2da8_1 (e : Review) :
    linked check_2ddd2eea2da8_1 e = true ↔ e.sameVersion = true ∧ check_2ddd2eea2da8_1.goals ≠ [] ∧
      (∀ g ∈ check_2ddd2eea2da8_1.goals, e.supported g = true) ∧
      (∀ s, check_2ddd2eea2da8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ddd2eea2da8_1.background = some s → e.identified s = true) :=
  linked_iff check_2ddd2eea2da8_1 e
set_option maxRecDepth 4096 in
example : tests check_2ddd2eea2da8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第一条（节选）　为了实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_b5b9dd7015e2_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_b5b9dd7015e2_1 (e : Review) :
    linked check_b5b9dd7015e2_1 e = true ↔ e.sameVersion = true ∧ check_b5b9dd7015e2_1.goals ≠ [] ∧
      (∀ g ∈ check_b5b9dd7015e2_1.goals, e.supported g = true) ∧
      (∀ s, check_b5b9dd7015e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b5b9dd7015e2_1.background = some s → e.identified s = true) :=
  linked_iff check_b5b9dd7015e2_1 e
set_option maxRecDepth 4096 in
example : tests check_b5b9dd7015e2_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第一条（节选）　为了加强市政设施管理，充分发挥市政设施功能，打造宜居、韧性、智慧城市，推动高质量发展，根据国务院《城市道路管理条例》《城镇排水与污水处理条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e721475e534e_1 : Rule :=
  ⟨["加强市政设施管理", "充分发挥市政设施功能", "打造宜居、韧性、智慧城市", "推动高质量发展"], some "根据国务院《城市道路管理条例》《城镇排水与污水处理条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e721475e534e_1 (e : Review) :
    linked check_e721475e534e_1 e = true ↔ e.sameVersion = true ∧ check_e721475e534e_1.goals ≠ [] ∧
      (∀ g ∈ check_e721475e534e_1.goals, e.supported g = true) ∧
      (∀ s, check_e721475e534e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e721475e534e_1.background = some s → e.identified s = true) :=
  linked_iff check_e721475e534e_1 e
set_option maxRecDepth 4096 in
example : tests check_e721475e534e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第一条（节选）　为繁荣技术市场，促进科学技术成果向现实生产力转化，加强技术市场管理，规范技术交易行为，保障技术交易当事人的合法权益，根据《中华人民共和国科学技术进步法》及国家有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ddacd40fa304_1 : Rule :=
  ⟨["繁荣技术市场", "促进科学技术成果向现实生产力转化", "加强技术市场管理", "规范技术交易行为", "保障技术交易当事人的合法权益"], some "根据《中华人民共和国科学技术进步法》及国家有关法律、法规", some "结合本省实际"⟩
theorem rule_ddacd40fa304_1 (e : Review) :
    linked check_ddacd40fa304_1 e = true ↔ e.sameVersion = true ∧ check_ddacd40fa304_1.goals ≠ [] ∧
      (∀ g ∈ check_ddacd40fa304_1.goals, e.supported g = true) ∧
      (∀ s, check_ddacd40fa304_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ddacd40fa304_1.background = some s → e.identified s = true) :=
  linked_iff check_ddacd40fa304_1 e
set_option maxRecDepth 4096 in
example : tests check_ddacd40fa304_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第一条（节选）　为了规范水路运输经营行为，维护水路运输市场秩序，保障水路运输安全，保护水路运输当事人的合法权益，促进水路运输业持续健康发展，根据国务院《国内水路运输管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ecdabc431c35_1 : Rule :=
  ⟨["规范水路运输经营行为", "维护水路运输市场秩序", "保障水路运输安全", "保护水路运输当事人的合法权益", "促进水路运输业持续健康发展"], some "根据国务院《国内水路运输管理条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ecdabc431c35_1 (e : Review) :
    linked check_ecdabc431c35_1 e = true ↔ e.sameVersion = true ∧ check_ecdabc431c35_1.goals ≠ [] ∧
      (∀ g ∈ check_ecdabc431c35_1.goals, e.supported g = true) ∧
      (∀ s, check_ecdabc431c35_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ecdabc431c35_1.background = some s → e.identified s = true) :=
  linked_iff check_ecdabc431c35_1 e
set_option maxRecDepth 4096 in
example : tests check_ecdabc431c35_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第一条（节选）　为了治理货物运输车辆超限超载，保护人民群众生命和财产安全，保障公路完好、畅通，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_63873c4e4175_1 : Rule :=
  ⟨["治理货物运输车辆超限超载", "保护人民群众生命和财产安全", "保障公路完好、畅通"], some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_63873c4e4175_1 (e : Review) :
    linked check_63873c4e4175_1 e = true ↔ e.sameVersion = true ∧ check_63873c4e4175_1.goals ≠ [] ∧
      (∀ g ∈ check_63873c4e4175_1.goals, e.supported g = true) ∧
      (∀ s, check_63873c4e4175_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_63873c4e4175_1.background = some s → e.identified s = true) :=
  linked_iff check_63873c4e4175_1 e
set_option maxRecDepth 4096 in
example : tests check_63873c4e4175_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第一条（节选）　为治理义务教育阶段的乱收费，减轻学校和学生家庭的经济负担，保障适龄儿童、少年完成义务教育，根据国家有关法律法规，制定本条例。
制定目的与明列依据核对
-/
def check_6a0d08999792_1 : Rule :=
  ⟨["治理义务教育阶段的乱收费", "减轻学校和学生家庭的经济负担", "保障适龄儿童、少年完成义务教育"], some "根据国家有关法律法规", none⟩
theorem rule_6a0d08999792_1 (e : Review) :
    linked check_6a0d08999792_1 e = true ↔ e.sameVersion = true ∧ check_6a0d08999792_1.goals ≠ [] ∧
      (∀ g ∈ check_6a0d08999792_1.goals, e.supported g = true) ∧
      (∀ s, check_6a0d08999792_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6a0d08999792_1.background = some s → e.identified s = true) :=
  linked_iff check_6a0d08999792_1 e
set_option maxRecDepth 4096 in
example : tests check_6a0d08999792_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
