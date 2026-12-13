import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第一条（节选）　为了规范住房租赁行为，保障住房租赁当事人合法权益，促进住房租赁市场健康发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6d3113ccfabc_1 : Rule :=
  ⟨"规范住房租赁行为，保障住房租赁当事人合法权益，促进住房租赁市场健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6d3113ccfabc_1 (e : Point → Fact) :
    review check_6d3113ccfabc_1 e = .consistent ↔
    e (.aim check_6d3113ccfabc_1.purpose) = .yes ∧ e (.localFacts check_6d3113ccfabc_1.locality) = .yes ∧
    (∀ s ∈ check_6d3113ccfabc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6d3113ccfabc_1.general, e (.general s) = .yes) :=
  consistent_iff check_6d3113ccfabc_1 e
example : tests check_6d3113ccfabc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第一条（节选）　为了促进革命老区经济社会发展，根据《湖北省促进革命老区发展条例》等有关规定，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_c3fad2fc045b_1 : Rule :=
  ⟨"促进革命老区经济社会发展", ["湖北省促进革命老区发展条例"], some "等有关规定", "结合本市实际"⟩
theorem rule_c3fad2fc045b_1 (e : Point → Fact) :
    review check_c3fad2fc045b_1 e = .consistent ↔
    e (.aim check_c3fad2fc045b_1.purpose) = .yes ∧ e (.localFacts check_c3fad2fc045b_1.locality) = .yes ∧
    (∀ s ∈ check_c3fad2fc045b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c3fad2fc045b_1.general, e (.general s) = .yes) :=
  consistent_iff check_c3fad2fc045b_1 e
example : tests check_c3fad2fc045b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护公共秩序和市容环境，保障公众人身安全和身体健康，提升城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c6901a439bd2_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护公共秩序和市容环境，保障公众人身安全和身体健康，提升城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c6901a439bd2_1 (e : Point → Fact) :
    review check_c6901a439bd2_1 e = .consistent ↔
    e (.aim check_c6901a439bd2_1.purpose) = .yes ∧ e (.localFacts check_c6901a439bd2_1.locality) = .yes ∧
    (∀ s ∈ check_c6901a439bd2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c6901a439bd2_1.general, e (.general s) = .yes) :=
  consistent_iff check_c6901a439bd2_1 e
