import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第一条（节选）　为了集聚爱国奉献的各方面优秀人才，促进人才发展，建设人才强省，引领经济社会发展，根据有关法律法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_e065a9c9c60c_1 : Rule :=
  ⟨"集聚爱国奉献的各方面优秀人才，促进人才发展，建设人才强省，引领经济社会发展", [], some "有关法律法规", "结合本省实际"⟩
theorem rule_e065a9c9c60c_1 (e : Point → Fact) :
    review check_e065a9c9c60c_1 e = .consistent ↔
    e (.aim check_e065a9c9c60c_1.purpose) = .yes ∧ e (.localFacts check_e065a9c9c60c_1.locality) = .yes ∧
    (∀ s ∈ check_e065a9c9c60c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e065a9c9c60c_1.general, e (.general s) = .yes) :=
  consistent_iff check_e065a9c9c60c_1 e
example : tests check_e065a9c9c60c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第一条（节选）　为了规范集体协商行为，完善集体合同制度，维护职工和企业的合法权益，建立和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》、《中华人民共和国劳动争议调解仲裁法》和《中华人民共和国人民调解法》等法律，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bc12a371715c_1 : Rule :=
  ⟨"规范集体协商行为，完善集体合同制度，维护职工和企业的合法权益，建立和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法", "中华人民共和国劳动争议调解仲裁法", "中华人民共和国人民调解法"], some "等法律", "结合本省实际"⟩
