import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当采取下列措施推进惠企惠民政策集成服务：（一）梳理各项惠企惠民政策，纳入全市统一的惠企惠民政策平台，向社会公布惠企惠民政策事项清单和办事指南，并及时进行动态更新；（二）通过多层次、多渠道开展惠企惠民政策宣传、培训和解读；
按引导语核对前两项义务
-/
def check_8c5dca763ec2_24 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当采取下列措施推进惠企惠民政策集成服务", .must, "梳理各项惠企惠民政策，纳入全市统一的惠企惠民政策平台，向社会公布惠企惠民政策事项清单和办事指南，并及时进行动态更新", "通过多层次、多渠道开展惠企惠民政策宣传、培训和解读"⟩
theorem rule_8c5dca763ec2_24 (e : Evidence) (i : Position) :
    review check_8c5dca763ec2_24 e i = .fulfilled ↔
    e.applies check_8c5dca763ec2_24 i (words check_8c5dca763ec2_24 i) = .yes ∧
    e.fact check_8c5dca763ec2_24 i (words check_8c5dca763ec2_24 i) = .yes :=
  positive_iff check_8c5dca763ec2_24 e i
example : tests check_8c5dca763ec2_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第四十三条（节选）　本条例下列用语的含义：（一）全民健身场地设施，是指用于全民健身活动的建筑物、场地和设备，包括公共体育场地设施、经营性体育场地设施、学校体育场地设施、居民住宅区的体育场地设施以及国家机关、企业事业单位和其他组织内部的体育场地设施。（二）公共体育场地设施，是指由各级人民政府或者社会力量举办的，向公众开放用于开展体育活动的公益性建筑物、场地和设备。
按引导语核对前两项的归属
-/
def check_01a8c92a13f5_43 : Rule :=
  ⟨"本条例下列用语的含义", .member, "全民健身场地设施，是指用于全民健身活动的建筑物、场地和设备，包括公共体育场地设施、经营性体育场地设施、学校体育场地设施、居民住宅区的体育场地设施以及国家机关、企业事业单位和其他组织内部的体育场地设施", "公共体育场地设施，是指由各级人民政府或者社会力量举办的，向公众开放用于开展体育活动的公益性建筑物、场地和设备"⟩
theorem rule_01a8c92a13f5_43 (e : Evidence) (i : Position) :
    review check_01a8c92a13f5_43 e i = .listed ↔
    e.applies check_01a8c92a13f5_43 i (words check_01a8c92a13f5_43 i) = .yes ∧
    e.fact check_01a8c92a13f5_43 i (words check_01a8c92a13f5_43 i) = .yes :=
  positive_iff check_01a8c92a13f5_43 e i
example : tests check_01a8c92a13f5_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第三十一条（节选）　禁止任何单位和个人实施下列用水行为：（一）擅自将城乡供水设施与供热、中水等用水系统相连接；（二）擅自改变用水类别；
按引导语核对前两项禁止事项
-/
def check_85f4f6db0340_31 : Rule :=
  ⟨"禁止任何单位和个人实施下列用水行为", .ban, "擅自将城乡供水设施与供热、中水等用水系统相连接", "擅自改变用水类别"⟩
theorem rule_85f4f6db0340_31 (e : Evidence) (i : Position) :
    review check_85f4f6db0340_31 e i = .prohibited ↔
    e.applies check_85f4f6db0340_31 i (words check_85f4f6db0340_31 i) = .yes ∧
    e.fact check_85f4f6db0340_31 i (words check_85f4f6db0340_31 i) = .yes :=
  positive_iff check_85f4f6db0340_31 e i
example : tests check_85f4f6db0340_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第八条（节选）　公民应当遵守下列公共秩序文明行为规范：（一）言谈举止文明，不得大声喧哗、不得说粗话脏话；（二）着装整洁得体，不得赤膊光膀；
按引导语核对前两项的归属
-/
def check_ca88c5c4a100_8 : Rule :=
  ⟨"公民应当遵守下列公共秩序文明行为规范", .member, "言谈举止文明，不得大声喧哗、不得说粗话脏话", "着装整洁得体，不得赤膊光膀"⟩
theorem rule_ca88c5c4a100_8 (e : Evidence) (i : Position) :
    review check_ca88c5c4a100_8 e i = .listed ↔
    e.applies check_ca88c5c4a100_8 i (words check_ca88c5c4a100_8 i) = .yes ∧
    e.fact check_ca88c5c4a100_8 i (words check_ca88c5c4a100_8 i) = .yes :=
  positive_iff check_ca88c5c4a100_8 e i
example : tests check_ca88c5c4a100_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十条（节选）　公民应当遵守下列公共环境卫生文明行为规范：（一）不得随地吐痰、便溺，不乱扔垃圾，按规定分类投放生活垃圾；（二）不得在禁烟场所吸烟；
按引导语核对前两项的归属
-/
def check_ca88c5c4a100_10 : Rule :=
  ⟨"公民应当遵守下列公共环境卫生文明行为规范", .member, "不得随地吐痰、便溺，不乱扔垃圾，按规定分类投放生活垃圾", "不得在禁烟场所吸烟"⟩
theorem rule_ca88c5c4a100_10 (e : Evidence) (i : Position) :
    review check_ca88c5c4a100_10 e i = .listed ↔
    e.applies check_ca88c5c4a100_10 i (words check_ca88c5c4a100_10 i) = .yes ∧
    e.fact check_ca88c5c4a100_10 i (words check_ca88c5c4a100_10 i) = .yes :=
  positive_iff check_ca88c5c4a100_10 e i
example : tests check_ca88c5c4a100_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第十三条（节选）　公民应当遵守下列乡村文明行为规范：（一）遵守村规民约，树立文明乡风，养成文明健康生活方式；（二）保持庭院以及房前屋后卫生、整洁，按照规定投放生活垃圾，不得随意堆放柴草、土石、粪便等杂物；
按引导语核对前两项的归属
-/
def check_ca88c5c4a100_13 : Rule :=
  ⟨"公民应当遵守下列乡村文明行为规范", .member, "遵守村规民约，树立文明乡风，养成文明健康生活方式", "保持庭院以及房前屋后卫生、整洁，按照规定投放生活垃圾，不得随意堆放柴草、土石、粪便等杂物"⟩
theorem rule_ca88c5c4a100_13 (e : Evidence) (i : Position) :
    review check_ca88c5c4a100_13 e i = .listed ↔
    e.applies check_ca88c5c4a100_13 i (words check_ca88c5c4a100_13 i) = .yes ∧
    e.fact check_ca88c5c4a100_13 i (words check_ca88c5c4a100_13 i) = .yes :=
  positive_iff check_ca88c5c4a100_13 e i
example : tests check_ca88c5c4a100_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
