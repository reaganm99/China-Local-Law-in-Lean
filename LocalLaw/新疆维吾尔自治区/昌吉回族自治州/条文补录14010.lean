import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第一条（节选）　为了规范自治州优质农产品生产，推进农业高质量发展，满足人民群众对优质农产品的需求，依据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》和有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bc943311556c_1 : Rule :=
  ⟨["规范自治州优质农产品生产", "推进农业高质量发展", "满足人民群众对优质农产品的需求"], some "依据《中华人民共和国农业法》《中华人民共和国农产品质量安全法》和有关法律法规", some "结合自治州实际"⟩
theorem rule_bc943311556c_1 (e : Review) :
    linked check_bc943311556c_1 e = true ↔ e.sameVersion = true ∧ check_bc943311556c_1.goals ≠ [] ∧
      (∀ g ∈ check_bc943311556c_1.goals, e.supported g = true) ∧
      (∀ s, check_bc943311556c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc943311556c_1.background = some s → e.identified s = true) :=
  linked_iff check_bc943311556c_1 e
set_option maxRecDepth 4096 in
example : tests check_bc943311556c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第一条（节选）　为了全面增强旅游发展新功能，创建国家全域旅游示范区，促进旅游业高质量发展，推动旅游业成为区域战略性支柱产业，构建自治州全域旅游共建共享新格局，根据《中华人民共和国旅游法》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a4761baa7bf7_1 : Rule :=
  ⟨["全面增强旅游发展新功能", "创建国家全域旅游示范区", "促进旅游业高质量发展", "推动旅游业成为区域战略性支柱产业", "构建自治州全域旅游共建共享新格局"], some "根据《中华人民共和国旅游法》等法律法规", some "结合自治州实际"⟩
theorem rule_a4761baa7bf7_1 (e : Review) :
    linked check_a4761baa7bf7_1 e = true ↔ e.sameVersion = true ∧ check_a4761baa7bf7_1.goals ≠ [] ∧
      (∀ g ∈ check_a4761baa7bf7_1.goals, e.supported g = true) ∧
      (∀ s, check_a4761baa7bf7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a4761baa7bf7_1.background = some s → e.identified s = true) :=
  linked_iff check_a4761baa7bf7_1 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第一条（节选）　为了加强地下水保护与管理，治理地下水超采，促进地下水的可持续利用，推进生态文明建设，根据《中华人民共和国水法》、国务院《地下水管理条例》等有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_775e4a0c3ed5_1 : Rule :=
  ⟨["加强地下水保护与管理", "治理地下水超采", "促进地下水的可持续利用", "推进生态文明建设"], some "根据《中华人民共和国水法》、国务院《地下水管理条例》等有关法律、法规", some "结合自治州实际"⟩
theorem rule_775e4a0c3ed5_1 (e : Review) :
    linked check_775e4a0c3ed5_1 e = true ↔ e.sameVersion = true ∧ check_775e4a0c3ed5_1.goals ≠ [] ∧
      (∀ g ∈ check_775e4a0c3ed5_1.goals, e.supported g = true) ∧
      (∀ s, check_775e4a0c3ed5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_775e4a0c3ed5_1.background = some s → e.identified s = true) :=
  linked_iff check_775e4a0c3ed5_1 e
