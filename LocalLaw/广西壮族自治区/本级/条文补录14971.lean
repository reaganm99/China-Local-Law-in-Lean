import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障和监督警务辅助人员依法履行职责，维护警务辅助人员合法权益，发挥警务辅助人员在协助公安机关维护社会治安、制止和惩治违法犯罪活动、开展行政管理和服务人民群众等方面的作用，根据有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0725ff15442c_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障和监督警务辅助人员依法履行职责，维护警务辅助人员合法权益，发挥警务辅助人员在协助公安机关维护社会治安、制止和惩治违法犯罪活动、开展行政管理和服务人民群众等方面的作用"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_0725ff15442c_1 (e : Review) :
    linked check_0725ff15442c_1 e = true ↔ e.sameVersion = true ∧ check_0725ff15442c_1.goals ≠ [] ∧
      (∀ g ∈ check_0725ff15442c_1.goals, e.supported g = true) ∧
      (∀ s, check_0725ff15442c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0725ff15442c_1.background = some s → e.identified s = true) :=
  linked_iff check_0725ff15442c_1 e
set_option maxRecDepth 4096 in
example : tests check_0725ff15442c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第一条（节选）　为保障农业机械作业安全，预防和减少农业机械事故，保护人民群众生命财产安全，维护当事人合法权益，根据《中华人民共和国农业法》、《中华人民共和国道路交通安全法》、《中华人民共和国农业机械化促进法》和有关法律、法规的规定，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_db16ac8789e5_1 : Rule :=
  ⟨["保障农业机械作业安全，预防和减少农业机械事故，保护人民群众生命财产安全，维护当事人合法权益"], some "根据《中华人民共和国农业法》、《中华人民共和国道路交通安全法》、《中华人民共和国农业机械化促进法》和有关法律、法规的规定", some "结合本自治区实际"⟩
theorem rule_db16ac8789e5_1 (e : Review) :
    linked check_db16ac8789e5_1 e = true ↔ e.sameVersion = true ∧ check_db16ac8789e5_1.goals ≠ [] ∧
      (∀ g ∈ check_db16ac8789e5_1.goals, e.supported g = true) ∧
      (∀ s, check_db16ac8789e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db16ac8789e5_1.background = some s → e.identified s = true) :=
  linked_iff check_db16ac8789e5_1 e
set_option maxRecDepth 4096 in
example : tests check_db16ac8789e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第一条（节选）　为了保护和合理利用农作物种质资源，规范品种选育、种子生产经营和管理行为，维护品种选育者和种子生产经营者、使用者的合法权益，提高种子质量，发展现代种业，推动种业振兴，保障粮食安全，促进农业发展，根据《中华人民共和国种子法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_d4664004c6ae_1 : Rule :=
  ⟨["保护和合理利用农作物种质资源，规范品种选育、种子生产经营和管理行为，维护品种选育者和种子生产经营者、使用者的合法权益，提高种子质量，发展现代种业，推动种业振兴，保障粮食安全，促进农业发展"], some "根据《中华人民共和国种子法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_d4664004c6ae_1 (e : Review) :
    linked check_d4664004c6ae_1 e = true ↔ e.sameVersion = true ∧ check_d4664004c6ae_1.goals ≠ [] ∧
      (∀ g ∈ check_d4664004c6ae_1.goals, e.supported g = true) ∧
      (∀ s, check_d4664004c6ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4664004c6ae_1.background = some s → e.identified s = true) :=
  linked_iff check_d4664004c6ae_1 e
set_option maxRecDepth 4096 in
example : tests check_d4664004c6ae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第一条（节选）　为保障土地法律、法规的实施，加强执法监督，及时制止和纠正土地违法行为，依法追究土地违法者的法律责任，根据《中华人民共和国土地管理法》和《中华人民共和国城市房地产管理法》等有关法律、法规，制定本条例。
首条整组目的和明示背景核对
-/
def check_0955e979829f_1 : Rule :=
  ⟨["保障土地法律、法规的实施，加强执法监督，及时制止和纠正土地违法行为，依法追究土地违法者的法律责任"], some "根据《中华人民共和国土地管理法》和《中华人民共和国城市房地产管理法》等有关法律、法规", none⟩