example : tests check_c6901a439bd2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第一条（节选）　为了科学制定和严格实施城乡规划，根据《中华人民共和国城乡规划法》、《湖北省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_052e8e0f0cf3_1 : Rule :=
  ⟨"科学制定和严格实施城乡规划", ["中华人民共和国城乡规划法", "湖北省城乡规划条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_052e8e0f0cf3_1 (e : Point → Fact) :
    review check_052e8e0f0cf3_1 e = .consistent ↔
    e (.aim check_052e8e0f0cf3_1.purpose) = .yes ∧ e (.localFacts check_052e8e0f0cf3_1.locality) = .yes ∧
    (∀ s ∈ check_052e8e0f0cf3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_052e8e0f0cf3_1.general, e (.general s) = .yes) :=
  consistent_iff check_052e8e0f0cf3_1 e
example : tests check_052e8e0f0cf3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第一条（节选）　为了加强城市公园建设和管理，保护和改善生态环境，美化城市，增进公民身心健康，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2312fd1bb6b7_1 : Rule :=
  ⟨"加强城市公园建设和管理，保护和改善生态环境，美化城市，增进公民身心健康", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_2312fd1bb6b7_1 (e : Point → Fact) :
    review check_2312fd1bb6b7_1 e = .consistent ↔
    e (.aim check_2312fd1bb6b7_1.purpose) = .yes ∧ e (.localFacts check_2312fd1bb6b7_1.locality) = .yes ∧
    (∀ s ∈ check_2312fd1bb6b7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2312fd1bb6b7_1.general, e (.general s) = .yes) :=
  consistent_iff check_2312fd1bb6b7_1 e
example : tests check_2312fd1bb6b7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第一条（节选）　为了加快推进生态文明建设，保护生态环境，彰显本市山水资源特色，防止城市无序建设，实现经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2d0221cc7fc0_1 : Rule :=
  ⟨"加快推进生态文明建设，保护生态环境，彰显本市山水资源特色，防止城市无序建设，实现经济社会全面协调可持续发展", ["中华人民共和国城乡规划法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_2d0221cc7fc0_1 (e : Point → Fact) :
    review check_2d0221cc7fc0_1 e = .consistent ↔
    e (.aim check_2d0221cc7fc0_1.purpose) = .yes ∧ e (.localFacts check_2d0221cc7fc0_1.locality) = .yes ∧
    (∀ s ∈ check_2d0221cc7fc0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2d0221cc7fc0_1.general, e (.general s) = .yes) :=
  consistent_iff check_2d0221cc7fc0_1 e
example : tests check_2d0221cc7fc0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第一条（节选）　为了促进纠纷有效化解，增进社会和谐，维护公平正义，推动形成共建共治共享的社会治理格局，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a15f76180be2_1 : Rule :=
  ⟨"促进纠纷有效化解，增进社会和谐，维护公平正义，推动形成共建共治共享的社会治理格局", [], some "有关法律法规规定", "结合本市实际"⟩
theorem rule_a15f76180be2_1 (e : Point → Fact) :
    review check_a15f76180be2_1 e = .consistent ↔
    e (.aim check_a15f76180be2_1.purpose) = .yes ∧ e (.localFacts check_a15f76180be2_1.locality) = .yes ∧
    (∀ s ∈ check_a15f76180be2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a15f76180be2_1.general, e (.general s) = .yes) :=
  consistent_iff check_a15f76180be2_1 e
example : tests check_a15f76180be2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第一条（节选）　为了促进中小企业健康发展，根据《中华人民共和国中小企业促进法》的有关规定，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_c73a0e131120_1 : Rule :=
  ⟨"促进中小企业健康发展", ["中华人民共和国中小企业促进法"], none, "结合本市实际"⟩
theorem rule_c73a0e131120_1 (e : Point → Fact) :
    review check_c73a0e131120_1 e = .consistent ↔
    e (.aim check_c73a0e131120_1.purpose) = .yes ∧ e (.localFacts check_c73a0e131120_1.locality) = .yes ∧
    (∀ s ∈ check_c73a0e131120_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c73a0e131120_1.general, e (.general s) = .yes) :=
  consistent_iff check_c73a0e131120_1 e
example : tests check_c73a0e131120_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第一条（节选）　为了加强工会审计工作，规范工会审计行为，提高工会经费使用效益，维护工会资产安全，根据《中华人民共和国工会法》、《中华人民共和国审计法》、《湖北省实施〈中华人民共和国工会法〉办法》、《武汉市工会条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c6bac84f89d1_1 : Rule :=
  ⟨"加强工会审计工作，规范工会审计行为，提高工会经费使用效益，维护工会资产安全", ["中华人民共和国工会法", "中华人民共和国审计法", "湖北省实施〈中华人民共和国工会法〉办法", "武汉市工会条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c6bac84f89d1_1 (e : Point → Fact) :
    review check_c6bac84f89d1_1 e = .consistent ↔
    e (.aim check_c6bac84f89d1_1.purpose) = .yes ∧ e (.localFacts check_c6bac84f89d1_1.locality) = .yes ∧
    (∀ s ∈ check_c6bac84f89d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c6bac84f89d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_c6bac84f89d1_1 e
example : tests check_c6bac84f89d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第一条（节选）　为加强建筑节能与新型墙体材料的应用管理，降低建筑使用能耗，提高能源利用效率，发展新型墙体材料，保护土地资源和生态环境，促进全市经济和社会可持续发展，根据《中华人民共和国节约能源法》、《中华人民共和国建筑法》、《建设工程质量管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_72b048b017f6_1 : Rule :=
  ⟨"加强建筑节能与新型墙体材料的应用管理，降低建筑使用能耗，提高能源利用效率，发展新型墙体材料，保护土地资源和生态环境，促进全市经济和社会可持续发展", ["中华人民共和国节约能源法", "中华人民共和国建筑法", "建设工程质量管理条例"], some "和其他有关法律、法规", "结合本市实际"⟩
theorem rule_72b048b017f6_1 (e : Point → Fact) :
    review check_72b048b017f6_1 e = .consistent ↔
    e (.aim check_72b048b017f6_1.purpose) = .yes ∧ e (.localFacts check_72b048b017f6_1.locality) = .yes ∧
    (∀ s ∈ check_72b048b017f6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72b048b017f6_1.general, e (.general s) = .yes) :=
  consistent_iff check_72b048b017f6_1 e
example : tests check_72b048b017f6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第一条（节选）　为了满足人民群众托育服务需求，完善托育服务体系，规范托育服务行为，促进托育服务高质量发展，保障婴幼儿健康成长，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a361da0f0272_1 : Rule :=
  ⟨"满足人民群众托育服务需求，完善托育服务体系，规范托育服务行为，促进托育服务高质量发展，保障婴幼儿健康成长", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_a361da0f0272_1 (e : Point → Fact) :
    review check_a361da0f0272_1 e = .consistent ↔
    e (.aim check_a361da0f0272_1.purpose) = .yes ∧ e (.localFacts check_a361da0f0272_1.locality) = .yes ∧
    (∀ s ∈ check_a361da0f0272_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a361da0f0272_1.general, e (.general s) = .yes) :=
  consistent_iff check_a361da0f0272_1 e
example : tests check_a361da0f0272_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第一条（节选）　为了加速科技成果转化，促进技术市场健康发展，保障技术交易当事人的合法权益，推动技术进步和经济发展，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》和《中华人民共和国民法典》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_95c40482375e_1 : Rule :=
  ⟨"加速科技成果转化，促进技术市场健康发展，保障技术交易当事人的合法权益，推动技术进步和经济发展", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法", "中华人民共和国民法典"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_95c40482375e_1 (e : Point → Fact) :
    review check_95c40482375e_1 e = .consistent ↔
    e (.aim check_95c40482375e_1.purpose) = .yes ∧ e (.localFacts check_95c40482375e_1.locality) = .yes ∧
    (∀ s ∈ check_95c40482375e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_95c40482375e_1.general, e (.general s) = .yes) :=
  consistent_iff check_95c40482375e_1 e
example : tests check_95c40482375e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第一条（节选）　为引导和规范市民行为，培育和践行社会主义核心价值观，推进城市文明建设，提升城市文明水平，依据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5d0326d43d71_1 : Rule :=
  ⟨"引导和规范市民行为，培育和践行社会主义核心价值观，推进城市文明建设，提升城市文明水平", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_5d0326d43d71_1 (e : Point → Fact) :
    review check_5d0326d43d71_1 e = .consistent ↔
    e (.aim check_5d0326d43d71_1.purpose) = .yes ∧ e (.localFacts check_5d0326d43d71_1.locality) = .yes ∧
    (∀ s ∈ check_5d0326d43d71_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5d0326d43d71_1.general, e (.general s) = .yes) :=
  consistent_iff check_5d0326d43d71_1 e
example : tests check_5d0326d43d71_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第一条（节选）　为加强文物保护，根据《中华人民共和国文物保护法》和有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_11341d9b6433_1 : Rule :=
  ⟨"加强文物保护", ["中华人民共和国文物保护法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_11341d9b6433_1 (e : Point → Fact) :
    review check_11341d9b6433_1 e = .consistent ↔
    e (.aim check_11341d9b6433_1.purpose) = .yes ∧ e (.localFacts check_11341d9b6433_1.locality) = .yes ∧
    (∀ s ∈ check_11341d9b6433_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_11341d9b6433_1.general, e (.general s) = .yes) :=
  consistent_iff check_11341d9b6433_1 e
example : tests check_11341d9b6433_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第一条（节选）　为了促进智能网联汽车产业高质量发展，推动创新应用，强化安全保障，加快培育汽车产业领域新质生产力，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b436d893e56e_1 : Rule :=
  ⟨"促进智能网联汽车产业高质量发展，推动创新应用，强化安全保障，加快培育汽车产业领域新质生产力", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b436d893e56e_1 (e : Point → Fact) :
    review check_b436d893e56e_1 e = .consistent ↔
    e (.aim check_b436d893e56e_1.purpose) = .yes ∧ e (.localFacts check_b436d893e56e_1.locality) = .yes ∧
    (∀ s ∈ check_b436d893e56e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b436d893e56e_1.general, e (.general s) = .yes) :=
  consistent_iff check_b436d893e56e_1 e
example : tests check_b436d893e56e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第一条（节选）　为了加强对档案的管理，有效地保护和利用档案，为国民经济和社会发展服务，根据《中华人民共和国档案法》、《湖北省档案管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2b7db9dc2ddb_1 : Rule :=
  ⟨"加强对档案的管理，有效地保护和利用档案，为国民经济和社会发展服务", ["中华人民共和国档案法", "湖北省档案管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_2b7db9dc2ddb_1 (e : Point → Fact) :
    review check_2b7db9dc2ddb_1 e = .consistent ↔
    e (.aim check_2b7db9dc2ddb_1.purpose) = .yes ∧ e (.localFacts check_2b7db9dc2ddb_1.locality) = .yes ∧
    (∀ s ∈ check_2b7db9dc2ddb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2b7db9dc2ddb_1.general, e (.general s) = .yes) :=
  consistent_iff check_2b7db9dc2ddb_1 e
example : tests check_2b7db9dc2ddb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第一条（节选）　为了促进爱国卫生工作，动员全社会参与爱国卫生运动，保障公民身心健康，加强生态文明建设，实践健康城市理念，推动经济社会协调发展，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bdb807bda002_1 : Rule :=
  ⟨"促进爱国卫生工作，动员全社会参与爱国卫生运动，保障公民身心健康，加强生态文明建设，实践健康城市理念，推动经济社会协调发展", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_bdb807bda002_1 (e : Point → Fact) :
    review check_bdb807bda002_1 e = .consistent ↔
    e (.aim check_bdb807bda002_1.purpose) = .yes ∧ e (.localFacts check_bdb807bda002_1.locality) = .yes ∧
    (∀ s ∈ check_bdb807bda002_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bdb807bda002_1.general, e (.general s) = .yes) :=
  consistent_iff check_bdb807bda002_1 e
example : tests check_bdb807bda002_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第一条（节选）　为了鼓励见义勇为，保护见义勇为人员的合法权益，弘扬社会正气，践行社会主义核心价值观，促进社会主义精神文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1de8a7f27c28_1 : Rule :=
  ⟨"鼓励见义勇为，保护见义勇为人员的合法权益，弘扬社会正气，践行社会主义核心价值观，促进社会主义精神文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1de8a7f27c28_1 (e : Point → Fact) :
    review check_1de8a7f27c28_1 e = .consistent ↔
    e (.aim check_1de8a7f27c28_1.purpose) = .yes ∧ e (.localFacts check_1de8a7f27c28_1.locality) = .yes ∧
    (∀ s ∈ check_1de8a7f27c28_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1de8a7f27c28_1.general, e (.general s) = .yes) :=
  consistent_iff check_1de8a7f27c28_1 e
example : tests check_1de8a7f27c28_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第一条（节选）　为了加强预算审查监督，规范预算行为，强化预算约束，提高预算绩效，保障和促进经济社会持续健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_335eeeeaddca_1 : Rule :=
  ⟨"加强预算审查监督，规范预算行为，强化预算约束，提高预算绩效，保障和促进经济社会持续健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_335eeeeaddca_1 (e : Point → Fact) :
    review check_335eeeeaddca_1 e = .consistent ↔
    e (.aim check_335eeeeaddca_1.purpose) = .yes ∧ e (.localFacts check_335eeeeaddca_1.locality) = .yes ∧
    (∀ s ∈ check_335eeeeaddca_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_335eeeeaddca_1.general, e (.general s) = .yes) :=
  consistent_iff check_335eeeeaddca_1 e
example : tests check_335eeeeaddca_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
