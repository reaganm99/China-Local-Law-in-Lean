import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第一条（节选）　为了推进和保障中国（浙江）自由贸易试验区建设，推动形成更高层次改革开放新格局，建设更高水平开放型经济新体制，打造新时代改革开放新高地，促进高质量发展建设共同富裕示范区，根据有关法律、行政法规和国务院批准的《中国（浙江）自由贸易试验区总体方案》《中国（浙江）自由贸易试验区扩展区域方案》等规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_908c937e56f6_1 : Rule :=
  ⟨["推进和保障中国（浙江）自由贸易试验区建设", "推动形成更高层次改革开放新格局", "建设更高水平开放型经济新体制", "打造新时代改革开放新高地", "促进高质量发展建设共同富裕示范区"], some "根据有关法律、行政法规和国务院批准的《中国（浙江）自由贸易试验区总体方案》《中国（浙江）自由贸易试验区扩展区域方案》等规定", some "结合本省实际"⟩
theorem rule_908c937e56f6_1 (e : Review) :
    linked check_908c937e56f6_1 e = true ↔ e.sameVersion = true ∧ check_908c937e56f6_1.goals ≠ [] ∧
      (∀ g ∈ check_908c937e56f6_1.goals, e.supported g = true) ∧
      (∀ s, check_908c937e56f6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_908c937e56f6_1.background = some s → e.identified s = true) :=
  linked_iff check_908c937e56f6_1 e
set_option maxRecDepth 4096 in
example : tests check_908c937e56f6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第一条（节选）　为了推进和保障义乌国际贸易综合改革试验区建设，根据有关法律、行政法规和国务院批准的《浙江省义乌市国际贸易综合改革试点总体方案》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f257573178d3_1 : Rule :=
  ⟨["推进和保障义乌国际贸易综合改革试验区建设"], some "根据有关法律、行政法规和国务院批准的《浙江省义乌市国际贸易综合改革试点总体方案》", some "结合本省实际"⟩
theorem rule_f257573178d3_1 (e : Review) :
    linked check_f257573178d3_1 e = true ↔ e.sameVersion = true ∧ check_f257573178d3_1.goals ≠ [] ∧
      (∀ g ∈ check_f257573178d3_1.goals, e.supported g = true) ∧
      (∀ s, check_f257573178d3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f257573178d3_1.background = some s → e.identified s = true) :=
  linked_iff check_f257573178d3_1 e
set_option maxRecDepth 4096 in
example : tests check_f257573178d3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第一条（节选）　为了深化实施“千万工程”，运用“千万工程”经验，健全推动乡村全面振兴长效机制，建设宜居宜业和美乡村，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d8a1775960fc_1 : Rule :=
  ⟨["深化实施“千万工程”", "运用“千万工程”经验", "健全推动乡村全面振兴长效机制", "建设宜居宜业和美乡村", "加快农业农村现代化"], some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d8a1775960fc_1 (e : Review) :
    linked check_d8a1775960fc_1 e = true ↔ e.sameVersion = true ∧ check_d8a1775960fc_1.goals ≠ [] ∧
      (∀ g ∈ check_d8a1775960fc_1.goals, e.supported g = true) ∧
      (∀ s, check_d8a1775960fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d8a1775960fc_1.background = some s → e.identified s = true) :=
  linked_iff check_d8a1775960fc_1 e
