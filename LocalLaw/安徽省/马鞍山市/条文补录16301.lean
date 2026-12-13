import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第十七条（节选）　除盲人携带导盲犬和肢体重残人携带扶助犬外，禁止携带犬只进入下列场所：（一）机关、医院、体育场馆、博物馆、图书馆、影剧院、商场、超市、宾馆、车站等室内公共场所；（二）幼儿园、中小学校、少年宫、儿童福利机构等以未成年人为主要活动人群的场所；
按引导语核对前两项的归属
-/
def check_816d71ce1a18_17 : Rule :=
  ⟨"除盲人携带导盲犬和肢体重残人携带扶助犬外，禁止携带犬只进入下列场所", .member, "机关、医院、体育场馆、博物馆、图书馆、影剧院、商场、超市、宾馆、车站等室内公共场所", "幼儿园、中小学校、少年宫、儿童福利机构等以未成年人为主要活动人群的场所"⟩
theorem rule_816d71ce1a18_17 (e : Evidence) (i : Position) :
    review check_816d71ce1a18_17 e i = .listed ↔
    e.applies check_816d71ce1a18_17 i (words check_816d71ce1a18_17 i) = .yes ∧
    e.fact check_816d71ce1a18_17 i (words check_816d71ce1a18_17 i) = .yes :=
  positive_iff check_816d71ce1a18_17 e i
example : tests check_816d71ce1a18_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十七条（节选）　市、县（区）人民政府应当完善居家和社区养老服务政策，推动和支持社会力量，依托社区，按照就近便利、安全优质、价格合理的原则，为老年人提供下列居家和社区养老服务：（一）日间托养、助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务；（二）健康体检、健康管理、医疗康复、家庭护理等健康服务；
按引导语核对前两项的归属
-/
def check_9fdd23174186_17 : Rule :=
  ⟨"市、县（区）人民政府应当完善居家和社区养老服务政策，推动和支持社会力量，依托社区，按照就近便利、安全优质、价格合理的原则，为老年人提供下列居家和社区养老服务", .member, "日间托养、助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务", "健康体检、健康管理、医疗康复、家庭护理等健康服务"⟩
theorem rule_9fdd23174186_17 (e : Evidence) (i : Position) :
    review check_9fdd23174186_17 e i = .listed ↔
    e.applies check_9fdd23174186_17 i (words check_9fdd23174186_17 i) = .yes ∧
    e.fact check_9fdd23174186_17 i (words check_9fdd23174186_17 i) = .yes :=
  positive_iff check_9fdd23174186_17 e i
example : tests check_9fdd23174186_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第九条（节选）　倡导下列文明行为：（一）维护市容市貌，爱护公共环境和公共设施，爱惜草坪花木。保持村庄卫生整洁，圈养家禽家畜；（二）践行绿色低碳生活方式，节约公共资源，绿色出行，按照规定分类投放垃圾；
按引导语核对前两项的归属
-/
def check_7a374cbff06e_9 : Rule :=
  ⟨"倡导下列文明行为", .member, "维护市容市貌，爱护公共环境和公共设施，爱惜草坪花木。保持村庄卫生整洁，圈养家禽家畜", "践行绿色低碳生活方式，节约公共资源，绿色出行，按照规定分类投放垃圾"⟩
theorem rule_7a374cbff06e_9 (e : Evidence) (i : Position) :
    review check_7a374cbff06e_9 e i = .listed ↔
    e.applies check_7a374cbff06e_9 i (words check_7a374cbff06e_9 i) = .yes ∧
    e.fact check_7a374cbff06e_9 i (words check_7a374cbff06e_9 i) = .yes :=
  positive_iff check_7a374cbff06e_9 e i
example : tests check_7a374cbff06e_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十八条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物应当采用资源化回收、利用方式处理。（二）有害垃圾实行强制回收，由具有危险废物处置资质的单位进行无害化处理。
按引导语核对前两项的归属
-/
def check_4bf8addc7eae_28 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理", .member, "可回收物应当采用资源化回收、利用方式处理", "有害垃圾实行强制回收，由具有危险废物处置资质的单位进行无害化处理"⟩
theorem rule_4bf8addc7eae_28 (e : Evidence) (i : Position) :
    review check_4bf8addc7eae_28 e i = .listed ↔
    e.applies check_4bf8addc7eae_28 i (words check_4bf8addc7eae_28 i) = .yes ∧
    e.fact check_4bf8addc7eae_28 i (words check_4bf8addc7eae_28 i) = .yes :=
  positive_iff check_4bf8addc7eae_28 e i
example : tests check_4bf8addc7eae_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
