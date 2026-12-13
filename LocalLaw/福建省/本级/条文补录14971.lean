import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第一条（节选）　为了加强对人工影响天气工作的管理，科学开发利用空中云水资源，防御和减轻气象灾害，促进生态文明建设，保障经济社会高质量发展，根据《中华人民共和国气象法》《人工影响天气管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a6343aa00a7a_1 : Rule :=
  ⟨["加强对人工影响天气工作的管理，科学开发利用空中云水资源，防御和减轻气象灾害，促进生态文明建设，保障经济社会高质量发展"], some "根据《中华人民共和国气象法》《人工影响天气管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_a6343aa00a7a_1 (e : Review) :
    linked check_a6343aa00a7a_1 e = true ↔ e.sameVersion = true ∧ check_a6343aa00a7a_1.goals ≠ [] ∧
      (∀ g ∈ check_a6343aa00a7a_1.goals, e.supported g = true) ∧
      (∀ s, check_a6343aa00a7a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6343aa00a7a_1.background = some s → e.identified s = true) :=
  linked_iff check_a6343aa00a7a_1 e
set_option maxRecDepth 4096 in
example : tests check_a6343aa00a7a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第一条（节选）　为了健全福建省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》以及有关法律的规定，总结常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_4a0f2003a56d_1 : Rule :=
  ⟨["健全福建省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》以及有关法律的规定，总结常务委员会工作的实践经验", none⟩
theorem rule_4a0f2003a56d_1 (e : Review) :
    linked check_4a0f2003a56d_1 e = true ↔ e.sameVersion = true ∧ check_4a0f2003a56d_1.goals ≠ [] ∧
      (∀ g ∈ check_4a0f2003a56d_1.goals, e.supported g = true) ∧
      (∀ s, check_4a0f2003a56d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a0f2003a56d_1.background = some s → e.identified s = true) :=
  linked_iff check_4a0f2003a56d_1 e
set_option maxRecDepth 4096 in
example : tests check_4a0f2003a56d_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国工会法》，根据本省实际情况，制定本办法。
首条整组目的和明示背景核对
-/
def check_e6a3cf3b0c02_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》"], none, some "根据本省实际情况"⟩
theorem rule_e6a3cf3b0c02_1 (e : Review) :
    linked check_e6a3cf3b0c02_1 e = true ↔ e.sameVersion = true ∧ check_e6a3cf3b0c02_1.goals ≠ [] ∧
      (∀ g ∈ check_e6a3cf3b0c02_1.goals, e.supported g = true) ∧
      (∀ s, check_e6a3cf3b0c02_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6a3cf3b0c02_1.background = some s → e.identified s = true) :=
  linked_iff check_e6a3cf3b0c02_1 e
set_option maxRecDepth 4096 in
example : tests check_e6a3cf3b0c02_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第一条（节选）　为了加强和规范气象工作，防御和减轻气象灾害，保障人民生命财产安全，合理开发利用和保护气候资源，促进经济和社会发展，根据《中华人民共和国气象法》等法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3ff2f7382de5_1 : Rule :=
  ⟨["加强和规范气象工作，防御和减轻气象灾害，保障人民生命财产安全，合理开发利用和保护气候资源，促进经济和社会发展"], some "根据《中华人民共和国气象法》等法律、法规", some "结合本省实际"⟩
theorem rule_3ff2f7382de5_1 (e : Review) :
    linked check_3ff2f7382de5_1 e = true ↔ e.sameVersion = true ∧ check_3ff2f7382de5_1.goals ≠ [] ∧
      (∀ g ∈ check_3ff2f7382de5_1.goals, e.supported g = true) ∧
      (∀ s, check_3ff2f7382de5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3ff2f7382de5_1.background = some s → e.identified s = true) :=
  linked_iff check_3ff2f7382de5_1 e
set_option maxRecDepth 4096 in
example : tests check_3ff2f7382de5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，建设生态文明，促进经济社会可持续发展，根据《中华人民共和国水土保持法》等法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2b2492101078_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，建设生态文明，促进经济社会可持续发展"], some "根据《中华人民共和国水土保持法》等法律、法规", some "结合本省实际"⟩
theorem rule_2b2492101078_1 (e : Review) :
    linked check_2b2492101078_1 e = true ↔ e.sameVersion = true ∧ check_2b2492101078_1.goals ≠ [] ∧
      (∀ g ∈ check_2b2492101078_1.goals, e.supported g = true) ∧
      (∀ s, check_2b2492101078_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b2492101078_1.background = some s → e.identified s = true) :=
  linked_iff check_2b2492101078_1 e
set_option maxRecDepth 4096 in
example : tests check_2b2492101078_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第一条（节选）　为了统筹发展与安全，支持和保障海洋产业，维护海岸治安秩序和防范安全风险，保障公民、法人和其他组织的合法权益，促进本省海洋经济高质量发展，根据国家有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2a297d8fe7c6_1 : Rule :=
  ⟨["统筹发展与安全，支持和保障海洋产业，维护海岸治安秩序和防范安全风险，保障公民、法人和其他组织的合法权益，促进本省海洋经济高质量发展"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_2a297d8fe7c6_1 (e : Review) :
    linked check_2a297d8fe7c6_1 e = true ↔ e.sameVersion = true ∧ check_2a297d8fe7c6_1.goals ≠ [] ∧
      (∀ g ∈ check_2a297d8fe7c6_1.goals, e.supported g = true) ∧
      (∀ s, check_2a297d8fe7c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2a297d8fe7c6_1.background = some s → e.identified s = true) :=
  linked_iff check_2a297d8fe7c6_1 e
set_option maxRecDepth 4096 in
example : tests check_2a297d8fe7c6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第一条（节选）　为加强特种行业、公共场所治安管理，维护社会治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，根据国家有关法律、法规，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_c4cdc9040c4a_1 : Rule :=
  ⟨["加强特种行业、公共场所治安管理，维护社会治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_c4cdc9040c4a_1 (e : Review) :
    linked check_c4cdc9040c4a_1 e = true ↔ e.sameVersion = true ∧ check_c4cdc9040c4a_1.goals ≠ [] ∧
      (∀ g ∈ check_c4cdc9040c4a_1.goals, e.supported g = true) ∧
      (∀ s, check_c4cdc9040c4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c4cdc9040c4a_1.background = some s → e.identified s = true) :=
  linked_iff check_c4cdc9040c4a_1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第一条（节选）　为贯彻新发展理念，深入实施生态省战略，保护和改善生态环境，防治污染和其他公害，保障公众健康，推进实现碳达峰、碳中和，加强生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和其他有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_476cf185ee3b_1 : Rule :=
  ⟨["贯彻新发展理念，深入实施生态省战略，保护和改善生态环境，防治污染和其他公害，保障公众健康，推进实现碳达峰、碳中和，加强生态文明建设，促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_476cf185ee3b_1 (e : Review) :
    linked check_476cf185ee3b_1 e = true ↔ e.sameVersion = true ∧ check_476cf185ee3b_1.goals ≠ [] ∧
      (∀ g ∈ check_476cf185ee3b_1.goals, e.supported g = true) ∧
      (∀ s, check_476cf185ee3b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_476cf185ee3b_1.background = some s → e.identified s = true) :=
  linked_iff check_476cf185ee3b_1 e
set_option maxRecDepth 4096 in
example : tests check_476cf185ee3b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第一条（节选）　为明确行政监察机关与检察机关、审判机关、公安机关及其他行政执法机关的案件移送关系，提高执法机关查处案件工作的整体效能，根据《中华人民共和国行政监察法》等有关法律法规规定，结合我省实际情况，制定本规定。
首条整组目的和明示背景核对
-/
def check_8651ef4bffe6_1 : Rule :=
  ⟨["明确行政监察机关与检察机关、审判机关、公安机关及其他行政执法机关的案件移送关系，提高执法机关查处案件工作的整体效能"], some "根据《中华人民共和国行政监察法》等有关法律法规规定", some "结合我省实际情况"⟩
theorem rule_8651ef4bffe6_1 (e : Review) :
    linked check_8651ef4bffe6_1 e = true ↔ e.sameVersion = true ∧ check_8651ef4bffe6_1.goals ≠ [] ∧
      (∀ g ∈ check_8651ef4bffe6_1.goals, e.supported g = true) ∧
      (∀ s, check_8651ef4bffe6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8651ef4bffe6_1.background = some s → e.identified s = true) :=
  linked_iff check_8651ef4bffe6_1 e
set_option maxRecDepth 4096 in
example : tests check_8651ef4bffe6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第一条（节选）　为了有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9e5c80193a1b_1 : Rule :=
  ⟨["有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_9e5c80193a1b_1 (e : Review) :
    linked check_9e5c80193a1b_1 e = true ↔ e.sameVersion = true ∧ check_9e5c80193a1b_1.goals ≠ [] ∧
      (∀ g ∈ check_9e5c80193a1b_1.goals, e.supported g = true) ∧
      (∀ s, check_9e5c80193a1b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9e5c80193a1b_1.background = some s → e.identified s = true) :=
  linked_iff check_9e5c80193a1b_1 e
set_option maxRecDepth 4096 in
example : tests check_9e5c80193a1b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
