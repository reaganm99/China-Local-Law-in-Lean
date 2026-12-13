import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第三十五条（节选）　鼓励和引导公民、法人以及其他组织在徽州古城保护范围内，依法从事以下活动：（一）开办博物馆、图书馆、美术馆、纪念馆；（二）兴办文化创意产业；（三）经营民俗客栈、酒吧、茶座、咖啡屋；（四）经营徽州传统特色糕点、小吃；（五）研发徽墨、歙砚等非物质文化遗产产品；（六）开办新安中医养生保健店铺；（七）开展民间工艺品和古玩收藏、展示、交易；（八）举办民间艺术和民俗展演等。
按项核对政策支持
-/
def check_e00c3f7fa86a_35 : Rule :=
  ⟨"鼓励和引导公民、法人以及其他组织在徽州古城保护范围内，依法从事以下活动：", .support, ["开办博物馆、图书馆、美术馆、纪念馆", "兴办文化创意产业", "经营民俗客栈、酒吧、茶座、咖啡屋", "经营徽州传统特色糕点、小吃", "研发徽墨、歙砚等非物质文化遗产产品", "开办新安中医养生保健店铺", "开展民间工艺品和古玩收藏、展示、交易", "举办民间艺术和民俗展演等"]⟩
theorem rule_e00c3f7fa86a_35 (i : Nat) (e : Evidence) :
    review check_e00c3f7fa86a_35 i e = positive check_e00c3f7fa86a_35.mode ↔
    e.scope check_e00c3f7fa86a_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e00c3f7fa86a_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e00c3f7fa86a_35 i e
example : tests check_e00c3f7fa86a_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十四条（节选）　市、县（区）人民政府及其文化和旅游主管部门应当按照下列规定，对代表性项目实行分级保护：（一）对徽派传统民居营造技艺、程大位珠算法等人类非物质文化遗产代表作项目，应当编制专项保护规划，设立专题展示馆，按照要求实行严格保护；（二）对徽剧、歙砚制作技艺等国家级代表性项目，应当编制保护规划，设立专题展示场所或者传承基地，支持国家级代表性传承人设立个人工作室；（三）对徽派版画、徽州篆刻等省级代表性项目，应当编制保护规划，根据需要设立展示场所或者传承基地；（四）对新安画派、徽州茶道等市、县级代表性项目，应当制定保护方案，设立区域综合性展示场所。
按项核对办理要求
-/
def check_d51081f77de1_14 : Rule :=
  ⟨"市、县（区）人民政府及其文化和旅游主管部门应当按照下列规定，对代表性项目实行分级保护：", .duty, ["对徽派传统民居营造技艺、程大位珠算法等人类非物质文化遗产代表作项目，应当编制专项保护规划，设立专题展示馆，按照要求实行严格保护", "对徽剧、歙砚制作技艺等国家级代表性项目，应当编制保护规划，设立专题展示场所或者传承基地，支持国家级代表性传承人设立个人工作室", "对徽派版画、徽州篆刻等省级代表性项目，应当编制保护规划，根据需要设立展示场所或者传承基地", "对新安画派、徽州茶道等市、县级代表性项目，应当制定保护方案，设立区域综合性展示场所"]⟩
theorem rule_d51081f77de1_14 (i : Nat) (e : Evidence) :
    review check_d51081f77de1_14 i e = positive check_d51081f77de1_14.mode ↔
    e.scope check_d51081f77de1_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d51081f77de1_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d51081f77de1_14 i e
example : tests check_d51081f77de1_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十二条（节选）　市、县（区）人民政府及其相关部门应当采取下列措施，推动非物质文化遗产与旅游融合发展：（一）支持设立非物质文化遗产就业工坊、合作社、家庭工场等，推动乡村地区传统工艺振兴，发展乡村特色旅游；（二）支持非物质文化遗产有机融入景区、景点、公园、酒店等场所，提高品质和文化内涵；（三）利用非物质文化遗产展示馆、传承基地、工坊等场所，培育非物质文化遗产旅游体验基地；（四）支持开发具有鲜明非物质文化遗产特色的主题旅游线路、研学旅游产品、养生体验服务、文化创意产品和演艺作品等。
按项核对办理要求
-/
def check_d51081f77de1_22 : Rule :=
  ⟨"市、县（区）人民政府及其相关部门应当采取下列措施，推动非物质文化遗产与旅游融合发展：", .duty, ["支持设立非物质文化遗产就业工坊、合作社、家庭工场等，推动乡村地区传统工艺振兴，发展乡村特色旅游", "支持非物质文化遗产有机融入景区、景点、公园、酒店等场所，提高品质和文化内涵", "利用非物质文化遗产展示馆、传承基地、工坊等场所，培育非物质文化遗产旅游体验基地", "支持开发具有鲜明非物质文化遗产特色的主题旅游线路、研学旅游产品、养生体验服务、文化创意产品和演艺作品等"]⟩
theorem rule_d51081f77de1_22 (i : Nat) (e : Evidence) :
    review check_d51081f77de1_22 i e = positive check_d51081f77de1_22.mode ↔
    e.scope check_d51081f77de1_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d51081f77de1_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d51081f77de1_22 i e
example : tests check_d51081f77de1_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十三条（节选）　风景区内实施下列行为，应当经管委会审核后依法报有关部门批准：（一）拓印碑刻、石刻；（二）影视摄制；（三）举办大型群众性活动。
按项核对办理要求
-/
def check_cd4986b2bce7_13 : Rule :=
  ⟨"风景区内实施下列行为，应当经管委会审核后依法报有关部门批准：", .duty, ["拓印碑刻、石刻", "影视摄制", "举办大型群众性活动"]⟩
theorem rule_cd4986b2bce7_13 (i : Nat) (e : Evidence) :
    review check_cd4986b2bce7_13 i e = positive check_cd4986b2bce7_13.mode ↔
    e.scope check_cd4986b2bce7_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cd4986b2bce7_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cd4986b2bce7_13 i e
example : tests check_cd4986b2bce7_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
