import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第一条（节选）　为了保障内蒙古自治区人民代表大会常务委员会依法行使任免权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国监察法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等法律规定，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_297a9f0ac344_1 : Rule :=
  ⟨"保障内蒙古自治区人民代表大会常务委员会依法行使任免权", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国监察法", "中华人民共和国人民法院组织法", "中华人民共和国人民检察院组织法"], some "等法律规定", "结合自治区实际"⟩
theorem rule_297a9f0ac344_1 (e : Point → Fact) :
    review check_297a9f0ac344_1 e = .consistent ↔
    e (.aim check_297a9f0ac344_1.purpose) = .yes ∧ e (.localFacts check_297a9f0ac344_1.locality) = .yes ∧
    (∀ s ∈ check_297a9f0ac344_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_297a9f0ac344_1.general, e (.general s) = .yes) :=
  consistent_iff check_297a9f0ac344_1 e
example : tests check_297a9f0ac344_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会盟工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a681865373
原文节选
第一条（节选）　为了保证自治区人民代表大会常务委员会盟工作委员会依法行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合自治区实际，制定本条例。
制定目的与具名依据核对
-/
def check_74bbc57e69f8_1 : Rule :=
  ⟨"保证自治区人民代表大会常务委员会盟工作委员会依法行使职权", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合自治区实际"⟩
theorem rule_74bbc57e69f8_1 (e : Point → Fact) :
    review check_74bbc57e69f8_1 e = .consistent ↔
    e (.aim check_74bbc57e69f8_1.purpose) = .yes ∧ e (.localFacts check_74bbc57e69f8_1.locality) = .yes ∧
    (∀ s ∈ check_74bbc57e69f8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_74bbc57e69f8_1.general, e (.general s) = .yes) :=
  consistent_iff check_74bbc57e69f8_1 e
