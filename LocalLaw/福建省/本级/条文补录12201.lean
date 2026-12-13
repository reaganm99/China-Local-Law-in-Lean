import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第一条（节选）　为了推进和保障中国（福建）自由贸易试验区建设，根据有关法律、法规和国务院批准的《中国（福建）自由贸易试验区总体方案》（以下简称《总体方案》），结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8238a70eabf2_1 : Rule :=
  ⟨["推进和保障中国（福建）自由贸易试验区建设"], some "根据有关法律、法规和国务院批准的《中国（福建）自由贸易试验区总体方案》（以下简称《总体方案》）", some "结合本省实际"⟩
theorem rule_8238a70eabf2_1 (e : Review) :
    linked check_8238a70eabf2_1 e = true ↔ e.sameVersion = true ∧ check_8238a70eabf2_1.goals ≠ [] ∧
      (∀ g ∈ check_8238a70eabf2_1.goals, e.supported g = true) ∧
      (∀ s, check_8238a70eabf2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8238a70eabf2_1.background = some s → e.identified s = true) :=
  linked_iff check_8238a70eabf2_1 e
set_option maxRecDepth 4096 in
example : tests check_8238a70eabf2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第一条（节选）　为了促进和保障平潭综合实验区的开放开发，根据有关法律、法规和国务院批准的《平潭综合实验区总体发展规划》，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f566009be44a_1 : Rule :=
  ⟨["促进和保障平潭综合实验区的开放开发"], some "根据有关法律、法规和国务院批准的《平潭综合实验区总体发展规划》", some "结合实际"⟩
theorem rule_f566009be44a_1 (e : Review) :
    linked check_f566009be44a_1 e = true ↔ e.sameVersion = true ∧ check_f566009be44a_1.goals ≠ [] ∧
      (∀ g ∈ check_f566009be44a_1.goals, e.supported g = true) ∧
      (∀ s, check_f566009be44a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f566009be44a_1.background = some s → e.identified s = true) :=
  linked_iff check_f566009be44a_1 e
