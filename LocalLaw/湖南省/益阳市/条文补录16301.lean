import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第十七条（节选）　建（构）筑物拆除除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：（一）拆除作业采取持续喷淋、洒水等方式进行湿法作业；（二）人口密集区以及临街区域拆除作业的，应当外挂密目防尘安全网；
按引导语核对前两项义务
-/
def check_729396205fcc_17 : Rule :=
  ⟨"建（构）筑物拆除除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求", .must, "拆除作业采取持续喷淋、洒水等方式进行湿法作业", "人口密集区以及临街区域拆除作业的，应当外挂密目防尘安全网"⟩
theorem rule_729396205fcc_17 (e : Evidence) (i : Position) :
    review check_729396205fcc_17 e i = .fulfilled ↔
    e.applies check_729396205fcc_17 i (words check_729396205fcc_17 i) = .yes ∧
    e.fact check_729396205fcc_17 i (words check_729396205fcc_17 i) = .yes :=
  positive_iff check_729396205fcc_17 e i
example : tests check_729396205fcc_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第十八条（节选）　绿化施工除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：（一）绿化作业时，土壤不得直接倾倒在道路上，种植土、弃土应当及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，对种植土和树穴采取覆盖、洒水等防尘措施；
按引导语核对前两项的归属
-/
def check_729396205fcc_18 : Rule :=
  ⟨"绿化施工除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求", .member, "绿化作业时，土壤不得直接倾倒在道路上，种植土、弃土应当及时清运，不能及时清运的，采取覆盖、洒水等防尘措施", "栽植行道树，所挖树穴在四十八小时内不能栽植的，对种植土和树穴采取覆盖、洒水等防尘措施"⟩
theorem rule_729396205fcc_18 (e : Evidence) (i : Position) :
    review check_729396205fcc_18 e i = .listed ↔
    e.applies check_729396205fcc_18 i (words check_729396205fcc_18 i) = .yes ∧
    e.fact check_729396205fcc_18 i (words check_729396205fcc_18 i) = .yes :=
  positive_iff check_729396205fcc_18 e i
example : tests check_729396205fcc_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第十九条（节选）　公路、水运工程施工除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求：（一）主要施工便道应当硬化并采取喷淋、洒水等措施；与国道、省道或者其他重要道路的交叉口应当硬化处理；（二）边施工边通车的路段，采取限制机动车辆通行速度和喷淋、洒水等有效防尘措施，并加强对通车路段的维护，防止扬尘污染；
按引导语核对前两项义务
-/
def check_729396205fcc_19 : Rule :=
  ⟨"公路、水运工程施工除符合本条例第十四条规定以外，还应当符合下列扬尘污染防治要求", .must, "主要施工便道应当硬化并采取喷淋、洒水等措施；与国道、省道或者其他重要道路的交叉口应当硬化处理", "边施工边通车的路段，采取限制机动车辆通行速度和喷淋、洒水等有效防尘措施，并加强对通车路段的维护，防止扬尘污染"⟩
theorem rule_729396205fcc_19 (e : Evidence) (i : Position) :
    review check_729396205fcc_19 e i = .fulfilled ↔
    e.applies check_729396205fcc_19 i (words check_729396205fcc_19 i) = .yes ∧
    e.fact check_729396205fcc_19 i (words check_729396205fcc_19 i) = .yes :=
  positive_iff check_729396205fcc_19 e i
example : tests check_729396205fcc_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第八条（节选）　倡导下列文明行为：（一）遵守公共礼仪，言行举止文明，在公共场所衣着得体、不喧哗；（二）乘坐公共交通工具主动为老弱病残孕、携带婴幼儿和其他有需要的乘客让座；
按引导语核对前两项的归属
-/
def check_9c19719dea49_8 : Rule :=
  ⟨"倡导下列文明行为", .member, "遵守公共礼仪，言行举止文明，在公共场所衣着得体、不喧哗", "乘坐公共交通工具主动为老弱病残孕、携带婴幼儿和其他有需要的乘客让座"⟩
theorem rule_9c19719dea49_8 (e : Evidence) (i : Position) :
    review check_9c19719dea49_8 e i = .listed ↔
    e.applies check_9c19719dea49_8 i (words check_9c19719dea49_8 i) = .yes ∧
    e.fact check_9c19719dea49_8 i (words check_9c19719dea49_8 i) = .yes :=
  positive_iff check_9c19719dea49_8 e i
example : tests check_9c19719dea49_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
