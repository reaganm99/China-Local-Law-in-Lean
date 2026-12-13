import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治省，建设法治安徽，根据《中华人民共和国立法法》和有关法律，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f6f074ff7291_1 : Rule :=
  ⟨["规范地方立法活动，提高地方立法质量，发挥立法的引领和推动作用，全面推进依法治省，建设法治安徽"], some "根据《中华人民共和国立法法》和有关法律", some "结合本省实际"⟩
theorem rule_f6f074ff7291_1 (e : Review) :
    linked check_f6f074ff7291_1 e = true ↔ e.sameVersion = true ∧ check_f6f074ff7291_1.goals ≠ [] ∧
      (∀ g ∈ check_f6f074ff7291_1.goals, e.supported g = true) ∧
      (∀ s, check_f6f074ff7291_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f6f074ff7291_1.background = some s → e.identified s = true) :=
  linked_iff check_f6f074ff7291_1 e
set_option maxRecDepth 4096 in
example : tests check_f6f074ff7291_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第一条（节选）　为了促进大别山等革命老区（以下简称革命老区）振兴发展，弘扬革命老区精神，传承红色基因，把革命老区建设得更好，让革命老区人民过上更好生活，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_29a923e2d56e_1 : Rule :=
  ⟨["促进大别山等革命老区（以下简称革命老区）振兴发展，弘扬革命老区精神，传承红色基因，把革命老区建设得更好，让革命老区人民过上更好生活"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_29a923e2d56e_1 (e : Review) :
    linked check_29a923e2d56e_1 e = true ↔ e.sameVersion = true ∧ check_29a923e2d56e_1.goals ≠ [] ∧
      (∀ g ∈ check_29a923e2d56e_1.goals, e.supported g = true) ∧
      (∀ s, check_29a923e2d56e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_29a923e2d56e_1.background = some s → e.identified s = true) :=
  linked_iff check_29a923e2d56e_1 e
set_option maxRecDepth 4096 in
example : tests check_29a923e2d56e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障和监督警务辅助人员依法履行职责，维护警务辅助人员合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ef64308d471f_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障和监督警务辅助人员依法履行职责，维护警务辅助人员合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ef64308d471f_1 (e : Review) :
    linked check_ef64308d471f_1 e = true ↔ e.sameVersion = true ∧ check_ef64308d471f_1.goals ≠ [] ∧
      (∀ g ∈ check_ef64308d471f_1.goals, e.supported g = true) ∧
      (∀ s, check_ef64308d471f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ef64308d471f_1.background = some s → e.identified s = true) :=
  linked_iff check_ef64308d471f_1 e
set_option maxRecDepth 4096 in
example : tests check_ef64308d471f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第一条（节选）　为了减轻干旱灾害，维护城乡居民生活、生产用水秩序，保障经济发展和社会稳定，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_38276d6bed22_1 : Rule :=
  ⟨["减轻干旱灾害，维护城乡居民生活、生产用水秩序，保障经济发展和社会稳定"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_38276d6bed22_1 (e : Review) :
    linked check_38276d6bed22_1 e = true ↔ e.sameVersion = true ∧ check_38276d6bed22_1.goals ≠ [] ∧
      (∀ g ∈ check_38276d6bed22_1.goals, e.supported g = true) ∧
      (∀ s, check_38276d6bed22_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_38276d6bed22_1.background = some s → e.identified s = true) :=
  linked_iff check_38276d6bed22_1 e
set_option maxRecDepth 4096 in
example : tests check_38276d6bed22_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第一条（节选）　为了创新社会管理，提升公共服务能力，保障和改善民生，推动建立长三角区域社会保障卡居民服务一卡通，推进长三角区域高质量一体化发展，根据《长江三角洲区域一体化发展规划纲要》、相关法律和行政法规的规定，以及国家有关工作部署，经上海市、江苏省、浙江省、安徽省人民代表大会常务委员会共同研究，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_8762c8b02065_1 : Rule :=
  ⟨["创新社会管理，提升公共服务能力，保障和改善民生，推动建立长三角区域社会保障卡居民服务一卡通，推进长三角区域高质量一体化发展"], some "根据《长江三角洲区域一体化发展规划纲要》、相关法律和行政法规的规定，以及国家有关工作部署，经上海市、江苏省、浙江省、安徽省人民代表大会常务委员会共同研究", some "结合本省实际"⟩
theorem rule_8762c8b02065_1 (e : Review) :
    linked check_8762c8b02065_1 e = true ↔ e.sameVersion = true ∧ check_8762c8b02065_1.goals ≠ [] ∧
      (∀ g ∈ check_8762c8b02065_1.goals, e.supported g = true) ∧
      (∀ s, check_8762c8b02065_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8762c8b02065_1.background = some s → e.identified s = true) :=
  linked_iff check_8762c8b02065_1 e
set_option maxRecDepth 4096 in
example : tests check_8762c8b02065_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第一条（节选）　为了防御和减轻气象灾害，保障国家和人民生命财产安全，促进经济和社会发展，根据《中华人民共和国气象法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bbd810c42320_1 : Rule :=
  ⟨["防御和减轻气象灾害，保障国家和人民生命财产安全，促进经济和社会发展"], some "根据《中华人民共和国气象法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_bbd810c42320_1 (e : Review) :
    linked check_bbd810c42320_1 e = true ↔ e.sameVersion = true ∧ check_bbd810c42320_1.goals ≠ [] ∧
      (∀ g ∈ check_bbd810c42320_1.goals, e.supported g = true) ∧
      (∀ s, check_bbd810c42320_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bbd810c42320_1.background = some s → e.identified s = true) :=
  linked_iff check_bbd810c42320_1 e
set_option maxRecDepth 4096 in
example : tests check_bbd810c42320_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第一条（节选）　为了加强气象工作，准确、及时制作与发布天气预报，预防和减轻气象灾害，保障人民生命财产安全，合理开发利用和保护气候资源，实施可持续发展战略，促进经济建设和社会发展，根据《中华人民共和国气象法》，结合我省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_76b96af48ee4_1 : Rule :=
  ⟨["加强气象工作，准确、及时制作与发布天气预报，预防和减轻气象灾害，保障人民生命财产安全，合理开发利用和保护气候资源，实施可持续发展战略，促进经济建设和社会发展"], some "根据《中华人民共和国气象法》", some "结合我省实际"⟩
theorem rule_76b96af48ee4_1 (e : Review) :
    linked check_76b96af48ee4_1 e = true ↔ e.sameVersion = true ∧ check_76b96af48ee4_1.goals ≠ [] ∧
      (∀ g ∈ check_76b96af48ee4_1.goals, e.supported g = true) ∧
      (∀ s, check_76b96af48ee4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76b96af48ee4_1.background = some s → e.identified s = true) :=
  linked_iff check_76b96af48ee4_1 e
set_option maxRecDepth 4096 in
example : tests check_76b96af48ee4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第一条（节选）　为了贯彻实施依法治国基本方略，加快法治安徽建设，加强法治宣传教育，增强全民尊法学法守法用法的意识和能力，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2c3c4f340eb3_1 : Rule :=
  ⟨["贯彻实施依法治国基本方略，加快法治安徽建设，加强法治宣传教育，增强全民尊法学法守法用法的意识和能力"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_2c3c4f340eb3_1 (e : Review) :
    linked check_2c3c4f340eb3_1 e = true ↔ e.sameVersion = true ∧ check_2c3c4f340eb3_1.goals ≠ [] ∧
      (∀ g ∈ check_2c3c4f340eb3_1.goals, e.supported g = true) ∧
      (∀ s, check_2c3c4f340eb3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2c3c4f340eb3_1.background = some s → e.identified s = true) :=
  linked_iff check_2c3c4f340eb3_1 e
set_option maxRecDepth 4096 in
example : tests check_2c3c4f340eb3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第一条（节选）　为了加强爱国卫生工作，提高人民健康水平，推进健康安徽建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e5f7a5454c9e_1 : Rule :=
  ⟨["加强爱国卫生工作，提高人民健康水平，推进健康安徽建设"], some "根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e5f7a5454c9e_1 (e : Review) :
    linked check_e5f7a5454c9e_1 e = true ↔ e.sameVersion = true ∧ check_e5f7a5454c9e_1.goals ≠ [] ∧
      (∀ g ∈ check_e5f7a5454c9e_1.goals, e.supported g = true) ∧
      (∀ s, check_e5f7a5454c9e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e5f7a5454c9e_1.background = some s → e.identified s = true) :=
  linked_iff check_e5f7a5454c9e_1 e
set_option maxRecDepth 4096 in
example : tests check_e5f7a5454c9e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第一条（节选）　为了规范特种行业治安管理，促进特种行业健康发展，保障公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》和有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_87282fd196db_1 : Rule :=
  ⟨["规范特种行业治安管理，促进特种行业健康发展，保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_87282fd196db_1 (e : Review) :
    linked check_87282fd196db_1 e = true ↔ e.sameVersion = true ∧ check_87282fd196db_1.goals ≠ [] ∧
      (∀ g ∈ check_87282fd196db_1.goals, e.supported g = true) ∧
      (∀ s, check_87282fd196db_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_87282fd196db_1.background = some s → e.identified s = true) :=
  linked_iff check_87282fd196db_1 e
set_option maxRecDepth 4096 in
example : tests check_87282fd196db_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
