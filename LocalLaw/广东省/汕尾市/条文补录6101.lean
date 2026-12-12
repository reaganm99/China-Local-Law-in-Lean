import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第十三条（节选）　三线建设单位建设过程中应当按照下列要求开展工作：（一）施工前对施工区域管线进行调查，收集施工现场、毗邻区域管线的现状资料，并向勘察、设计、施工、监理等单位提供，要求相关单位在设计和施工中采取措施保护既有管线；（二）与道路同步施工时，会同道路建设单位合理确定建设工期；
列举前两项分别核对
-/
def check_7ff37d4643af_13 : Rule :=
  ⟨"三线建设单位建设过程中应当按照下列要求开展工作", .must, "施工前对施工区域管线进行调查，收集施工现场、毗邻区域管线的现状资料，并向勘察、设计、施工、监理等单位提供，要求相关单位在设计和施工中采取措施保护既有管线", "与道路同步施工时，会同道路建设单位合理确定建设工期"⟩
theorem rule_7ff37d4643af_13 (e : Evidence) (i : Position) :
    review check_7ff37d4643af_13 e i = .fulfilled ↔
    e.applies check_7ff37d4643af_13 i (words check_7ff37d4643af_13 i) = .yes ∧
    e.fact check_7ff37d4643af_13 i (words check_7ff37d4643af_13 i) = .yes :=
  positive_iff check_7ff37d4643af_13 e i
example : tests check_7ff37d4643af_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十一条（节选）　建筑材料和建筑垃圾管理应当符合下列扬尘污染防治要求：（一）施工现场堆放的砂石等工程材料或者容易产生扬尘的大堆物料，应当密闭存放，采取覆盖措施的应当按时洒水压尘；（二）水泥、砂土等易产生扬尘的建筑材料应当在库房或者密闭容器内存放，如果需要露天放置，应当设置不低于堆放物高度的严密围挡，并且采取有效覆盖措施，搬运时应当有降尘措施；
列举前两项分别核对
-/
def check_6f3808e8ec6e_21 : Rule :=
  ⟨"建筑材料和建筑垃圾管理应当符合下列扬尘污染防治要求", .must, "施工现场堆放的砂石等工程材料或者容易产生扬尘的大堆物料，应当密闭存放，采取覆盖措施的应当按时洒水压尘", "水泥、砂土等易产生扬尘的建筑材料应当在库房或者密闭容器内存放，如果需要露天放置，应当设置不低于堆放物高度的严密围挡，并且采取有效覆盖措施，搬运时应当有降尘措施"⟩
theorem rule_6f3808e8ec6e_21 (e : Evidence) (i : Position) :
    review check_6f3808e8ec6e_21 e i = .fulfilled ↔
    e.applies check_6f3808e8ec6e_21 i (words check_6f3808e8ec6e_21 i) = .yes ∧
    e.fact check_6f3808e8ec6e_21 i (words check_6f3808e8ec6e_21 i) = .yes :=
  positive_iff check_6f3808e8ec6e_21 e i
example : tests check_6f3808e8ec6e_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十一条（节选）　城市道路绿化作业应当符合下列扬尘污染防治要求：（一）绿化作业的种植土、弃土在路面堆放应当铺垫隔离物，弃土和垃圾应当及时清运，不能及时清运的，应当采取覆盖、洒水等防尘措施；（二）栽植行道树，所挖树穴在四十八小时内不能及时栽植的，对种植土和树穴应当采取覆盖、洒水等防尘措施；
列举前两项分别核对
-/
def check_6f3808e8ec6e_31 : Rule :=
  ⟨"城市道路绿化作业应当符合下列扬尘污染防治要求", .must, "绿化作业的种植土、弃土在路面堆放应当铺垫隔离物，弃土和垃圾应当及时清运，不能及时清运的，应当采取覆盖、洒水等防尘措施", "栽植行道树，所挖树穴在四十八小时内不能及时栽植的，对种植土和树穴应当采取覆盖、洒水等防尘措施"⟩
theorem rule_6f3808e8ec6e_31 (e : Evidence) (i : Position) :
    review check_6f3808e8ec6e_31 e i = .fulfilled ↔
    e.applies check_6f3808e8ec6e_31 i (words check_6f3808e8ec6e_31 i) = .yes ∧
    e.fact check_6f3808e8ec6e_31 i (words check_6f3808e8ec6e_31 i) = .yes :=
  positive_iff check_6f3808e8ec6e_31 e i
example : tests check_6f3808e8ec6e_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第八条（节选）　市、县级人民政府设立红色资源保护专项资金，专项资金的来源包括：（一）上级财政专项补助的资金；（二）本级财政预算安排的资金；
列举前两项归类核对
-/
def check_af3e5da15d36_8 : Rule :=
  ⟨"市、县级人民政府设立红色资源保护专项资金，专项资金的来源包括", .member, "上级财政专项补助的资金", "本级财政预算安排的资金"⟩
theorem rule_af3e5da15d36_8 (e : Evidence) (i : Position) :
    review check_af3e5da15d36_8 e i = .listed ↔
    e.applies check_af3e5da15d36_8 i (words check_af3e5da15d36_8 i) = .yes ∧
    e.fact check_af3e5da15d36_8 i (words check_af3e5da15d36_8 i) = .yes :=
  positive_iff check_af3e5da15d36_8 e i
example : tests check_af3e5da15d36_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