example : tests check_74bbc57e69f8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护职工和企业的合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_4a1dbb6d9782_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护职工和企业的合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、法规", "结合自治区实际"⟩
theorem rule_4a1dbb6d9782_1 (e : Point → Fact) :
    review check_4a1dbb6d9782_1 e = .consistent ↔
    e (.aim check_4a1dbb6d9782_1.purpose) = .yes ∧ e (.localFacts check_4a1dbb6d9782_1.locality) = .yes ∧
    (∀ s ∈ check_4a1dbb6d9782_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a1dbb6d9782_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a1dbb6d9782_1 e
example : tests check_4a1dbb6d9782_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第一条（节选）　为了规范供销合作社的组织和行为，维护供销合作社及其社员的合法权益，推动供销合作事业高质量发展，服务乡村全面振兴，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_a4a016223cd9_1 : Rule :=
  ⟨"规范供销合作社的组织和行为，维护供销合作社及其社员的合法权益，推动供销合作事业高质量发展，服务乡村全面振兴", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_a4a016223cd9_1 (e : Point → Fact) :
    review check_a4a016223cd9_1 e = .consistent ↔
    e (.aim check_a4a016223cd9_1.purpose) = .yes ∧ e (.localFacts check_a4a016223cd9_1.locality) = .yes ∧
    (∀ s ∈ check_a4a016223cd9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a4a016223cd9_1.general, e (.general s) = .yes) :=
  consistent_iff check_a4a016223cd9_1 e
example : tests check_a4a016223cd9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第一条（节选）　为了在新时代继续保持模范自治区崇高荣誉，在中国式现代化建设中闯出新路，促进全方位建设模范自治区，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_930d1af38599_1 : Rule :=
  ⟨"在新时代继续保持模范自治区崇高荣誉，在中国式现代化建设中闯出新路，促进全方位建设模范自治区", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_930d1af38599_1 (e : Point → Fact) :
    review check_930d1af38599_1 e = .consistent ↔
    e (.aim check_930d1af38599_1.purpose) = .yes ∧ e (.localFacts check_930d1af38599_1.locality) = .yes ∧
    (∀ s ∈ check_930d1af38599_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_930d1af38599_1.general, e (.general s) = .yes) :=
  consistent_iff check_930d1af38599_1 e
example : tests check_930d1af38599_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第一条（节选）　为了建设国家向北开放重要桥头堡，大力发展开放型经济，以高水平开放促进高质量发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_2f8fc2b24433_1 : Rule :=
  ⟨"建设国家向北开放重要桥头堡，大力发展开放型经济，以高水平开放促进高质量发展", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_2f8fc2b24433_1 (e : Point → Fact) :
    review check_2f8fc2b24433_1 e = .consistent ↔
    e (.aim check_2f8fc2b24433_1.purpose) = .yes ∧ e (.localFacts check_2f8fc2b24433_1.locality) = .yes ∧
    (∀ s ∈ check_2f8fc2b24433_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2f8fc2b24433_1.general, e (.general s) = .yes) :=
  consistent_iff check_2f8fc2b24433_1 e
example : tests check_2f8fc2b24433_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第一条（节选）　为了建设我国北方重要生态安全屏障，促进自治区生态环境质量持续改善，以高品质生态环境支撑高质量发展，加快推进人与自然和谐共生的现代化，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_32c322bcd58d_1 : Rule :=
  ⟨"建设我国北方重要生态安全屏障，促进自治区生态环境质量持续改善，以高品质生态环境支撑高质量发展，加快推进人与自然和谐共生的现代化", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_32c322bcd58d_1 (e : Point → Fact) :
    review check_32c322bcd58d_1 e = .consistent ↔
    e (.aim check_32c322bcd58d_1.purpose) = .yes ∧ e (.localFacts check_32c322bcd58d_1.locality) = .yes ∧
    (∀ s ∈ check_32c322bcd58d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32c322bcd58d_1.general, e (.general s) = .yes) :=
  consistent_iff check_32c322bcd58d_1 e
example : tests check_32c322bcd58d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第一条（节选）　为了惩治生产、销售假冒伪劣商品的行为，保护广大经营者和消费者的合法权益，维护社会经济秩序，根据国家有关法律、法规，结合自治区实际，制定本规定。
制定目的与概括依据核对
-/
def check_2593753e4812_1 : Rule :=
  ⟨"惩治生产、销售假冒伪劣商品的行为，保护广大经营者和消费者的合法权益，维护社会经济秩序", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_2593753e4812_1 (e : Point → Fact) :
    review check_2593753e4812_1 e = .consistent ↔
    e (.aim check_2593753e4812_1.purpose) = .yes ∧ e (.localFacts check_2593753e4812_1.locality) = .yes ∧
    (∀ s ∈ check_2593753e4812_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2593753e4812_1.general, e (.general s) = .yes) :=
  consistent_iff check_2593753e4812_1 e
example : tests check_2593753e4812_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a193585b307e
原文节选
第一条（节选）　为了推进社会保障卡居民服务一卡通建设，提升便民服务水平，增强公共服务能力，强化民生服务效能，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_a74ae414596f_1 : Rule :=
  ⟨"推进社会保障卡居民服务一卡通建设，提升便民服务水平，增强公共服务能力，强化民生服务效能", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_a74ae414596f_1 (e : Point → Fact) :
    review check_a74ae414596f_1 e = .consistent ↔
    e (.aim check_a74ae414596f_1.purpose) = .yes ∧ e (.localFacts check_a74ae414596f_1.locality) = .yes ∧
    (∀ s ∈ check_a74ae414596f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a74ae414596f_1.general, e (.general s) = .yes) :=
  consistent_iff check_a74ae414596f_1 e
example : tests check_a74ae414596f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第一条（节选）　为了加强社会科学普及，繁荣发展哲学社会科学，提高公民的社会科学素养和道德文化水平，坚定文化自信，促进人与社会的全面发展，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_2b2d1807d4ea_1 : Rule :=
  ⟨"加强社会科学普及，繁荣发展哲学社会科学，提高公民的社会科学素养和道德文化水平，坚定文化自信，促进人与社会的全面发展", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_2b2d1807d4ea_1 (e : Point → Fact) :
    review check_2b2d1807d4ea_1 e = .consistent ↔
    e (.aim check_2b2d1807d4ea_1.purpose) = .yes ∧ e (.localFacts check_2b2d1807d4ea_1.locality) = .yes ∧
    (∀ s ∈ check_2b2d1807d4ea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2b2d1807d4ea_1.general, e (.general s) = .yes) :=
  consistent_iff check_2b2d1807d4ea_1 e
example : tests check_2b2d1807d4ea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第一条（节选）　为了筑牢祖国北疆安全稳定屏障，促进边疆稳固、社会安定、人民安宁，守好祖国北大门、首都护城河，更好服务于全面建设社会主义现代化国家，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_18b607b76238_1 : Rule :=
  ⟨"筑牢祖国北疆安全稳定屏障，促进边疆稳固、社会安定、人民安宁，守好祖国北大门、首都护城河，更好服务于全面建设社会主义现代化国家", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_18b607b76238_1 (e : Point → Fact) :
    review check_18b607b76238_1 e = .consistent ↔
    e (.aim check_18b607b76238_1.purpose) = .yes ∧ e (.localFacts check_18b607b76238_1.locality) = .yes ∧
    (∀ s ∈ check_18b607b76238_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_18b607b76238_1.general, e (.general s) = .yes) :=
  consistent_iff check_18b607b76238_1 e
example : tests check_18b607b76238_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第一条（节选）　为了加强行政执法监督，规范行政执法行为，保护公民、法人和其他组织的合法权益，全面推进依法行政，根据国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_b978bc9677f3_1 : Rule :=
  ⟨"加强行政执法监督，规范行政执法行为，保护公民、法人和其他组织的合法权益，全面推进依法行政", [], some "国家有关法律、法规", "结合自治区实际"⟩
theorem rule_b978bc9677f3_1 (e : Point → Fact) :
    review check_b978bc9677f3_1 e = .consistent ↔
    e (.aim check_b978bc9677f3_1.purpose) = .yes ∧ e (.localFacts check_b978bc9677f3_1.locality) = .yes ∧
    (∀ s ∈ check_b978bc9677f3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b978bc9677f3_1.general, e (.general s) = .yes) :=
  consistent_iff check_b978bc9677f3_1 e
example : tests check_b978bc9677f3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
