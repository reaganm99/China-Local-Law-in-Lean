import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山东省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824a79e66ed
原文节选
第一条（节选）　为了进一步密切省人民代表大会常务委员会与人民群众的联系，使公民更好地了解省人民代表大会常务委员会行使职权的情况，拓宽公民参与管理国家事务的渠道，根据宪法、地方组织法的有关规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_709ceb54c78c_1 : Rule :=
  ⟨["进一步密切省人民代表大会常务委员会与人民群众的联系", "使公民更好地了解省人民代表大会常务委员会行使职权的情况", "拓宽公民参与管理国家事务的渠道"], some "根据宪法、地方组织法的有关规定", some "结合本省实际"⟩
theorem rule_709ceb54c78c_1 (e : Review) :
    linked check_709ceb54c78c_1 e = true ↔ e.sameVersion = true ∧ check_709ceb54c78c_1.goals ≠ [] ∧
      (∀ g ∈ check_709ceb54c78c_1.goals, e.supported g = true) ∧
      (∀ s, check_709ceb54c78c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_709ceb54c78c_1.background = some s → e.identified s = true) :=
  linked_iff check_709ceb54c78c_1 e
set_option maxRecDepth 4096 in
example : tests check_709ceb54c78c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第一条（节选）　为了加强对纪念地的保护，发挥纪念地爱国主义教育作用，促进社会主义物质文明和精神文明建设，根据有关法律、法规，结合纪念地实际情况，制定本规定。
制定目的与依据及本地背景核对
-/
def check_7effc0f8ff6e_1 : Rule :=
  ⟨["加强对纪念地的保护", "发挥纪念地爱国主义教育作用", "促进社会主义物质文明和精神文明建设"], some "根据有关法律、法规", some "结合纪念地实际情况"⟩
theorem rule_7effc0f8ff6e_1 (e : Review) :
    linked check_7effc0f8ff6e_1 e = true ↔ e.sameVersion = true ∧ check_7effc0f8ff6e_1.goals ≠ [] ∧
      (∀ g ∈ check_7effc0f8ff6e_1.goals, e.supported g = true) ∧
      (∀ s, check_7effc0f8ff6e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7effc0f8ff6e_1.background = some s → e.identified s = true) :=
  linked_iff check_7effc0f8ff6e_1 e
set_option maxRecDepth 4096 in
example : tests check_7effc0f8ff6e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第一条（节选）　为加强对基本农田的保护，稳定耕地面积，确保粮食安全，促进农业生产和经济社会的可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国农业法》、国务院《基本农田保护条例》等法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8b9c7bb76098_1 : Rule :=
  ⟨["加强对基本农田的保护", "稳定耕地面积", "确保粮食安全", "促进农业生产和经济社会的可持续发展"], some "根据《中华人民共和国土地管理法》、《中华人民共和国农业法》、国务院《基本农田保护条例》等法律、法规", some "结合本省实际"⟩
theorem rule_8b9c7bb76098_1 (e : Review) :
    linked check_8b9c7bb76098_1 e = true ↔ e.sameVersion = true ∧ check_8b9c7bb76098_1.goals ≠ [] ∧
      (∀ g ∈ check_8b9c7bb76098_1.goals, e.supported g = true) ∧
      (∀ s, check_8b9c7bb76098_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b9c7bb76098_1.background = some s → e.identified s = true) :=
  linked_iff check_8b9c7bb76098_1 e
set_option maxRecDepth 4096 in
example : tests check_8b9c7bb76098_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第一条（节选）　为了促进纠纷多元化解，保障当事人合法权益，增进社会和谐，维护公平正义，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9c7edd3960be_1 : Rule :=
  ⟨["促进纠纷多元化解", "保障当事人合法权益", "增进社会和谐", "维护公平正义"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_9c7edd3960be_1 (e : Review) :
    linked check_9c7edd3960be_1 e = true ↔ e.sameVersion = true ∧ check_9c7edd3960be_1.goals ≠ [] ∧
      (∀ g ∈ check_9c7edd3960be_1.goals, e.supported g = true) ∧
      (∀ s, check_9c7edd3960be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9c7edd3960be_1.background = some s → e.identified s = true) :=
  linked_iff check_9c7edd3960be_1 e
set_option maxRecDepth 4096 in
example : tests check_9c7edd3960be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第一条（节选）　为了发展循环经济，提高资源利用效率，保护和改善环境，推进生态文明建设，根据《中华人民共和国循环经济促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9a5819594652_1 : Rule :=
  ⟨["发展循环经济", "提高资源利用效率", "保护和改善环境", "推进生态文明建设"], some "根据《中华人民共和国循环经济促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_9a5819594652_1 (e : Review) :
    linked check_9a5819594652_1 e = true ↔ e.sameVersion = true ∧ check_9a5819594652_1.goals ≠ [] ∧
      (∀ g ∈ check_9a5819594652_1.goals, e.supported g = true) ∧
      (∀ s, check_9a5819594652_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a5819594652_1.background = some s → e.identified s = true) :=
  linked_iff check_9a5819594652_1 e
set_option maxRecDepth 4096 in
example : tests check_9a5819594652_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第一条（节选）　为了加强港口管理，保护和合理利用港口资源，维护港口安全与经营秩序，保障当事人合法权益，促进港口建设与发展，发挥港口在经济和社会发展中的作用，根据《中华人民共和国港口法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4d5da570eeed_1 : Rule :=
  ⟨["加强港口管理", "保护和合理利用港口资源", "维护港口安全与经营秩序", "保障当事人合法权益", "促进港口建设与发展", "发挥港口在经济和社会发展中的作用"], some "根据《中华人民共和国港口法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_4d5da570eeed_1 (e : Review) :
    linked check_4d5da570eeed_1 e = true ↔ e.sameVersion = true ∧ check_4d5da570eeed_1.goals ≠ [] ∧
      (∀ g ∈ check_4d5da570eeed_1.goals, e.supported g = true) ∧
      (∀ s, check_4d5da570eeed_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4d5da570eeed_1.background = some s → e.identified s = true) :=
  linked_iff check_4d5da570eeed_1 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_362e5db5185c_1 : Rule :=
  ⟨["继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产保护、保存工作"], some "根据《中华人民共和国非物质文化遗产法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_362e5db5185c_1 (e : Review) :
    linked check_362e5db5185c_1 e = true ↔ e.sameVersion = true ∧ check_362e5db5185c_1.goals ≠ [] ∧
      (∀ g ∈ check_362e5db5185c_1.goals, e.supported g = true) ∧
      (∀ s, check_362e5db5185c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_362e5db5185c_1.background = some s → e.identified s = true) :=
  linked_iff check_362e5db5185c_1 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第一条（节选）　为加强泰山风景名胜区管理，有效保护和合理开发利用风景名胜资源，根据国家有关法律、法规，结合泰山风景名胜区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d05e811d8f05_1 : Rule :=
  ⟨["加强泰山风景名胜区管理", "有效保护和合理开发利用风景名胜资源"], some "根据国家有关法律、法规", some "结合泰山风景名胜区实际"⟩
theorem rule_d05e811d8f05_1 (e : Review) :
    linked check_d05e811d8f05_1 e = true ↔ e.sameVersion = true ∧ check_d05e811d8f05_1.goals ≠ [] ∧
      (∀ g ∈ check_d05e811d8f05_1.goals, e.supported g = true) ∧
      (∀ s, check_d05e811d8f05_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d05e811d8f05_1.background = some s → e.identified s = true) :=
  linked_iff check_d05e811d8f05_1 e
set_option maxRecDepth 4096 in
example : tests check_d05e811d8f05_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