theorem rule_0955e979829f_1 (e : Review) :
    linked check_0955e979829f_1 e = true ↔ e.sameVersion = true ∧ check_0955e979829f_1.goals ≠ [] ∧
      (∀ g ∈ check_0955e979829f_1.goals, e.supported g = true) ∧
      (∀ s, check_0955e979829f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0955e979829f_1.background = some s → e.identified s = true) :=
  linked_iff check_0955e979829f_1 e
set_option maxRecDepth 4096 in
example : tests check_0955e979829f_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第一条（节选）　为规范城市管理综合执法，提高执法效率和水平，保护公民、法人或者其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_168518b7c9d2_1 : Rule :=
  ⟨["规范城市管理综合执法，提高执法效率和水平，保护公民、法人或者其他组织的合法权益"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_168518b7c9d2_1 (e : Review) :
    linked check_168518b7c9d2_1 e = true ↔ e.sameVersion = true ∧ check_168518b7c9d2_1.goals ≠ [] ∧
      (∀ g ∈ check_168518b7c9d2_1.goals, e.supported g = true) ∧
      (∀ s, check_168518b7c9d2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_168518b7c9d2_1.background = some s → e.identified s = true) :=
  linked_iff check_168518b7c9d2_1 e
set_option maxRecDepth 4096 in
example : tests check_168518b7c9d2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5a84430c13b4_1 : Rule :=
  ⟨["加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展"], some "根据《中华人民共和国安全生产法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_5a84430c13b4_1 (e : Review) :
    linked check_5a84430c13b4_1 e = true ↔ e.sameVersion = true ∧ check_5a84430c13b4_1.goals ≠ [] ∧
      (∀ g ∈ check_5a84430c13b4_1.goals, e.supported g = true) ∧
      (∀ s, check_5a84430c13b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5a84430c13b4_1.background = some s → e.identified s = true) :=
  linked_iff check_5a84430c13b4_1 e
set_option maxRecDepth 4096 in
example : tests check_5a84430c13b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128590004185e
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》，结合本自治区实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_02fabbaf05f7_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱灾害，改善生态环境，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》", some "结合本自治区实际"⟩
theorem rule_02fabbaf05f7_1 (e : Review) :
    linked check_02fabbaf05f7_1 e = true ↔ e.sameVersion = true ∧ check_02fabbaf05f7_1.goals ≠ [] ∧
      (∀ g ∈ check_02fabbaf05f7_1.goals, e.supported g = true) ∧
      (∀ s, check_02fabbaf05f7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_02fabbaf05f7_1.background = some s → e.identified s = true) :=
  linked_iff check_02fabbaf05f7_1 e
set_option maxRecDepth 4096 in
example : tests check_02fabbaf05f7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国消防法》，结合本自治区实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_c72ecc48ed37_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国消防法》"], none, some "结合本自治区实际"⟩
theorem rule_c72ecc48ed37_1 (e : Review) :
    linked check_c72ecc48ed37_1 e = true ↔ e.sameVersion = true ∧ check_c72ecc48ed37_1.goals ≠ [] ∧
      (∀ g ∈ check_c72ecc48ed37_1.goals, e.supported g = true) ∧
      (∀ s, check_c72ecc48ed37_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c72ecc48ed37_1.background = some s → e.identified s = true) :=
  linked_iff check_c72ecc48ed37_1 e
set_option maxRecDepth 4096 in
example : tests check_c72ecc48ed37_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第一条（节选）　为了预防和减轻干旱灾害及其造成的损失，保障生活用水，协调生产、生态用水，促进经济社会持续健康发展，根据《中华人民共和国水法》《中华人民共和国抗旱条例》等法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3c0ff846b905_1 : Rule :=
  ⟨["预防和减轻干旱灾害及其造成的损失，保障生活用水，协调生产、生态用水，促进经济社会持续健康发展"], some "根据《中华人民共和国水法》《中华人民共和国抗旱条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_3c0ff846b905_1 (e : Review) :
    linked check_3c0ff846b905_1 e = true ↔ e.sameVersion = true ∧ check_3c0ff846b905_1.goals ≠ [] ∧
      (∀ g ∈ check_3c0ff846b905_1.goals, e.supported g = true) ∧
      (∀ s, check_3c0ff846b905_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3c0ff846b905_1.background = some s → e.identified s = true) :=
  linked_iff check_3c0ff846b905_1 e
set_option maxRecDepth 4096 in
example : tests check_3c0ff846b905_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第一条（节选）　为了加强无线电管理，有效利用无线电频谱资源，维护空中电波秩序，保证无线电业务的正常进行，促进经济社会发展，根据《中华人民共和国无线电管理条例》和有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1b91ffc9bf2c_1 : Rule :=
  ⟨["加强无线电管理，有效利用无线电频谱资源，维护空中电波秩序，保证无线电业务的正常进行，促进经济社会发展"], some "根据《中华人民共和国无线电管理条例》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_1b91ffc9bf2c_1 (e : Review) :
    linked check_1b91ffc9bf2c_1 e = true ↔ e.sameVersion = true ∧ check_1b91ffc9bf2c_1.goals ≠ [] ∧
      (∀ g ∈ check_1b91ffc9bf2c_1.goals, e.supported g = true) ∧
      (∀ s, check_1b91ffc9bf2c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1b91ffc9bf2c_1.background = some s → e.identified s = true) :=
  linked_iff check_1b91ffc9bf2c_1 e
set_option maxRecDepth 4096 in
example : tests check_1b91ffc9bf2c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育、种苗生产经营和管理行为，维护林木种苗生产经营者、使用者的合法权益，推动林木种苗产业化，促进林业可持续发展，保障生态安全，根据《中华人民共和国种子法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a1748d8fa2ae_1 : Rule :=
  ⟨["保护和合理利用林木种质资源，规范林木品种选育、种苗生产经营和管理行为，维护林木种苗生产经营者、使用者的合法权益，推动林木种苗产业化，促进林业可持续发展，保障生态安全"], some "根据《中华人民共和国种子法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_a1748d8fa2ae_1 (e : Review) :
    linked check_a1748d8fa2ae_1 e = true ↔ e.sameVersion = true ∧ check_a1748d8fa2ae_1.goals ≠ [] ∧
      (∀ g ∈ check_a1748d8fa2ae_1.goals, e.supported g = true) ∧
      (∀ s, check_a1748d8fa2ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1748d8fa2ae_1.background = some s → e.identified s = true) :=
  linked_iff check_a1748d8fa2ae_1 e
set_option maxRecDepth 4096 in
example : tests check_a1748d8fa2ae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，建设生态文明，根据《中华人民共和国森林法》、《森林防火条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5b45c14116b7_1 : Rule :=
  ⟨["有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，维护生态安全，建设生态文明"], some "根据《中华人民共和国森林法》、《森林防火条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_5b45c14116b7_1 (e : Review) :
    linked check_5b45c14116b7_1 e = true ↔ e.sameVersion = true ∧ check_5b45c14116b7_1.goals ≠ [] ∧
      (∀ g ∈ check_5b45c14116b7_1.goals, e.supported g = true) ∧
      (∀ s, check_5b45c14116b7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5b45c14116b7_1.background = some s → e.identified s = true) :=
  linked_iff check_5b45c14116b7_1 e
set_option maxRecDepth 4096 in
example : tests check_5b45c14116b7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第一条（节选）　为了发展气象事业，规范气象活动，准确、及时地发布气象预报，防御和减轻气象灾害，合理开发利用和保护气候资源，为广西经济建设、社会发展和人民生活提供气象服务，根据《中华人民共和国气象法》和有关法律、法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9444dac13ef7_1 : Rule :=
  ⟨["发展气象事业，规范气象活动，准确、及时地发布气象预报，防御和减轻气象灾害，合理开发利用和保护气候资源，为广西经济建设、社会发展和人民生活提供气象服务"], some "根据《中华人民共和国气象法》和有关法律、法规", some "结合本自治区实际"⟩
theorem rule_9444dac13ef7_1 (e : Review) :
    linked check_9444dac13ef7_1 e = true ↔ e.sameVersion = true ∧ check_9444dac13ef7_1.goals ≠ [] ∧
      (∀ g ∈ check_9444dac13ef7_1.goals, e.supported g = true) ∧
      (∀ s, check_9444dac13ef7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9444dac13ef7_1.background = some s → e.identified s = true) :=
  linked_iff check_9444dac13ef7_1 e
set_option maxRecDepth 4096 in
example : tests check_9444dac13ef7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进社会经济发展，根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9f0c7729a1d4_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进社会经济发展"], some "根据《中华人民共和国气象法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_9f0c7729a1d4_1 (e : Review) :
    linked check_9f0c7729a1d4_1 e = true ↔ e.sameVersion = true ∧ check_9f0c7729a1d4_1.goals ≠ [] ∧
      (∀ g ∈ check_9f0c7729a1d4_1.goals, e.supported g = true) ∧
      (∀ s, check_9f0c7729a1d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9f0c7729a1d4_1.background = some s → e.identified s = true) :=
  linked_iff check_9f0c7729a1d4_1 e
set_option maxRecDepth 4096 in
example : tests check_9f0c7729a1d4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，规范燃气经营服务和使用，防止和减少燃气安全事故，保障公民生命财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，根据《中华人民共和国安全生产法》和国务院《城镇燃气管理条例》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b298f7706940_1 : Rule :=
  ⟨["加强燃气管理，保障燃气供应，规范燃气经营服务和使用，防止和减少燃气安全事故，保障公民生命财产安全和公共安全，维护燃气用户和燃气经营者的合法权益"], some "根据《中华人民共和国安全生产法》和国务院《城镇燃气管理条例》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_b298f7706940_1 (e : Review) :
    linked check_b298f7706940_1 e = true ↔ e.sameVersion = true ∧ check_b298f7706940_1.goals ≠ [] ∧
      (∀ g ∈ check_b298f7706940_1.goals, e.supported g = true) ∧
      (∀ s, check_b298f7706940_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b298f7706940_1.background = some s → e.identified s = true) :=
  linked_iff check_b298f7706940_1 e
set_option maxRecDepth 4096 in
example : tests check_b298f7706940_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第一条（节选）　为了加强特种行业的治安管理，维护社会治安秩序，促进特种行业的健康发展，保障公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a57812cb04a6_1 : Rule :=
  ⟨["加强特种行业的治安管理，维护社会治安秩序，促进特种行业的健康发展，保障公民、法人和其他组织的合法权益"], some "根据有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_a57812cb04a6_1 (e : Review) :
    linked check_a57812cb04a6_1 e = true ↔ e.sameVersion = true ∧ check_a57812cb04a6_1.goals ≠ [] ∧
      (∀ g ∈ check_a57812cb04a6_1.goals, e.supported g = true) ∧
      (∀ s, check_a57812cb04a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a57812cb04a6_1.background = some s → e.identified s = true) :=
  linked_iff check_a57812cb04a6_1 e
set_option maxRecDepth 4096 in
example : tests check_a57812cb04a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第一条（节选）　为了加强电梯安全工作，减少电梯故障和预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_aa9480b84d91_1 : Rule :=
  ⟨["加强电梯安全工作，减少电梯故障和预防电梯事故，保障人身和财产安全"], some "根据《中华人民共和国特种设备安全法》和其他有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_aa9480b84d91_1 (e : Review) :
    linked check_aa9480b84d91_1 e = true ↔ e.sameVersion = true ∧ check_aa9480b84d91_1.goals ≠ [] ∧
      (∀ g ∈ check_aa9480b84d91_1.goals, e.supported g = true) ∧
      (∀ s, check_aa9480b84d91_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aa9480b84d91_1.background = some s → e.identified s = true) :=
  linked_iff check_aa9480b84d91_1 e
set_option maxRecDepth 4096 in
example : tests check_aa9480b84d91_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第一条（节选）　为了加强社会治安综合治理，维护社会治安秩序和社会稳定，促进社会和谐，根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》和有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_64d571494e35_1 : Rule :=
  ⟨["加强社会治安综合治理，维护社会治安秩序和社会稳定，促进社会和谐"], some "根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》和有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_64d571494e35_1 (e : Review) :
    linked check_64d571494e35_1 e = true ↔ e.sameVersion = true ∧ check_64d571494e35_1.goals ≠ [] ∧
      (∀ g ∈ check_64d571494e35_1.goals, e.supported g = true) ∧
      (∀ s, check_64d571494e35_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_64d571494e35_1.background = some s → e.identified s = true) :=
  linked_iff check_64d571494e35_1 e
set_option maxRecDepth 4096 in
example : tests check_64d571494e35_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第一条（节选）　为了加强边防治安管理，维护边境地区、沿海地区安全和稳定，促进对外开放和经济社会发展，根据《中华人民共和国治安管理处罚法》《中华人民共和国出境入境管理法》等有关法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a3235f4120e7_1 : Rule :=
  ⟨["加强边防治安管理，维护边境地区、沿海地区安全和稳定，促进对外开放和经济社会发展"], some "根据《中华人民共和国治安管理处罚法》《中华人民共和国出境入境管理法》等有关法律、行政法规", some "结合本自治区实际"⟩
theorem rule_a3235f4120e7_1 (e : Review) :
    linked check_a3235f4120e7_1 e = true ↔ e.sameVersion = true ∧ check_a3235f4120e7_1.goals ≠ [] ∧
      (∀ g ∈ check_a3235f4120e7_1.goals, e.supported g = true) ∧
      (∀ s, check_a3235f4120e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3235f4120e7_1.background = some s → e.identified s = true) :=
  linked_iff check_a3235f4120e7_1 e
set_option maxRecDepth 4096 in
example : tests check_a3235f4120e7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少道路交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高通行效率，根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2ae4e0e4396f_1 : Rule :=
  ⟨["维护道路交通秩序，预防和减少道路交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，提高通行效率"], some "根据《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_2ae4e0e4396f_1 (e : Review) :
    linked check_2ae4e0e4396f_1 e = true ↔ e.sameVersion = true ∧ check_2ae4e0e4396f_1.goals ≠ [] ∧
      (∀ g ∈ check_2ae4e0e4396f_1.goals, e.supported g = true) ∧
      (∀ s, check_2ae4e0e4396f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ae4e0e4396f_1.background = some s → e.identified s = true) :=
  linked_iff check_2ae4e0e4396f_1 e
set_option maxRecDepth 4096 in
example : tests check_2ae4e0e4396f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第一条（节选）　为了加强铁路安全管理，保障铁路安全和畅通，预防安全事故发生，保护人民群众的人身和财产安全，根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2defe9659d0d_1 : Rule :=
  ⟨["加强铁路安全管理，保障铁路安全和畅通，预防安全事故发生，保护人民群众的人身和财产安全"], some "根据《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_2defe9659d0d_1 (e : Review) :
    linked check_2defe9659d0d_1 e = true ↔ e.sameVersion = true ∧ check_2defe9659d0d_1.goals ≠ [] ∧
      (∀ g ∈ check_2defe9659d0d_1.goals, e.supported g = true) ∧
      (∀ s, check_2defe9659d0d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2defe9659d0d_1.background = some s → e.identified s = true) :=
  linked_iff check_2defe9659d0d_1 e
set_option maxRecDepth 4096 in
example : tests check_2defe9659d0d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第一条（节选）　为了预防中小学生溺水事故发生，保障中小学生生命安全，结合本自治区实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_2ede376892dc_1 : Rule :=
  ⟨["预防中小学生溺水事故发生，保障中小学生生命安全"], none, some "结合本自治区实际"⟩
theorem rule_2ede376892dc_1 (e : Review) :
    linked check_2ede376892dc_1 e = true ↔ e.sameVersion = true ∧ check_2ede376892dc_1.goals ≠ [] ∧
      (∀ g ∈ check_2ede376892dc_1.goals, e.supported g = true) ∧
      (∀ s, check_2ede376892dc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ede376892dc_1.background = some s → e.identified s = true) :=
  linked_iff check_2ede376892dc_1 e
set_option maxRecDepth 4096 in
example : tests check_2ede376892dc_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》《中华人民共和国未成年人保护法》等法律、行政法规，结合本自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7fb4ee274020_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》《中华人民共和国未成年人保护法》等法律、行政法规", some "结合本自治区实际"⟩
theorem rule_7fb4ee274020_1 (e : Review) :
    linked check_7fb4ee274020_1 e = true ↔ e.sameVersion = true ∧ check_7fb4ee274020_1.goals ≠ [] ∧
      (∀ g ∈ check_7fb4ee274020_1.goals, e.supported g = true) ∧
      (∀ s, check_7fb4ee274020_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7fb4ee274020_1.background = some s → e.identified s = true) :=
  linked_iff check_7fb4ee274020_1 e
set_option maxRecDepth 4096 in
example : tests check_7fb4ee274020_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
