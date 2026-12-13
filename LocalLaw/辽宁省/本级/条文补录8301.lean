import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第一条（节选）　为了做好代表建议、批评和意见的办理工作，保证代表依法行使职权，履行代表义务，发挥代表作用，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际情况，制定本条例。
制定目的与具名依据核对
-/
def check_e9a340d2d2fb_1 : Rule :=
  ⟨"做好代表建议、批评和意见的办理工作，保证代表依法行使职权，履行代表义务，发挥代表作用", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], none, "结合本省实际情况"⟩
theorem rule_e9a340d2d2fb_1 (e : Point → Fact) :
    review check_e9a340d2d2fb_1 e = .consistent ↔
    e (.aim check_e9a340d2d2fb_1.purpose) = .yes ∧ e (.localFacts check_e9a340d2d2fb_1.locality) = .yes ∧
    (∀ s ∈ check_e9a340d2d2fb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e9a340d2d2fb_1.general, e (.general s) = .yes) :=
  consistent_iff check_e9a340d2d2fb_1 e
example : tests check_e9a340d2d2fb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第一条（节选）　为了规范工资集体协商行为，保障企业和职工的合法权益，维护劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国工会法》、《中华人民共和国劳动合同法》和《中华人民共和国劳动争议调解仲裁法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_872e9c994410_1 : Rule :=
  ⟨"规范工资集体协商行为，保障企业和职工的合法权益，维护劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国工会法", "中华人民共和国劳动合同法", "中华人民共和国劳动争议调解仲裁法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_872e9c994410_1 (e : Point → Fact) :
    review check_872e9c994410_1 e = .consistent ↔
    e (.aim check_872e9c994410_1.purpose) = .yes ∧ e (.localFacts check_872e9c994410_1.locality) = .yes ∧
    (∀ s ∈ check_872e9c994410_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_872e9c994410_1.general, e (.general s) = .yes) :=
  consistent_iff check_872e9c994410_1 e
example : tests check_872e9c994410_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_484b83c44705_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_484b83c44705_1 (e : Point → Fact) :
    review check_484b83c44705_1 e = .consistent ↔
    e (.aim check_484b83c44705_1.purpose) = .yes ∧ e (.localFacts check_484b83c44705_1.locality) = .yes ∧
    (∀ s ∈ check_484b83c44705_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_484b83c44705_1.general, e (.general s) = .yes) :=
  consistent_iff check_484b83c44705_1 e
