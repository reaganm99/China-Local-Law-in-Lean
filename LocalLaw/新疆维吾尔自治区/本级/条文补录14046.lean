import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第一条（节选）　为了加强边境管理，维护国家主权和领土完整，保持边境地区的安全和稳定，促进边境地区经济社会的发展，根据有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a83d2f297a4a_1 : Rule :=
  ⟨["加强边境管理", "维护国家主权和领土完整", "保持边境地区的安全和稳定", "促进边境地区经济社会的发展"], some "根据有关法律法规", some "结合自治区实际"⟩
theorem rule_a83d2f297a4a_1 (e : Review) :
    linked check_a83d2f297a4a_1 e = true ↔ e.sameVersion = true ∧ check_a83d2f297a4a_1.goals ≠ [] ∧
      (∀ g ∈ check_a83d2f297a4a_1.goals, e.supported g = true) ∧
      (∀ s, check_a83d2f297a4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a83d2f297a4a_1.background = some s → e.identified s = true) :=
  linked_iff check_a83d2f297a4a_1 e
set_option maxRecDepth 4096 in
example : tests check_a83d2f297a4a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，促进道路运输业可持续发展，根据《中华人民共和国道路运输条例》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cf90d061170f_1 : Rule :=
  ⟨["维护道路运输市场秩序", "保障道路运输安全", "促进道路运输业可持续发展"], some "根据《中华人民共和国道路运输条例》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_cf90d061170f_1 (e : Review) :
    linked check_cf90d061170f_1 e = true ↔ e.sameVersion = true ∧ check_cf90d061170f_1.goals ≠ [] ∧
      (∀ g ∈ check_cf90d061170f_1.goals, e.supported g = true) ∧
      (∀ s, check_cf90d061170f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf90d061170f_1.background = some s → e.identified s = true) :=
  linked_iff check_cf90d061170f_1 e
set_option maxRecDepth 4096 in
example : tests check_cf90d061170f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第一条（节选）　为了规范集体协商行为，完善集体协商制度，维护职工和用人单位的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_505ecf508649_1 : Rule :=
  ⟨["规范集体协商行为", "完善集体协商制度", "维护职工和用人单位的合法权益", "促进劳动关系和谐稳定"], some "根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_505ecf508649_1 (e : Review) :
    linked check_505ecf508649_1 e = true ↔ e.sameVersion = true ∧ check_505ecf508649_1.goals ≠ [] ∧
      (∀ g ∈ check_505ecf508649_1.goals, e.supported g = true) ∧
      (∀ s, check_505ecf508649_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_505ecf508649_1.background = some s → e.identified s = true) :=
  linked_iff check_505ecf508649_1 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第一条（节选）　为保障非公有制企业工会组织依法行使职权，维护劳动者的合法权益，协调劳动关系，促进企业经济发展，根据《中华人民共和国工会法》和其他有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f13fb516ab1d_1 : Rule :=
  ⟨["保障非公有制企业工会组织依法行使职权", "维护劳动者的合法权益", "协调劳动关系", "促进企业经济发展"], some "根据《中华人民共和国工会法》和其他有关法律、法规", some "结合自治区实际"⟩
theorem rule_f13fb516ab1d_1 (e : Review) :
    linked check_f13fb516ab1d_1 e = true ↔ e.sameVersion = true ∧ check_f13fb516ab1d_1.goals ≠ [] ∧
      (∀ g ∈ check_f13fb516ab1d_1.goals, e.supported g = true) ∧
      (∀ s, check_f13fb516ab1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f13fb516ab1d_1.background = some s → e.identified s = true) :=
  linked_iff check_f13fb516ab1d_1 e
set_option maxRecDepth 4096 in
example : tests check_f13fb516ab1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第一条（节选）　为规范食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营活动，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》和有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_60dd0b435128_1 : Rule :=
  ⟨["规范食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营活动", "保证食品安全", "保障公众身体健康和生命安全"], some "根据《中华人民共和国食品安全法》和有关法律、法规", some "结合自治区实际"⟩
theorem rule_60dd0b435128_1 (e : Review) :
    linked check_60dd0b435128_1 e = true ↔ e.sameVersion = true ∧ check_60dd0b435128_1.goals ≠ [] ∧
      (∀ g ∈ check_60dd0b435128_1.goals, e.supported g = true) ∧
      (∀ s, check_60dd0b435128_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_60dd0b435128_1.background = some s → e.identified s = true) :=
  linked_iff check_60dd0b435128_1 e
set_option maxRecDepth 4096 in
example : tests check_60dd0b435128_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第一条（节选）　为了保障高速公路完好、安全和畅通，促进高速公路事业的发展，推动经济社会高质量发展，服务亚欧黄金通道建设和交通强国战略，根据《中华人民共和国公路法》、国务院《公路安全保护条例》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_da3c012ad40b_1 : Rule :=
  ⟨["保障高速公路完好、安全和畅通", "促进高速公路事业的发展", "推动经济社会高质量发展", "服务亚欧黄金通道建设和交通强国战略"], some "根据《中华人民共和国公路法》、国务院《公路安全保护条例》等有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_da3c012ad40b_1 (e : Review) :
    linked check_da3c012ad40b_1 e = true ↔ e.sameVersion = true ∧ check_da3c012ad40b_1.goals ≠ [] ∧
      (∀ g ∈ check_da3c012ad40b_1.goals, e.supported g = true) ∧
      (∀ s, check_da3c012ad40b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_da3c012ad40b_1.background = some s → e.identified s = true) :=
  linked_iff check_da3c012ad40b_1 e
set_option maxRecDepth 4096 in
example : tests check_da3c012ad40b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第一条（节选）　为了加强石河子经济技术开发区的建设和管理，保障和促进石河子经济技术开发区的发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a07bc7351f03_1 : Rule :=
  ⟨["加强石河子经济技术开发区的建设和管理", "保障和促进石河子经济技术开发区的发展"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_a07bc7351f03_1 (e : Review) :
    linked check_a07bc7351f03_1 e = true ↔ e.sameVersion = true ∧ check_a07bc7351f03_1.goals ≠ [] ∧
      (∀ g ∈ check_a07bc7351f03_1.goals, e.supported g = true) ∧
      (∀ s, check_a07bc7351f03_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a07bc7351f03_1.background = some s → e.identified s = true) :=
  linked_iff check_a07bc7351f03_1 e
set_option maxRecDepth 4096 in
example : tests check_a07bc7351f03_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
