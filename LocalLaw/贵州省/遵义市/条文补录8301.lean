import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第一条（节选）　为了加强遵义历史文化名城的保护，传承红色基因，讲好遵义故事，弘扬遵义会议精神，赓续优秀传统文化，践行社会主义核心价值观，铸牢中华民族共同体意识，根据《中华人民共和国城乡规划法》、《历史文化名城名镇名村保护条例》、《贵州省长征国家文化公园条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_44cd8f29d895_1 : Rule :=
  ⟨"加强遵义历史文化名城的保护，传承红色基因，讲好遵义故事，弘扬遵义会议精神，赓续优秀传统文化，践行社会主义核心价值观，铸牢中华民族共同体意识", ["中华人民共和国城乡规划法", "历史文化名城名镇名村保护条例", "贵州省长征国家文化公园条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_44cd8f29d895_1 (e : Point → Fact) :
    review check_44cd8f29d895_1 e = .consistent ↔
    e (.aim check_44cd8f29d895_1.purpose) = .yes ∧ e (.localFacts check_44cd8f29d895_1.locality) = .yes ∧
    (∀ s ∈ check_44cd8f29d895_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_44cd8f29d895_1.general, e (.general s) = .yes) :=
  consistent_iff check_44cd8f29d895_1 e
example : tests check_44cd8f29d895_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第一条（节选）　为了制止餐饮浪费行为，保障粮食安全，营造厉行节约、反对浪费的社会风尚，弘扬中华民族勤俭节约的传统美德，践行社会主义核心价值观，提升市民文明素养和城市文明程度，根据《中华人民共和国反食品浪费法》等法律、法规的规定，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_ae4a7c487d4c_1 : Rule :=
  ⟨"制止餐饮浪费行为，保障粮食安全，营造厉行节约、反对浪费的社会风尚，弘扬中华民族勤俭节约的传统美德，践行社会主义核心价值观，提升市民文明素养和城市文明程度", ["中华人民共和国反食品浪费法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_ae4a7c487d4c_1 (e : Point → Fact) :
    review check_ae4a7c487d4c_1 e = .consistent ↔
    e (.aim check_ae4a7c487d4c_1.purpose) = .yes ∧ e (.localFacts check_ae4a7c487d4c_1.locality) = .yes ∧
    (∀ s ∈ check_ae4a7c487d4c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ae4a7c487d4c_1.general, e (.general s) = .yes) :=
  consistent_iff check_ae4a7c487d4c_1 e
example : tests check_ae4a7c487d4c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，弘扬遵道行义、自强不息的城市精神，提升城市文明建设水平，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_8df35d46570e_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，铸牢中华民族共同体意识，弘扬遵道行义、自强不息的城市精神，提升城市文明建设水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8df35d46570e_1 (e : Point → Fact) :
    review check_8df35d46570e_1 e = .consistent ↔
    e (.aim check_8df35d46570e_1.purpose) = .yes ∧ e (.localFacts check_8df35d46570e_1.locality) = .yes ∧
    (∀ s ∈ check_8df35d46570e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8df35d46570e_1.general, e (.general s) = .yes) :=
  consistent_iff check_8df35d46570e_1 e
example : tests check_8df35d46570e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第一条（节选）　为了加强城市生态文明建设，促进城市绿化事业发展，建设良好人居环境，增进人民身心健康，根据《城市绿化条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1ee5a8e4eebe_1 : Rule :=
  ⟨"加强城市生态文明建设，促进城市绿化事业发展，建设良好人居环境，增进人民身心健康", ["城市绿化条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_1ee5a8e4eebe_1 (e : Point → Fact) :
    review check_1ee5a8e4eebe_1 e = .consistent ↔
    e (.aim check_1ee5a8e4eebe_1.purpose) = .yes ∧ e (.localFacts check_1ee5a8e4eebe_1.locality) = .yes ∧
    (∀ s ∈ check_1ee5a8e4eebe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ee5a8e4eebe_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ee5a8e4eebe_1 e
example : tests check_1ee5a8e4eebe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第一条（节选）　为了规范居家养老服务工作，满足老年人居家养老服务需求，增进老年人福祉，促进居家养老服务高质量发展，根据《中华人民共和国老年人权益保障法》、《贵州省养老服务条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_512b1c21eed5_1 : Rule :=
  ⟨"规范居家养老服务工作，满足老年人居家养老服务需求，增进老年人福祉，促进居家养老服务高质量发展", ["中华人民共和国老年人权益保障法", "贵州省养老服务条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_512b1c21eed5_1 (e : Point → Fact) :
    review check_512b1c21eed5_1 e = .consistent ↔
    e (.aim check_512b1c21eed5_1.purpose) = .yes ∧ e (.localFacts check_512b1c21eed5_1.locality) = .yes ∧
    (∀ s ∈ check_512b1c21eed5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_512b1c21eed5_1.general, e (.general s) = .yes) :=
  consistent_iff check_512b1c21eed5_1 e
example : tests check_512b1c21eed5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第一条（节选）　为了加强湘江水资源保护，强化河湖岸线管理和水污染防治，促进经济社会与资源环境协调可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1c72648fcff6_1 : Rule :=
  ⟨"加强湘江水资源保护，强化河湖岸线管理和水污染防治，促进经济社会与资源环境协调可持续发展", ["中华人民共和国生态环境法典", "中华人民共和国水法"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_1c72648fcff6_1 (e : Point → Fact) :
    review check_1c72648fcff6_1 e = .consistent ↔
    e (.aim check_1c72648fcff6_1.purpose) = .yes ∧ e (.localFacts check_1c72648fcff6_1.locality) = .yes ∧
    (∀ s ∈ check_1c72648fcff6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c72648fcff6_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c72648fcff6_1 e
example : tests check_1c72648fcff6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第一条（节选）　为了加强红色文化遗存的保护和利用，弘扬伟大建党精神，弘扬长征精神、遵义会议精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_450d4ff73c7e_1 : Rule :=
  ⟨"加强红色文化遗存的保护和利用，弘扬伟大建党精神，弘扬长征精神、遵义会议精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_450d4ff73c7e_1 (e : Point → Fact) :
    review check_450d4ff73c7e_1 e = .consistent ↔
    e (.aim check_450d4ff73c7e_1.purpose) = .yes ∧ e (.localFacts check_450d4ff73c7e_1.locality) = .yes ∧
    (∀ s ∈ check_450d4ff73c7e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_450d4ff73c7e_1.general, e (.general s) = .yes) :=
  consistent_iff check_450d4ff73c7e_1 e
example : tests check_450d4ff73c7e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
