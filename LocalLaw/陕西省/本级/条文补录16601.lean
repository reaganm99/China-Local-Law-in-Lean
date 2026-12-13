import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第一条（节选）　为了传承和弘扬中医药，保障和促进中医药事业发展，建设中医药强省，保护人民健康，根据《中华人民共和国中医药法》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c552c996af78_1 : Rule :=
  ⟨["传承和弘扬中医药，保障和促进中医药事业发展，建设中医药强省，保护人民健康"], some "根据《中华人民共和国中医药法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_c552c996af78_1 (e : Review) :
    linked check_c552c996af78_1 e = true ↔ e.sameVersion = true ∧ check_c552c996af78_1.goals ≠ [] ∧
      (∀ g ∈ check_c552c996af78_1.goals, e.supported g = true) ∧
      (∀ s, check_c552c996af78_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c552c996af78_1.background = some s → e.identified s = true) :=
  linked_iff check_c552c996af78_1 e
set_option maxRecDepth 4096 in
example : tests check_c552c996af78_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第一条（节选）　为了预防、治疗和控制地方病，消除其危害，保障人民身体健康，根据有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_b07df037f05a_1 : Rule :=
  ⟨["预防、治疗和控制地方病，消除其危害，保障人民身体健康"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_b07df037f05a_1 (e : Review) :
    linked check_b07df037f05a_1 e = true ↔ e.sameVersion = true ∧ check_b07df037f05a_1.goals ≠ [] ∧
      (∀ g ∈ check_b07df037f05a_1.goals, e.supported g = true) ∧
      (∀ s, check_b07df037f05a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b07df037f05a_1.background = some s → e.identified s = true) :=
  linked_iff check_b07df037f05a_1 e
set_option maxRecDepth 4096 in
example : tests check_b07df037f05a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第一条（节选）　为了加强天然林保护，维护天然林生态系统的原真性、完整性，改善天然林在调节气候、保持水土、涵养水源、防风固沙、固碳释氧、维护生物多样性等方面的生态功能，促进人与自然和谐共生，建设生态文明，保障经济社会可持续发展，根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_06f6b2a2872b_1 : Rule :=
  ⟨["加强天然林保护，维护天然林生态系统的原真性、完整性，改善天然林在调节气候、保持水土、涵养水源、防风固沙、固碳释氧、维护生物多样性等方面的生态功能，促进人与自然和谐共生，建设生态文明，保障经济社会可持续发展"], some "根据《中华人民共和国森林法》《中华人民共和国森林法实施条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_06f6b2a2872b_1 (e : Review) :
    linked check_06f6b2a2872b_1 e = true ↔ e.sameVersion = true ∧ check_06f6b2a2872b_1.goals ≠ [] ∧
      (∀ g ∈ check_06f6b2a2872b_1.goals, e.supported g = true) ∧
      (∀ s, check_06f6b2a2872b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06f6b2a2872b_1.background = some s → e.identified s = true) :=
  linked_iff check_06f6b2a2872b_1 e
set_option maxRecDepth 4096 in
example : tests check_06f6b2a2872b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》和《征兵工作条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bdb3d05b3392_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》和《征兵工作条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_bdb3d05b3392_1 (e : Review) :
    linked check_bdb3d05b3392_1 e = true ↔ e.sameVersion = true ∧ check_bdb3d05b3392_1.goals ≠ [] ∧
      (∀ g ∈ check_bdb3d05b3392_1.goals, e.supported g = true) ∧
      (∀ s, check_bdb3d05b3392_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bdb3d05b3392_1.background = some s → e.identified s = true) :=
  linked_iff check_bdb3d05b3392_1 e
set_option maxRecDepth 4096 in
example : tests check_bdb3d05b3392_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，发挥水文在水资源、水生态、水环境、水灾害统筹治理中的基础性作用，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水文条例》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_8b6c80f213af_1 : Rule :=
  ⟨["加强水文管理，规范水文工作，发挥水文在水资源、水生态、水环境、水灾害统筹治理中的基础性作用，促进生态文明建设和经济社会可持续发展"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水文条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8b6c80f213af_1 (e : Review) :
    linked check_8b6c80f213af_1 e = true ↔ e.sameVersion = true ∧ check_8b6c80f213af_1.goals ≠ [] ∧
      (∀ g ∈ check_8b6c80f213af_1.goals, e.supported g = true) ∧
      (∀ s, check_8b6c80f213af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b6c80f213af_1.background = some s → e.identified s = true) :=
  linked_iff check_8b6c80f213af_1 e
set_option maxRecDepth 4096 in
example : tests check_8b6c80f213af_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第一条（节选）　为了规范测绘成果管理，维护国家安全，促进测绘成果的利用，满足经济建设、国防建设、社会发展和生态保护的需要，根据《中华人民共和国测绘法》、《中华人民共和国测绘成果管理条例》和有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_089c427b2d2f_1 : Rule :=
  ⟨["规范测绘成果管理，维护国家安全，促进测绘成果的利用，满足经济建设、国防建设、社会发展和生态保护的需要"], some "根据《中华人民共和国测绘法》、《中华人民共和国测绘成果管理条例》和有关法律、行政法规", some "结合本省实际"⟩
theorem rule_089c427b2d2f_1 (e : Review) :
    linked check_089c427b2d2f_1 e = true ↔ e.sameVersion = true ∧ check_089c427b2d2f_1.goals ≠ [] ∧
      (∀ g ∈ check_089c427b2d2f_1.goals, e.supported g = true) ∧
      (∀ s, check_089c427b2d2f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_089c427b2d2f_1.background = some s → e.identified s = true) :=
  linked_iff check_089c427b2d2f_1 e
set_option maxRecDepth 4096 in
example : tests check_089c427b2d2f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第一条（节选）　为了加强测绘管理，规范测绘活动，促进测绘行业发展,维护地理信息安全，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务，根据《中华人民共和国测绘法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e5abfe534a05_1 : Rule :=
  ⟨["加强测绘管理，规范测绘活动，促进测绘行业发展,维护地理信息安全，保障测绘事业为经济建设、国防建设、社会发展和生态保护服务"], some "根据《中华人民共和国测绘法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e5abfe534a05_1 (e : Review) :
    linked check_e5abfe534a05_1 e = true ↔ e.sameVersion = true ∧ check_e5abfe534a05_1.goals ≠ [] ∧
      (∀ g ∈ check_e5abfe534a05_1.goals, e.supported g = true) ∧
      (∀ s, check_e5abfe534a05_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e5abfe534a05_1.background = some s → e.identified s = true) :=
  linked_iff check_e5abfe534a05_1 e
set_option maxRecDepth 4096 in
example : tests check_e5abfe534a05_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_ec8e9484c4d5_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_ec8e9484c4d5_1 (e : Review) :
    linked check_ec8e9484c4d5_1 e = true ↔ e.sameVersion = true ∧ check_ec8e9484c4d5_1.goals ≠ [] ∧
      (∀ g ∈ check_ec8e9484c4d5_1.goals, e.supported g = true) ∧
      (∀ s, check_ec8e9484c4d5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ec8e9484c4d5_1.background = some s → e.identified s = true) :=
  linked_iff check_ec8e9484c4d5_1 e
set_option maxRecDepth 4096 in
example : tests check_ec8e9484c4d5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第一条（节选）　为了保护和合理利用野生植物资源，拯救珍稀、濒危野生植物，保护生物多样性，维护生态平衡，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》和《中华人民共和国野生植物保护条例》，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_dfa9e110d150_1 : Rule :=
  ⟨["保护和合理利用野生植物资源，拯救珍稀、濒危野生植物，保护生物多样性，维护生态平衡"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》和《中华人民共和国野生植物保护条例》", some "结合本省实际"⟩
theorem rule_dfa9e110d150_1 (e : Review) :
    linked check_dfa9e110d150_1 e = true ↔ e.sameVersion = true ∧ check_dfa9e110d150_1.goals ≠ [] ∧
      (∀ g ∈ check_dfa9e110d150_1.goals, e.supported g = true) ∧
      (∀ s, check_dfa9e110d150_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dfa9e110d150_1.background = some s → e.identified s = true) :=
  linked_iff check_dfa9e110d150_1 e
set_option maxRecDepth 4096 in
example : tests check_dfa9e110d150_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第一条（节选）　为了有效应对暴雨、洪涝、崩塌、滑坡、泥石流等自然灾害风险，规范人员安全转移避险工作，保障人民生命安全，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》等有关法律、行政法规，结合本省实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_566e97c064b0_1 : Rule :=
  ⟨["有效应对暴雨、洪涝、崩塌、滑坡、泥石流等自然灾害风险，规范人员安全转移避险工作，保障人民生命安全"], some "根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_566e97c064b0_1 (e : Review) :
    linked check_566e97c064b0_1 e = true ↔ e.sameVersion = true ∧ check_566e97c064b0_1.goals ≠ [] ∧
      (∀ g ∈ check_566e97c064b0_1.goals, e.supported g = true) ∧
      (∀ s, check_566e97c064b0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_566e97c064b0_1.background = some s → e.identified s = true) :=
  linked_iff check_566e97c064b0_1 e
set_option maxRecDepth 4096 in
example : tests check_566e97c064b0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
