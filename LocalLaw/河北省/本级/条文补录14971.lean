import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第一条（节选）　为了有效预防和扑救塞罕坝森林草原火灾,保障人民生命财产安全,保护森林草原资源,筑牢京津生态屏障,维护生态安全,建设生态文明,根据《中华人民共和国森林法》《森林防火条例》《草原防火条例》等法律、行政法规,结合塞罕坝森林草原防火实际,制定本条例。
首条整组目的和明示背景核对
-/
def check_53829ec33b70_1 : Rule :=
  ⟨["有效预防和扑救塞罕坝森林草原火灾,保障人民生命财产安全,保护森林草原资源,筑牢京津生态屏障,维护生态安全,建设生态文明"], some "根据《中华人民共和国森林法》《森林防火条例》《草原防火条例》等法律、行政法规", some "结合塞罕坝森林草原防火实际"⟩
theorem rule_53829ec33b70_1 (e : Review) :
    linked check_53829ec33b70_1 e = true ↔ e.sameVersion = true ∧ check_53829ec33b70_1.goals ≠ [] ∧
      (∀ g ∈ check_53829ec33b70_1.goals, e.supported g = true) ∧
      (∀ s, check_53829ec33b70_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_53829ec33b70_1.background = some s → e.identified s = true) :=
  linked_iff check_53829ec33b70_1 e
set_option maxRecDepth 4096 in
example : tests check_53829ec33b70_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第一条（节选）　为了进一步提高立法的科学化、民主化水平，增强地方性法规的及时性、系统性、针对性、有效性，围绕全省改革发展搞好顶层设计和制度安排，发挥立法的引领和推动作用，以良法促进发展、保障善治，结合本省地方立法工作实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_1d20e7b2c661_1 : Rule :=
  ⟨["进一步提高立法的科学化、民主化水平，增强地方性法规的及时性、系统性、针对性、有效性，围绕全省改革发展搞好顶层设计和制度安排，发挥立法的引领和推动作用，以良法促进发展、保障善治"], none, some "结合本省地方立法工作实际"⟩
theorem rule_1d20e7b2c661_1 (e : Review) :
    linked check_1d20e7b2c661_1 e = true ↔ e.sameVersion = true ∧ check_1d20e7b2c661_1.goals ≠ [] ∧
      (∀ g ∈ check_1d20e7b2c661_1.goals, e.supported g = true) ∧
      (∀ s, check_1d20e7b2c661_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1d20e7b2c661_1.background = some s → e.identified s = true) :=
  linked_iff check_1d20e7b2c661_1 e