set_option maxRecDepth 4096 in
example : tests check_775e4a0c3ed5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第一条（节选）　为推进自治州城乡人居环境绿化事业发展，加快城乡绿化一体化建设，建设生态宜居城市和乡村，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_858cca8d8c7f_1 : Rule :=
  ⟨["推进自治州城乡人居环境绿化事业发展", "加快城乡绿化一体化建设", "建设生态宜居城市和乡村"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_858cca8d8c7f_1 (e : Review) :
    linked check_858cca8d8c7f_1 e = true ↔ e.sameVersion = true ∧ check_858cca8d8c7f_1.goals ≠ [] ∧
      (∀ g ∈ check_858cca8d8c7f_1.goals, e.supported g = true) ∧
      (∀ s, check_858cca8d8c7f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_858cca8d8c7f_1.background = some s → e.identified s = true) :=
  linked_iff check_858cca8d8c7f_1 e
set_option maxRecDepth 4096 in
example : tests check_858cca8d8c7f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第一条（节选）　为加强城乡容貌和环境卫生治理，创建和维护整洁、优美、文明的城乡环境，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9c2b5acbd204_1 : Rule :=
  ⟨["加强城乡容貌和环境卫生治理", "创建和维护整洁、优美、文明的城乡环境"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_9c2b5acbd204_1 (e : Review) :
    linked check_9c2b5acbd204_1 e = true ↔ e.sameVersion = true ∧ check_9c2b5acbd204_1.goals ≠ [] ∧
      (∀ g ∈ check_9c2b5acbd204_1.goals, e.supported g = true) ∧
      (∀ s, check_9c2b5acbd204_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9c2b5acbd204_1.background = some s → e.identified s = true) :=
  linked_iff check_9c2b5acbd204_1 e
set_option maxRecDepth 4096 in
example : tests check_9c2b5acbd204_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第一条（节选）　为了促进和规范居家养老服务发展，积极应对人口老龄化，弘扬中华民族敬老、养老、助老美德，根据《中华人民共和国老年人权益保障法》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9e806c429d3f_1 : Rule :=
  ⟨["促进和规范居家养老服务发展", "积极应对人口老龄化", "弘扬中华民族敬老、养老、助老美德"], some "根据《中华人民共和国老年人权益保障法》等法律法规", some "结合自治州实际"⟩
theorem rule_9e806c429d3f_1 (e : Review) :
    linked check_9e806c429d3f_1 e = true ↔ e.sameVersion = true ∧ check_9e806c429d3f_1.goals ≠ [] ∧
      (∀ g ∈ check_9e806c429d3f_1.goals, e.supported g = true) ∧
      (∀ s, check_9e806c429d3f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9e806c429d3f_1.background = some s → e.identified s = true) :=
  linked_iff check_9e806c429d3f_1 e
set_option maxRecDepth 4096 in
example : tests check_9e806c429d3f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第一条（节选）　为持续深入推进平安昌吉建设，提高社会治理现代化水平，健全共建共治共享的社会治理格局，维护社会稳定和长治久安，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_81200a7c2e1b_1 : Rule :=
  ⟨["持续深入推进平安昌吉建设", "提高社会治理现代化水平", "健全共建共治共享的社会治理格局", "维护社会稳定和长治久安"], some "根据有关法律法规", some "结合自治州实际"⟩
theorem rule_81200a7c2e1b_1 (e : Review) :
    linked check_81200a7c2e1b_1 e = true ↔ e.sameVersion = true ∧ check_81200a7c2e1b_1.goals ≠ [] ∧
      (∀ g ∈ check_81200a7c2e1b_1.goals, e.supported g = true) ∧
      (∀ s, check_81200a7c2e1b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81200a7c2e1b_1.background = some s → e.identified s = true) :=
  linked_iff check_81200a7c2e1b_1 e
set_option maxRecDepth 4096 in
example : tests check_81200a7c2e1b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第一条（节选）　为了引导和促进公民的文明行为，提高公民文明素质，培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，铸牢中华民族共同体意识，提升社会文明程度，根据有关法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_99fc2cf806ac_1 : Rule :=
  ⟨["引导和促进公民的文明行为", "提高公民文明素质", "培育和践行社会主义核心价值观", "传承和弘扬中华民族传统美德", "铸牢中华民族共同体意识", "提升社会文明程度"], some "根据有关法律、法规", some "结合自治州实际"⟩
theorem rule_99fc2cf806ac_1 (e : Review) :
    linked check_99fc2cf806ac_1 e = true ↔ e.sameVersion = true ∧ check_99fc2cf806ac_1.goals ≠ [] ∧
      (∀ g ∈ check_99fc2cf806ac_1.goals, e.supported g = true) ∧
      (∀ s, check_99fc2cf806ac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99fc2cf806ac_1.background = some s → e.identified s = true) :=
  linked_iff check_99fc2cf806ac_1 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第一条（节选）　为保护江布拉克景区（以下简称景区）资源，加强景区管理，保护景区人文环境、生态环境、资源环境，规范并促进景区旅游业持续健康发展，根据有关法律、法规，结合景区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aa508585ef3c_1 : Rule :=
  ⟨["保护江布拉克景区（以下简称景区）资源", "加强景区管理", "保护景区人文环境、生态环境、资源环境", "规范并促进景区旅游业持续健康发展"], some "根据有关法律、法规", some "结合景区实际"⟩
theorem rule_aa508585ef3c_1 (e : Review) :
    linked check_aa508585ef3c_1 e = true ↔ e.sameVersion = true ∧ check_aa508585ef3c_1.goals ≠ [] ∧
      (∀ g ∈ check_aa508585ef3c_1.goals, e.supported g = true) ∧
      (∀ s, check_aa508585ef3c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa508585ef3c_1.background = some s → e.identified s = true) :=
  linked_iff check_aa508585ef3c_1 e
set_option maxRecDepth 4096 in
example : tests check_aa508585ef3c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