theorem rule_bc12a371715c_1 (e : Point → Fact) :
    review check_bc12a371715c_1 e = .consistent ↔
    e (.aim check_bc12a371715c_1.purpose) = .yes ∧ e (.localFacts check_bc12a371715c_1.locality) = .yes ∧
    (∀ s ∈ check_bc12a371715c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc12a371715c_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc12a371715c_1 e
example : tests check_bc12a371715c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第一条（节选）　为了规范供用电行为，加强供电设施的规划、建设、管理与保护，维护供用电秩序，保护供电企业和用户的合法权益，保障供用电安全和社会公共利益，根据《中华人民共和国电力法》和《电力设施保护条例》、《电力供应与使用条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ee428110763c_1 : Rule :=
  ⟨"规范供用电行为，加强供电设施的规划、建设、管理与保护，维护供用电秩序，保护供电企业和用户的合法权益，保障供用电安全和社会公共利益", ["中华人民共和国电力法", "电力设施保护条例", "电力供应与使用条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ee428110763c_1 (e : Point → Fact) :
    review check_ee428110763c_1 e = .consistent ↔
    e (.aim check_ee428110763c_1.purpose) = .yes ∧ e (.localFacts check_ee428110763c_1.locality) = .yes ∧
    (∀ s ∈ check_ee428110763c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ee428110763c_1.general, e (.general s) = .yes) :=
  consistent_iff check_ee428110763c_1 e
example : tests check_ee428110763c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第一条（节选）　为了鼓励华侨捐赠兴办公益事业，规范捐赠和受赠行为，保护捐赠人、受赠人的合法权益，促进华侨捐赠兴办公益事业的发展，根据《中华人民共和国公益事业捐赠法》《中华人民共和国慈善法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6653551a691d_1 : Rule :=
  ⟨"鼓励华侨捐赠兴办公益事业，规范捐赠和受赠行为，保护捐赠人、受赠人的合法权益，促进华侨捐赠兴办公益事业的发展", ["中华人民共和国公益事业捐赠法", "中华人民共和国慈善法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_6653551a691d_1 (e : Point → Fact) :
    review check_6653551a691d_1 e = .consistent ↔
    e (.aim check_6653551a691d_1.purpose) = .yes ∧ e (.localFacts check_6653551a691d_1.locality) = .yes ∧
    (∀ s ∈ check_6653551a691d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6653551a691d_1.general, e (.general s) = .yes) :=
  consistent_iff check_6653551a691d_1 e
example : tests check_6653551a691d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第一条（节选）　为了预防和惩治走私行为，加强反走私综合治理工作，维护社会主义市场经济秩序，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_88046a98248f_1 : Rule :=
  ⟨"预防和惩治走私行为，加强反走私综合治理工作，维护社会主义市场经济秩序", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_88046a98248f_1 (e : Point → Fact) :
    review check_88046a98248f_1 e = .consistent ↔
    e (.aim check_88046a98248f_1.purpose) = .yes ∧ e (.localFacts check_88046a98248f_1.locality) = .yes ∧
    (∀ s ∈ check_88046a98248f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88046a98248f_1.general, e (.general s) = .yes) :=
  consistent_iff check_88046a98248f_1 e
example : tests check_88046a98248f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第一条（节选）　为了公正、及时处理土地权属纠纷、保护土地所有者和使用者的合法权益，根据《中华人民共和国土地管理法》等法律、行政法规，结合我省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b7e614c390f1_1 : Rule :=
  ⟨"公正、及时处理土地权属纠纷、保护土地所有者和使用者的合法权益", ["中华人民共和国土地管理法"], some "等法律、行政法规", "结合我省实际"⟩
theorem rule_b7e614c390f1_1 (e : Point → Fact) :
    review check_b7e614c390f1_1 e = .consistent ↔
    e (.aim check_b7e614c390f1_1.purpose) = .yes ∧ e (.localFacts check_b7e614c390f1_1.locality) = .yes ∧
    (∀ s ∈ check_b7e614c390f1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b7e614c390f1_1.general, e (.general s) = .yes) :=
  consistent_iff check_b7e614c390f1_1 e
example : tests check_b7e614c390f1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第一条（节选）　为了加强地理标志运用、保护、管理和服务，保证地理标志产品质量和特色，促进地理标志产业发展，助力乡村振兴，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_10d10634e36c_1 : Rule :=
  ⟨"加强地理标志运用、保护、管理和服务，保证地理标志产品质量和特色，促进地理标志产业发展，助力乡村振兴", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_10d10634e36c_1 (e : Point → Fact) :
    review check_10d10634e36c_1 e = .consistent ↔
    e (.aim check_10d10634e36c_1.purpose) = .yes ∧ e (.localFacts check_10d10634e36c_1.locality) = .yes ∧
    (∀ s ∈ check_10d10634e36c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10d10634e36c_1.general, e (.general s) = .yes) :=
  consistent_iff check_10d10634e36c_1 e
example : tests check_10d10634e36c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第一条（节选）　为了推动城市绿化事业高质量发展，促进科学、生态、节俭绿化，增进人民身心健康，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_1048d414593e_1 : Rule :=
  ⟨"推动城市绿化事业高质量发展，促进科学、生态、节俭绿化，增进人民身心健康", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_1048d414593e_1 (e : Point → Fact) :
    review check_1048d414593e_1 e = .consistent ↔
    e (.aim check_1048d414593e_1.purpose) = .yes ∧ e (.localFacts check_1048d414593e_1.locality) = .yes ∧
    (∀ s ∈ check_1048d414593e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1048d414593e_1.general, e (.general s) = .yes) :=
  consistent_iff check_1048d414593e_1 e
example : tests check_1048d414593e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第一条（节选）　为妥善处理城镇华侨房屋的征收补偿，保护华侨房屋所有人的合法权益，根据《中华人民共和国归侨侨眷权益保护法》、《国有土地上房屋征收与补偿条例》和有关法律、法规，结合本省实际情况，制定本规定。
制定目的与混合依据核对
-/
def check_f3b68abb5c63_1 : Rule :=
  ⟨"妥善处理城镇华侨房屋的征收补偿，保护华侨房屋所有人的合法权益", ["中华人民共和国归侨侨眷权益保护法", "国有土地上房屋征收与补偿条例"], some "和有关法律、法规", "结合本省实际情况"⟩
theorem rule_f3b68abb5c63_1 (e : Point → Fact) :
    review check_f3b68abb5c63_1 e = .consistent ↔
    e (.aim check_f3b68abb5c63_1.purpose) = .yes ∧ e (.localFacts check_f3b68abb5c63_1.locality) = .yes ∧
    (∀ s ∈ check_f3b68abb5c63_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f3b68abb5c63_1.general, e (.general s) = .yes) :=
  consistent_iff check_f3b68abb5c63_1 e
example : tests check_f3b68abb5c63_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第一条（节选）　为规范房屋租赁的行为，维护房屋租赁市场秩序，保障当事人的合法权益，根据法律、法规有关规定，结合我省实际，制定本条例。
制定目的与概括依据核对
-/
def check_82befb60cb79_1 : Rule :=
  ⟨"规范房屋租赁的行为，维护房屋租赁市场秩序，保障当事人的合法权益", [], some "法律、法规有关规定", "结合我省实际"⟩
theorem rule_82befb60cb79_1 (e : Point → Fact) :
    review check_82befb60cb79_1 e = .consistent ↔
    e (.aim check_82befb60cb79_1.purpose) = .yes ∧ e (.localFacts check_82befb60cb79_1.locality) = .yes ∧
    (∀ s ∈ check_82befb60cb79_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_82befb60cb79_1.general, e (.general s) = .yes) :=
  consistent_iff check_82befb60cb79_1 e
example : tests check_82befb60cb79_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第一条（节选）　为了规范招标投标活动，根据《中华人民共和国招标投标法》《中华人民共和国招标投标法实施条例》等法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_5a53884468f0_1 : Rule :=
  ⟨"规范招标投标活动", ["中华人民共和国招标投标法", "中华人民共和国招标投标法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_5a53884468f0_1 (e : Point → Fact) :
    review check_5a53884468f0_1 e = .consistent ↔
    e (.aim check_5a53884468f0_1.purpose) = .yes ∧ e (.localFacts check_5a53884468f0_1.locality) = .yes ∧
    (∀ s ∈ check_5a53884468f0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5a53884468f0_1.general, e (.general s) = .yes) :=
  consistent_iff check_5a53884468f0_1 e
example : tests check_5a53884468f0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b7f049e921a7_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_b7f049e921a7_1 (e : Point → Fact) :
    review check_b7f049e921a7_1 e = .consistent ↔
    e (.aim check_b7f049e921a7_1.purpose) = .yes ∧ e (.localFacts check_b7f049e921a7_1.locality) = .yes ∧
    (∀ s ∈ check_b7f049e921a7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b7f049e921a7_1.general, e (.general s) = .yes) :=
  consistent_iff check_b7f049e921a7_1 e
example : tests check_b7f049e921a7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第一条（节选）　为了加强成品油流通管理，维护成品油市场秩序，强化成品油质量和安全保障，保护经营者和消费者的合法权益，促进成品油行业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c1cb9277218b_1 : Rule :=
  ⟨"加强成品油流通管理，维护成品油市场秩序，强化成品油质量和安全保障，保护经营者和消费者的合法权益，促进成品油行业高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c1cb9277218b_1 (e : Point → Fact) :
    review check_c1cb9277218b_1 e = .consistent ↔
    e (.aim check_c1cb9277218b_1.purpose) = .yes ∧ e (.localFacts check_c1cb9277218b_1.locality) = .yes ∧
    (∀ s ∈ check_c1cb9277218b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c1cb9277218b_1.general, e (.general s) = .yes) :=
  consistent_iff check_c1cb9277218b_1 e
example : tests check_c1cb9277218b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第一条（节选）　为规范房地产开发经营行为，促进城乡建设的健康发展，维护国家、法人、公民的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_b412aa7e86aa_1 : Rule :=
  ⟨"规范房地产开发经营行为，促进城乡建设的健康发展，维护国家、法人、公民的合法权益", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_b412aa7e86aa_1 (e : Point → Fact) :
    review check_b412aa7e86aa_1 e = .consistent ↔
    e (.aim check_b412aa7e86aa_1.purpose) = .yes ∧ e (.localFacts check_b412aa7e86aa_1.locality) = .yes ∧
    (∀ s ∈ check_b412aa7e86aa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b412aa7e86aa_1.general, e (.general s) = .yes) :=
  consistent_iff check_b412aa7e86aa_1 e
example : tests check_b412aa7e86aa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第一条（节选）　为了加大技能人才培养力度，保障技能人才合法权益，优化技能人才发展环境，培育发展新质生产力，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_eeaad685b987_1 : Rule :=
  ⟨"加大技能人才培养力度，保障技能人才合法权益，优化技能人才发展环境，培育发展新质生产力，促进经济社会高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_eeaad685b987_1 (e : Point → Fact) :
    review check_eeaad685b987_1 e = .consistent ↔
    e (.aim check_eeaad685b987_1.purpose) = .yes ∧ e (.localFacts check_eeaad685b987_1.locality) = .yes ∧
    (∀ s ∈ check_eeaad685b987_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eeaad685b987_1.general, e (.general s) = .yes) :=
  consistent_iff check_eeaad685b987_1 e
example : tests check_eeaad685b987_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第一条（节选）　为了加快推进数字政府建设，以数字化推进政务服务标准化、规范化、便利化，建设服务型政府，进一步优化营商环境，促进经济社会高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_dfc53b17879f_1 : Rule :=
  ⟨"加快推进数字政府建设，以数字化推进政务服务标准化、规范化、便利化，建设服务型政府，进一步优化营商环境，促进经济社会高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_dfc53b17879f_1 (e : Point → Fact) :
    review check_dfc53b17879f_1 e = .consistent ↔
    e (.aim check_dfc53b17879f_1.purpose) = .yes ∧ e (.localFacts check_dfc53b17879f_1.locality) = .yes ∧
    (∀ s ∈ check_dfc53b17879f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dfc53b17879f_1.general, e (.general s) = .yes) :=
  consistent_iff check_dfc53b17879f_1 e
example : tests check_dfc53b17879f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第一条（节选）　为了促进数字经济发展，推进数字产业化和产业数字化，推动数字技术与实体经济深度融合，打造具有国际竞争力的数字产业集群，全面建设数字经济强省，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_d52d99da2583_1 : Rule :=
  ⟨"促进数字经济发展，推进数字产业化和产业数字化，推动数字技术与实体经济深度融合，打造具有国际竞争力的数字产业集群，全面建设数字经济强省", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_d52d99da2583_1 (e : Point → Fact) :
    review check_d52d99da2583_1 e = .consistent ↔
    e (.aim check_d52d99da2583_1.purpose) = .yes ∧ e (.localFacts check_d52d99da2583_1.locality) = .yes ∧
    (∀ s ∈ check_d52d99da2583_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d52d99da2583_1.general, e (.general s) = .yes) :=
  consistent_iff check_d52d99da2583_1 e
example : tests check_d52d99da2583_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提高社会文明程度，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_74e9b18dd9da_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提高社会文明程度", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_74e9b18dd9da_1 (e : Point → Fact) :
    review check_74e9b18dd9da_1 e = .consistent ↔
    e (.aim check_74e9b18dd9da_1.purpose) = .yes ∧ e (.localFacts check_74e9b18dd9da_1.locality) = .yes ∧
    (∀ s ∈ check_74e9b18dd9da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_74e9b18dd9da_1.general, e (.general s) = .yes) :=
  consistent_iff check_74e9b18dd9da_1 e
example : tests check_74e9b18dd9da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第一条（节选）　为了促进新型农村集体经济高质量发展，巩固和完善农村基本经营制度和社会主义基本经济制度，推进乡村全面振兴，加快农业农村现代化，带动农民增收，促进共同富裕，根据《中华人民共和国乡村振兴促进法》、《中华人民共和国农村集体经济组织法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_dcaef41681b2_1 : Rule :=
  ⟨"促进新型农村集体经济高质量发展，巩固和完善农村基本经营制度和社会主义基本经济制度，推进乡村全面振兴，加快农业农村现代化，带动农民增收，促进共同富裕", ["中华人民共和国乡村振兴促进法", "中华人民共和国农村集体经济组织法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_dcaef41681b2_1 (e : Point → Fact) :
    review check_dcaef41681b2_1 e = .consistent ↔
    e (.aim check_dcaef41681b2_1.purpose) = .yes ∧ e (.localFacts check_dcaef41681b2_1.locality) = .yes ∧
    (∀ s ∈ check_dcaef41681b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dcaef41681b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_dcaef41681b2_1 e
example : tests check_dcaef41681b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保障和促进林长制的实施，保护和发展林业资源，推进绿美广东生态建设，根据《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bbca3833c592_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保障和促进林长制的实施，保护和发展林业资源，推进绿美广东生态建设", ["中华人民共和国森林法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_bbca3833c592_1 (e : Point → Fact) :
    review check_bbca3833c592_1 e = .consistent ↔
    e (.aim check_bbca3833c592_1.purpose) = .yes ∧ e (.localFacts check_bbca3833c592_1.locality) = .yes ∧
    (∀ s ∈ check_bbca3833c592_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bbca3833c592_1.general, e (.general s) = .yes) :=
  consistent_iff check_bbca3833c592_1 e
example : tests check_bbca3833c592_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，提升国土绿化水平和森林生态系统碳汇增量，保障森林生态安全，推进绿美广东生态建设，根据《中华人民共和国森林法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3dc273cf44ae_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，提升国土绿化水平和森林生态系统碳汇增量，保障森林生态安全，推进绿美广东生态建设", ["中华人民共和国森林法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_3dc273cf44ae_1 (e : Point → Fact) :
    review check_3dc273cf44ae_1 e = .consistent ↔
    e (.aim check_3dc273cf44ae_1.purpose) = .yes ∧ e (.localFacts check_3dc273cf44ae_1.locality) = .yes ∧
    (∀ s ∈ check_3dc273cf44ae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3dc273cf44ae_1.general, e (.general s) = .yes) :=
  consistent_iff check_3dc273cf44ae_1 e
example : tests check_3dc273cf44ae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文节选
第一条（节选）　为了促进完善中国特色现代企业制度，弘扬企业家精神，支持和引导企业提高资源要素利用效率和经营管理水平、履行社会责任，以制度建设促进企业高质量发展，根据《中华人民共和国公司法》、《中华人民共和国民营经济促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ddb64f830ec8_1 : Rule :=
  ⟨"促进完善中国特色现代企业制度，弘扬企业家精神，支持和引导企业提高资源要素利用效率和经营管理水平、履行社会责任，以制度建设促进企业高质量发展", ["中华人民共和国公司法", "中华人民共和国民营经济促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ddb64f830ec8_1 (e : Point → Fact) :
    review check_ddb64f830ec8_1 e = .consistent ↔
    e (.aim check_ddb64f830ec8_1.purpose) = .yes ∧ e (.localFacts check_ddb64f830ec8_1.locality) = .yes ∧
    (∀ s ∈ check_ddb64f830ec8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ddb64f830ec8_1.general, e (.general s) = .yes) :=
  consistent_iff check_ddb64f830ec8_1 e
example : tests check_ddb64f830ec8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第一条（节选）　为了推进社会保障卡居民服务一卡通建设，提升便民化服务水平，增强公共服务能力，创新社会治理，根据《中华人民共和国社会保险法》《社会保险经办条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_c0f52610da60_1 : Rule :=
  ⟨"推进社会保障卡居民服务一卡通建设，提升便民化服务水平，增强公共服务能力，创新社会治理", ["中华人民共和国社会保险法", "社会保险经办条例"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_c0f52610da60_1 (e : Point → Fact) :
    review check_c0f52610da60_1 e = .consistent ↔
    e (.aim check_c0f52610da60_1.purpose) = .yes ∧ e (.localFacts check_c0f52610da60_1.locality) = .yes ∧
    (∀ s ∈ check_c0f52610da60_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c0f52610da60_1.general, e (.general s) = .yes) :=
  consistent_iff check_c0f52610da60_1 e
example : tests check_c0f52610da60_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第一条（节选）　为了全面促进科技创新，发挥科技第一生产力、人才第一资源、创新第一动力的作用，加快实现高水平科技自立自强，发展新质生产力，建设具有全球影响力的科技和产业创新高地，以科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_85cd4dd0c58e_1 : Rule :=
  ⟨"全面促进科技创新，发挥科技第一生产力、人才第一资源、创新第一动力的作用，加快实现高水平科技自立自强，发展新质生产力，建设具有全球影响力的科技和产业创新高地，以科技创新支撑和引领经济社会高质量发展", ["中华人民共和国科学技术进步法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_85cd4dd0c58e_1 (e : Point → Fact) :
    review check_85cd4dd0c58e_1 e = .consistent ↔
    e (.aim check_85cd4dd0c58e_1.purpose) = .yes ∧ e (.localFacts check_85cd4dd0c58e_1.locality) = .yes ∧
    (∀ s ∈ check_85cd4dd0c58e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_85cd4dd0c58e_1.general, e (.general s) = .yes) :=
  consistent_iff check_85cd4dd0c58e_1 e
example : tests check_85cd4dd0c58e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在服务经济社会发展中的重要作用，根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_61ad0282761c_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在服务经济社会发展中的重要作用", ["中华人民共和国统计法", "中华人民共和国统计法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_61ad0282761c_1 (e : Point → Fact) :
    review check_61ad0282761c_1 e = .consistent ↔
    e (.aim check_61ad0282761c_1.purpose) = .yes ∧ e (.localFacts check_61ad0282761c_1.locality) = .yes ∧
    (∀ s ∈ check_61ad0282761c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61ad0282761c_1.general, e (.general s) = .yes) :=
  consistent_iff check_61ad0282761c_1 e
example : tests check_61ad0282761c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第一条（节选）　为了发展职业教育，提高劳动者素质，培养创新型、技能型人才，促进就业创业，服务经济社会发展，根据《中华人民共和国职业教育法》及有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_dcad5e46f835_1 : Rule :=
  ⟨"发展职业教育，提高劳动者素质，培养创新型、技能型人才，促进就业创业，服务经济社会发展", ["中华人民共和国职业教育法"], some "及有关法律法规", "结合本省实际"⟩
theorem rule_dcad5e46f835_1 (e : Point → Fact) :
    review check_dcad5e46f835_1 e = .consistent ↔
    e (.aim check_dcad5e46f835_1.purpose) = .yes ∧ e (.localFacts check_dcad5e46f835_1.locality) = .yes ∧
    (∀ s ∈ check_dcad5e46f835_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dcad5e46f835_1.general, e (.general s) = .yes) :=
  consistent_iff check_dcad5e46f835_1 e
example : tests check_dcad5e46f835_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第一条（节选）　为了规范股份合作企业的组织和行为，保护企业、股东的合法权益，引导企业的健康发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6cddcc966663_1 : Rule :=
  ⟨"规范股份合作企业的组织和行为，保护企业、股东的合法权益，引导企业的健康发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_6cddcc966663_1 (e : Point → Fact) :
    review check_6cddcc966663_1 e = .consistent ↔
    e (.aim check_6cddcc966663_1.purpose) = .yes ∧ e (.localFacts check_6cddcc966663_1.locality) = .yes ∧
    (∀ s ∈ check_6cddcc966663_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6cddcc966663_1.general, e (.general s) = .yes) :=
  consistent_iff check_6cddcc966663_1 e
example : tests check_6cddcc966663_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第一条（节选）　为规范行业协会的组织和行为，维护行业协会的合法权益，促进行业协会发展，发挥其在经济社会发展中的作用，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_1ed78d4841c5_1 : Rule :=
  ⟨"规范行业协会的组织和行为，维护行业协会的合法权益，促进行业协会发展，发挥其在经济社会发展中的作用", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_1ed78d4841c5_1 (e : Point → Fact) :
    review check_1ed78d4841c5_1 e = .consistent ↔
    e (.aim check_1ed78d4841c5_1.purpose) = .yes ∧ e (.localFacts check_1ed78d4841c5_1.locality) = .yes ∧
    (∀ s ∈ check_1ed78d4841c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ed78d4841c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ed78d4841c5_1 e
example : tests check_1ed78d4841c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第一条（节选）　为了加强行政事业性收费管理，规范收费行为，维护国家利益，保护公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_89d8cbfbea7f_1 : Rule :=
  ⟨"加强行政事业性收费管理，规范收费行为，维护国家利益，保护公民、法人和其他组织的合法权益", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_89d8cbfbea7f_1 (e : Point → Fact) :
    review check_89d8cbfbea7f_1 e = .consistent ↔
    e (.aim check_89d8cbfbea7f_1.purpose) = .yes ∧ e (.localFacts check_89d8cbfbea7f_1.locality) = .yes ∧
    (∀ s ∈ check_89d8cbfbea7f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_89d8cbfbea7f_1.general, e (.general s) = .yes) :=
  consistent_iff check_89d8cbfbea7f_1 e
example : tests check_89d8cbfbea7f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第一条（节选）　为了规范和监督行政许可行为，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政许可法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_dcb392ab084b_1 : Rule :=
  ⟨"规范和监督行政许可行为，保护公民、法人和其他组织的合法权益", ["中华人民共和国行政许可法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_dcb392ab084b_1 (e : Point → Fact) :
    review check_dcb392ab084b_1 e = .consistent ↔
    e (.aim check_dcb392ab084b_1.purpose) = .yes ∧ e (.localFacts check_dcb392ab084b_1.locality) = .yes ∧
    (∀ s ∈ check_dcb392ab084b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dcb392ab084b_1.general, e (.general s) = .yes) :=
  consistent_iff check_dcb392ab084b_1 e
example : tests check_dcb392ab084b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第一条（节选）　为保护计算机信息系统安全，根据《中华人民共和国计算机信息系统安全保护条例》及有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ff0f08617738_1 : Rule :=
  ⟨"保护计算机信息系统安全", ["中华人民共和国计算机信息系统安全保护条例"], some "及有关法律法规", "结合本省实际"⟩
theorem rule_ff0f08617738_1 (e : Point → Fact) :
    review check_ff0f08617738_1 e = .consistent ↔
    e (.aim check_ff0f08617738_1.purpose) = .yes ∧ e (.localFacts check_ff0f08617738_1.locality) = .yes ∧
    (∀ s ∈ check_ff0f08617738_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ff0f08617738_1.general, e (.general s) = .yes) :=
  consistent_iff check_ff0f08617738_1 e
example : tests check_ff0f08617738_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第一条（节选）　为了加强对革命遗址的保护管理和合理利用，弘扬革命精神，赓续红色血脉，开展爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7bb08f1a1c01_1 : Rule :=
  ⟨"加强对革命遗址的保护管理和合理利用，弘扬革命精神，赓续红色血脉，开展爱国主义和革命传统教育，培育和践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_7bb08f1a1c01_1 (e : Point → Fact) :
    review check_7bb08f1a1c01_1 e = .consistent ↔
    e (.aim check_7bb08f1a1c01_1.purpose) = .yes ∧ e (.localFacts check_7bb08f1a1c01_1.locality) = .yes ∧
    (∀ s ∈ check_7bb08f1a1c01_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7bb08f1a1c01_1.general, e (.general s) = .yes) :=
  consistent_iff check_7bb08f1a1c01_1 e
example : tests check_7bb08f1a1c01_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第一条（节选）　为了加强预算的审批监督，规范预算行为，强化预算约束，确保预算执行，保障经济和社会各项事业健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_591612901918_1 : Rule :=
  ⟨"加强预算的审批监督，规范预算行为，强化预算约束，确保预算执行，保障经济和社会各项事业健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_591612901918_1 (e : Point → Fact) :
    review check_591612901918_1 e = .consistent ↔
    e (.aim check_591612901918_1.purpose) = .yes ∧ e (.localFacts check_591612901918_1.locality) = .yes ∧
    (∀ s ∈ check_591612901918_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_591612901918_1.general, e (.general s) = .yes) :=
  consistent_iff check_591612901918_1 e
example : tests check_591612901918_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第一条（节选）　为了加强政府预算执行审计监督，根据《中华人民共和国审计法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_25e18ebc5137_1 : Rule :=
  ⟨"加强政府预算执行审计监督", ["中华人民共和国审计法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_25e18ebc5137_1 (e : Point → Fact) :
    review check_25e18ebc5137_1 e = .consistent ↔
    e (.aim check_25e18ebc5137_1.purpose) = .yes ∧ e (.localFacts check_25e18ebc5137_1.locality) = .yes ∧
    (∀ s ∈ check_25e18ebc5137_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_25e18ebc5137_1.general, e (.general s) = .yes) :=
  consistent_iff check_25e18ebc5137_1 e
example : tests check_25e18ebc5137_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第一条（节选）　为了加强食品安全管理，规范食品生产加工小作坊和食品摊贩的生产经营行为，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等有关法律法规规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3a2b557dc59b_1 : Rule :=
  ⟨"加强食品安全管理，规范食品生产加工小作坊和食品摊贩的生产经营行为，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "等有关法律法规规定", "结合本省实际"⟩
theorem rule_3a2b557dc59b_1 (e : Point → Fact) :
    review check_3a2b557dc59b_1 e = .consistent ↔
    e (.aim check_3a2b557dc59b_1.purpose) = .yes ∧ e (.localFacts check_3a2b557dc59b_1.locality) = .yes ∧
    (∀ s ∈ check_3a2b557dc59b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a2b557dc59b_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a2b557dc59b_1 e
example : tests check_3a2b557dc59b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