example : tests check_484b83c44705_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第一条（节选）　为了积极应对人口老龄化，完善养老服务体系，规范养老服务工作，促进养老服务高质量发展，满足养老服务需求，增进老年人福祉，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a83ad8cdf931_1 : Rule :=
  ⟨"积极应对人口老龄化，完善养老服务体系，规范养老服务工作，促进养老服务高质量发展，满足养老服务需求，增进老年人福祉", ["中华人民共和国老年人权益保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a83ad8cdf931_1 (e : Point → Fact) :
    review check_a83ad8cdf931_1 e = .consistent ↔
    e (.aim check_a83ad8cdf931_1.purpose) = .yes ∧ e (.localFacts check_a83ad8cdf931_1.locality) = .yes ∧
    (∀ s ∈ check_a83ad8cdf931_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a83ad8cdf931_1.general, e (.general s) = .yes) :=
  consistent_iff check_a83ad8cdf931_1 e
example : tests check_a83ad8cdf931_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第一条（节选）　为了规范劳动监察行为，保护劳动者和用人单位的合法权益，维护社会劳动秩序，根据《中华人民共和国劳动法》和有关法律、法规，结合我省实际，制定本条例。
制定目的与混合依据核对
-/
def check_507fe8d4dca0_1 : Rule :=
  ⟨"规范劳动监察行为，保护劳动者和用人单位的合法权益，维护社会劳动秩序", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合我省实际"⟩
theorem rule_507fe8d4dca0_1 (e : Point → Fact) :
    review check_507fe8d4dca0_1 e = .consistent ↔
    e (.aim check_507fe8d4dca0_1.purpose) = .yes ∧ e (.localFacts check_507fe8d4dca0_1.locality) = .yes ∧
    (∀ s ∈ check_507fe8d4dca0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_507fe8d4dca0_1.general, e (.general s) = .yes) :=
  consistent_iff check_507fe8d4dca0_1 e
example : tests check_507fe8d4dca0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第一条（节选）　为了规范反走私综合治理工作，预防和惩治走私行为，维护社会主义市场经济秩序，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_cbac84cf4eac_1 : Rule :=
  ⟨"规范反走私综合治理工作，预防和惩治走私行为，维护社会主义市场经济秩序", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_cbac84cf4eac_1 (e : Point → Fact) :
    review check_cbac84cf4eac_1 e = .consistent ↔
    e (.aim check_cbac84cf4eac_1.purpose) = .yes ∧ e (.localFacts check_cbac84cf4eac_1.locality) = .yes ∧
    (∀ s ∈ check_cbac84cf4eac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cbac84cf4eac_1.general, e (.general s) = .yes) :=
  consistent_iff check_cbac84cf4eac_1 e
example : tests check_cbac84cf4eac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第一条（节选）　为了促进城镇绿化事业的发展，保护和改善生态环境，建设宜居城镇，增进人民身心健康，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6dc80aa549da_1 : Rule :=
  ⟨"促进城镇绿化事业的发展，保护和改善生态环境，建设宜居城镇，增进人民身心健康", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_6dc80aa549da_1 (e : Point → Fact) :
    review check_6dc80aa549da_1 e = .consistent ↔
    e (.aim check_6dc80aa549da_1.purpose) = .yes ∧ e (.localFacts check_6dc80aa549da_1.locality) = .yes ∧
    (∀ s ∈ check_6dc80aa549da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6dc80aa549da_1.general, e (.general s) = .yes) :=
  consistent_iff check_6dc80aa549da_1 e
example : tests check_6dc80aa549da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第一条（节选）　为了鼓励见义勇为行为，保护见义勇为人员的合法权益，弘扬社会主义核心价值观，营造崇德向善的社会氛围，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_d780a4c143d3_1 : Rule :=
  ⟨"鼓励见义勇为行为，保护见义勇为人员的合法权益，弘扬社会主义核心价值观，营造崇德向善的社会氛围", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_d780a4c143d3_1 (e : Point → Fact) :
    review check_d780a4c143d3_1 e = .consistent ↔
    e (.aim check_d780a4c143d3_1.purpose) = .yes ∧ e (.localFacts check_d780a4c143d3_1.locality) = .yes ∧
    (∀ s ∈ check_d780a4c143d3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d780a4c143d3_1.general, e (.general s) = .yes) :=
  consistent_iff check_d780a4c143d3_1 e
example : tests check_d780a4c143d3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第一条（节选）　为了加快实施创新驱动发展战略，支持、激励和保护科技成果转化活动，促进科技成果转化为现实生产力，加速科学技术进步，推动经济社会发展，根据《中华人民共和国促进科技成果转化法》和有关法律、法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_41c39ffe8a20_1 : Rule :=
  ⟨"加快实施创新驱动发展战略，支持、激励和保护科技成果转化活动，促进科技成果转化为现实生产力，加速科学技术进步，推动经济社会发展", ["中华人民共和国促进科技成果转化法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_41c39ffe8a20_1 (e : Point → Fact) :
    review check_41c39ffe8a20_1 e = .consistent ↔
    e (.aim check_41c39ffe8a20_1.purpose) = .yes ∧ e (.localFacts check_41c39ffe8a20_1.locality) = .yes ∧
    (∀ s ∈ check_41c39ffe8a20_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_41c39ffe8a20_1.general, e (.general s) = .yes) :=
  consistent_iff check_41c39ffe8a20_1 e
example : tests check_41c39ffe8a20_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第一条（节选）　为保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合本省的实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_fb49ccef8641_1 : Rule :=
  ⟨"保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "等法律", "结合本省的实际情况"⟩
theorem rule_fb49ccef8641_1 (e : Point → Fact) :
    review check_fb49ccef8641_1 e = .consistent ↔
    e (.aim check_fb49ccef8641_1.purpose) = .yes ∧ e (.localFacts check_fb49ccef8641_1.locality) = .yes ∧
    (∀ s ∈ check_fb49ccef8641_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fb49ccef8641_1.general, e (.general s) = .yes) :=
  consistent_iff check_fb49ccef8641_1 e
example : tests check_fb49ccef8641_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合我省实际情况，制定本办法。
制定目的与具名依据核对
-/
def check_81124c499603_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合我省实际情况"⟩
theorem rule_81124c499603_1 (e : Point → Fact) :
    review check_81124c499603_1 e = .consistent ↔
    e (.aim check_81124c499603_1.purpose) = .yes ∧ e (.localFacts check_81124c499603_1.locality) = .yes ∧
    (∀ s ∈ check_81124c499603_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_81124c499603_1.general, e (.general s) = .yes) :=
  consistent_iff check_81124c499603_1 e
example : tests check_81124c499603_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第一条（节选）　为了规范客运出租汽车经营行为，提高服务质量，保障乘客、经营者和从业人员的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_88b55be550a7_1 : Rule :=
  ⟨"规范客运出租汽车经营行为，提高服务质量，保障乘客、经营者和从业人员的合法权益，促进客运出租汽车行业健康发展", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_88b55be550a7_1 (e : Point → Fact) :
    review check_88b55be550a7_1 e = .consistent ↔
    e (.aim check_88b55be550a7_1.purpose) = .yes ∧ e (.localFacts check_88b55be550a7_1.locality) = .yes ∧
    (∀ s ∈ check_88b55be550a7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88b55be550a7_1.general, e (.general s) = .yes) :=
  consistent_iff check_88b55be550a7_1 e
example : tests check_88b55be550a7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第一条（节选）　为了加强市场中介组织管理，规范市场中介组织行为，保障市场中介组织和当事人的合法权益，促进市场中介组织的健康发展，根据国家有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_08781e342b86_1 : Rule :=
  ⟨"加强市场中介组织管理，规范市场中介组织行为，保障市场中介组织和当事人的合法权益，促进市场中介组织的健康发展", [], some "国家有关法律、法规规定", "结合本省实际"⟩
theorem rule_08781e342b86_1 (e : Point → Fact) :
    review check_08781e342b86_1 e = .consistent ↔
    e (.aim check_08781e342b86_1.purpose) = .yes ∧ e (.localFacts check_08781e342b86_1.locality) = .yes ∧
    (∀ s ∈ check_08781e342b86_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_08781e342b86_1.general, e (.general s) = .yes) :=
  consistent_iff check_08781e342b86_1 e
example : tests check_08781e342b86_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提高社会文明程度，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_20b8f0a91543_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提高社会文明程度", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_20b8f0a91543_1 (e : Point → Fact) :
    review check_20b8f0a91543_1 e = .consistent ↔
    e (.aim check_20b8f0a91543_1.purpose) = .yes ∧ e (.localFacts check_20b8f0a91543_1.locality) = .yes ∧
    (∀ s ∈ check_20b8f0a91543_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_20b8f0a91543_1.general, e (.general s) = .yes) :=
  consistent_iff check_20b8f0a91543_1 e
example : tests check_20b8f0a91543_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第一条（节选）　为了保护和合理利用水产种质资源，规范水产品种选育和苗种生产、经营行为，维护水产苗种生产者、经营者和使用者的合法权益，促进水产养殖业持续健康发展，根据《中华人民共和国渔业法》和有关法律、法规，结合我省实际，制定本条例。
制定目的与混合依据核对
-/
def check_24cfc3f36006_1 : Rule :=
  ⟨"保护和合理利用水产种质资源，规范水产品种选育和苗种生产、经营行为，维护水产苗种生产者、经营者和使用者的合法权益，促进水产养殖业持续健康发展", ["中华人民共和国渔业法"], some "和有关法律、法规", "结合我省实际"⟩
theorem rule_24cfc3f36006_1 (e : Point → Fact) :
    review check_24cfc3f36006_1 e = .consistent ↔
    e (.aim check_24cfc3f36006_1.purpose) = .yes ∧ e (.localFacts check_24cfc3f36006_1.locality) = .yes ∧
    (∀ s ∈ check_24cfc3f36006_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_24cfc3f36006_1.general, e (.general s) = .yes) :=
  consistent_iff check_24cfc3f36006_1 e
example : tests check_24cfc3f36006_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第一条（节选）　为了加强法治宣传教育，弘扬社会主义法治精神，建设社会主义法治文化，树立宪法法律至上、法律面前人人平等的法治理念，推动全社会尊法学法守法用法，发挥法治宣传教育在全面依法治国中的基础作用，根据有关法律法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_5723ff26baf8_1 : Rule :=
  ⟨"加强法治宣传教育，弘扬社会主义法治精神，建设社会主义法治文化，树立宪法法律至上、法律面前人人平等的法治理念，推动全社会尊法学法守法用法，发挥法治宣传教育在全面依法治国中的基础作用", [], some "有关法律法规", "结合本省实际"⟩
theorem rule_5723ff26baf8_1 (e : Point → Fact) :
    review check_5723ff26baf8_1 e = .consistent ↔
    e (.aim check_5723ff26baf8_1.purpose) = .yes ∧ e (.localFacts check_5723ff26baf8_1.locality) = .yes ∧
    (∀ s ∈ check_5723ff26baf8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5723ff26baf8_1.general, e (.general s) = .yes) :=
  consistent_iff check_5723ff26baf8_1 e
example : tests check_5723ff26baf8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第一条（节选）　为了尊重少数民族风俗习惯，维护少数民族合法权益，增进民族团结，加强清真食品生产经营活动的管理，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_1fad915e71b0_1 : Rule :=
  ⟨"尊重少数民族风俗习惯，维护少数民族合法权益，增进民族团结，加强清真食品生产经营活动的管理", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_1fad915e71b0_1 (e : Point → Fact) :
    review check_1fad915e71b0_1 e = .consistent ↔
    e (.aim check_1fad915e71b0_1.purpose) = .yes ∧ e (.localFacts check_1fad915e71b0_1.locality) = .yes ∧
    (∀ s ∈ check_1fad915e71b0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1fad915e71b0_1.general, e (.general s) = .yes) :=
  consistent_iff check_1fad915e71b0_1 e
example : tests check_1fad915e71b0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第一条（节选）　为了保障科学技术协会依法开展活动，维护科学技术协会的合法权益，规范科学技术协会的行为，发挥科学技术协会在推动经济社会高质量发展中的作用，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a273af02f0cb_1 : Rule :=
  ⟨"保障科学技术协会依法开展活动，维护科学技术协会的合法权益，规范科学技术协会的行为，发挥科学技术协会在推动经济社会高质量发展中的作用", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_a273af02f0cb_1 (e : Point → Fact) :
    review check_a273af02f0cb_1 e = .consistent ↔
    e (.aim check_a273af02f0cb_1.purpose) = .yes ∧ e (.localFacts check_a273af02f0cb_1.locality) = .yes ∧
    (∀ s ∈ check_a273af02f0cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a273af02f0cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_a273af02f0cb_1 e
example : tests check_a273af02f0cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第一条（节选）　为保障老年人的合法权益，发展老龄事业，积极有效应对人口老龄化，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_02b3454c6206_1 : Rule :=
  ⟨"保障老年人的合法权益，发展老龄事业，积极有效应对人口老龄化，弘扬中华民族敬老、养老、助老的美德", ["中华人民共和国老年人权益保障法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_02b3454c6206_1 (e : Point → Fact) :
    review check_02b3454c6206_1 e = .consistent ↔
    e (.aim check_02b3454c6206_1.purpose) = .yes ∧ e (.localFacts check_02b3454c6206_1.locality) = .yes ∧
    (∀ s ∈ check_02b3454c6206_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_02b3454c6206_1.general, e (.general s) = .yes) :=
  consistent_iff check_02b3454c6206_1 e
example : tests check_02b3454c6206_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第一条（节选）　为了规范行政审批中介服务行为，进一步优化营商环境，保障各类市场主体的合法权益，根据有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_01a393f85d34_1 : Rule :=
  ⟨"规范行政审批中介服务行为，进一步优化营商环境，保障各类市场主体的合法权益", [], some "有关法律、法规规定", "结合本省实际"⟩
theorem rule_01a393f85d34_1 (e : Point → Fact) :
    review check_01a393f85d34_1 e = .consistent ↔
    e (.aim check_01a393f85d34_1.purpose) = .yes ∧ e (.localFacts check_01a393f85d34_1.locality) = .yes ∧
    (∀ s ∈ check_01a393f85d34_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_01a393f85d34_1.general, e (.general s) = .yes) :=
  consistent_iff check_01a393f85d34_1 e
example : tests check_01a393f85d34_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第一条（节选）　为了治理货物运输车辆超限超载，保护人民群众生命和财产安全，保障公路安全畅通，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1d06e046d1dc_1 : Rule :=
  ⟨"治理货物运输车辆超限超载，保护人民群众生命和财产安全，保障公路安全畅通", ["中华人民共和国公路法", "中华人民共和国道路交通安全法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_1d06e046d1dc_1 (e : Point → Fact) :
    review check_1d06e046d1dc_1 e = .consistent ↔
    e (.aim check_1d06e046d1dc_1.purpose) = .yes ∧ e (.localFacts check_1d06e046d1dc_1.locality) = .yes ∧
    (∀ s ∈ check_1d06e046d1dc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1d06e046d1dc_1.general, e (.general s) = .yes) :=
  consistent_iff check_1d06e046d1dc_1 e
example : tests check_1d06e046d1dc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第一条（节选）　为了防范和处置金融风险，维护金融安全和社会稳定，为经济发展营造良好的金融环境，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_319c27a2b260_1 : Rule :=
  ⟨"防范和处置金融风险，维护金融安全和社会稳定，为经济发展营造良好的金融环境", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_319c27a2b260_1 (e : Point → Fact) :
    review check_319c27a2b260_1 e = .consistent ↔
    e (.aim check_319c27a2b260_1.purpose) = .yes ∧ e (.localFacts check_319c27a2b260_1.locality) = .yes ∧
    (∀ s ∈ check_319c27a2b260_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_319c27a2b260_1.general, e (.general s) = .yes) :=
  consistent_iff check_319c27a2b260_1 e
example : tests check_319c27a2b260_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第一条（节选）　为了加强预算的审查监督，规范政府收支行为，强化预算约束，促进经济社会高质量发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1310e570443d_1 : Rule :=
  ⟨"加强预算的审查监督，规范政府收支行为，强化预算约束，促进经济社会高质量发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_1310e570443d_1 (e : Point → Fact) :
    review check_1310e570443d_1 e = .consistent ↔
    e (.aim check_1310e570443d_1.purpose) = .yes ∧ e (.localFacts check_1310e570443d_1.locality) = .yes ∧
    (∀ s ∈ check_1310e570443d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1310e570443d_1.general, e (.general s) = .yes) :=
  consistent_iff check_1310e570443d_1 e
example : tests check_1310e570443d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第一条（节选）　为了保护黑土地资源，防止黑土地数量减少、质量下降、生态功能退化，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全，根据《中华人民共和国黑土地保护法》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_84b33b841b09_1 : Rule :=
  ⟨"保护黑土地资源，防止黑土地数量减少、质量下降、生态功能退化，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全", ["中华人民共和国黑土地保护法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_84b33b841b09_1 (e : Point → Fact) :
    review check_84b33b841b09_1 e = .consistent ↔
    e (.aim check_84b33b841b09_1.purpose) = .yes ∧ e (.localFacts check_84b33b841b09_1.locality) = .yes ∧
    (∀ s ∈ check_84b33b841b09_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_84b33b841b09_1.general, e (.general s) = .yes) :=
  consistent_iff check_84b33b841b09_1 e
example : tests check_84b33b841b09_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