set_option maxRecDepth 4096 in
example : tests check_f566009be44a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第一条（节选）　为妥善处理事业单位人事争议（以下简称人事争议），保护当事人的合法权益，维护正常的工作秩序，根据国家有关法律、法规，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_5182caef76ce_1 : Rule :=
  ⟨["妥善处理事业单位人事争议（以下简称人事争议）", "保护当事人的合法权益", "维护正常的工作秩序"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_5182caef76ce_1 (e : Review) :
    linked check_5182caef76ce_1 e = true ↔ e.sameVersion = true ∧ check_5182caef76ce_1.goals ≠ [] ∧
      (∀ g ∈ check_5182caef76ce_1.goals, e.supported g = true) ∧
      (∀ s, check_5182caef76ce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5182caef76ce_1.background = some s → e.identified s = true) :=
  linked_iff check_5182caef76ce_1 e
set_option maxRecDepth 4096 in
example : tests check_5182caef76ce_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第一条（节选）　为保障福建省人民代表大会常务委员会（以下简称省人大常委会）依法行使任免权，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_810702b3ed5d_1 : Rule :=
  ⟨["保障福建省人民代表大会常务委员会（以下简称省人大常委会）依法行使任免权"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律的规定", some "结合本省实际"⟩
theorem rule_810702b3ed5d_1 (e : Review) :
    linked check_810702b3ed5d_1 e = true ↔ e.sameVersion = true ∧ check_810702b3ed5d_1.goals ≠ [] ∧
      (∀ g ∈ check_810702b3ed5d_1.goals, e.supported g = true) ∧
      (∀ s, check_810702b3ed5d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_810702b3ed5d_1.background = some s → e.identified s = true) :=
  linked_iff check_810702b3ed5d_1 e
set_option maxRecDepth 4096 in
example : tests check_810702b3ed5d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省人民代表大会常务委员会关于福建省人民代表大会常务委员会平潭综合实验区工作委员会的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe8e7f3fba
原文节选
第一条（节选）　为保障福建省人民代表大会常务委员会（以下简称省人大常委会）平潭综合实验区工作委员会（以下简称实验区人大工委）依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_9ebf55f3f669_1 : Rule :=
  ⟨["保障福建省人民代表大会常务委员会（以下简称省人大常委会）平潭综合实验区工作委员会（以下简称实验区人大工委）依法履行职责"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规", some "结合本省实际"⟩
theorem rule_9ebf55f3f669_1 (e : Review) :
    linked check_9ebf55f3f669_1 e = true ↔ e.sameVersion = true ∧ check_9ebf55f3f669_1.goals ≠ [] ∧
      (∀ g ∈ check_9ebf55f3f669_1.goals, e.supported g = true) ∧
      (∀ s, check_9ebf55f3f669_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ebf55f3f669_1.background = some s → e.identified s = true) :=
  linked_iff check_9ebf55f3f669_1 e
set_option maxRecDepth 4096 in
example : tests check_9ebf55f3f669_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第一条（节选）　为了持续优化营商环境，激发市场主体活力，维护市场主体合法权益，全方位推进高质量发展超越，根据国务院《优化营商环境条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4cd3ec951b68_1 : Rule :=
  ⟨["持续优化营商环境", "激发市场主体活力", "维护市场主体合法权益", "全方位推进高质量发展超越"], some "根据国务院《优化营商环境条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_4cd3ec951b68_1 (e : Review) :
    linked check_4cd3ec951b68_1 e = true ↔ e.sameVersion = true ∧ check_4cd3ec951b68_1.goals ≠ [] ∧
      (∀ g ∈ check_4cd3ec951b68_1.goals, e.supported g = true) ∧
      (∀ s, check_4cd3ec951b68_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4cd3ec951b68_1.background = some s → e.identified s = true) :=
  linked_iff check_4cd3ec951b68_1 e
set_option maxRecDepth 4096 in
example : tests check_4cd3ec951b68_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702c68b19146dc
原文节选
第一条（节选）　为了促进革命老区经济社会发展，根据国家有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c2f246ebaae2_1 : Rule :=
  ⟨["促进革命老区经济社会发展"], some "根据国家有关规定", some "结合本省实际"⟩
theorem rule_c2f246ebaae2_1 (e : Review) :
    linked check_c2f246ebaae2_1 e = true ↔ e.sameVersion = true ∧ check_c2f246ebaae2_1.goals ≠ [] ∧
      (∀ g ∈ check_c2f246ebaae2_1.goals, e.supported g = true) ∧
      (∀ s, check_c2f246ebaae2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2f246ebaae2_1.background = some s → e.identified s = true) :=
  linked_iff check_c2f246ebaae2_1 e
set_option maxRecDepth 4096 in
example : tests check_c2f246ebaae2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第一条（节选）　为保护华侨在本省投资的合法权益，根据宪法和有关法律、法规，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_00e72ec6a4c3_1 : Rule :=
  ⟨["保护华侨在本省投资的合法权益"], some "根据宪法和有关法律、法规", some "结合本省实际"⟩
theorem rule_00e72ec6a4c3_1 (e : Review) :
    linked check_00e72ec6a4c3_1 e = true ↔ e.sameVersion = true ∧ check_00e72ec6a4c3_1.goals ≠ [] ∧
      (∀ g ∈ check_00e72ec6a4c3_1.goals, e.supported g = true) ∧
      (∀ s, check_00e72ec6a4c3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_00e72ec6a4c3_1.background = some s → e.identified s = true) :=
  linked_iff check_00e72ec6a4c3_1 e
set_option maxRecDepth 4096 in
example : tests check_00e72ec6a4c3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第一条（节选）　为加强对农民负担的监督管理，减轻农民负担，维护农民的合法权益，调动农民生产积极性，促进农业和农村经济发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0e82387f850e_1 : Rule :=
  ⟨["加强对农民负担的监督管理", "减轻农民负担", "维护农民的合法权益", "调动农民生产积极性", "促进农业和农村经济发展"], some "根据有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_0e82387f850e_1 (e : Review) :
    linked check_0e82387f850e_1 e = true ↔ e.sameVersion = true ∧ check_0e82387f850e_1.goals ≠ [] ∧
      (∀ g ∈ check_0e82387f850e_1.goals, e.supported g = true) ∧
      (∀ s, check_0e82387f850e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0e82387f850e_1.background = some s → e.identified s = true) :=
  linked_iff check_0e82387f850e_1 e
set_option maxRecDepth 4096 in
example : tests check_0e82387f850e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第一条（节选）　为了保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定重大事项的职权，根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律的规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_08c489470381_1 : Rule :=
  ⟨["保障和规范本省各级人民代表大会常务委员会（以下简称人大常委会）依法行使讨论、决定重大事项的职权"], some "根据宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律的规定", some "结合本省实际"⟩
theorem rule_08c489470381_1 (e : Review) :
    linked check_08c489470381_1 e = true ↔ e.sameVersion = true ∧ check_08c489470381_1.goals ≠ [] ∧
      (∀ g ∈ check_08c489470381_1.goals, e.supported g = true) ∧
      (∀ s, check_08c489470381_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_08c489470381_1.background = some s → e.identified s = true) :=
  linked_iff check_08c489470381_1 e
set_option maxRecDepth 4096 in
example : tests check_08c489470381_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第一条（节选）　为了贯彻习近平生态文明思想，完整、准确、全面贯彻新发展理念，保护和改善生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6ab292aad60d_1 : Rule :=
  ⟨["贯彻习近平生态文明思想", "完整、准确、全面贯彻新发展理念", "保护和改善生态环境", "促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_6ab292aad60d_1 (e : Review) :
    linked check_6ab292aad60d_1 e = true ↔ e.sameVersion = true ∧ check_6ab292aad60d_1.goals ≠ [] ∧
      (∀ g ∈ check_6ab292aad60d_1.goals, e.supported g = true) ∧
      (∀ s, check_6ab292aad60d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6ab292aad60d_1.background = some s → e.identified s = true) :=
  linked_iff check_6ab292aad60d_1 e
set_option maxRecDepth 4096 in
example : tests check_6ab292aad60d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第一条（节选）　为了对基本农田实行特殊保护，稳定耕地面积，促进农业生产和国民经济发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》等有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bd5961d96c6d_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "稳定耕地面积", "促进农业生产和国民经济发展"], some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》等有关法律法规", some "结合本省实际"⟩
theorem rule_bd5961d96c6d_1 (e : Review) :
    linked check_bd5961d96c6d_1 e = true ↔ e.sameVersion = true ∧ check_bd5961d96c6d_1.goals ≠ [] ∧
      (∀ g ∈ check_bd5961d96c6d_1.goals, e.supported g = true) ∧
      (∀ s, check_bd5961d96c6d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bd5961d96c6d_1.background = some s → e.identified s = true) :=
  linked_iff check_bd5961d96c6d_1 e
set_option maxRecDepth 4096 in
example : tests check_bd5961d96c6d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第一条（节选）　为贯彻实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法），坚持好、完善好、运行好人民代表大会制度，保证本省各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据宪法和有关法律，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_79188b42c64e_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）", "坚持好、完善好、运行好人民代表大会制度", "保证本省各级人民代表大会代表依法行使代表职权", "履行代表义务", "发挥代表作用"], some "根据宪法和有关法律", some "结合本省实际"⟩
theorem rule_79188b42c64e_1 (e : Review) :
    linked check_79188b42c64e_1 e = true ↔ e.sameVersion = true ∧ check_79188b42c64e_1.goals ≠ [] ∧
      (∀ g ∈ check_79188b42c64e_1.goals, e.supported g = true) ∧
      (∀ s, check_79188b42c64e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_79188b42c64e_1.background = some s → e.identified s = true) :=
  linked_iff check_79188b42c64e_1 e
set_option maxRecDepth 4096 in
example : tests check_79188b42c64e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第一条（节选）　为实施《中华人民共和国残疾人保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_1b7ae0a399a8_1 : Rule :=
  ⟨["实施《中华人民共和国残疾人保障法》"], none, some "结合本省实际"⟩
theorem rule_1b7ae0a399a8_1 (e : Review) :
    linked check_1b7ae0a399a8_1 e = true ↔ e.sameVersion = true ∧ check_1b7ae0a399a8_1.goals ≠ [] ∧
      (∀ g ∈ check_1b7ae0a399a8_1.goals, e.supported g = true) ∧
      (∀ s, check_1b7ae0a399a8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b7ae0a399a8_1.background = some s → e.identified s = true) :=
  linked_iff check_1b7ae0a399a8_1 e
set_option maxRecDepth 4096 in
example : tests check_1b7ae0a399a8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第一条（节选）　为了优化民营经济发展环境，传承弘扬、创新发展“晋江经验”，保障民营经济组织在内的各类经济组织公平参与市场竞争，促进民营经济健康发展和民营经济人士健康成长，根据《中华人民共和国民营经济促进法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7598e0f34fdd_1 : Rule :=
  ⟨["优化民营经济发展环境", "传承弘扬、创新发展“晋江经验”", "保障民营经济组织在内的各类经济组织公平参与市场竞争", "促进民营经济健康发展和民营经济人士健康成长"], some "根据《中华人民共和国民营经济促进法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7598e0f34fdd_1 (e : Review) :
    linked check_7598e0f34fdd_1 e = true ↔ e.sameVersion = true ∧ check_7598e0f34fdd_1.goals ≠ [] ∧
      (∀ g ∈ check_7598e0f34fdd_1.goals, e.supported g = true) ∧
      (∀ s, check_7598e0f34fdd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7598e0f34fdd_1.background = some s → e.identified s = true) :=
  linked_iff check_7598e0f34fdd_1 e
set_option maxRecDepth 4096 in
example : tests check_7598e0f34fdd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第一条（节选）　为了加强法治宣传教育，推进社会主义法治文化建设，树立宪法法律至上、法律面前人人平等的法治理念，推动全社会尊法学法守法用法，深化依法治省，根据宪法和有关法律法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a256317e1ab8_1 : Rule :=
  ⟨["加强法治宣传教育", "推进社会主义法治文化建设", "树立宪法法律至上、法律面前人人平等的法治理念", "推动全社会尊法学法守法用法", "深化依法治省"], some "根据宪法和有关法律法规", some "结合本省实际"⟩
theorem rule_a256317e1ab8_1 (e : Review) :
    linked check_a256317e1ab8_1 e = true ↔ e.sameVersion = true ∧ check_a256317e1ab8_1.goals ≠ [] ∧
      (∀ g ∈ check_a256317e1ab8_1.goals, e.supported g = true) ∧
      (∀ s, check_a256317e1ab8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a256317e1ab8_1.background = some s → e.identified s = true) :=
  linked_iff check_a256317e1ab8_1 e
set_option maxRecDepth 4096 in
example : tests check_a256317e1ab8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第一条（节选）　为了落实海洋强国战略，促进本省海洋经济高质量发展，统筹推进山海协作，打造高水平的“海上福建”，加快建设海洋强省，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_94ce44fbded7_1 : Rule :=
  ⟨["落实海洋强国战略", "促进本省海洋经济高质量发展", "统筹推进山海协作", "打造高水平的“海上福建”", "加快建设海洋强省"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_94ce44fbded7_1 (e : Review) :
    linked check_94ce44fbded7_1 e = true ↔ e.sameVersion = true ∧ check_94ce44fbded7_1.goals ≠ [] ∧
      (∀ g ∈ check_94ce44fbded7_1.goals, e.supported g = true) ∧
      (∀ s, check_94ce44fbded7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_94ce44fbded7_1.background = some s → e.identified s = true) :=
  linked_iff check_94ce44fbded7_1 e
set_option maxRecDepth 4096 in
example : tests check_94ce44fbded7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第一条（节选）　为保护海蚌资源，根据《中华人民共和国渔业法》等法律、法规，结合长乐海蚌资源保护实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_fe853cffe6c2_1 : Rule :=
  ⟨["保护海蚌资源"], some "根据《中华人民共和国渔业法》等法律、法规", some "结合长乐海蚌资源保护实际"⟩
theorem rule_fe853cffe6c2_1 (e : Review) :
    linked check_fe853cffe6c2_1 e = true ↔ e.sameVersion = true ∧ check_fe853cffe6c2_1.goals ≠ [] ∧
      (∀ g ∈ check_fe853cffe6c2_1.goals, e.supported g = true) ∧
      (∀ s, check_fe853cffe6c2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fe853cffe6c2_1.background = some s → e.identified s = true) :=
  linked_iff check_fe853cffe6c2_1 e
set_option maxRecDepth 4096 in
example : tests check_fe853cffe6c2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第一条（节选）　为了加强预算的审查监督，规范政府收支行为，强化预算约束，提高预算绩效，促进经济社会高质量发展，根据《中华人民共和国预算法》（以下简称预算法）《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d4eef2272051_1 : Rule :=
  ⟨["加强预算的审查监督", "规范政府收支行为", "强化预算约束", "提高预算绩效", "促进经济社会高质量发展"], some "根据《中华人民共和国预算法》（以下简称预算法）《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d4eef2272051_1 (e : Review) :
    linked check_d4eef2272051_1 e = true ↔ e.sameVersion = true ∧ check_d4eef2272051_1.goals ≠ [] ∧
      (∀ g ∈ check_d4eef2272051_1.goals, e.supported g = true) ∧
      (∀ s, check_d4eef2272051_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4eef2272051_1.background = some s → e.identified s = true) :=
  linked_iff check_d4eef2272051_1 e
set_option maxRecDepth 4096 in
example : tests check_d4eef2272051_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第一条（节选）　为了保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等有关法律、行政法规，结合本省治理“餐桌污染”、建设“食品放心工程”的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_13c31f72871c_1 : Rule :=
  ⟨["保证食品安全", "保障公众身体健康和生命安全"], some "根据《中华人民共和国食品安全法》等有关法律、行政法规", some "结合本省治理“餐桌污染”、建设“食品放心工程”的实际"⟩
theorem rule_13c31f72871c_1 (e : Review) :
    linked check_13c31f72871c_1 e = true ↔ e.sameVersion = true ∧ check_13c31f72871c_1.goals ≠ [] ∧
      (∀ g ∈ check_13c31f72871c_1.goals, e.supported g = true) ∧
      (∀ s, check_13c31f72871c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_13c31f72871c_1.background = some s → e.identified s = true) :=
  linked_iff check_13c31f72871c_1 e
set_option maxRecDepth 4096 in
example : tests check_13c31f72871c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