set_option maxRecDepth 4096 in
example : tests check_d8a1775960fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第一条（节选）　为保证浙江省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_17a953c60732_1 : Rule :=
  ⟨["保证浙江省人民代表大会常务委员会（以下简称省人大常委会）依法行使人事任免权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等法律的有关规定", some "结合本省实际"⟩
theorem rule_17a953c60732_1 (e : Review) :
    linked check_17a953c60732_1 e = true ↔ e.sameVersion = true ∧ check_17a953c60732_1.goals ≠ [] ∧
      (∀ g ∈ check_17a953c60732_1.goals, e.supported g = true) ∧
      (∀ s, check_17a953c60732_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_17a953c60732_1.background = some s → e.identified s = true) :=
  linked_iff check_17a953c60732_1 e
set_option maxRecDepth 4096 in
example : tests check_17a953c60732_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdad22942959
原文节选
第一条（节选）　为了深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略，推进长三角政务服务“一网通办”，更好满足企业和个人办事需求，促进市场化、法治化、国际化一流营商环境建设，推动经济社会高质量发展，根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_37a56fd84efd_1 : Rule :=
  ⟨["深入实施长江三角洲区域（以下简称长三角）一体化发展国家战略", "推进长三角政务服务“一网通办”", "更好满足企业和个人办事需求", "促进市场化、法治化、国际化一流营商环境建设", "推动经济社会高质量发展"], some "根据有关法律、行政法规和《长江三角洲区域一体化发展规划纲要》", some "结合本省实际"⟩
theorem rule_37a56fd84efd_1 (e : Review) :
    linked check_37a56fd84efd_1 e = true ↔ e.sameVersion = true ∧ check_37a56fd84efd_1.goals ≠ [] ∧
      (∀ g ∈ check_37a56fd84efd_1.goals, e.supported g = true) ∧
      (∀ s, check_37a56fd84efd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_37a56fd84efd_1.background = some s → e.identified s = true) :=
  linked_iff check_37a56fd84efd_1 e
set_option maxRecDepth 4096 in
example : tests check_37a56fd84efd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第一条（节选）　为了规范公共信用信息的归集、披露、使用，激励守信、惩戒失信，营造社会诚信环境，降低社会治理和市场交易成本，根据有关法律、行政法规和国务院规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9254a041d75b_1 : Rule :=
  ⟨["规范公共信用信息的归集、披露、使用", "激励守信、惩戒失信", "营造社会诚信环境", "降低社会治理和市场交易成本"], some "根据有关法律、行政法规和国务院规定", some "结合本省实际"⟩
theorem rule_9254a041d75b_1 (e : Review) :
    linked check_9254a041d75b_1 e = true ↔ e.sameVersion = true ∧ check_9254a041d75b_1.goals ≠ [] ∧
      (∀ g ∈ check_9254a041d75b_1.goals, e.supported g = true) ∧
      (∀ s, check_9254a041d75b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9254a041d75b_1.background = some s → e.identified s = true) :=
  linked_iff check_9254a041d75b_1 e
set_option maxRecDepth 4096 in
example : tests check_9254a041d75b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第一条（节选）　为了促进社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境，根据《中华人民共和国反不正当竞争法》（以下简称反不正当竞争法）和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_72fef06329bb_1 : Rule :=
  ⟨["促进社会主义市场经济健康发展", "鼓励和保护公平竞争", "制止不正当竞争行为", "保护经营者和消费者的合法权益", "优化营商环境"], some "根据《中华人民共和国反不正当竞争法》（以下简称反不正当竞争法）和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_72fef06329bb_1 (e : Review) :
    linked check_72fef06329bb_1 e = true ↔ e.sameVersion = true ∧ check_72fef06329bb_1.goals ≠ [] ∧
      (∀ g ∈ check_72fef06329bb_1.goals, e.supported g = true) ∧
      (∀ s, check_72fef06329bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_72fef06329bb_1.background = some s → e.identified s = true) :=
  linked_iff check_72fef06329bb_1 e
set_option maxRecDepth 4096 in
example : tests check_72fef06329bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第一条（节选）　为了促进可再生能源的开发利用，增加能源供应，改善能源结构，保障能源安全，保护环境，实现经济社会的可持续发展，根据《中华人民共和国可再生能源法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b1a3141355f3_1 : Rule :=
  ⟨["促进可再生能源的开发利用", "增加能源供应", "改善能源结构", "保障能源安全", "保护环境", "实现经济社会的可持续发展"], some "根据《中华人民共和国可再生能源法》和其他有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_b1a3141355f3_1 (e : Review) :
    linked check_b1a3141355f3_1 e = true ↔ e.sameVersion = true ∧ check_b1a3141355f3_1.goals ≠ [] ∧
      (∀ g ∈ check_b1a3141355f3_1.goals, e.supported g = true) ∧
      (∀ s, check_b1a3141355f3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b1a3141355f3_1.background = some s → e.identified s = true) :=
  linked_iff check_b1a3141355f3_1 e
set_option maxRecDepth 4096 in
example : tests check_b1a3141355f3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第一条（节选）　为了规范合同行为，保护国家利益、社会公共利益和当事人的合法权益，维护市场交易秩序，根据《中华人民共和国民法典》和其他有关法律、行政法规的规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_268cbc456468_1 : Rule :=
  ⟨["规范合同行为", "保护国家利益、社会公共利益和当事人的合法权益", "维护市场交易秩序"], some "根据《中华人民共和国民法典》和其他有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_268cbc456468_1 (e : Review) :
    linked check_268cbc456468_1 e = true ↔ e.sameVersion = true ∧ check_268cbc456468_1.goals ≠ [] ∧
      (∀ g ∈ check_268cbc456468_1.goals, e.supported g = true) ∧
      (∀ s, check_268cbc456468_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_268cbc456468_1.background = some s → e.identified s = true) :=
  linked_iff check_268cbc456468_1 e
set_option maxRecDepth 4096 in
example : tests check_268cbc456468_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第一条（节选）　为了防治固体废物污染，推进生态文明建设，高水平建设美丽浙江，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_309bb9be6370_1 : Rule :=
  ⟨["防治固体废物污染", "推进生态文明建设", "高水平建设美丽浙江"], some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_309bb9be6370_1 (e : Review) :
    linked check_309bb9be6370_1 e = true ↔ e.sameVersion = true ∧ check_309bb9be6370_1.goals ≠ [] ∧
      (∀ g ∈ check_309bb9be6370_1.goals, e.supported g = true) ∧
      (∀ s, check_309bb9be6370_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_309bb9be6370_1.background = some s → e.identified s = true) :=
  linked_iff check_309bb9be6370_1 e
set_option maxRecDepth 4096 in
example : tests check_309bb9be6370_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
原文节选
第一条（节选）　为了对基本农田实行特殊保护，促进农业生产和社会经济的可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国农业法》、国务院《基本农田保护条例》等有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f3076c6bc4a3_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》、《中华人民共和国农业法》、国务院《基本农田保护条例》等有关法律、法规", some "结合本省实际"⟩
theorem rule_f3076c6bc4a3_1 (e : Review) :
    linked check_f3076c6bc4a3_1 e = true ↔ e.sameVersion = true ∧ check_f3076c6bc4a3_1.goals ≠ [] ∧
      (∀ g ∈ check_f3076c6bc4a3_1.goals, e.supported g = true) ∧
      (∀ s, check_f3076c6bc4a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f3076c6bc4a3_1.background = some s → e.identified s = true) :=
  linked_iff check_f3076c6bc4a3_1 e
set_option maxRecDepth 4096 in
example : tests check_f3076c6bc4a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》（以下简称工会法），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_685ed0246023_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》（以下简称工会法）"], none, some "结合本省实际"⟩
theorem rule_685ed0246023_1 (e : Review) :
    linked check_685ed0246023_1 e = true ↔ e.sameVersion = true ∧ check_685ed0246023_1.goals ≠ [] ∧
      (∀ g ∈ check_685ed0246023_1.goals, e.supported g = true) ∧
      (∀ s, check_685ed0246023_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_685ed0246023_1.background = some s → e.identified s = true) :=
  linked_iff check_685ed0246023_1 e
set_option maxRecDepth 4096 in
example : tests check_685ed0246023_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第一条（节选）　为了深入贯彻“八八战略”，促进高质量充分就业，维护社会和谐稳定，推动共同富裕先行和省域现代化先行，增强劳动者的获得感、幸福感、安全感，根据《中华人民共和国就业促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_14fe127ce9b8_1 : Rule :=
  ⟨["深入贯彻“八八战略”", "促进高质量充分就业", "维护社会和谐稳定", "推动共同富裕先行和省域现代化先行", "增强劳动者的获得感、幸福感、安全感"], some "根据《中华人民共和国就业促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_14fe127ce9b8_1 (e : Review) :
    linked check_14fe127ce9b8_1 e = true ↔ e.sameVersion = true ∧ check_14fe127ce9b8_1.goals ≠ [] ∧
      (∀ g ∈ check_14fe127ce9b8_1.goals, e.supported g = true) ∧
      (∀ s, check_14fe127ce9b8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_14fe127ce9b8_1.background = some s → e.identified s = true) :=
  linked_iff check_14fe127ce9b8_1 e
set_option maxRecDepth 4096 in
example : tests check_14fe127ce9b8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第一条（节选）　为了稳定和完善以家庭承包经营为基础、统分结合的双层经营体制，维护村经济合作社及其社员的合法权益，促进农村集体经济发展，推进社会主义新农村建设，根据宪法和有关法律的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_edb23f184acc_1 : Rule :=
  ⟨["稳定和完善以家庭承包经营为基础、统分结合的双层经营体制", "维护村经济合作社及其社员的合法权益", "促进农村集体经济发展", "推进社会主义新农村建设"], some "根据宪法和有关法律的规定", some "结合本省实际"⟩
theorem rule_edb23f184acc_1 (e : Review) :
    linked check_edb23f184acc_1 e = true ↔ e.sameVersion = true ∧ check_edb23f184acc_1.goals ≠ [] ∧
      (∀ g ∈ check_edb23f184acc_1.goals, e.supported g = true) ∧
      (∀ s, check_edb23f184acc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edb23f184acc_1.background = some s → e.identified s = true) :=
  linked_iff check_edb23f184acc_1 e
set_option maxRecDepth 4096 in
example : tests check_edb23f184acc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b8ea50ba8504_1 : Rule :=
  ⟨["维护残疾人的合法权益", "发展残疾人事业", "保障残疾人平等地充分参与社会生活", "共享社会物质文化成果"], some "根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b8ea50ba8504_1 (e : Review) :
    linked check_b8ea50ba8504_1 e = true ↔ e.sameVersion = true ∧ check_b8ea50ba8504_1.goals ≠ [] ∧
      (∀ g ∈ check_b8ea50ba8504_1.goals, e.supported g = true) ∧
      (∀ s, check_b8ea50ba8504_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8ea50ba8504_1.background = some s → e.identified s = true) :=
  linked_iff check_b8ea50ba8504_1 e
set_option maxRecDepth 4096 in
example : tests check_b8ea50ba8504_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第一条（节选）　为了促进爱国卫生工作，保障公共卫生和公民健康，推进经济社会协调发展,根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_798d0aa54709_1 : Rule :=
  ⟨["促进爱国卫生工作", "保障公共卫生和公民健康", "推进经济社会协调发展"], some "根据国家有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_798d0aa54709_1 (e : Review) :
    linked check_798d0aa54709_1 e = true ↔ e.sameVersion = true ∧ check_798d0aa54709_1.goals ≠ [] ∧
      (∀ g ∈ check_798d0aa54709_1.goals, e.supported g = true) ∧
      (∀ s, check_798d0aa54709_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_798d0aa54709_1.background = some s → e.identified s = true) :=
  linked_iff check_798d0aa54709_1 e
set_option maxRecDepth 4096 in
example : tests check_798d0aa54709_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第一条（节选）　为了保障电子商务各方主体的合法权益，规范电子商务行为，维护市场秩序，优化电子商务发展环境，促进电子商务持续健康发展，根据《中华人民共和国电子商务法》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c1d8ab18291e_1 : Rule :=
  ⟨["保障电子商务各方主体的合法权益", "规范电子商务行为", "维护市场秩序", "优化电子商务发展环境", "促进电子商务持续健康发展"], some "根据《中华人民共和国电子商务法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c1d8ab18291e_1 (e : Review) :
    linked check_c1d8ab18291e_1 e = true ↔ e.sameVersion = true ∧ check_c1d8ab18291e_1.goals ≠ [] ∧
      (∀ g ∈ check_c1d8ab18291e_1.goals, e.supported g = true) ∧
      (∀ s, check_c1d8ab18291e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c1d8ab18291e_1.background = some s → e.identified s = true) :=
  linked_iff check_c1d8ab18291e_1 e
set_option maxRecDepth 4096 in
example : tests check_c1d8ab18291e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第一条（节选）　为保护鉴湖水域不受污染，保障人体健康，更有效地利用鉴湖特有的优良水源，根据国家水污染防治法和其他环境保护法规的有关规定，制定本条例。
制定目的与明列依据核对
-/
def check_d16b582efcd8_1 : Rule :=
  ⟨["保护鉴湖水域不受污染", "保障人体健康", "更有效地利用鉴湖特有的优良水源"], some "根据国家水污染防治法和其他环境保护法规的有关规定", none⟩
theorem rule_d16b582efcd8_1 (e : Review) :
    linked check_d16b582efcd8_1 e = true ↔ e.sameVersion = true ∧ check_d16b582efcd8_1.goals ≠ [] ∧
      (∀ g ∈ check_d16b582efcd8_1.goals, e.supported g = true) ∧
      (∀ s, check_d16b582efcd8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d16b582efcd8_1.background = some s → e.identified s = true) :=
  linked_iff check_d16b582efcd8_1 e
set_option maxRecDepth 4096 in
example : tests check_d16b582efcd8_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第一条（节选）　为了加强对预算的审查监督，规范政府收支行为，强化预算约束，保障经济社会的健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_010f64d20836_1 : Rule :=
  ⟨["加强对预算的审查监督", "规范政府收支行为", "强化预算约束", "保障经济社会的健康发展"], some "根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_010f64d20836_1 (e : Review) :
    linked check_010f64d20836_1 e = true ↔ e.sameVersion = true ∧ check_010f64d20836_1.goals ≠ [] ∧
      (∀ g ∈ check_010f64d20836_1.goals, e.supported g = true) ∧
      (∀ s, check_010f64d20836_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_010f64d20836_1.background = some s → e.identified s = true) :=
  linked_iff check_010f64d20836_1 e
set_option maxRecDepth 4096 in
example : tests check_010f64d20836_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
