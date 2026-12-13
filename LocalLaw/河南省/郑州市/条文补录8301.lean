import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第一条（节选）　为了规范不动产登记服务行为，提高不动产登记服务质量和效率，保护不动产权利人合法权益，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6aed884532a2_1 : Rule :=
  ⟨"规范不动产登记服务行为，提高不动产登记服务质量和效率，保护不动产权利人合法权益", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6aed884532a2_1 (e : Point → Fact) :
    review check_6aed884532a2_1 e = .consistent ↔
    e (.aim check_6aed884532a2_1.purpose) = .yes ∧ e (.localFacts check_6aed884532a2_1.locality) = .yes ∧
    (∀ s ∈ check_6aed884532a2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6aed884532a2_1.general, e (.general s) = .yes) :=
  consistent_iff check_6aed884532a2_1 e
example : tests check_6aed884532a2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第一条（节选）　为激励发明创造，推动专利实施，加强专利保护，促进科学技术进步和经济社会发展，根据《中华人民共和国专利法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9e9baa383560_1 : Rule :=
  ⟨"激励发明创造，推动专利实施，加强专利保护，促进科学技术进步和经济社会发展", ["中华人民共和国专利法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_9e9baa383560_1 (e : Point → Fact) :
    review check_9e9baa383560_1 e = .consistent ↔
    e (.aim check_9e9baa383560_1.purpose) = .yes ∧ e (.localFacts check_9e9baa383560_1.locality) = .yes ∧
    (∀ s ∈ check_9e9baa383560_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9e9baa383560_1.general, e (.general s) = .yes) :=
  consistent_iff check_9e9baa383560_1 e
example : tests check_9e9baa383560_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第一条（节选）　为了规范会展活动，打造国际会展名城，促进会展业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a8758115b564_1 : Rule :=
  ⟨"规范会展活动，打造国际会展名城，促进会展业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a8758115b564_1 (e : Point → Fact) :
    review check_a8758115b564_1 e = .consistent ↔
    e (.aim check_a8758115b564_1.purpose) = .yes ∧ e (.localFacts check_a8758115b564_1.locality) = .yes ∧
    (∀ s ∈ check_a8758115b564_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a8758115b564_1.general, e (.general s) = .yes) :=
  consistent_iff check_a8758115b564_1 e
example : tests check_a8758115b564_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第一条（节选）　为规范劳动用工行为，保护劳动者和用人单位的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国就业促进法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2dff372d98cb_1 : Rule :=
  ⟨"规范劳动用工行为，保护劳动者和用人单位的合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国就业促进法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_2dff372d98cb_1 (e : Point → Fact) :
    review check_2dff372d98cb_1 e = .consistent ↔
    e (.aim check_2dff372d98cb_1.purpose) = .yes ∧ e (.localFacts check_2dff372d98cb_1.locality) = .yes ∧
    (∀ s ∈ check_2dff372d98cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2dff372d98cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_2dff372d98cb_1 e
example : tests check_2dff372d98cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第一条（节选）　为保障公民人身安全和健康，加强城市养犬管理，规范城市养犬行为，维护城市环境卫生和社会公共秩序，根据有关法律、法规规定，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_09c82f26625d_1 : Rule :=
  ⟨"保障公民人身安全和健康，加强城市养犬管理，规范城市养犬行为，维护城市环境卫生和社会公共秩序", [], some "有关法律、法规规定", "结合本市实际情况"⟩
theorem rule_09c82f26625d_1 (e : Point → Fact) :
    review check_09c82f26625d_1 e = .consistent ↔
    e (.aim check_09c82f26625d_1.purpose) = .yes ∧ e (.localFacts check_09c82f26625d_1.locality) = .yes ∧
    (∀ s ∈ check_09c82f26625d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_09c82f26625d_1.general, e (.general s) = .yes) :=
  consistent_iff check_09c82f26625d_1 e
example : tests check_09c82f26625d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第一条（节选）　为规范城市房地产开发经营行为，加强对城市房地产开发经营活动的监督管理，促进房地产业健康发展，根据《中华人民共和国城市房地产管理法》、《城市房地产开发经营管理条例》、《河南省城市房地产开发经营管理条例》等有关法律、法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5ff23682b654_1 : Rule :=
  ⟨"规范城市房地产开发经营行为，加强对城市房地产开发经营活动的监督管理，促进房地产业健康发展", ["中华人民共和国城市房地产管理法", "城市房地产开发经营管理条例", "河南省城市房地产开发经营管理条例"], some "等有关法律、法规规定", "结合本市实际"⟩
theorem rule_5ff23682b654_1 (e : Point → Fact) :
    review check_5ff23682b654_1 e = .consistent ↔
    e (.aim check_5ff23682b654_1.purpose) = .yes ∧ e (.localFacts check_5ff23682b654_1.locality) = .yes ∧
    (∀ s ∈ check_5ff23682b654_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5ff23682b654_1.general, e (.general s) = .yes) :=
  consistent_iff check_5ff23682b654_1 e
example : tests check_5ff23682b654_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第一条（节选）　为了规范城市更新活动，完善城市功能，提升城市品质，提高城市资源利用效率，打造宜居、韧性、智慧城市，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_acfc08276f16_1 : Rule :=
  ⟨"规范城市更新活动，完善城市功能，提升城市品质，提高城市资源利用效率，打造宜居、韧性、智慧城市", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_acfc08276f16_1 (e : Point → Fact) :
    review check_acfc08276f16_1 e = .consistent ↔
    e (.aim check_acfc08276f16_1.purpose) = .yes ∧ e (.localFacts check_acfc08276f16_1.locality) = .yes ∧
    (∀ s ∈ check_acfc08276f16_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_acfc08276f16_1.general, e (.general s) = .yes) :=
  consistent_iff check_acfc08276f16_1 e
example : tests check_acfc08276f16_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第一条（节选）　为加强市区滨河公园的建设和管理，给市民提供优美整洁的游憩场所，根据有关法律、法规规定，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_2e5743afd033_1 : Rule :=
  ⟨"加强市区滨河公园的建设和管理，给市民提供优美整洁的游憩场所", [], some "有关法律、法规规定", "结合本市实际情况"⟩
theorem rule_2e5743afd033_1 (e : Point → Fact) :
    review check_2e5743afd033_1 e = .consistent ↔
    e (.aim check_2e5743afd033_1.purpose) = .yes ∧ e (.localFacts check_2e5743afd033_1.locality) = .yes ∧
    (∀ s ∈ check_2e5743afd033_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e5743afd033_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e5743afd033_1 e
example : tests check_2e5743afd033_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第一条（节选）　为加强市政工程设施管理，使其充分发挥效益，更好地为城市生产、生活服务，根据有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_dacd27a390c5_1 : Rule :=
  ⟨"加强市政工程设施管理，使其充分发挥效益，更好地为城市生产、生活服务", [], some "有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_dacd27a390c5_1 (e : Point → Fact) :
    review check_dacd27a390c5_1 e = .consistent ↔
    e (.aim check_dacd27a390c5_1.purpose) = .yes ∧ e (.localFacts check_dacd27a390c5_1.locality) = .yes ∧
    (∀ s ∈ check_dacd27a390c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dacd27a390c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_dacd27a390c5_1 e
example : tests check_dacd27a390c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬中华传统美德，引导和促进文明行为，提升公民道德素质和社会文明水平，推进城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e743afd45c70_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬中华传统美德，引导和促进文明行为，提升公民道德素质和社会文明水平，推进城乡文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e743afd45c70_1 (e : Point → Fact) :
    review check_e743afd45c70_1 e = .consistent ↔
    e (.aim check_e743afd45c70_1.purpose) = .yes ∧ e (.localFacts check_e743afd45c70_1.locality) = .yes ∧
    (∀ s ∈ check_e743afd45c70_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e743afd45c70_1.general, e (.general s) = .yes) :=
  consistent_iff check_e743afd45c70_1 e
example : tests check_e743afd45c70_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第一条（节选）　为加强对涉案物品价格鉴证的管理，规范涉案物品价格鉴证行为，维护国家利益，保护当事人的合法权益，根据《中华人民共和国价格法》和有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_0db41c3d6b38_1 : Rule :=
  ⟨"加强对涉案物品价格鉴证的管理，规范涉案物品价格鉴证行为，维护国家利益，保护当事人的合法权益", ["中华人民共和国价格法"], some "和有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_0db41c3d6b38_1 (e : Point → Fact) :
    review check_0db41c3d6b38_1 e = .consistent ↔
    e (.aim check_0db41c3d6b38_1.purpose) = .yes ∧ e (.localFacts check_0db41c3d6b38_1.locality) = .yes ∧
    (∀ s ∈ check_0db41c3d6b38_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0db41c3d6b38_1.general, e (.general s) = .yes) :=
  consistent_iff check_0db41c3d6b38_1 e
example : tests check_0db41c3d6b38_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第一条（节选）　为依法确认土地所有权和使用权，处理土地权属争议，保护土地所有者和使用者的合法权益，根据《中华人民共和国土地管理法》、《河南省＜土地管理法＞实施办法》及有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_3a24525bf72e_1 : Rule :=
  ⟨"依法确认土地所有权和使用权，处理土地权属争议，保护土地所有者和使用者的合法权益", ["中华人民共和国土地管理法", "河南省＜土地管理法＞实施办法"], some "及有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_3a24525bf72e_1 (e : Point → Fact) :
    review check_3a24525bf72e_1 e = .consistent ↔
    e (.aim check_3a24525bf72e_1.purpose) = .yes ∧ e (.localFacts check_3a24525bf72e_1.locality) = .yes ∧
    (∀ s ∈ check_3a24525bf72e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a24525bf72e_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a24525bf72e_1 e
example : tests check_3a24525bf72e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第一条（节选）　为保障对科学技术的投入，规范科技资金管理，提高科技资金使用效益，推动科技成果转化，加速科学技术进步，促进经济建设和社会发展，根据《中华人民共和国科学技术进步法》、《中华人民共和国科技成果转化法》和有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_f1bcee1d83e9_1 : Rule :=
  ⟨"保障对科学技术的投入，规范科技资金管理，提高科技资金使用效益，推动科技成果转化，加速科学技术进步，促进经济建设和社会发展", ["中华人民共和国科学技术进步法", "中华人民共和国科技成果转化法"], some "和有关法律、法规", "结合本市实际情况"⟩
theorem rule_f1bcee1d83e9_1 (e : Point → Fact) :
    review check_f1bcee1d83e9_1 e = .consistent ↔
    e (.aim check_f1bcee1d83e9_1.purpose) = .yes ∧ e (.localFacts check_f1bcee1d83e9_1.locality) = .yes ∧
    (∀ s ∈ check_f1bcee1d83e9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f1bcee1d83e9_1.general, e (.general s) = .yes) :=
  consistent_iff check_f1bcee1d83e9_1 e
example : tests check_f1bcee1d83e9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《郑州市规范城市客运行为若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01858153327f0c1c
原文节选
第一条（节选）　为了规范本市客运市场秩序，保障客运安全和乘客合法权益，依法查处非法客运行为，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_655318b15074_1 : Rule :=
  ⟨"规范本市客运市场秩序，保障客运安全和乘客合法权益，依法查处非法客运行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_655318b15074_1 (e : Point → Fact) :
    review check_655318b15074_1 e = .consistent ↔
    e (.aim check_655318b15074_1.purpose) = .yes ∧ e (.localFacts check_655318b15074_1.locality) = .yes ∧
    (∀ s ∈ check_655318b15074_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_655318b15074_1.general, e (.general s) = .yes) :=
  consistent_iff check_655318b15074_1 e
example : tests check_655318b15074_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
