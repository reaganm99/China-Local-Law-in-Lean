import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第一条（节选）　为了推进和保障中国（河南）自由贸易试验区建设，推动更深层次改革，实行更高水平开放，融入新发展格局和“一带一路”建设，根据有关法律、行政法规和国务院《中国（河南）自由贸易试验区总体方案》（以下简称《总体方案》），结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_47349151b751_1 : Rule :=
  ⟨["推进和保障中国（河南）自由贸易试验区建设", "推动更深层次改革", "实行更高水平开放", "融入新发展格局和“一带一路”建设"], some "根据有关法律、行政法规和国务院《中国（河南）自由贸易试验区总体方案》（以下简称《总体方案》）", some "结合本省实际"⟩
theorem rule_47349151b751_1 (e : Review) :
    linked check_47349151b751_1 e = true ↔ e.sameVersion = true ∧ check_47349151b751_1.goals ≠ [] ∧
      (∀ g ∈ check_47349151b751_1.goals, e.supported g = true) ∧
      (∀ s, check_47349151b751_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_47349151b751_1.background = some s → e.identified s = true) :=
  linked_iff check_47349151b751_1 e
set_option maxRecDepth 4096 in
example : tests check_47349151b751_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第一条（节选）　为了规范和保障省人民代表大会常务委员会济源产城融合示范区工作委员会（以下简称济源示范区人大工委）依法行使职权，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c4b9f16e0b73_1 : Rule :=
  ⟨["规范和保障省人民代表大会常务委员会济源产城融合示范区工作委员会（以下简称济源示范区人大工委）依法行使职权"], some "根据有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_c4b9f16e0b73_1 (e : Review) :
    linked check_c4b9f16e0b73_1 e = true ↔ e.sameVersion = true ∧ check_c4b9f16e0b73_1.goals ≠ [] ∧
      (∀ g ∈ check_c4b9f16e0b73_1.goals, e.supported g = true) ∧
      (∀ s, check_c4b9f16e0b73_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c4b9f16e0b73_1.background = some s → e.identified s = true) :=
  linked_iff check_c4b9f16e0b73_1 e
