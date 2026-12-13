import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第一条（节选）　为了加强12345政务服务便民热线的建设管理，畅通民意诉求渠道，维护公民、法人和其他组织的合法权益，提高政务服务和社会治理水平，持续优化营商环境，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1880feb9a82f_1 : Rule :=
  ⟨"加强12345政务服务便民热线的建设管理，畅通民意诉求渠道，维护公民、法人和其他组织的合法权益，提高政务服务和社会治理水平，持续优化营商环境", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_1880feb9a82f_1 (e : Point → Fact) :
    review check_1880feb9a82f_1 e = .consistent ↔
    e (.aim check_1880feb9a82f_1.purpose) = .yes ∧ e (.localFacts check_1880feb9a82f_1.locality) = .yes ∧
    (∀ s ∈ check_1880feb9a82f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1880feb9a82f_1.general, e (.general s) = .yes) :=
  consistent_iff check_1880feb9a82f_1 e
example : tests check_1880feb9a82f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第一条（节选）　为了保护传承唐山陶瓷文化，因地制宜发展新质生产力，促进中国北方瓷都振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_138f7bc1137a_1 : Rule :=
  ⟨"保护传承唐山陶瓷文化，因地制宜发展新质生产力，促进中国北方瓷都振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_138f7bc1137a_1 (e : Point → Fact) :
    review check_138f7bc1137a_1 e = .consistent ↔
    e (.aim check_138f7bc1137a_1.purpose) = .yes ∧ e (.localFacts check_138f7bc1137a_1.locality) = .yes ∧
    (∀ s ∈ check_138f7bc1137a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_138f7bc1137a_1.general, e (.general s) = .yes) :=
  consistent_iff check_138f7bc1137a_1 e
example : tests check_138f7bc1137a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第一条（节选）　为促进企业科技进步，增强企业市场竞争能力，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》及《河北省科学技术进步条例》、《河北省企业技术进步条例》等有关法律、法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e5b6c16f48c5_1 : Rule :=
  ⟨"促进企业科技进步，增强企业市场竞争能力", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法", "河北省科学技术进步条例", "河北省企业技术进步条例"], some "等有关法律、法规规定", "结合本市实际"⟩
