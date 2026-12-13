import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第一条（节选）　为了传承和弘扬中医药，发挥中医药在卫生与健康事业中的作用，保障和促进中医药事业发展，建设中医药强省，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6d8b49744c72_1 : Rule :=
  ⟨["传承和弘扬中医药，发挥中医药在卫生与健康事业中的作用，保障和促进中医药事业发展，建设中医药强省，保护人民健康"], some "根据《中华人民共和国中医药法》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_6d8b49744c72_1 (e : Review) :
    linked check_6d8b49744c72_1 e = true ↔ e.sameVersion = true ∧ check_6d8b49744c72_1.goals ≠ [] ∧
      (∀ g ∈ check_6d8b49744c72_1.goals, e.supported g = true) ∧
      (∀ s, check_6d8b49744c72_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6d8b49744c72_1.background = some s → e.identified s = true) :=
  linked_iff check_6d8b49744c72_1 e
set_option maxRecDepth 4096 in
example : tests check_6d8b49744c72_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第一条（节选）　为了加强候鸟保护，维护生物多样性和生态平衡，推进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国野生动物保护法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8654a3aeaf9c_1 : Rule :=
  ⟨["加强候鸟保护，维护生物多样性和生态平衡，推进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_8654a3aeaf9c_1 (e : Review) :
    linked check_8654a3aeaf9c_1 e = true ↔ e.sameVersion = true ∧ check_8654a3aeaf9c_1.goals ≠ [] ∧
      (∀ g ∈ check_8654a3aeaf9c_1.goals, e.supported g = true) ∧
      (∀ s, check_8654a3aeaf9c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8654a3aeaf9c_1.background = some s → e.identified s = true) :=
  linked_iff check_8654a3aeaf9c_1 e
set_option maxRecDepth 4096 in
example : tests check_8654a3aeaf9c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第一条（节选）　为了预防和依法处理学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》等法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_16bc05201aec_1 : Rule :=
  ⟨["预防和依法处理学生人身伤害事故，保护学生和学校的合法权益，维护正常的教育教学秩序"], some "根据《中华人民共和国教育法》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_16bc05201aec_1 (e : Review) :
    linked check_16bc05201aec_1 e = true ↔ e.sameVersion = true ∧ check_16bc05201aec_1.goals ≠ [] ∧
      (∀ g ∈ check_16bc05201aec_1.goals, e.supported g = true) ∧
      (∀ s, check_16bc05201aec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16bc05201aec_1.background = some s → e.identified s = true) :=
  linked_iff check_16bc05201aec_1 e
set_option maxRecDepth 4096 in
example : tests check_16bc05201aec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第一条（节选）　为规范征兵工作管理，确保兵员数量质量，加强国防建设，根据《中华人民共和国兵役法》《中华人民共和国国防法》和国务院《征兵工作条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b1f4b07838ae_1 : Rule :=
  ⟨["规范征兵工作管理，确保兵员数量质量，加强国防建设"], some "根据《中华人民共和国兵役法》《中华人民共和国国防法》和国务院《征兵工作条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b1f4b07838ae_1 (e : Review) :
    linked check_b1f4b07838ae_1 e = true ↔ e.sameVersion = true ∧ check_b1f4b07838ae_1.goals ≠ [] ∧
      (∀ g ∈ check_b1f4b07838ae_1.goals, e.supported g = true) ∧
      (∀ s, check_b1f4b07838ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b1f4b07838ae_1.background = some s → e.identified s = true) :=
  linked_iff check_b1f4b07838ae_1 e
set_option maxRecDepth 4096 in
example : tests check_b1f4b07838ae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第一条（节选）　为了规范植物保护行为，预防和控制农业有害生物危害，保障农业生产和农产品质量安全，保护生态环境，促进农业可持续发展，根据《中华人民共和国农业法》《中华人民共和国农业技术推广法》和其他有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_57b3eac4a48f_1 : Rule :=
  ⟨["规范植物保护行为，预防和控制农业有害生物危害，保障农业生产和农产品质量安全，保护生态环境，促进农业可持续发展"], some "根据《中华人民共和国农业法》《中华人民共和国农业技术推广法》和其他有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_57b3eac4a48f_1 (e : Review) :
    linked check_57b3eac4a48f_1 e = true ↔ e.sameVersion = true ∧ check_57b3eac4a48f_1.goals ≠ [] ∧
      (∀ g ∈ check_57b3eac4a48f_1.goals, e.supported g = true) ∧
      (∀ s, check_57b3eac4a48f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57b3eac4a48f_1.background = some s → e.identified s = true) :=
  linked_iff check_57b3eac4a48f_1 e
set_option maxRecDepth 4096 in
example : tests check_57b3eac4a48f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第一条（节选）　为了加强武夷山国家公园的保护，保持自然生态系统的原真性和完整性，维护生物多样性和生态安全，保护传承世界文化和自然遗产，促进人与自然和谐共生，根据有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_48e7f3ed55fa_1 : Rule :=
  ⟨["加强武夷山国家公园的保护，保持自然生态系统的原真性和完整性，维护生物多样性和生态安全，保护传承世界文化和自然遗产，促进人与自然和谐共生"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_48e7f3ed55fa_1 (e : Review) :
    linked check_48e7f3ed55fa_1 e = true ↔ e.sameVersion = true ∧ check_48e7f3ed55fa_1.goals ≠ [] ∧
      (∀ g ∈ check_48e7f3ed55fa_1.goals, e.supported g = true) ∧
      (∀ s, check_48e7f3ed55fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_48e7f3ed55fa_1.background = some s → e.identified s = true) :=
  linked_iff check_48e7f3ed55fa_1 e
set_option maxRecDepth 4096 in
example : tests check_48e7f3ed55fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第一条（节选）　为了加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_7233263cad29_1 : Rule :=
  ⟨["加强测绘管理，促进测绘事业发展，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_7233263cad29_1 (e : Review) :
    linked check_7233263cad29_1 e = true ↔ e.sameVersion = true ∧ check_7233263cad29_1.goals ≠ [] ∧
      (∀ g ∈ check_7233263cad29_1.goals, e.supported g = true) ∧
      (∀ s, check_7233263cad29_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7233263cad29_1.background = some s → e.identified s = true) :=
  linked_iff check_7233263cad29_1 e
set_option maxRecDepth 4096 in
example : tests check_7233263cad29_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_017f367cf7cb_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_017f367cf7cb_1 (e : Review) :
    linked check_017f367cf7cb_1 e = true ↔ e.sameVersion = true ∧ check_017f367cf7cb_1.goals ≠ [] ∧
      (∀ g ∈ check_017f367cf7cb_1.goals, e.supported g = true) ∧
      (∀ s, check_017f367cf7cb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_017f367cf7cb_1.background = some s → e.identified s = true) :=
  linked_iff check_017f367cf7cb_1 e
set_option maxRecDepth 4096 in
example : tests check_017f367cf7cb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第一条（节选）　为了加强爱国卫生工作，改善城乡人居环境，预防控制疾病，提高全民健康素养和健康水平，推进健康江西建设，根据有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_980be898e706_1 : Rule :=
  ⟨["加强爱国卫生工作，改善城乡人居环境，预防控制疾病，提高全民健康素养和健康水平，推进健康江西建设"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_980be898e706_1 (e : Review) :
    linked check_980be898e706_1 e = true ↔ e.sameVersion = true ∧ check_980be898e706_1.goals ≠ [] ∧
      (∀ g ∈ check_980be898e706_1.goals, e.supported g = true) ∧
      (∀ s, check_980be898e706_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_980be898e706_1.background = some s → e.identified s = true) :=
  linked_iff check_980be898e706_1 e
set_option maxRecDepth 4096 in
example : tests check_980be898e706_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第一条（节选）　为了规范电信市场秩序，加强电信设施建设和保护，提高电信服务质量，维护电信用户和电信业务经营者合法权益，保障电信网络与信息安全，根据《中华人民共和国网络安全法》《中华人民共和国电信条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e12f1ac97a7b_1 : Rule :=
  ⟨["规范电信市场秩序，加强电信设施建设和保护，提高电信服务质量，维护电信用户和电信业务经营者合法权益，保障电信网络与信息安全"], some "根据《中华人民共和国网络安全法》《中华人民共和国电信条例》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_e12f1ac97a7b_1 (e : Review) :
    linked check_e12f1ac97a7b_1 e = true ↔ e.sameVersion = true ∧ check_e12f1ac97a7b_1.goals ≠ [] ∧
      (∀ g ∈ check_e12f1ac97a7b_1.goals, e.supported g = true) ∧
      (∀ s, check_e12f1ac97a7b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e12f1ac97a7b_1.background = some s → e.identified s = true) :=
  linked_iff check_e12f1ac97a7b_1 e
set_option maxRecDepth 4096 in
example : tests check_e12f1ac97a7b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第一条（节选）　为加强赣抚平原灌区的管理和保护，保障灌区的正常运行和水资源的合理配置，发挥水利工程的社会效益和经济效益，促进可持续发展，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》和其他有关法律、行政法规的规定，结合赣抚平原灌区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8b6d3b098901_1 : Rule :=
  ⟨["加强赣抚平原灌区的管理和保护，保障灌区的正常运行和水资源的合理配置，发挥水利工程的社会效益和经济效益，促进可持续发展"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》和其他有关法律、行政法规的规定", some "结合赣抚平原灌区实际"⟩
theorem rule_8b6d3b098901_1 (e : Review) :
    linked check_8b6d3b098901_1 e = true ↔ e.sameVersion = true ∧ check_8b6d3b098901_1.goals ≠ [] ∧
      (∀ g ∈ check_8b6d3b098901_1.goals, e.supported g = true) ∧
      (∀ s, check_8b6d3b098901_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b6d3b098901_1.background = some s → e.identified s = true) :=
  linked_iff check_8b6d3b098901_1 e
set_option maxRecDepth 4096 in
example : tests check_8b6d3b098901_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第一条（节选）　为了规范遗体捐献行为及其管理，保障捐受双方的合法权益，发展医学科学事业，保护人民生命和健康，根据国务院《人体器官移植条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_81daaf1c6ef2_1 : Rule :=
  ⟨["规范遗体捐献行为及其管理，保障捐受双方的合法权益，发展医学科学事业，保护人民生命和健康"], some "根据国务院《人体器官移植条例》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_81daaf1c6ef2_1 (e : Review) :
    linked check_81daaf1c6ef2_1 e = true ↔ e.sameVersion = true ∧ check_81daaf1c6ef2_1.goals ≠ [] ∧
      (∀ g ∈ check_81daaf1c6ef2_1.goals, e.supported g = true) ∧
      (∀ s, check_81daaf1c6ef2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81daaf1c6ef2_1.background = some s → e.identified s = true) :=
  linked_iff check_81daaf1c6ef2_1 e
set_option maxRecDepth 4096 in
example : tests check_81daaf1c6ef2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第一条（节选）　为了保护和改善鄱阳湖生态经济区环境，发挥鄱阳湖调洪蓄水、调节水资源、降解污染、保护生物多样性等多种生态功能，促进环境保护与经济社会的协调发展，根据《中华人民共和国环境保护法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ec50cc93b5b7_1 : Rule :=
  ⟨["保护和改善鄱阳湖生态经济区环境，发挥鄱阳湖调洪蓄水、调节水资源、降解污染、保护生物多样性等多种生态功能，促进环境保护与经济社会的协调发展"], some "根据《中华人民共和国环境保护法》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_ec50cc93b5b7_1 (e : Review) :
    linked check_ec50cc93b5b7_1 e = true ↔ e.sameVersion = true ∧ check_ec50cc93b5b7_1.goals ≠ [] ∧
      (∀ g ∈ check_ec50cc93b5b7_1.goals, e.supported g = true) ∧
      (∀ s, check_ec50cc93b5b7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ec50cc93b5b7_1.background = some s → e.identified s = true) :=
  linked_iff check_ec50cc93b5b7_1 e
set_option maxRecDepth 4096 in
example : tests check_ec50cc93b5b7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
