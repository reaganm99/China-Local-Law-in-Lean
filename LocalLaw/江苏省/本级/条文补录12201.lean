import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第一条（节选）　为了保障乡、民族乡、镇（以下简称乡镇）的人民代表大会依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b2708d2804de_1 : Rule :=
  ⟨["保障乡、民族乡、镇（以下简称乡镇）的人民代表大会依法行使职权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定", some "结合本省实际"⟩
theorem rule_b2708d2804de_1 (e : Review) :
    linked check_b2708d2804de_1 e = true ↔ e.sameVersion = true ∧ check_b2708d2804de_1.goals ≠ [] ∧
      (∀ g ∈ check_b2708d2804de_1.goals, e.supported g = true) ∧
      (∀ s, check_b2708d2804de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b2708d2804de_1.background = some s → e.identified s = true) :=
  linked_iff check_b2708d2804de_1 e
set_option maxRecDepth 4096 in
example : tests check_b2708d2804de_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第一条（节选）　为了打造国际一流的营商环境，维护各类市场主体合法权益，激发市场主体活力，推进治理体系和治理能力现代化，推动高质量发展，根据国务院《优化营商环境条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_db1269d466ad_1 : Rule :=
  ⟨["打造国际一流的营商环境", "维护各类市场主体合法权益", "激发市场主体活力", "推进治理体系和治理能力现代化", "推动高质量发展"], some "根据国务院《优化营商环境条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_db1269d466ad_1 (e : Review) :
    linked check_db1269d466ad_1 e = true ↔ e.sameVersion = true ∧ check_db1269d466ad_1.goals ≠ [] ∧
      (∀ g ∈ check_db1269d466ad_1.goals, e.supported g = true) ∧
      (∀ s, check_db1269d466ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db1269d466ad_1.background = some s → e.identified s = true) :=
  linked_iff check_db1269d466ad_1 e
set_option maxRecDepth 4096 in
example : tests check_db1269d466ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，推进长三角政务服务“一网通办”，更好满足企业和个人办事需求，促进市场化、法治化、国际化一流营商环境建设，推动经济社会高质量发展，根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_1339a8b75b42_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "推进长三角政务服务“一网通办”", "更好满足企业和个人办事需求", "促进市场化、法治化、国际化一流营商环境建设", "推动经济社会高质量发展"], some "根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》", some "结合本省实际"⟩
theorem rule_1339a8b75b42_1 (e : Review) :
    linked check_1339a8b75b42_1 e = true ↔ e.sameVersion = true ∧ check_1339a8b75b42_1.goals ≠ [] ∧
      (∀ g ∈ check_1339a8b75b42_1.goals, e.supported g = true) ∧
      (∀ s, check_1339a8b75b42_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1339a8b75b42_1.background = some s → e.identified s = true) :=
  linked_iff check_1339a8b75b42_1 e
set_option maxRecDepth 4096 in
example : tests check_1339a8b75b42_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第一条（节选）　为了密切国家机关同人民群众的联系，保障信访人合法权益，规范国家机关信访工作，维护信访秩序，加强社会治理，促进社会和谐稳定，根据宪法和有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b6b5b679d27a_1 : Rule :=
  ⟨["密切国家机关同人民群众的联系", "保障信访人合法权益", "规范国家机关信访工作", "维护信访秩序", "加强社会治理", "促进社会和谐稳定"], some "根据宪法和有关法律法规", some "结合本省实际"⟩
theorem rule_b6b5b679d27a_1 (e : Review) :
    linked check_b6b5b679d27a_1 e = true ↔ e.sameVersion = true ∧ check_b6b5b679d27a_1.goals ≠ [] ∧
      (∀ g ∈ check_b6b5b679d27a_1.goals, e.supported g = true) ∧
      (∀ s, check_b6b5b679d27a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b6b5b679d27a_1.background = some s → e.identified s = true) :=
  linked_iff check_b6b5b679d27a_1 e
set_option maxRecDepth 4096 in
example : tests check_b6b5b679d27a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第一条（节选）　为了建好、管好、护好、运营好农村公路，促进农村公路事业发展，适应人民群众生产生活需要，服务和支撑乡村振兴，推进和保障农业农村现代化，根据《中华人民共和国公路法》和国务院《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d1053381eeca_1 : Rule :=
  ⟨["建好、管好、护好、运营好农村公路", "促进农村公路事业发展", "适应人民群众生产生活需要", "服务和支撑乡村振兴", "推进和保障农业农村现代化"], some "根据《中华人民共和国公路法》和国务院《公路安全保护条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d1053381eeca_1 (e : Review) :
    linked check_d1053381eeca_1 e = true ↔ e.sameVersion = true ∧ check_d1053381eeca_1.goals ≠ [] ∧
      (∀ g ∈ check_d1053381eeca_1.goals, e.supported g = true) ∧
      (∀ s, check_d1053381eeca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d1053381eeca_1.background = some s → e.identified s = true) :=
  linked_iff check_d1053381eeca_1 e