set_option maxRecDepth 4096 in
example : tests check_c4b9f16e0b73_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第一条（节选）　为了保障和规范河南省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他相关法律，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_3f32698cdd79_1 : Rule :=
  ⟨["保障和规范河南省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他相关法律", some "结合本省实际"⟩
theorem rule_3f32698cdd79_1 (e : Review) :
    linked check_3f32698cdd79_1 e = true ↔ e.sameVersion = true ∧ check_3f32698cdd79_1.goals ≠ [] ∧
      (∀ g ∈ check_3f32698cdd79_1.goals, e.supported g = true) ∧
      (∀ s, check_3f32698cdd79_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f32698cdd79_1.background = some s → e.identified s = true) :=
  linked_iff check_3f32698cdd79_1 e
set_option maxRecDepth 4096 in
example : tests check_3f32698cdd79_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，激发市场活力，融入服务全国统一大市场，推动经济社会高质量发展，根据《中华人民共和国民法典》和国务院《优化营商环境条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_691b26ad3739_1 : Rule :=
  ⟨["持续优化营商环境", "维护经营主体合法权益", "激发市场活力", "融入服务全国统一大市场", "推动经济社会高质量发展"], some "根据《中华人民共和国民法典》和国务院《优化营商环境条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_691b26ad3739_1 (e : Review) :
    linked check_691b26ad3739_1 e = true ↔ e.sameVersion = true ∧ check_691b26ad3739_1.goals ≠ [] ∧
      (∀ g ∈ check_691b26ad3739_1.goals, e.supported g = true) ∧
      (∀ s, check_691b26ad3739_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_691b26ad3739_1.background = some s → e.identified s = true) :=
  linked_iff check_691b26ad3739_1 e
set_option maxRecDepth 4096 in
example : tests check_691b26ad3739_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第一条（节选）　为了促进科技成果向现实生产力转化，规范科技成果转化活动，加速科学技术进步，实施创新驱动发展和科技兴豫战略，推动经济建设和社会发展,根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规,结合本省实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_42ea0b1b1720_1 : Rule :=
  ⟨["促进科技成果向现实生产力转化", "规范科技成果转化活动", "加速科学技术进步", "实施创新驱动发展和科技兴豫战略", "推动经济建设和社会发展"], some "根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_42ea0b1b1720_1 (e : Review) :
    linked check_42ea0b1b1720_1 e = true ↔ e.sameVersion = true ∧ check_42ea0b1b1720_1.goals ≠ [] ∧
      (∀ g ∈ check_42ea0b1b1720_1.goals, e.supported g = true) ∧
      (∀ s, check_42ea0b1b1720_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_42ea0b1b1720_1.background = some s → e.identified s = true) :=
  linked_iff check_42ea0b1b1720_1 e
set_option maxRecDepth 4096 in
example : tests check_42ea0b1b1720_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第一条（节选）　为了合理开发、利用和保护水运资源，维护内河航运秩序，保障内河航运安全，促进内河航运高质量发展，积极融入服务全国统一大市场，根据《中华人民共和国航道法》、《中华人民共和国港口法》和国务院《中华人民共和国内河交通安全管理条例》、《国内水路运输管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_35f68b6191dd_1 : Rule :=
  ⟨["合理开发、利用和保护水运资源", "维护内河航运秩序", "保障内河航运安全", "促进内河航运高质量发展", "积极融入服务全国统一大市场"], some "根据《中华人民共和国航道法》、《中华人民共和国港口法》和国务院《中华人民共和国内河交通安全管理条例》、《国内水路运输管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_35f68b6191dd_1 (e : Review) :
    linked check_35f68b6191dd_1 e = true ↔ e.sameVersion = true ∧ check_35f68b6191dd_1.goals ≠ [] ∧
      (∀ g ∈ check_35f68b6191dd_1.goals, e.supported g = true) ∧
      (∀ s, check_35f68b6191dd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_35f68b6191dd_1.background = some s → e.identified s = true) :=
  linked_iff check_35f68b6191dd_1 e
set_option maxRecDepth 4096 in
example : tests check_35f68b6191dd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第一条（节选）　为保证本省各级人民代表大会代表（以下简称代表）依法开展视察活动，执行代表职务，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规的规定，制定本办法。
制定目的与明列依据核对
-/
def check_79487aff9e8d_1 : Rule :=
  ⟨["保证本省各级人民代表大会代表（以下简称代表）依法开展视察活动", "执行代表职务"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规的规定", none⟩
theorem rule_79487aff9e8d_1 (e : Review) :
    linked check_79487aff9e8d_1 e = true ↔ e.sameVersion = true ∧ check_79487aff9e8d_1.goals ≠ [] ∧
      (∀ g ∈ check_79487aff9e8d_1.goals, e.supported g = true) ∧
      (∀ s, check_79487aff9e8d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_79487aff9e8d_1.background = some s → e.identified s = true) :=
  linked_iff check_79487aff9e8d_1 e
set_option maxRecDepth 4096 in
example : tests check_79487aff9e8d_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第一条（节选）　为了规范房地产开发经营行为，加强对城市房地产开发经营活动的监督管理，保障消费者、房地产开发经营者的合法权益，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》和国家有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_05959a896a9e_1 : Rule :=
  ⟨["规范房地产开发经营行为", "加强对城市房地产开发经营活动的监督管理", "保障消费者、房地产开发经营者的合法权益", "促进房地产业的健康发展"], some "根据《中华人民共和国城市房地产管理法》和国家有关法律、法规", some "结合本省实际"⟩
theorem rule_05959a896a9e_1 (e : Review) :
    linked check_05959a896a9e_1 e = true ↔ e.sameVersion = true ∧ check_05959a896a9e_1.goals ≠ [] ∧
      (∀ g ∈ check_05959a896a9e_1.goals, e.supported g = true) ∧
      (∀ s, check_05959a896a9e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_05959a896a9e_1.background = some s → e.identified s = true) :=
  linked_iff check_05959a896a9e_1 e
set_option maxRecDepth 4096 in
example : tests check_05959a896a9e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第一条（节选）　为对基本农田实行特殊保护，稳定耕地面积，提高耕地质量，促进农业生产和社会经济的可持续发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》及有关法律、法规的规定，结合本省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f35c2731f1ab_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "稳定耕地面积", "提高耕地质量", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》及有关法律、法规的规定", some "结合本省实际情况"⟩
theorem rule_f35c2731f1ab_1 (e : Review) :
    linked check_f35c2731f1ab_1 e = true ↔ e.sameVersion = true ∧ check_f35c2731f1ab_1.goals ≠ [] ∧
      (∀ g ∈ check_f35c2731f1ab_1.goals, e.supported g = true) ∧
      (∀ s, check_f35c2731f1ab_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f35c2731f1ab_1.background = some s → e.identified s = true) :=
  linked_iff check_f35c2731f1ab_1 e
set_option maxRecDepth 4096 in
example : tests check_f35c2731f1ab_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e5cfc7dd8
原文节选
第一条（节选）　为了加强农业技术推广工作，加速科技成果和实用技术在农业上的推广应用，保障农业的发展，实现农业现代化，根据《中华人民共和国农业技术推广法》（以下简称《农业技术推广法》）的规定，结合我省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_961dcc051eac_1 : Rule :=
  ⟨["加强农业技术推广工作", "加速科技成果和实用技术在农业上的推广应用", "保障农业的发展", "实现农业现代化"], some "根据《中华人民共和国农业技术推广法》（以下简称《农业技术推广法》）的规定", some "结合我省实际"⟩
theorem rule_961dcc051eac_1 (e : Review) :
    linked check_961dcc051eac_1 e = true ↔ e.sameVersion = true ∧ check_961dcc051eac_1.goals ≠ [] ∧
      (∀ g ∈ check_961dcc051eac_1.goals, e.supported g = true) ∧
      (∀ s, check_961dcc051eac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_961dcc051eac_1.background = some s → e.identified s = true) :=
  linked_iff check_961dcc051eac_1 e
set_option maxRecDepth 4096 in
example : tests check_961dcc051eac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第一条（节选）　为了加强对潞简王墓的保护和管理，根据《中华人民共和国文物保护法》及有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_380f58847a3a_1 : Rule :=
  ⟨["加强对潞简王墓的保护和管理"], some "根据《中华人民共和国文物保护法》及有关法律、法规", none⟩
theorem rule_380f58847a3a_1 (e : Review) :
    linked check_380f58847a3a_1 e = true ↔ e.sameVersion = true ∧ check_380f58847a3a_1.goals ≠ [] ∧
      (∀ g ∈ check_380f58847a3a_1.goals, e.supported g = true) ∧
      (∀ s, check_380f58847a3a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_380f58847a3a_1.background = some s → e.identified s = true) :=
  linked_iff check_380f58847a3a_1 e
set_option maxRecDepth 4096 in
example : tests check_380f58847a3a_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第一条（节选）　为了加强档案管理，规范档案收集、整理工作，有效保护和利用档案，提高档案信息化建设水平，推进治理体系和治理能力现代化，为经济社会高质量发展服务，根据《中华人民共和国档案法》和国务院《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_072672fd3846_1 : Rule :=
  ⟨["加强档案管理", "规范档案收集、整理工作", "有效保护和利用档案", "提高档案信息化建设水平", "推进治理体系和治理能力现代化", "为经济社会高质量发展服务"], some "根据《中华人民共和国档案法》和国务院《中华人民共和国档案法实施条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_072672fd3846_1 (e : Review) :
    linked check_072672fd3846_1 e = true ↔ e.sameVersion = true ∧ check_072672fd3846_1.goals ≠ [] ∧
      (∀ g ∈ check_072672fd3846_1.goals, e.supported g = true) ∧
      (∀ s, check_072672fd3846_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_072672fd3846_1.background = some s → e.identified s = true) :=
  linked_iff check_072672fd3846_1 e
set_option maxRecDepth 4096 in
example : tests check_072672fd3846_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第一条（节选）　为了保护消费者的合法权益，根据《中华人民共和国消费者权益保护法》（以下简称《消费者权益保护法》）和有关法律、法规的规定，结合本省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c45a9b0f604d_1 : Rule :=
  ⟨["保护消费者的合法权益"], some "根据《中华人民共和国消费者权益保护法》（以下简称《消费者权益保护法》）和有关法律、法规的规定", some "结合本省实际情况"⟩
theorem rule_c45a9b0f604d_1 (e : Review) :
    linked check_c45a9b0f604d_1 e = true ↔ e.sameVersion = true ∧ check_c45a9b0f604d_1.goals ≠ [] ∧
      (∀ g ∈ check_c45a9b0f604d_1.goals, e.supported g = true) ∧
      (∀ s, check_c45a9b0f604d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c45a9b0f604d_1.background = some s → e.identified s = true) :=
  linked_iff check_c45a9b0f604d_1 e
set_option maxRecDepth 4096 in
example : tests check_c45a9b0f604d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