set_option maxRecDepth 4096 in
example : tests check_1d20e7b2c661_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第一条（节选）　为了规范价格监督检查，依法惩处价格违法行为，保护公民、法人和其他组织的合法权益，根据《中华人民共和国价格法》、《价格违法行为行政处罚规定》等法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5c978e7381f0_1 : Rule :=
  ⟨["规范价格监督检查，依法惩处价格违法行为，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国价格法》、《价格违法行为行政处罚规定》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_5c978e7381f0_1 (e : Review) :
    linked check_5c978e7381f0_1 e = true ↔ e.sameVersion = true ∧ check_5c978e7381f0_1.goals ≠ [] ∧
      (∀ g ∈ check_5c978e7381f0_1.goals, e.supported g = true) ∧
      (∀ s, check_5c978e7381f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5c978e7381f0_1.background = some s → e.identified s = true) :=
  linked_iff check_5c978e7381f0_1 e
set_option maxRecDepth 4096 in
example : tests check_5c978e7381f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第一条（节选）　为了规范公安机关警务辅助人员的管理，保障和监督警务辅助人员依法履行职责，发挥警务辅助人员在协助公安机关维护社会治安、打击违法犯罪、开展行政管理等方面的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b4cb86695b0f_1 : Rule :=
  ⟨["规范公安机关警务辅助人员的管理，保障和监督警务辅助人员依法履行职责，发挥警务辅助人员在协助公安机关维护社会治安、打击违法犯罪、开展行政管理等方面的作用"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b4cb86695b0f_1 (e : Review) :
    linked check_b4cb86695b0f_1 e = true ↔ e.sameVersion = true ∧ check_b4cb86695b0f_1.goals ≠ [] ∧
      (∀ g ∈ check_b4cb86695b0f_1.goals, e.supported g = true) ∧
      (∀ s, check_b4cb86695b0f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b4cb86695b0f_1.background = some s → e.identified s = true) :=
  linked_iff check_b4cb86695b0f_1 e
set_option maxRecDepth 4096 in
example : tests check_b4cb86695b0f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第一条（节选）　为了有效预防和妥善处理医疗纠纷，保护医患双方合法权益，维护医疗秩序，保障医疗安全，促进社会和谐稳定，根据《中华人民共和国人民调解法》《中华人民共和国基本医疗卫生与健康促进法》和国务院《医疗纠纷预防和处理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fe38963de0b1_1 : Rule :=
  ⟨["有效预防和妥善处理医疗纠纷，保护医患双方合法权益，维护医疗秩序，保障医疗安全，促进社会和谐稳定"], some "根据《中华人民共和国人民调解法》《中华人民共和国基本医疗卫生与健康促进法》和国务院《医疗纠纷预防和处理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_fe38963de0b1_1 (e : Review) :
    linked check_fe38963de0b1_1 e = true ↔ e.sameVersion = true ∧ check_fe38963de0b1_1.goals ≠ [] ∧
      (∀ g ∈ check_fe38963de0b1_1.goals, e.supported g = true) ∧
      (∀ s, check_fe38963de0b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fe38963de0b1_1.background = some s → e.identified s = true) :=
  linked_iff check_fe38963de0b1_1 e
set_option maxRecDepth 4096 in
example : tests check_fe38963de0b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第一条（节选）　为了规范本省各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，维护宪法、法律权威，维护国家法制统一，根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律，参照《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_947ea75fd192_1 : Rule :=
  ⟨["规范本省各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，维护宪法、法律权威，维护国家法制统一"], some "根据《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律，参照《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》的有关规定", some "结合本省实际"⟩
theorem rule_947ea75fd192_1 (e : Review) :
    linked check_947ea75fd192_1 e = true ↔ e.sameVersion = true ∧ check_947ea75fd192_1.goals ≠ [] ∧
      (∀ g ∈ check_947ea75fd192_1.goals, e.supported g = true) ∧
      (∀ s, check_947ea75fd192_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_947ea75fd192_1.background = some s → e.identified s = true) :=
  linked_iff check_947ea75fd192_1 e
set_option maxRecDepth 4096 in
example : tests check_947ea75fd192_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第一条（节选）　为了更好履行宪法和法律赋予省人民代表大会及其常务委员会的职责，加强国民经济和社会发展计划的审查监督，增强审查监督实效，促进经济和社会高质量发展，根据《中华人民共和国国家发展规划法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，参照《全国人民代表大会常务委员会关于加强经济工作监督的决定》，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d0deee9a156b_1 : Rule :=
  ⟨["更好履行宪法和法律赋予省人民代表大会及其常务委员会的职责，加强国民经济和社会发展计划的审查监督，增强审查监督实效，促进经济和社会高质量发展"], some "根据《中华人民共和国国家发展规划法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，参照《全国人民代表大会常务委员会关于加强经济工作监督的决定》", some "结合本省实际"⟩
theorem rule_d0deee9a156b_1 (e : Review) :
    linked check_d0deee9a156b_1 e = true ↔ e.sameVersion = true ∧ check_d0deee9a156b_1.goals ≠ [] ∧
      (∀ g ∈ check_d0deee9a156b_1.goals, e.supported g = true) ∧
      (∀ s, check_d0deee9a156b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d0deee9a156b_1.background = some s → e.identified s = true) :=
  linked_iff check_d0deee9a156b_1 e
set_option maxRecDepth 4096 in
example : tests check_d0deee9a156b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_16c5d607e5bb_1 : Rule :=
  ⟨["加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展"], some "根据《中华人民共和国安全生产法》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_16c5d607e5bb_1 (e : Review) :
    linked check_16c5d607e5bb_1 e = true ↔ e.sameVersion = true ∧ check_16c5d607e5bb_1.goals ≠ [] ∧
      (∀ g ∈ check_16c5d607e5bb_1.goals, e.supported g = true) ∧
      (∀ s, check_16c5d607e5bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16c5d607e5bb_1.background = some s → e.identified s = true) :=
  linked_iff check_16c5d607e5bb_1 e
set_option maxRecDepth 4096 in
example : tests check_16c5d607e5bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第一条（节选）　为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，改善和保护生态环境，促进经济和社会科学发展，根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4f4e48859405_1 : Rule :=
  ⟨["加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，改善和保护生态环境，促进经济和社会科学发展"], some "根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_4f4e48859405_1 (e : Review) :
    linked check_4f4e48859405_1 e = true ↔ e.sameVersion = true ∧ check_4f4e48859405_1.goals ≠ [] ∧
      (∀ g ∈ check_4f4e48859405_1.goals, e.supported g = true) ∧
      (∀ s, check_4f4e48859405_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4f4e48859405_1.background = some s → e.identified s = true) :=
  linked_iff check_4f4e48859405_1 e
set_option maxRecDepth 4096 in
example : tests check_4f4e48859405_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第一条（节选）　为加强沿海船舶边防治安管理，维护沿海边防治安秩序，保障出海生产作业人员生命财产安全和海上生产安全，促进沿海地区经济社会发展，依据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5fe9abf6c46b_1 : Rule :=
  ⟨["加强沿海船舶边防治安管理，维护沿海边防治安秩序，保障出海生产作业人员生命财产安全和海上生产安全，促进沿海地区经济社会发展"], some "依据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_5fe9abf6c46b_1 (e : Review) :
    linked check_5fe9abf6c46b_1 e = true ↔ e.sameVersion = true ∧ check_5fe9abf6c46b_1.goals ≠ [] ∧
      (∀ g ∈ check_5fe9abf6c46b_1.goals, e.supported g = true) ∧
      (∀ s, check_5fe9abf6c46b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5fe9abf6c46b_1.background = some s → e.identified s = true) :=
  linked_iff check_5fe9abf6c46b_1 e
set_option maxRecDepth 4096 in
example : tests check_5fe9abf6c46b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7f6d626aee9b_1 : Rule :=
  ⟨["预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全"], some "根据《中华人民共和国消防法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_7f6d626aee9b_1 (e : Review) :
    linked check_7f6d626aee9b_1 e = true ↔ e.sameVersion = true ∧ check_7f6d626aee9b_1.goals ≠ [] ∧
      (∀ g ∈ check_7f6d626aee9b_1.goals, e.supported g = true) ∧
      (∀ s, check_7f6d626aee9b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7f6d626aee9b_1.background = some s → e.identified s = true) :=
  linked_iff check_7f6d626aee9b_1 e
set_option maxRecDepth 4096 in
example : tests check_7f6d626aee9b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展，根据《城镇燃气管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b321c6bf1871_1 : Rule :=
  ⟨["加强燃气管理，保障燃气供应，防止燃气安全事故，保障公民生命、财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展"], some "根据《城镇燃气管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b321c6bf1871_1 (e : Review) :
    linked check_b321c6bf1871_1 e = true ↔ e.sameVersion = true ∧ check_b321c6bf1871_1.goals ≠ [] ∧
      (∀ g ∈ check_b321c6bf1871_1.goals, e.supported g = true) ∧
      (∀ s, check_b321c6bf1871_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b321c6bf1871_1.background = some s → e.identified s = true) :=
  linked_iff check_b321c6bf1871_1 e
set_option maxRecDepth 4096 in
example : tests check_b321c6bf1871_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第一条（节选）　为了加强电动自行车管理，引导文明出行，维护道路交通秩序，预防和减少交通事故、火灾事故，保护公民人身和财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5929cc01053f_1 : Rule :=
  ⟨["加强电动自行车管理，引导文明出行，维护道路交通秩序，预防和减少交通事故、火灾事故，保护公民人身和财产安全"], some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_5929cc01053f_1 (e : Review) :
    linked check_5929cc01053f_1 e = true ↔ e.sameVersion = true ∧ check_5929cc01053f_1.goals ≠ [] ∧
      (∀ g ∈ check_5929cc01053f_1.goals, e.supported g = true) ∧
      (∀ s, check_5929cc01053f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5929cc01053f_1.background = some s → e.identified s = true) :=
  linked_iff check_5929cc01053f_1 e
set_option maxRecDepth 4096 in
example : tests check_5929cc01053f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第一条（节选）　为了加强租赁房屋治安管理，保障公共安全和公民人身财产安全，根据《中华人民共和国治安管理处罚法》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4158a3f5597b_1 : Rule :=
  ⟨["加强租赁房屋治安管理，保障公共安全和公民人身财产安全"], some "根据《中华人民共和国治安管理处罚法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_4158a3f5597b_1 (e : Review) :
    linked check_4158a3f5597b_1 e = true ↔ e.sameVersion = true ∧ check_4158a3f5597b_1.goals ≠ [] ∧
      (∀ g ∈ check_4158a3f5597b_1.goals, e.supported g = true) ∧
      (∀ s, check_4158a3f5597b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4158a3f5597b_1.background = some s → e.identified s = true) :=
  linked_iff check_4158a3f5597b_1 e
set_option maxRecDepth 4096 in
example : tests check_4158a3f5597b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第一条（节选）　为预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动，保护人民生命财产安全，维护国家安全、公共安全、环境安全和社会秩序，根据《中华人民共和国突发事件应对法》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1479882e7e1d_1 : Rule :=
  ⟨["预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，规范突发事件应对活动，保护人民生命财产安全，维护国家安全、公共安全、环境安全和社会秩序"], some "根据《中华人民共和国突发事件应对法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_1479882e7e1d_1 (e : Review) :
    linked check_1479882e7e1d_1 e = true ↔ e.sameVersion = true ∧ check_1479882e7e1d_1.goals ≠ [] ∧
      (∀ g ∈ check_1479882e7e1d_1.goals, e.supported g = true) ∧
      (∀ s, check_1479882e7e1d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1479882e7e1d_1.background = some s → e.identified s = true) :=
  linked_iff check_1479882e7e1d_1 e
set_option maxRecDepth 4096 in
example : tests check_1479882e7e1d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第一条（节选）　为加强司法机关和行政执法机关的内部制约和外部监督，保证严肃执法，秉公办案，维护国家和集体利益，保护公民、法人和其他组织的合法权益，依法打击犯罪，维护社会主义市场经济秩序和社会稳定，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_cf68aa3299a4_1 : Rule :=
  ⟨["加强司法机关和行政执法机关的内部制约和外部监督，保证严肃执法，秉公办案，维护国家和集体利益，保护公民、法人和其他组织的合法权益，依法打击犯罪，维护社会主义市场经济秩序和社会稳定"], some "根据宪法和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_cf68aa3299a4_1 (e : Review) :
    linked check_cf68aa3299a4_1 e = true ↔ e.sameVersion = true ∧ check_cf68aa3299a4_1.goals ≠ [] ∧
      (∀ g ∈ check_cf68aa3299a4_1.goals, e.supported g = true) ∧
      (∀ s, check_cf68aa3299a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf68aa3299a4_1.background = some s → e.identified s = true) :=
  linked_iff check_cf68aa3299a4_1 e
set_option maxRecDepth 4096 in
example : tests check_cf68aa3299a4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b7359f663cf3_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b7359f663cf3_1 (e : Review) :
    linked check_b7359f663cf3_1 e = true ↔ e.sameVersion = true ∧ check_b7359f663cf3_1.goals ≠ [] ∧
      (∀ g ∈ check_b7359f663cf3_1.goals, e.supported g = true) ∧
      (∀ s, check_b7359f663cf3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b7359f663cf3_1.background = some s → e.identified s = true) :=
  linked_iff check_b7359f663cf3_1 e
set_option maxRecDepth 4096 in
example : tests check_b7359f663cf3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