set_option maxRecDepth 4096 in
example : tests check_d1053381eeca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第一条（节选）　为了规范地方金融组织行为，加强地方金融监督管理，防范和化解金融风险，维护金融秩序和金融稳定，保护金融消费者合法权益，引导金融服务实体经济，促进地方金融健康发展，根据有关法律、行政法规和国家规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_76758f2bcbd7_1 : Rule :=
  ⟨["规范地方金融组织行为", "加强地方金融监督管理", "防范和化解金融风险", "维护金融秩序和金融稳定", "保护金融消费者合法权益", "引导金融服务实体经济", "促进地方金融健康发展"], some "根据有关法律、行政法规和国家规定", some "结合本省实际"⟩
theorem rule_76758f2bcbd7_1 (e : Review) :
    linked check_76758f2bcbd7_1 e = true ↔ e.sameVersion = true ∧ check_76758f2bcbd7_1.goals ≠ [] ∧
      (∀ g ∈ check_76758f2bcbd7_1.goals, e.supported g = true) ∧
      (∀ s, check_76758f2bcbd7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76758f2bcbd7_1.background = some s → e.identified s = true) :=
  linked_iff check_76758f2bcbd7_1 e
set_option maxRecDepth 4096 in
example : tests check_76758f2bcbd7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第一条（节选）　为了保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）等法律，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_082aca1a2496_1 : Rule :=
  ⟨["保证本省地方各级人民代表大会代表依法行使代表职权", "履行代表义务", "发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）等法律", some "结合本省实际"⟩
theorem rule_082aca1a2496_1 (e : Review) :
    linked check_082aca1a2496_1 e = true ↔ e.sameVersion = true ∧ check_082aca1a2496_1.goals ≠ [] ∧
      (∀ g ∈ check_082aca1a2496_1.goals, e.supported g = true) ∧
      (∀ s, check_082aca1a2496_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_082aca1a2496_1.background = some s → e.identified s = true) :=
  linked_iff check_082aca1a2496_1 e
set_option maxRecDepth 4096 in
example : tests check_082aca1a2496_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_19eec91bc319_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_19eec91bc319_1 (e : Review) :
    linked check_19eec91bc319_1 e = true ↔ e.sameVersion = true ∧ check_19eec91bc319_1.goals ≠ [] ∧
      (∀ g ∈ check_19eec91bc319_1.goals, e.supported g = true) ∧
      (∀ s, check_19eec91bc319_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_19eec91bc319_1.background = some s → e.identified s = true) :=
  linked_iff check_19eec91bc319_1 e
set_option maxRecDepth 4096 in
example : tests check_19eec91bc319_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第一条（节选）　为了实施《中华人民共和国集会游行示威法》，结合本省实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_222e627e9f62_1 : Rule :=
  ⟨["实施《中华人民共和国集会游行示威法》"], none, some "结合本省实际情况"⟩
theorem rule_222e627e9f62_1 (e : Review) :
    linked check_222e627e9f62_1 e = true ↔ e.sameVersion = true ∧ check_222e627e9f62_1.goals ≠ [] ∧
      (∀ g ∈ check_222e627e9f62_1.goals, e.supported g = true) ∧
      (∀ s, check_222e627e9f62_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_222e627e9f62_1.background = some s → e.identified s = true) :=
  linked_iff check_222e627e9f62_1 e
set_option maxRecDepth 4096 in
example : tests check_222e627e9f62_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《江苏省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96
原文节选
第一条（节选）　为了彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》等法律，制定本办法。
制定目的与明列依据核对
-/
def check_03ca84255abe_1 : Rule :=
  ⟨["彰显宪法权威", "激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法", "加强宪法实施"], some "根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》等法律", none⟩
theorem rule_03ca84255abe_1 (e : Review) :
    linked check_03ca84255abe_1 e = true ↔ e.sameVersion = true ∧ check_03ca84255abe_1.goals ≠ [] ∧
      (∀ g ∈ check_03ca84255abe_1.goals, e.supported g = true) ∧
      (∀ s, check_03ca84255abe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_03ca84255abe_1.background = some s → e.identified s = true) :=
  linked_iff check_03ca84255abe_1 e
set_option maxRecDepth 4096 in
example : tests check_03ca84255abe_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第一条（节选）　为了加强建筑市场管理，规范建筑市场行为，保护当事人的合法权益，保证建设工程质量和安全，根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《中华人民共和国合同法》等法律和有关法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1c8035c2d78a_1 : Rule :=
  ⟨["加强建筑市场管理", "规范建筑市场行为", "保护当事人的合法权益", "保证建设工程质量和安全"], some "根据《中华人民共和国建筑法》、《中华人民共和国招标投标法》、《中华人民共和国合同法》等法律和有关法规", some "结合本省实际"⟩
theorem rule_1c8035c2d78a_1 (e : Review) :
    linked check_1c8035c2d78a_1 e = true ↔ e.sameVersion = true ∧ check_1c8035c2d78a_1.goals ≠ [] ∧
      (∀ g ∈ check_1c8035c2d78a_1.goals, e.supported g = true) ∧
      (∀ s, check_1c8035c2d78a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1c8035c2d78a_1.background = some s → e.identified s = true) :=
  linked_iff check_1c8035c2d78a_1 e
set_option maxRecDepth 4096 in
example : tests check_1c8035c2d78a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第一条（节选）　为了规范收费公路的管理和收费行为，维护收费公路使用者和经营管理者的合法权益，促进公路事业的发展，根据《中华人民共和国公路法》、国务院《收费公路管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1fe930c4113d_1 : Rule :=
  ⟨["规范收费公路的管理和收费行为", "维护收费公路使用者和经营管理者的合法权益", "促进公路事业的发展"], some "根据《中华人民共和国公路法》、国务院《收费公路管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_1fe930c4113d_1 (e : Review) :
    linked check_1fe930c4113d_1 e = true ↔ e.sameVersion = true ∧ check_1fe930c4113d_1.goals ≠ [] ∧
      (∀ g ∈ check_1fe930c4113d_1.goals, e.supported g = true) ∧
      (∀ s, check_1fe930c4113d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1fe930c4113d_1.background = some s → e.identified s = true) :=
  linked_iff check_1fe930c4113d_1 e
set_option maxRecDepth 4096 in
example : tests check_1fe930c4113d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第一条（节选）　为了加强教育督导工作，保证教育法律、法规和国家教育方针、政策的贯彻执行，保障教育优先发展和高质量发展，努力培养担当民族复兴大任的时代新人，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国教育法》和国务院《教育督导条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_762e8b9b192b_1 : Rule :=
  ⟨["加强教育督导工作", "保证教育法律、法规和国家教育方针、政策的贯彻执行", "保障教育优先发展和高质量发展", "努力培养担当民族复兴大任的时代新人", "培养德智体美劳全面发展的社会主义建设者和接班人"], some "根据《中华人民共和国教育法》和国务院《教育督导条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_762e8b9b192b_1 (e : Review) :
    linked check_762e8b9b192b_1 e = true ↔ e.sameVersion = true ∧ check_762e8b9b192b_1.goals ≠ [] ∧
      (∀ g ∈ check_762e8b9b192b_1.goals, e.supported g = true) ∧
      (∀ s, check_762e8b9b192b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_762e8b9b192b_1.background = some s → e.identified s = true) :=
  linked_iff check_762e8b9b192b_1 e
set_option maxRecDepth 4096 in
example : tests check_762e8b9b192b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第一条（节选）　为了加强档案的管理和收集、整理工作，有效地保护和利用档案，为社会主义现代化建设服务，根据《中华人民共和国档案法》和国家有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_65364a9ef3d4_1 : Rule :=
  ⟨["加强档案的管理和收集、整理工作", "有效地保护和利用档案", "为社会主义现代化建设服务"], some "根据《中华人民共和国档案法》和国家有关法律、法规", some "结合本省实际"⟩
theorem rule_65364a9ef3d4_1 (e : Review) :
    linked check_65364a9ef3d4_1 e = true ↔ e.sameVersion = true ∧ check_65364a9ef3d4_1.goals ≠ [] ∧
      (∀ g ∈ check_65364a9ef3d4_1.goals, e.supported g = true) ∧
      (∀ s, check_65364a9ef3d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65364a9ef3d4_1.background = some s → e.identified s = true) :=
  linked_iff check_65364a9ef3d4_1 e
set_option maxRecDepth 4096 in
example : tests check_65364a9ef3d4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、人才第一资源、创新第一动力的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会发展，加快“强富美高”新江苏现代化建设，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1ee820d50066_1 : Rule :=
  ⟨["全面促进科学技术进步", "发挥科学技术第一生产力、人才第一资源、创新第一动力的作用", "促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会发展", "加快“强富美高”新江苏现代化建设"], some "根据《中华人民共和国科学技术进步法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_1ee820d50066_1 (e : Review) :
    linked check_1ee820d50066_1 e = true ↔ e.sameVersion = true ∧ check_1ee820d50066_1.goals ≠ [] ∧
      (∀ g ∈ check_1ee820d50066_1.goals, e.supported g = true) ∧
      (∀ s, check_1ee820d50066_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1ee820d50066_1.background = some s → e.identified s = true) :=
  linked_iff check_1ee820d50066_1 e
set_option maxRecDepth 4096 in
example : tests check_1ee820d50066_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
