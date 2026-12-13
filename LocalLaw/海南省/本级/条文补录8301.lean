import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第一条（节选）　为了加强东坡文化的保护、传承和利用，彰显东坡文化的历史地位与现实价值，弘扬中华优秀传统文化，促进东坡文化创造性转化、创新性发展，推动海南文化事业繁荣和文化产业发展，根据有关法律、法规，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_bdd693a2f082_1 : Rule :=
  ⟨"加强东坡文化的保护、传承和利用，彰显东坡文化的历史地位与现实价值，弘扬中华优秀传统文化，促进东坡文化创造性转化、创新性发展，推动海南文化事业繁荣和文化产业发展", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_bdd693a2f082_1 (e : Point → Fact) :
    review check_bdd693a2f082_1 e = .consistent ↔
    e (.aim check_bdd693a2f082_1.purpose) = .yes ∧ e (.localFacts check_bdd693a2f082_1.locality) = .yes ∧
    (∀ s ∈ check_bdd693a2f082_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bdd693a2f082_1.general, e (.general s) = .yes) :=
  consistent_iff check_bdd693a2f082_1 e
example : tests check_bdd693a2f082_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海南省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2270131f4
原文节选
第一条（节选）　为了保障公民依法行使举报权利，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_70956bc8fbc7_1 : Rule :=
  ⟨"保障公民依法行使举报权利", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_70956bc8fbc7_1 (e : Point → Fact) :
    review check_70956bc8fbc7_1 e = .consistent ↔
    e (.aim check_70956bc8fbc7_1.purpose) = .yes ∧ e (.localFacts check_70956bc8fbc7_1.locality) = .yes ∧
    (∀ s ∈ check_70956bc8fbc7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_70956bc8fbc7_1.general, e (.general s) = .yes) :=
  consistent_iff check_70956bc8fbc7_1 e