theorem rule_e5b6c16f48c5_1 (e : Point → Fact) :
    review check_e5b6c16f48c5_1 e = .consistent ↔
    e (.aim check_e5b6c16f48c5_1.purpose) = .yes ∧ e (.localFacts check_e5b6c16f48c5_1.locality) = .yes ∧
    (∀ s ∈ check_e5b6c16f48c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e5b6c16f48c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_e5b6c16f48c5_1 e
example : tests check_e5b6c16f48c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第一条（节选）　为了促进本市全域旅游高质量发展，有效保护和合理开发利用旅游资源，规范旅游市场，维护旅游者和旅游经营者的合法权益，建设旅游强市，依据《中华人民共和国旅游法》《河北省旅游条例》及其他有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7d91180beef9_1 : Rule :=
  ⟨"促进本市全域旅游高质量发展，有效保护和合理开发利用旅游资源，规范旅游市场，维护旅游者和旅游经营者的合法权益，建设旅游强市", ["中华人民共和国旅游法", "河北省旅游条例"], some "及其他有关法律、法规", "结合本市实际"⟩
theorem rule_7d91180beef9_1 (e : Point → Fact) :
    review check_7d91180beef9_1 e = .consistent ↔
    e (.aim check_7d91180beef9_1.purpose) = .yes ∧ e (.localFacts check_7d91180beef9_1.locality) = .yes ∧
    (∀ s ∈ check_7d91180beef9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7d91180beef9_1.general, e (.general s) = .yes) :=
  consistent_iff check_7d91180beef9_1 e
example : tests check_7d91180beef9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第一条（节选）　为促进本市公民健身活动的开展，增强全民体质，根据《中华人民共和国体育法》和《公共文化体育设施条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3a09da08384f_1 : Rule :=
  ⟨"促进本市公民健身活动的开展，增强全民体质", ["中华人民共和国体育法", "公共文化体育设施条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_3a09da08384f_1 (e : Point → Fact) :
    review check_3a09da08384f_1 e = .consistent ↔
    e (.aim check_3a09da08384f_1.purpose) = .yes ∧ e (.localFacts check_3a09da08384f_1.locality) = .yes ∧
    (∀ s ∈ check_3a09da08384f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a09da08384f_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a09da08384f_1 e
example : tests check_3a09da08384f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第一条（节选）　为加强农村公路的建设、养护和管理，促进经济和社会发展，根据《中华人民共和国公路法》《河北省公路条例》等法律、法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ac3e881e7463_1 : Rule :=
  ⟨"加强农村公路的建设、养护和管理，促进经济和社会发展", ["中华人民共和国公路法", "河北省公路条例"], some "等法律、法规规定", "结合本市实际"⟩
theorem rule_ac3e881e7463_1 (e : Point → Fact) :
    review check_ac3e881e7463_1 e = .consistent ↔
    e (.aim check_ac3e881e7463_1.purpose) = .yes ∧ e (.localFacts check_ac3e881e7463_1.locality) = .yes ∧
    (∀ s ∈ check_ac3e881e7463_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac3e881e7463_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac3e881e7463_1 e
example : tests check_ac3e881e7463_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第一条（节选）　为加强农村集体资产管理，保护农村集体资产所有者、经营者的合法权益，促进农村经济的健康发展，根据《中华人民共和国农业法》、《河北省农村集体资产管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0ddfff664a6d_1 : Rule :=
  ⟨"加强农村集体资产管理，保护农村集体资产所有者、经营者的合法权益，促进农村经济的健康发展", ["中华人民共和国农业法", "河北省农村集体资产管理条例"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_0ddfff664a6d_1 (e : Point → Fact) :
    review check_0ddfff664a6d_1 e = .consistent ↔
    e (.aim check_0ddfff664a6d_1.purpose) = .yes ∧ e (.localFacts check_0ddfff664a6d_1.locality) = .yes ∧
    (∀ s ∈ check_0ddfff664a6d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0ddfff664a6d_1.general, e (.general s) = .yes) :=
  consistent_iff check_0ddfff664a6d_1 e
example : tests check_0ddfff664a6d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第一条（节选）　为了规范出租汽车经营服务行为，保障乘客、驾驶员和经营者的合法权益，促进出租汽车行业持续健康发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_339beb2e424b_1 : Rule :=
  ⟨"规范出租汽车经营服务行为，保障乘客、驾驶员和经营者的合法权益，促进出租汽车行业持续健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_339beb2e424b_1 (e : Point → Fact) :
    review check_339beb2e424b_1 e = .consistent ↔
    e (.aim check_339beb2e424b_1.purpose) = .yes ∧ e (.localFacts check_339beb2e424b_1.locality) = .yes ∧
    (∀ s ∈ check_339beb2e424b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_339beb2e424b_1.general, e (.general s) = .yes) :=
  consistent_iff check_339beb2e424b_1 e
example : tests check_339beb2e424b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第一条（节选）　为了规范地方立法活动，健全立法制度，推进科学立法、民主立法、依法立法，提高立法质量，突出精细管用，发挥立法的引领和推动作用，加强法治唐山建设，以良法促进发展、保障善治，根据《中华人民共和国立法法》、《河北省地方立法条例》及有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f42f8f9dbd44_1 : Rule :=
  ⟨"规范地方立法活动，健全立法制度，推进科学立法、民主立法、依法立法，提高立法质量，突出精细管用，发挥立法的引领和推动作用，加强法治唐山建设，以良法促进发展、保障善治", ["中华人民共和国立法法", "河北省地方立法条例"], some "及有关法律、法规的规定", "结合本市实际"⟩
theorem rule_f42f8f9dbd44_1 (e : Point → Fact) :
    review check_f42f8f9dbd44_1 e = .consistent ↔
    e (.aim check_f42f8f9dbd44_1.purpose) = .yes ∧ e (.localFacts check_f42f8f9dbd44_1.locality) = .yes ∧
    (∀ s ∈ check_f42f8f9dbd44_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f42f8f9dbd44_1.general, e (.general s) = .yes) :=
  consistent_iff check_f42f8f9dbd44_1 e
example : tests check_f42f8f9dbd44_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第一条（节选）　为加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《河北省城乡规划条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_67ab0d795a1d_1 : Rule :=
  ⟨"加强城乡规划管理，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展", ["中华人民共和国城乡规划法", "河北省城乡规划条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_67ab0d795a1d_1 (e : Point → Fact) :
    review check_67ab0d795a1d_1 e = .consistent ↔
    e (.aim check_67ab0d795a1d_1.purpose) = .yes ∧ e (.localFacts check_67ab0d795a1d_1.locality) = .yes ∧
    (∀ s ∈ check_67ab0d795a1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67ab0d795a1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_67ab0d795a1d_1 e
example : tests check_67ab0d795a1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐环境，提高居民生活质量，保障和促进公众健康，根据《城市市容和环境卫生管理条例》、《河北省城市市容和环境卫生条例》和有关法律、法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2c9bd2872cb0_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐环境，提高居民生活质量，保障和促进公众健康", ["城市市容和环境卫生管理条例", "河北省城市市容和环境卫生条例"], some "和有关法律、法规规定", "结合本市实际"⟩
theorem rule_2c9bd2872cb0_1 (e : Point → Fact) :
    review check_2c9bd2872cb0_1 e = .consistent ↔
    e (.aim check_2c9bd2872cb0_1.purpose) = .yes ∧ e (.localFacts check_2c9bd2872cb0_1.locality) = .yes ∧
    (∀ s ∈ check_2c9bd2872cb0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2c9bd2872cb0_1.general, e (.general s) = .yes) :=
  consistent_iff check_2c9bd2872cb0_1 e
example : tests check_2c9bd2872cb0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第一条（节选）　为了加强城市绿化建设和管理，改善和保护生态环境，建设宜居城市，促进生态文明建设，根据《城市绿化条例》《河北省绿化条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5a6112abb562_1 : Rule :=
  ⟨"加强城市绿化建设和管理，改善和保护生态环境，建设宜居城市，促进生态文明建设", ["城市绿化条例", "河北省绿化条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_5a6112abb562_1 (e : Point → Fact) :
    review check_5a6112abb562_1 e = .consistent ↔
    e (.aim check_5a6112abb562_1.purpose) = .yes ∧ e (.localFacts check_5a6112abb562_1.locality) = .yes ∧
    (∀ s ∈ check_5a6112abb562_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5a6112abb562_1.general, e (.general s) = .yes) :=
  consistent_iff check_5a6112abb562_1 e
example : tests check_5a6112abb562_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文节选
第一条（节选）　为保护和改善生态环境，防治大气污染，保障公众健康，推进生态唐山建设，促进经济社会高质量发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等有关法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_30e7bc99428b_1 : Rule :=
  ⟨"保护和改善生态环境，防治大气污染，保障公众健康，推进生态唐山建设，促进经济社会高质量发展", ["中华人民共和国环境保护法", "中华人民共和国大气污染防治法", "河北省大气污染防治条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_30e7bc99428b_1 (e : Point → Fact) :
    review check_30e7bc99428b_1 e = .consistent ↔
    e (.aim check_30e7bc99428b_1.purpose) = .yes ∧ e (.localFacts check_30e7bc99428b_1.locality) = .yes ∧
    (∀ s ∈ check_30e7bc99428b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30e7bc99428b_1.general, e (.general s) = .yes) :=
  consistent_iff check_30e7bc99428b_1 e
example : tests check_30e7bc99428b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第一条（节选）　为了加强工业遗产的保护与利用，展示唐山工业文明，延续唐山中国近代工业摇篮的历史文脉，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ea45c1d5c9d0_1 : Rule :=
  ⟨"加强工业遗产的保护与利用，展示唐山工业文明，延续唐山中国近代工业摇篮的历史文脉", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_ea45c1d5c9d0_1 (e : Point → Fact) :
    review check_ea45c1d5c9d0_1 e = .consistent ↔
    e (.aim check_ea45c1d5c9d0_1.purpose) = .yes ∧ e (.localFacts check_ea45c1d5c9d0_1.locality) = .yes ∧
    (∀ s ∈ check_ea45c1d5c9d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ea45c1d5c9d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_ea45c1d5c9d0_1 e
example : tests check_ea45c1d5c9d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第一条（节选）　为加强市政工程设施建设和管理，充分发挥市政工程设施的服务功能，改善城市环境和保障公众健康，促进城市经济和社会发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_935e61382b9c_1 : Rule :=
  ⟨"加强市政工程设施建设和管理，充分发挥市政工程设施的服务功能，改善城市环境和保障公众健康，促进城市经济和社会发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_935e61382b9c_1 (e : Point → Fact) :
    review check_935e61382b9c_1 e = .consistent ↔
    e (.aim check_935e61382b9c_1.purpose) = .yes ∧ e (.localFacts check_935e61382b9c_1.locality) = .yes ∧
    (∀ s ∈ check_935e61382b9c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_935e61382b9c_1.general, e (.general s) = .yes) :=
  consistent_iff check_935e61382b9c_1 e
example : tests check_935e61382b9c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第一条（节选）　为了加强房地产交易管理，维护房地产市场秩序，规范房地产交易行为，保障房地产交易当事人的合法权益，根据《中华人民共和国民法典》《中华人民共和国城市房地产管理法》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_988c0010ec3c_1 : Rule :=
  ⟨"加强房地产交易管理，维护房地产市场秩序，规范房地产交易行为，保障房地产交易当事人的合法权益", ["中华人民共和国民法典", "中华人民共和国城市房地产管理法"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_988c0010ec3c_1 (e : Point → Fact) :
    review check_988c0010ec3c_1 e = .consistent ↔
    e (.aim check_988c0010ec3c_1.purpose) = .yes ∧ e (.localFacts check_988c0010ec3c_1.locality) = .yes ∧
    (∀ s ∈ check_988c0010ec3c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_988c0010ec3c_1.general, e (.general s) = .yes) :=
  consistent_iff check_988c0010ec3c_1 e
example : tests check_988c0010ec3c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第一条（节选）　为了加强档案工作，有效地保护和利用档案，为国民经济和社会发展服务，根据《中华人民共和国档案法》、《河北省档案工作条例》和有关法律、法规规定，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_1ee9238dac74_1 : Rule :=
  ⟨"加强档案工作，有效地保护和利用档案，为国民经济和社会发展服务", ["中华人民共和国档案法", "河北省档案工作条例"], some "和有关法律、法规规定", "结合本市实际"⟩
theorem rule_1ee9238dac74_1 (e : Point → Fact) :
    review check_1ee9238dac74_1 e = .consistent ↔
    e (.aim check_1ee9238dac74_1.purpose) = .yes ∧ e (.localFacts check_1ee9238dac74_1.locality) = .yes ∧
    (∀ s ∈ check_1ee9238dac74_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ee9238dac74_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ee9238dac74_1 e
example : tests check_1ee9238dac74_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第一条（节选）　为加强水利工程管理，充分发挥水利工程综合效益，保障人民生命财产安全，促进经济发展，根据有关法律、法规的规定，结合本市实际，制定本办法。
制定目的与概括依据核对
-/
def check_1e9999bb8be1_1 : Rule :=
  ⟨"加强水利工程管理，充分发挥水利工程综合效益，保障人民生命财产安全，促进经济发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_1e9999bb8be1_1 (e : Point → Fact) :
    review check_1e9999bb8be1_1 e = .consistent ↔
    e (.aim check_1e9999bb8be1_1.purpose) = .yes ∧ e (.localFacts check_1e9999bb8be1_1.locality) = .yes ∧
    (∀ s ∈ check_1e9999bb8be1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1e9999bb8be1_1.general, e (.general s) = .yes) :=
  consistent_iff check_1e9999bb8be1_1 e
example : tests check_1e9999bb8be1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第一条（节选）　为了加强港口管理，保护和合理开发利用港口资源，维护港口的安全与经营秩序，保障当事人的合法权益，促进港口的建设与发展，根据《中华人民共和国港口法》《河北省港口条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_931d96bd138a_1 : Rule :=
  ⟨"加强港口管理，保护和合理开发利用港口资源，维护港口的安全与经营秩序，保障当事人的合法权益，促进港口的建设与发展", ["中华人民共和国港口法", "河北省港口条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_931d96bd138a_1 (e : Point → Fact) :
    review check_931d96bd138a_1 e = .consistent ↔
    e (.aim check_931d96bd138a_1.purpose) = .yes ∧ e (.localFacts check_931d96bd138a_1.locality) = .yes ∧
    (∀ s ∈ check_931d96bd138a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_931d96bd138a_1.general, e (.general s) = .yes) :=
  consistent_iff check_931d96bd138a_1 e
example : tests check_931d96bd138a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方主体的合法权益，构建物业管理与基层治理共建共治共享格局，建设和谐宜居的高品质生活和工作环境，根据《中华人民共和国民法典》、《物业管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_25c00395baee_1 : Rule :=
  ⟨"规范物业管理活动，维护物业管理各方主体的合法权益，构建物业管理与基层治理共建共治共享格局，建设和谐宜居的高品质生活和工作环境", ["中华人民共和国民法典", "物业管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_25c00395baee_1 (e : Point → Fact) :
    review check_25c00395baee_1 e = .consistent ↔
    e (.aim check_25c00395baee_1.purpose) = .yes ∧ e (.localFacts check_25c00395baee_1.locality) = .yes ∧
    (∀ s ∈ check_25c00395baee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_25c00395baee_1.general, e (.general s) = .yes) :=
  consistent_iff check_25c00395baee_1 e
example : tests check_25c00395baee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第一条（节选）　为了全面贯彻落实习近平生态文明思想，保护和改善生态环境，保障公众健康，促进人与自然和谐共生，满足人民日益增长的优美生态环境需要，推进生态文明建设，推动绿色发展高质量发展，根据《中华人民共和国环境保护法》《河北省生态环境保护条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f9474c35c808_1 : Rule :=
  ⟨"全面贯彻落实习近平生态文明思想，保护和改善生态环境，保障公众健康，促进人与自然和谐共生，满足人民日益增长的优美生态环境需要，推进生态文明建设，推动绿色发展高质量发展", ["中华人民共和国环境保护法", "河北省生态环境保护条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_f9474c35c808_1 (e : Point → Fact) :
    review check_f9474c35c808_1 e = .consistent ↔
    e (.aim check_f9474c35c808_1.purpose) = .yes ∧ e (.localFacts check_f9474c35c808_1.locality) = .yes ∧
    (∀ s ∈ check_f9474c35c808_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f9474c35c808_1.general, e (.general s) = .yes) :=
  consistent_iff check_f9474c35c808_1 e
example : tests check_f9474c35c808_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第一条（节选）　为了促进社会信用建设，创新社会治理机制，优化营商环境，提高全市社会诚信意识和信用水平，弘扬社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a34b40b41280_1 : Rule :=
  ⟨"促进社会信用建设，创新社会治理机制，优化营商环境，提高全市社会诚信意识和信用水平，弘扬社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a34b40b41280_1 (e : Point → Fact) :
    review check_a34b40b41280_1 e = .consistent ↔
    e (.aim check_a34b40b41280_1.purpose) = .yes ∧ e (.localFacts check_a34b40b41280_1.locality) = .yes ∧
    (∀ s ∈ check_a34b40b41280_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a34b40b41280_1.general, e (.general s) = .yes) :=
  consistent_iff check_a34b40b41280_1 e
example : tests check_a34b40b41280_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第一条（节选）　为规范工资集体协商行为，保障劳动关系双方的合法权益，促进劳动关系的和谐稳定，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》《河北省企业集体协商条例》等法律法规的有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_eebbfd0624f9_1 : Rule :=
  ⟨"规范工资集体协商行为，保障劳动关系双方的合法权益，促进劳动关系的和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法", "河北省企业集体协商条例"], some "等法律法规的有关规定", "结合本市实际"⟩
theorem rule_eebbfd0624f9_1 (e : Point → Fact) :
    review check_eebbfd0624f9_1 e = .consistent ↔
    e (.aim check_eebbfd0624f9_1.purpose) = .yes ∧ e (.localFacts check_eebbfd0624f9_1.locality) = .yes ∧
    (∀ s ∈ check_eebbfd0624f9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eebbfd0624f9_1.general, e (.general s) = .yes) :=
  consistent_iff check_eebbfd0624f9_1 e
example : tests check_eebbfd0624f9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第一条（节选）　为了促进节约用水，保护和合理利用水资源，建设节水型社会，推动经济社会高质量发展，根据《中华人民共和国水法》、《河北省节约用水条例》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_70c5c3eef338_1 : Rule :=
  ⟨"促进节约用水，保护和合理利用水资源，建设节水型社会，推动经济社会高质量发展", ["中华人民共和国水法", "河北省节约用水条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_70c5c3eef338_1 (e : Point → Fact) :
    review check_70c5c3eef338_1 e = .consistent ↔
    e (.aim check_70c5c3eef338_1.purpose) = .yes ∧ e (.localFacts check_70c5c3eef338_1.locality) = .yes ∧
    (∀ s ∈ check_70c5c3eef338_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_70c5c3eef338_1.general, e (.general s) = .yes) :=
  consistent_iff check_70c5c3eef338_1 e
example : tests check_70c5c3eef338_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第一条（节选）　为保障邮政普遍服务，加强对邮政市场的监督管理，维护用户合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》、《河北省邮政条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6489091798a8_1 : Rule :=
  ⟨"保障邮政普遍服务，加强对邮政市场的监督管理，维护用户合法权益，促进邮政业健康发展", ["中华人民共和国邮政法", "河北省邮政条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_6489091798a8_1 (e : Point → Fact) :
    review check_6489091798a8_1 e = .consistent ↔
    e (.aim check_6489091798a8_1.purpose) = .yes ∧ e (.localFacts check_6489091798a8_1.locality) = .yes ∧
    (∀ s ∈ check_6489091798a8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6489091798a8_1.general, e (.general s) = .yes) :=
  consistent_iff check_6489091798a8_1 e
example : tests check_6489091798a8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
