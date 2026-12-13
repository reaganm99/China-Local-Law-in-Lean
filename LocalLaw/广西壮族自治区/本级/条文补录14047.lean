import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第一条（节选）　为了全面加强知识产权保护，激发全社会创新创造活力，推进知识产权强区建设，推动发展新质生产力，促进经济社会高质量发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ce6ed26cd901_1 : Rule :=
  ⟨["全面加强知识产权保护", "激发全社会创新创造活力", "推进知识产权强区建设", "推动发展新质生产力", "促进经济社会高质量发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_ce6ed26cd901_1 (e : Review) :
    linked check_ce6ed26cd901_1 e = true ↔ e.sameVersion = true ∧ check_ce6ed26cd901_1.goals ≠ [] ∧
      (∀ g ∈ check_ce6ed26cd901_1.goals, e.supported g = true) ∧
      (∀ s, check_ce6ed26cd901_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce6ed26cd901_1.background = some s → e.identified s = true) :=
  linked_iff check_ce6ed26cd901_1 e
set_option maxRecDepth 4096 in
example : tests check_ce6ed26cd901_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第一条（节选）　为了加强矿产资源的勘查、开发利用和保护工作，维护探矿权人、采矿权人的合法权益和矿业秩序，促进矿业可持续发展，保护地质环境，根据《中华人民共和国矿产资源法》和有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_965f39e06827_1 : Rule :=
  ⟨["加强矿产资源的勘查、开发利用和保护工作", "维护探矿权人、采矿权人的合法权益和矿业秩序", "促进矿业可持续发展", "保护地质环境"], some "根据《中华人民共和国矿产资源法》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_965f39e06827_1 (e : Review) :
    linked check_965f39e06827_1 e = true ↔ e.sameVersion = true ∧ check_965f39e06827_1.goals ≠ [] ∧
      (∀ g ∈ check_965f39e06827_1.goals, e.supported g = true) ∧
      (∀ s, check_965f39e06827_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_965f39e06827_1.background = some s → e.identified s = true) :=
  linked_iff check_965f39e06827_1 e
set_option maxRecDepth 4096 in
example : tests check_965f39e06827_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第一条（节选）　为了推进社会保障卡居民服务一卡通建设，提升公共服务便利化水平，保障和改善民生，根据《中华人民共和国社会保险法》、《社会保险经办条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_65ff37285e87_1 : Rule :=
  ⟨["推进社会保障卡居民服务一卡通建设", "提升公共服务便利化水平", "保障和改善民生"], some "根据《中华人民共和国社会保险法》、《社会保险经办条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_65ff37285e87_1 (e : Review) :
    linked check_65ff37285e87_1 e = true ↔ e.sameVersion = true ∧ check_65ff37285e87_1.goals ≠ [] ∧
      (∀ g ∈ check_65ff37285e87_1.goals, e.supported g = true) ∧
      (∀ s, check_65ff37285e87_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65ff37285e87_1.background = some s → e.identified s = true) :=
  linked_iff check_65ff37285e87_1 e
set_option maxRecDepth 4096 in
example : tests check_65ff37285e87_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第一条（节选）　为了规范社会信用监管，保障信用主体合法权益，促进社会信用体系建设，提高社会信用水平，增强社会诚信意识，培育和践行社会主义核心价值观，优化营商环境，加强和创新社会治理，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c7b050c547da_1 : Rule :=
  ⟨["规范社会信用监管", "保障信用主体合法权益", "促进社会信用体系建设", "提高社会信用水平", "增强社会诚信意识", "培育和践行社会主义核心价值观", "优化营商环境", "加强和创新社会治理"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_c7b050c547da_1 (e : Review) :
    linked check_c7b050c547da_1 e = true ↔ e.sameVersion = true ∧ check_c7b050c547da_1.goals ≠ [] ∧
      (∀ g ∈ check_c7b050c547da_1.goals, e.supported g = true) ∧
      (∀ s, check_c7b050c547da_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c7b050c547da_1.background = some s → e.identified s = true) :=
  linked_iff check_c7b050c547da_1 e
set_option maxRecDepth 4096 in
example : tests check_c7b050c547da_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第一条（节选）　为了加强和规范社会科学普及工作，提高公民的社会科学文化素养和思想道德素质，弘扬社会主义核心价值观，促进经济社会协调发展，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9bac753f9712_1 : Rule :=
  ⟨["加强和规范社会科学普及工作", "提高公民的社会科学文化素养和思想道德素质", "弘扬社会主义核心价值观", "促进经济社会协调发展"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_9bac753f9712_1 (e : Review) :
    linked check_9bac753f9712_1 e = true ↔ e.sameVersion = true ∧ check_9bac753f9712_1.goals ≠ [] ∧
      (∀ g ∈ check_9bac753f9712_1.goals, e.supported g = true) ∧
      (∀ s, check_9bac753f9712_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9bac753f9712_1.background = some s → e.identified s = true) :=
  linked_iff check_9bac753f9712_1 e
set_option maxRecDepth 4096 in
example : tests check_9bac753f9712_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第一条（节选）　为了使出生人口性别比保持在正常的范围内，促进人口与经济社会协调发展，根据《中华人民共和国人口与计划生育法》和《中华人民共和国母婴保健法》等法律、行政法规，结合本自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_ff5086ee6d4a_1 : Rule :=
  ⟨["使出生人口性别比保持在正常的范围内", "促进人口与经济社会协调发展"], some "根据《中华人民共和国人口与计划生育法》和《中华人民共和国母婴保健法》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_ff5086ee6d4a_1 (e : Review) :
    linked check_ff5086ee6d4a_1 e = true ↔ e.sameVersion = true ∧ check_ff5086ee6d4a_1.goals ≠ [] ∧
      (∀ g ∈ check_ff5086ee6d4a_1.goals, e.supported g = true) ∧
      (∀ s, check_ff5086ee6d4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ff5086ee6d4a_1.background = some s → e.identified s = true) :=
  linked_iff check_ff5086ee6d4a_1 e
set_option maxRecDepth 4096 in
example : tests check_ff5086ee6d4a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第一条（节选）　为维护私营企业的合法权益，规范私营企业管理，促进私营经济发展，根据有关法律、行政法规规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7a9b32ae00ee_1 : Rule :=
  ⟨["维护私营企业的合法权益", "规范私营企业管理", "促进私营经济发展"], some "根据有关法律、行政法规规定", some "结合本自治区实际"⟩
theorem rule_7a9b32ae00ee_1 (e : Review) :
    linked check_7a9b32ae00ee_1 e = true ↔ e.sameVersion = true ∧ check_7a9b32ae00ee_1.goals ≠ [] ∧
      (∀ g ∈ check_7a9b32ae00ee_1.goals, e.supported g = true) ∧
      (∀ s, check_7a9b32ae00ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a9b32ae00ee_1.background = some s → e.identified s = true) :=
  linked_iff check_7a9b32ae00ee_1 e
set_option maxRecDepth 4096 in
example : tests check_7a9b32ae00ee_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第一条（节选）　为了保障科学技术协会（以下简称科协）的活动，发挥其在社会主义物质文明和精神文明建设中的作用，根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》和有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bcadcf823a91_1 : Rule :=
  ⟨["保障科学技术协会（以下简称科协）的活动", "发挥其在社会主义物质文明和精神文明建设中的作用"], some "根据《中华人民共和国宪法》、《中华人民共和国科学技术进步法》和有关法律、法规", some "结合本自治区实际"⟩
theorem rule_bcadcf823a91_1 (e : Review) :
    linked check_bcadcf823a91_1 e = true ↔ e.sameVersion = true ∧ check_bcadcf823a91_1.goals ≠ [] ∧
      (∀ g ∈ check_bcadcf823a91_1.goals, e.supported g = true) ∧
      (∀ s, check_bcadcf823a91_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bcadcf823a91_1.background = some s → e.identified s = true) :=
  linked_iff check_bcadcf823a91_1 e
set_option maxRecDepth 4096 in
example : tests check_bcadcf823a91_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第一条（节选）　为了加强科学技术普及工作，促进科教兴桂，根据《中华人民共和国科学技术普及法》等法律法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a2780e125de7_1 : Rule :=
  ⟨["加强科学技术普及工作", "促进科教兴桂"], some "根据《中华人民共和国科学技术普及法》等法律法规", some "结合本自治区实际"⟩
theorem rule_a2780e125de7_1 (e : Review) :
    linked check_a2780e125de7_1 e = true ↔ e.sameVersion = true ∧ check_a2780e125de7_1.goals ≠ [] ∧
      (∀ g ∈ check_a2780e125de7_1.goals, e.supported g = true) ∧
      (∀ s, check_a2780e125de7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a2780e125de7_1.background = some s → e.identified s = true) :=
  linked_iff check_a2780e125de7_1 e
set_option maxRecDepth 4096 in
example : tests check_a2780e125de7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第一条（节选）　为了贯彻新发展理念，实施创新驱动发展战略，建设创新型广西，推动经济社会高质量发展，根据《中华人民共和国科学技术进步法》等法律和有关行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_54b7a84fb807_1 : Rule :=
  ⟨["贯彻新发展理念", "实施创新驱动发展战略", "建设创新型广西", "推动经济社会高质量发展"], some "根据《中华人民共和国科学技术进步法》等法律和有关行政法规", some "结合本自治区实际"⟩
theorem rule_54b7a84fb807_1 (e : Review) :
    linked check_54b7a84fb807_1 e = true ↔ e.sameVersion = true ∧ check_54b7a84fb807_1.goals ≠ [] ∧
      (∀ g ∈ check_54b7a84fb807_1.goals, e.supported g = true) ∧
      (∀ s, check_54b7a84fb807_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_54b7a84fb807_1.background = some s → e.identified s = true) :=
  linked_iff check_54b7a84fb807_1 e
set_option maxRecDepth 4096 in
example : tests check_54b7a84fb807_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第一条（节选）　为了加强税收征收管理，规范税收征收和缴纳行为，保障税收收入，保护纳税人的合法权益，营造公平、公正的纳税环境，促进经济社会发展，根据《中华人民共和国税收征收管理法》《中华人民共和国税收征收管理法实施细则》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7fee84fa050b_1 : Rule :=
  ⟨["加强税收征收管理", "规范税收征收和缴纳行为", "保障税收收入", "保护纳税人的合法权益", "营造公平、公正的纳税环境", "促进经济社会发展"], some "根据《中华人民共和国税收征收管理法》《中华人民共和国税收征收管理法实施细则》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_7fee84fa050b_1 (e : Review) :
    linked check_7fee84fa050b_1 e = true ↔ e.sameVersion = true ∧ check_7fee84fa050b_1.goals ≠ [] ∧
      (∀ g ∈ check_7fee84fa050b_1.goals, e.supported g = true) ∧
      (∀ s, check_7fee84fa050b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7fee84fa050b_1.background = some s → e.identified s = true) :=
  linked_iff check_7fee84fa050b_1 e
set_option maxRecDepth 4096 in
example : tests check_7fee84fa050b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第一条（节选）　为了发展精神卫生事业，规范和完善精神卫生服务，促进公民心理健康，维护精神障碍患者的合法权益，根据《中华人民共和国精神卫生法》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_84890e31113d_1 : Rule :=
  ⟨["发展精神卫生事业", "规范和完善精神卫生服务", "促进公民心理健康", "维护精神障碍患者的合法权益"], some "根据《中华人民共和国精神卫生法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_84890e31113d_1 (e : Review) :
    linked check_84890e31113d_1 e = true ↔ e.sameVersion = true ∧ check_84890e31113d_1.goals ≠ [] ∧
      (∀ g ∈ check_84890e31113d_1.goals, e.supported g = true) ∧
      (∀ s, check_84890e31113d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84890e31113d_1.background = some s → e.identified s = true) :=
  linked_iff check_84890e31113d_1 e
set_option maxRecDepth 4096 in
example : tests check_84890e31113d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第一条（节选）　为保证统计资料的准确性和及时性，加强对统计工作的监督检查，保障人民政府统计机构依法行使职权，根据《中华人民共和国统计法》和《中华人民共和国统计法实施细则》，结合本自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a95482820f0a_1 : Rule :=
  ⟨["保证统计资料的准确性和及时性", "加强对统计工作的监督检查", "保障人民政府统计机构依法行使职权"], some "根据《中华人民共和国统计法》和《中华人民共和国统计法实施细则》", some "结合本自治区实际情况"⟩
theorem rule_a95482820f0a_1 (e : Review) :
    linked check_a95482820f0a_1 e = true ↔ e.sameVersion = true ∧ check_a95482820f0a_1.goals ≠ [] ∧
      (∀ g ∈ check_a95482820f0a_1.goals, e.supported g = true) ∧
      (∀ s, check_a95482820f0a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a95482820f0a_1.background = some s → e.identified s = true) :=
  linked_iff check_a95482820f0a_1 e
set_option maxRecDepth 4096 in
example : tests check_a95482820f0a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第一条（节选）　为了发展职业教育，提高劳动者素质，促进经济建设和社会发展，根据《中华人民共和国职业教育法》和有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_389391b7d573_1 : Rule :=
  ⟨["发展职业教育", "提高劳动者素质", "促进经济建设和社会发展"], some "根据《中华人民共和国职业教育法》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_389391b7d573_1 (e : Review) :
    linked check_389391b7d573_1 e = true ↔ e.sameVersion = true ∧ check_389391b7d573_1.goals ≠ [] ∧
      (∀ g ∈ check_389391b7d573_1.goals, e.supported g = true) ∧
      (∀ s, check_389391b7d573_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_389391b7d573_1.background = some s → e.identified s = true) :=
  linked_iff check_389391b7d573_1 e
set_option maxRecDepth 4096 in
example : tests check_389391b7d573_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第一条（节选）　为了规范和加强航道的规划、建设、养护和保护，保障航道畅通和通航安全，促进水路运输发展，根据《中华人民共和国航道法》《中华人民共和国航道管理条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d04208e346a6_1 : Rule :=
  ⟨["规范和加强航道的规划、建设、养护和保护", "保障航道畅通和通航安全", "促进水路运输发展"], some "根据《中华人民共和国航道法》《中华人民共和国航道管理条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_d04208e346a6_1 (e : Review) :
    linked check_d04208e346a6_1 e = true ↔ e.sameVersion = true ∧ check_d04208e346a6_1.goals ≠ [] ∧
      (∀ g ∈ check_d04208e346a6_1.goals, e.supported g = true) ∧
      (∀ s, check_d04208e346a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d04208e346a6_1.background = some s → e.identified s = true) :=
  linked_iff check_d04208e346a6_1 e
set_option maxRecDepth 4096 in
example : tests check_d04208e346a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第一条（节选）　为了加强著作权的行政管理，保护著作权以及与著作权有关的权益，鼓励优秀作品的创作与传播，根据《中华人民共和国著作权法》以及有关法律、法规，结合本自治区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_efda952372af_1 : Rule :=
  ⟨["加强著作权的行政管理", "保护著作权以及与著作权有关的权益", "鼓励优秀作品的创作与传播"], some "根据《中华人民共和国著作权法》以及有关法律、法规", some "结合本自治区实际情况"⟩
theorem rule_efda952372af_1 (e : Review) :
    linked check_efda952372af_1 e = true ↔ e.sameVersion = true ∧ check_efda952372af_1.goals ≠ [] ∧
      (∀ g ∈ check_efda952372af_1.goals, e.supported g = true) ∧
      (∀ s, check_efda952372af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_efda952372af_1.background = some s → e.identified s = true) :=
  linked_iff check_efda952372af_1 e
set_option maxRecDepth 4096 in
example : tests check_efda952372af_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第一条（节选）　为加强行政事业性收费管理，维护国家利益，保护公民、法人和其他组织的合法权益，根据国家有关法律、法规，结合本自治区的实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_78251c3ff5b0_1 : Rule :=
  ⟨["加强行政事业性收费管理", "维护国家利益", "保护公民、法人和其他组织的合法权益"], some "根据国家有关法律、法规", some "结合本自治区的实际情况"⟩
theorem rule_78251c3ff5b0_1 (e : Review) :
    linked check_78251c3ff5b0_1 e = true ↔ e.sameVersion = true ∧ check_78251c3ff5b0_1.goals ≠ [] ∧
      (∀ g ∈ check_78251c3ff5b0_1.goals, e.supported g = true) ∧
      (∀ s, check_78251c3ff5b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_78251c3ff5b0_1.background = some s → e.identified s = true) :=
  linked_iff check_78251c3ff5b0_1 e
set_option maxRecDepth 4096 in
example : tests check_78251c3ff5b0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第一条（节选）　为加强计量监督管理，保障国家计量单位制的统一和量值准确可靠，保护消费者和经营者的合法权益，维护社会主义市场经济秩序，促进国民经济发展和社会进步，根据《中华人民共和国计量法》和有关法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0e9ac936dafa_1 : Rule :=
  ⟨["加强计量监督管理", "保障国家计量单位制的统一和量值准确可靠", "保护消费者和经营者的合法权益", "维护社会主义市场经济秩序", "促进国民经济发展和社会进步"], some "根据《中华人民共和国计量法》和有关法律、法规", some "结合本自治区实际"⟩
theorem rule_0e9ac936dafa_1 (e : Review) :
    linked check_0e9ac936dafa_1 e = true ↔ e.sameVersion = true ∧ check_0e9ac936dafa_1.goals ≠ [] ∧
      (∀ g ∈ check_0e9ac936dafa_1.goals, e.supported g = true) ∧
      (∀ s, check_0e9ac936dafa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0e9ac936dafa_1.background = some s → e.identified s = true) :=
  linked_iff check_0e9ac936dafa_1 e
set_option maxRecDepth 4096 in
example : tests check_0e9ac936dafa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输经营者和旅客、货主以及其他服务对象的合法权益，根据《中华人民共和国道路运输条例》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_80f6237fcd7d_1 : Rule :=
  ⟨["维护道路运输市场秩序", "保障道路运输安全", "保护道路运输经营者和旅客、货主以及其他服务对象的合法权益"], some "根据《中华人民共和国道路运输条例》", some "结合自治区实际"⟩
theorem rule_80f6237fcd7d_1 (e : Review) :
    linked check_80f6237fcd7d_1 e = true ↔ e.sameVersion = true ∧ check_80f6237fcd7d_1.goals ≠ [] ∧
      (∀ g ∈ check_80f6237fcd7d_1.goals, e.supported g = true) ∧
      (∀ s, check_80f6237fcd7d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_80f6237fcd7d_1.background = some s → e.identified s = true) :=
  linked_iff check_80f6237fcd7d_1 e
set_option maxRecDepth 4096 in
example : tests check_80f6237fcd7d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第一条（节选）　为了加强钟乳石资源保护和合理开发利用，根据《中华人民共和国矿产资源法》等法律、法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_411729dea105_1 : Rule :=
  ⟨["加强钟乳石资源保护和合理开发利用"], some "根据《中华人民共和国矿产资源法》等法律、法规", some "结合本自治区实际"⟩
theorem rule_411729dea105_1 (e : Review) :
    linked check_411729dea105_1 e = true ↔ e.sameVersion = true ∧ check_411729dea105_1.goals ≠ [] ∧
      (∀ g ∈ check_411729dea105_1.goals, e.supported g = true) ∧
      (∀ s, check_411729dea105_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_411729dea105_1.background = some s → e.identified s = true) :=
  linked_iff check_411729dea105_1 e
set_option maxRecDepth 4096 in
example : tests check_411729dea105_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第一条（节选）　为了加强非物质文化遗产保护、保存工作，继承和弘扬民族优秀传统文化，根据《中华人民共和国非物质文化遗产法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f7666d3403b1_1 : Rule :=
  ⟨["加强非物质文化遗产保护、保存工作", "继承和弘扬民族优秀传统文化"], some "根据《中华人民共和国非物质文化遗产法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_f7666d3403b1_1 (e : Review) :
    linked check_f7666d3403b1_1 e = true ↔ e.sameVersion = true ∧ check_f7666d3403b1_1.goals ≠ [] ∧
      (∀ g ∈ check_f7666d3403b1_1.goals, e.supported g = true) ∧
      (∀ s, check_f7666d3403b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f7666d3403b1_1.background = some s → e.identified s = true) :=
  linked_iff check_f7666d3403b1_1 e
set_option maxRecDepth 4096 in
example : tests check_f7666d3403b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第一条（节选）　为了加强预算审查监督，规范政府收支行为，强化预算约束，提高政府预算管理水平和财政资金使用绩效，促进经济社会高质量发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国预算法实施条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_716111822760_1 : Rule :=
  ⟨["加强预算审查监督", "规范政府收支行为", "强化预算约束", "提高政府预算管理水平和财政资金使用绩效", "促进经济社会高质量发展"], some "根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国预算法实施条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_716111822760_1 (e : Review) :
    linked check_716111822760_1 e = true ↔ e.sameVersion = true ∧ check_716111822760_1.goals ≠ [] ∧
      (∀ g ∈ check_716111822760_1.goals, e.supported g = true) ∧
      (∀ s, check_716111822760_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_716111822760_1.background = some s → e.identified s = true) :=
  linked_iff check_716111822760_1 e
set_option maxRecDepth 4096 in
example : tests check_716111822760_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第一条（节选）　为维护供用电秩序和电力运行安全，保障供电企业和电力用户的合法权益，预防和查处窃电行为，根据《中华人民共和国电力法》等有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e38e2c5daf31_1 : Rule :=
  ⟨["维护供用电秩序和电力运行安全", "保障供电企业和电力用户的合法权益", "预防和查处窃电行为"], some "根据《中华人民共和国电力法》等有关法律、法规", some "结合自治区实际"⟩
theorem rule_e38e2c5daf31_1 (e : Review) :
    linked check_e38e2c5daf31_1 e = true ↔ e.sameVersion = true ∧ check_e38e2c5daf31_1.goals ≠ [] ∧
      (∀ g ∈ check_e38e2c5daf31_1.goals, e.supported g = true) ∧
      (∀ s, check_e38e2c5daf31_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e38e2c5daf31_1.background = some s → e.identified s = true) :=
  linked_iff check_e38e2c5daf31_1 e
set_option maxRecDepth 4096 in
example : tests check_e38e2c5daf31_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第一条（节选）　为加强对风景名胜区的管理，有效保护、合理开发和永续利用风景名胜资源，促进经济和社会发展，根据国家有关法律、法规，结合广西实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ad85c9b891b0_1 : Rule :=
  ⟨["加强对风景名胜区的管理", "有效保护、合理开发和永续利用风景名胜资源", "促进经济和社会发展"], some "根据国家有关法律、法规", some "结合广西实际"⟩
theorem rule_ad85c9b891b0_1 (e : Review) :
    linked check_ad85c9b891b0_1 e = true ↔ e.sameVersion = true ∧ check_ad85c9b891b0_1.goals ≠ [] ∧
      (∀ g ∈ check_ad85c9b891b0_1.goals, e.supported g = true) ∧
      (∀ s, check_ad85c9b891b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad85c9b891b0_1.background = some s → e.identified s = true) :=
  linked_iff check_ad85c9b891b0_1 e
set_option maxRecDepth 4096 in
example : tests check_ad85c9b891b0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第一条（节选）　为了规范食品生产加工小作坊（以下简称食品小作坊）、小餐饮和食品摊贩的生产经营行为，加强食品安全管理，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等有关法律、行政法规规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a5651f64cedf_1 : Rule :=
  ⟨["规范食品生产加工小作坊（以下简称食品小作坊）、小餐饮和食品摊贩的生产经营行为", "加强食品安全管理", "保障公众身体健康和生命安全"], some "根据《中华人民共和国食品安全法》等有关法律、行政法规规定", some "结合本自治区实际"⟩
theorem rule_a5651f64cedf_1 (e : Review) :
    linked check_a5651f64cedf_1 e = true ↔ e.sameVersion = true ∧ check_a5651f64cedf_1.goals ≠ [] ∧
      (∀ g ∈ check_a5651f64cedf_1.goals, e.supported g = true) ∧
      (∀ s, check_a5651f64cedf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a5651f64cedf_1.background = some s → e.identified s = true) :=
  linked_iff check_a5651f64cedf_1 e
set_option maxRecDepth 4096 in
example : tests check_a5651f64cedf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第一条（节选）　为了加强高新技术产业开发区的建设，规范高新技术产业开发区的管理，促进和保障高新技术产业开发区的可持续发展，增强自主创新能力，加快科教兴桂战略的实施，根据《中华人民共和国科学技术进步法》和有关法律、行政法规的规定，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_11b5f0992d8d_1 : Rule :=
  ⟨["加强高新技术产业开发区的建设", "规范高新技术产业开发区的管理", "促进和保障高新技术产业开发区的可持续发展", "增强自主创新能力", "加快科教兴桂战略的实施"], some "根据《中华人民共和国科学技术进步法》和有关法律、行政法规的规定", some "结合本自治区实际"⟩
theorem rule_11b5f0992d8d_1 (e : Review) :
    linked check_11b5f0992d8d_1 e = true ↔ e.sameVersion = true ∧ check_11b5f0992d8d_1.goals ≠ [] ∧
      (∀ g ∈ check_11b5f0992d8d_1.goals, e.supported g = true) ∧
      (∀ s, check_11b5f0992d8d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11b5f0992d8d_1.background = some s → e.identified s = true) :=
  linked_iff check_11b5f0992d8d_1 e
set_option maxRecDepth 4096 in
example : tests check_11b5f0992d8d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第一条（节选）　为了促进广西高速公路事业发展，保障高速公路完好、安全、畅通，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《收费公路管理条例》《公路安全保护条例》等法律、行政法规，结合本自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a940fc36abe8_1 : Rule :=
  ⟨["促进广西高速公路事业发展", "保障高速公路完好、安全、畅通"], some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《收费公路管理条例》《公路安全保护条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_a940fc36abe8_1 (e : Review) :
    linked check_a940fc36abe8_1 e = true ↔ e.sameVersion = true ∧ check_a940fc36abe8_1.goals ≠ [] ∧
      (∀ g ∈ check_a940fc36abe8_1.goals, e.supported g = true) ∧
      (∀ s, check_a940fc36abe8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a940fc36abe8_1.background = some s → e.identified s = true) :=
  linked_iff check_a940fc36abe8_1 e
set_option maxRecDepth 4096 in
example : tests check_a940fc36abe8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