example : tests check_70956bc8fbc7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第一条（节选）　为了鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人和受赠人的合法权益，促进本省公益事业的健康发展，根据《中华人民共和国公益事业捐赠法》和有关法律、法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_cd9f468901c0_1 : Rule :=
  ⟨"鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人和受赠人的合法权益，促进本省公益事业的健康发展", ["中华人民共和国公益事业捐赠法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_cd9f468901c0_1 (e : Point → Fact) :
    review check_cd9f468901c0_1 e = .consistent ↔
    e (.aim check_cd9f468901c0_1.purpose) = .yes ∧ e (.localFacts check_cd9f468901c0_1.locality) = .yes ∧
    (∀ s ∈ check_cd9f468901c0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cd9f468901c0_1.general, e (.general s) = .yes) :=
  consistent_iff check_cd9f468901c0_1 e
example : tests check_cd9f468901c0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第一条（节选）　为了加强对预算的审查监督，健全本省各级人民代表大会及其常务委员会审查监督预算制度，规范政府收支行为，提高预算绩效，保障经济社会的健康发展，根据《中华人民共和国预算法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3becb9c2f46d_1 : Rule :=
  ⟨"加强对预算的审查监督，健全本省各级人民代表大会及其常务委员会审查监督预算制度，规范政府收支行为，提高预算绩效，保障经济社会的健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_3becb9c2f46d_1 (e : Point → Fact) :
    review check_3becb9c2f46d_1 e = .consistent ↔
    e (.aim check_3becb9c2f46d_1.purpose) = .yes ∧ e (.localFacts check_3becb9c2f46d_1.locality) = .yes ∧
    (∀ s ∈ check_3becb9c2f46d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3becb9c2f46d_1.general, e (.general s) = .yes) :=
  consistent_iff check_3becb9c2f46d_1 e
example : tests check_3becb9c2f46d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第一条（节选）　为依法确定土地权属，处理土地权属争议，维护土地权利人的合法权益，根据《中华人民共和国宪法》《中华人民共和国民法典》和《中华人民共和国土地管理法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_21ef2179a007_1 : Rule :=
  ⟨"依法确定土地权属，处理土地权属争议，维护土地权利人的合法权益", ["中华人民共和国宪法", "中华人民共和国民法典", "中华人民共和国土地管理法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_21ef2179a007_1 (e : Point → Fact) :
    review check_21ef2179a007_1 e = .consistent ↔
    e (.aim check_21ef2179a007_1.purpose) = .yes ∧ e (.localFacts check_21ef2179a007_1.locality) = .yes ∧
    (∀ s ∈ check_21ef2179a007_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_21ef2179a007_1.general, e (.general s) = .yes) :=
  consistent_iff check_21ef2179a007_1 e
example : tests check_21ef2179a007_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第一条（节选）　为了规范政府采购行为，提高政府采购资金的使用效益，维护国家利益和社会公共利益，保护政府采购当事人的合法权益，促进廉政建设，根据《中华人民共和国政府采购法》等有关法律法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_fcd4a79e07d1_1 : Rule :=
  ⟨"规范政府采购行为，提高政府采购资金的使用效益，维护国家利益和社会公共利益，保护政府采购当事人的合法权益，促进廉政建设", ["中华人民共和国政府采购法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_fcd4a79e07d1_1 (e : Point → Fact) :
    review check_fcd4a79e07d1_1 e = .consistent ↔
    e (.aim check_fcd4a79e07d1_1.purpose) = .yes ∧ e (.localFacts check_fcd4a79e07d1_1.locality) = .yes ∧
    (∀ s ∈ check_fcd4a79e07d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fcd4a79e07d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_fcd4a79e07d1_1 e
example : tests check_fcd4a79e07d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第一条（节选）　为了帮助民族自治地方加快经济和社会发展，促进民族团结进步，铸牢中华民族共同体意识，根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》等法律、法规的规定，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_682abff5c0bc_1 : Rule :=
  ⟨"帮助民族自治地方加快经济和社会发展，促进民族团结进步，铸牢中华民族共同体意识", ["中华人民共和国民族区域自治法", "国务院实施〈中华人民共和国民族区域自治法〉若干规定"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_682abff5c0bc_1 (e : Point → Fact) :
    review check_682abff5c0bc_1 e = .consistent ↔
    e (.aim check_682abff5c0bc_1.purpose) = .yes ∧ e (.localFacts check_682abff5c0bc_1.locality) = .yes ∧
    (∀ s ∈ check_682abff5c0bc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_682abff5c0bc_1.general, e (.general s) = .yes) :=
  consistent_iff check_682abff5c0bc_1 e
example : tests check_682abff5c0bc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_facf029d0343_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本省实际"⟩
theorem rule_facf029d0343_1 (e : Point → Fact) :
    review check_facf029d0343_1 e = .consistent ↔
    e (.aim check_facf029d0343_1.purpose) = .yes ∧ e (.localFacts check_facf029d0343_1.locality) = .yes ∧
    (∀ s ∈ check_facf029d0343_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_facf029d0343_1.general, e (.general s) = .yes) :=
  consistent_iff check_facf029d0343_1 e
example : tests check_facf029d0343_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民素质和社会文明程度，推进海南自由贸易港建设，根据有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_d75aef215379_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民素质和社会文明程度，推进海南自由贸易港建设", [], some "有关法律、法规规定", "结合本省实际"⟩
theorem rule_d75aef215379_1 (e : Point → Fact) :
    review check_d75aef215379_1 e = .consistent ↔
    e (.aim check_d75aef215379_1.purpose) = .yes ∧ e (.localFacts check_d75aef215379_1.locality) = .yes ∧
    (∀ s ∈ check_d75aef215379_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d75aef215379_1.general, e (.general s) = .yes) :=
  consistent_iff check_d75aef215379_1 e
example : tests check_d75aef215379_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第一条（节选）　为了全面提升文物保护利用和文化遗产传承水平，促进科学研究工作，进行爱国主义和革命传统教育，增强历史自觉、坚定文化自信，建设社会主义精神文明和物质文明，根据《中华人民共和国文物保护法》等有关法律法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_de2f62edfbfe_1 : Rule :=
  ⟨"全面提升文物保护利用和文化遗产传承水平，促进科学研究工作，进行爱国主义和革命传统教育，增强历史自觉、坚定文化自信，建设社会主义精神文明和物质文明", ["中华人民共和国文物保护法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_de2f62edfbfe_1 (e : Point → Fact) :
    review check_de2f62edfbfe_1 e = .consistent ↔
    e (.aim check_de2f62edfbfe_1.purpose) = .yes ∧ e (.localFacts check_de2f62edfbfe_1.locality) = .yes ∧
    (∀ s ∈ check_de2f62edfbfe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_de2f62edfbfe_1.general, e (.general s) = .yes) :=
  consistent_iff check_de2f62edfbfe_1 e
example : tests check_de2f62edfbfe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木种子品种选育、生产经营和管理行为，促进林业可持续发展和生态文明建设，根据《中华人民共和国种子法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b74b4ce88ee8_1 : Rule :=
  ⟨"保护和合理利用林木种质资源，规范林木种子品种选育、生产经营和管理行为，促进林业可持续发展和生态文明建设", ["中华人民共和国种子法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_b74b4ce88ee8_1 (e : Point → Fact) :
    review check_b74b4ce88ee8_1 e = .consistent ↔
    e (.aim check_b74b4ce88ee8_1.purpose) = .yes ∧ e (.localFacts check_b74b4ce88ee8_1.locality) = .yes ∧
    (∀ s ∈ check_b74b4ce88ee8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b74b4ce88ee8_1.general, e (.general s) = .yes) :=
  consistent_iff check_b74b4ce88ee8_1 e
example : tests check_b74b4ce88ee8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第一条（节选）　为了践行绿水青山就是金山银山的理念，规范和保障林长制实施，保护林业资源，发展林业经济，推进生态文明建设，根据《中华人民共和国森林法》等有关法律法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_6da3d22aaf0e_1 : Rule :=
  ⟨"践行绿水青山就是金山银山的理念，规范和保障林长制实施，保护林业资源，发展林业经济，推进生态文明建设", ["中华人民共和国森林法"], some "等有关法律法规", "结合本省实际"⟩
theorem rule_6da3d22aaf0e_1 (e : Point → Fact) :
    review check_6da3d22aaf0e_1 e = .consistent ↔
    e (.aim check_6da3d22aaf0e_1.purpose) = .yes ∧ e (.localFacts check_6da3d22aaf0e_1.locality) = .yes ∧
    (∀ s ∈ check_6da3d22aaf0e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6da3d22aaf0e_1.general, e (.general s) = .yes) :=
  consistent_iff check_6da3d22aaf0e_1 e
example : tests check_6da3d22aaf0e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文节选
第一条（节选）　为了加强城乡规划管理，查处违法建筑，维护社会公共利益，根据《中华人民共和国城乡规划法》、《海南省城乡规划条例》等法律法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_6d3e15d1f6f2_1 : Rule :=
  ⟨"加强城乡规划管理，查处违法建筑，维护社会公共利益", ["中华人民共和国城乡规划法", "海南省城乡规划条例"], some "等法律法规", "结合本省实际"⟩
theorem rule_6d3e15d1f6f2_1 (e : Point → Fact) :
    review check_6d3e15d1f6f2_1 e = .consistent ↔
    e (.aim check_6d3e15d1f6f2_1.purpose) = .yes ∧ e (.localFacts check_6d3e15d1f6f2_1.locality) = .yes ∧
    (∀ s ∈ check_6d3e15d1f6f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6d3e15d1f6f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_6d3e15d1f6f2_1 e
example : tests check_6d3e15d1f6f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
