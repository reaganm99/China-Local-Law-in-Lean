import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十条（节选）　市、区人民政府有关部门应当按照下列规定履行山体保护工作职责：（一）城市管理行政执法部门负责对违法建设，倾倒、堆放、填埋生活垃圾和建筑垃圾，焚烧秸秆等行为进行查处；（二）住房和城乡建设行政主管部门负责对改变城市园林绿地使用性质、临时占用城市园林绿化用地、砍伐和移植城市树木和古树名木等行为进行监督管理；
按引导语核对前两项义务
-/
def check_351d3dfb8959_10 : Rule :=
  ⟨"市、区人民政府有关部门应当按照下列规定履行山体保护工作职责", .must, "城市管理行政执法部门负责对违法建设，倾倒、堆放、填埋生活垃圾和建筑垃圾，焚烧秸秆等行为进行查处", "住房和城乡建设行政主管部门负责对改变城市园林绿地使用性质、临时占用城市园林绿化用地、砍伐和移植城市树木和古树名木等行为进行监督管理"⟩
theorem rule_351d3dfb8959_10 (e : Evidence) (i : Position) :
    review check_351d3dfb8959_10 e i = .fulfilled ↔
    e.applies check_351d3dfb8959_10 i (words check_351d3dfb8959_10 i) = .yes ∧
    e.fact check_351d3dfb8959_10 i (words check_351d3dfb8959_10 i) = .yes :=
  positive_iff check_351d3dfb8959_10 e i
example : tests check_351d3dfb8959_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第三十一条（节选）　破损山体修复治理的责任人按照下列规定确定：（一）经审批同意的建设项目造成山体破损的，建设单位或者个人是责任人。（二）擅自施工造成山体破损的，建设单位或者个人是责任人。
按引导语核对前两项的归属
-/
def check_351d3dfb8959_31 : Rule :=
  ⟨"破损山体修复治理的责任人按照下列规定确定", .member, "经审批同意的建设项目造成山体破损的，建设单位或者个人是责任人", "擅自施工造成山体破损的，建设单位或者个人是责任人"⟩
theorem rule_351d3dfb8959_31 (e : Evidence) (i : Position) :
    review check_351d3dfb8959_31 e i = .listed ↔
    e.applies check_351d3dfb8959_31 i (words check_351d3dfb8959_31 i) = .yes ∧
    e.fact check_351d3dfb8959_31 i (words check_351d3dfb8959_31 i) = .yes :=
  positive_iff check_351d3dfb8959_31 e i
example : tests check_351d3dfb8959_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第三十三条（节选）　本条例下列用语的含义：（一）非常规水资源，是指除地表水、地下水资源以外，雨水、再生水等经过处理后可以再生利用的水源。（二）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
按引导语核对前两项的归属
-/
def check_23566d75acb0_33 : Rule :=
  ⟨"本条例下列用语的含义", .member, "非常规水资源，是指除地表水、地下水资源以外，雨水、再生水等经过处理后可以再生利用的水源", "雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值"⟩
theorem rule_23566d75acb0_33 (e : Evidence) (i : Position) :
    review check_23566d75acb0_33 e i = .listed ↔
    e.applies check_23566d75acb0_33 i (words check_23566d75acb0_33 i) = .yes ∧
    e.fact check_23566d75acb0_33 i (words check_23566d75acb0_33 i) = .yes :=
  positive_iff check_23566d75acb0_33 e i
example : tests check_23566d75acb0_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第二十九条（节选）　违反本条例规定，有下列情形之一的，对单位责令改正，通报批评；情节严重的，依法对直接负责的主管人员和其他直接责任人员给予行政处分：（一）巡查责任单位不履行巡查职责，未发现违法建设或者发现后不及时劝阻、制止和报告的；（二）查处机关发现违法建设或者接到违法建设投诉、举报，不依法及时处理的；
按引导语核对前两项的归属
-/
def check_c33ddbb2cd12_29 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，对单位责令改正，通报批评；情节严重的，依法对直接负责的主管人员和其他直接责任人员给予行政处分", .member, "巡查责任单位不履行巡查职责，未发现违法建设或者发现后不及时劝阻、制止和报告的", "查处机关发现违法建设或者接到违法建设投诉、举报，不依法及时处理的"⟩
theorem rule_c33ddbb2cd12_29 (e : Evidence) (i : Position) :
    review check_c33ddbb2cd12_29 e i = .listed ↔
    e.applies check_c33ddbb2cd12_29 i (words check_c33ddbb2cd12_29 i) = .yes ∧
    e.fact check_c33ddbb2cd12_29 i (words check_c33ddbb2cd12_29 i) = .yes :=
  positive_iff check_c33ddbb2cd12_29 e i
example : tests check_c33ddbb2cd12_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
