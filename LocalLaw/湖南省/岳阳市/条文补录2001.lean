import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十四条（节选）　建设单位应当采取下列措施防治扬尘污染：（一）将扬尘污染防治费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任；（二）依法进行环境影响评价的，在建设项目环境影响评价文件中，应当包括扬尘污染的评价内容和防治措施；（三）在招标文件中要求投标人制定施工现场扬尘污染防治措施，并列入评审内容；（四）对不能开工的建设用地的裸露泥地采取覆盖、绿化、铺装或者遮盖等扬尘污染防治措施；（五）监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监督管理责任。
清单义务适用
-/
def check_0aa6eda68f80_14 : Rule := ⟨.duty, "建设单位应当采取下列措施防治扬尘污染：", ["将扬尘污染防治费用列入工程造价，并在施工承包合同中明确施工单位扬尘污染防治责任", "依法进行环境影响评价的，在建设项目环境影响评价文件中，应当包括扬尘污染的评价内容和防治措施", "在招标文件中要求投标人制定施工现场扬尘污染防治措施，并列入评审内容", "对不能开工的建设用地的裸露泥地采取覆盖、绿化、铺装或者遮盖等扬尘污染防治措施", "监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监督管理责任"]⟩
theorem rule_0aa6eda68f80_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_14.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_14 e k s h a
example : tests check_0aa6eda68f80_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十七条（节选）　工程施工应当符合下列扬尘污染防治要求：（一）施工现场出入口应当公示扬尘污染防治措施、负责人，扬尘监督管理部门以及举报电话等信息；（二）城市主要路段、一般路段的施工工地应当分别设置高度不低于二点五米、一点八米的硬质封闭围挡或者围墙；（三）施工工地的出入口通道内侧安装车辆冲洗设施和污水沉淀池，并定期清扫周边道路，保证出场车辆和周边道路洁净；（四）对施工工地出入口、主要道路、加工区和物料堆放场地进行硬化并辅以喷淋洒水等措施，对其他场地进行覆盖或者临时绿化；（五）对易产生扬尘污染的建筑材料密闭存放或者集中、分类堆放，采取覆盖、喷淋洒水等有效防尘措施，并使用专业车辆运输；（六）对建筑垃圾、建筑土石方及其他废弃物应当在四十八小时内运到指定地点处置，不能及时清运的，应当采取防尘网或者防尘布等覆盖措施；（七）按照市人民政府的规定使用预拌混凝土、预拌砂浆；（八）采取分段作业、择时施工、洒水防尘等措施，降低扬尘污染。
清单义务适用
-/
def check_0aa6eda68f80_17 : Rule := ⟨.duty, "工程施工应当符合下列扬尘污染防治要求：", ["施工现场出入口应当公示扬尘污染防治措施、负责人，扬尘监督管理部门以及举报电话等信息", "城市主要路段、一般路段的施工工地应当分别设置高度不低于二点五米、一点八米的硬质封闭围挡或者围墙", "施工工地的出入口通道内侧安装车辆冲洗设施和污水沉淀池，并定期清扫周边道路，保证出场车辆和周边道路洁净", "对施工工地出入口、主要道路、加工区和物料堆放场地进行硬化并辅以喷淋洒水等措施，对其他场地进行覆盖或者临时绿化", "对易产生扬尘污染的建筑材料密闭存放或者集中、分类堆放，采取覆盖、喷淋洒水等有效防尘措施，并使用专业车辆运输", "对建筑垃圾、建筑土石方及其他废弃物应当在四十八小时内运到指定地点处置，不能及时清运的，应当采取防尘网或者防尘布等覆盖措施", "按照市人民政府的规定使用预拌混凝土、预拌砂浆", "采取分段作业、择时施工、洒水防尘等措施，降低扬尘污染"]⟩
theorem rule_0aa6eda68f80_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_17.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_17 e k s h a
example : tests check_0aa6eda68f80_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第十九条（节选）　房屋装饰装修工程施工，除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：（一）易产生扬尘污染的装饰装修材料采取覆盖措施；（二）墙体拆改、开槽切割等采取局部覆盖、喷淋等防尘措施；（三）及时封闭清运装饰装修垃圾，禁止高空抛掷、扬撒。
清单义务适用
-/
def check_0aa6eda68f80_19 : Rule := ⟨.duty, "房屋装饰装修工程施工，除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：", ["易产生扬尘污染的装饰装修材料采取覆盖措施", "墙体拆改、开槽切割等采取局部覆盖、喷淋等防尘措施", "及时封闭清运装饰装修垃圾，禁止高空抛掷、扬撒"]⟩
theorem rule_0aa6eda68f80_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_19.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_19 e k s h a
example : tests check_0aa6eda68f80_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十条（节选）　城乡规划确定的建设用地范围内拆除房屋或者其他建构筑物，除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：（一）全程采取持续加压洒水或者喷淋洒水等防尘措施；（二）在人口密集区及临街区域拆除作业的，应当设置防护排架并外挂密闭式防尘网；（三）拆除工程完毕后二十四小时内应当对裸露地面进行覆盖、绿化或者铺装。
清单义务适用
-/
def check_0aa6eda68f80_20 : Rule := ⟨.duty, "城乡规划确定的建设用地范围内拆除房屋或者其他建构筑物，除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：", ["全程采取持续加压洒水或者喷淋洒水等防尘措施", "在人口密集区及临街区域拆除作业的，应当设置防护排架并外挂密闭式防尘网", "拆除工程完毕后二十四小时内应当对裸露地面进行覆盖、绿化或者铺装"]⟩
theorem rule_0aa6eda68f80_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_20.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_20 e k s h a
example : tests check_0aa6eda68f80_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十一条（节选）　道路和管线施工，除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：（一）道路、桥梁等工程施工时，施工单位应当对同步通行机动车的临时道路实施硬化、洒水和清扫；（二）采取分段开挖、分段回填方式施工的，已回填的沟槽，应当采取覆盖、喷淋洒水等防尘措施；（三）实施路面挖掘、切割、铣刨等作业时，采取喷淋洒水等防尘措施；（四）城市道路两侧管线敷设工程完工后，四十八小时内恢复原貌；（五）清扫施工现场和路面基层养护期间采取覆盖、喷淋洒水等防尘措施。
清单义务适用
-/
def check_0aa6eda68f80_21 : Rule := ⟨.duty, "道路和管线施工，除符合本条例第十七条规定外，还应当符合下列扬尘污染防治要求：", ["道路、桥梁等工程施工时，施工单位应当对同步通行机动车的临时道路实施硬化、洒水和清扫", "采取分段开挖、分段回填方式施工的，已回填的沟槽，应当采取覆盖、喷淋洒水等防尘措施", "实施路面挖掘、切割、铣刨等作业时，采取喷淋洒水等防尘措施", "城市道路两侧管线敷设工程完工后，四十八小时内恢复原貌", "清扫施工现场和路面基层养护期间采取覆盖、喷淋洒水等防尘措施"]⟩
theorem rule_0aa6eda68f80_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_21.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_21 e k s h a
example : tests check_0aa6eda68f80_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十二条（节选）　园林绿化施工应当符合下列扬尘污染防治要求：（一）绿化作业土壤不得倾倒路面，栽种土、弃土应当及时清运，不能及时清运的，采取覆盖、喷淋洒水等防尘措施；（二）栽植行道树时，所挖树穴在二十四小时内不能栽植的，对树穴和栽种土采取覆盖等防尘措施；（三）三千平方米以上的成片绿化建设作业，在绿化用地周围设置不低于一点八米的硬质密闭围挡，在施工工地出口内侧设置车辆清洗设施以及配套的排水、泥浆沉淀设施；（四）道路中心隔离带、分车带等，没有采取覆盖或者绿化的，回填土壤应当低于路缘石；（五）城市新建道路绿化带、行道树下的裸露泥地应当进行覆盖或者绿化。
清单义务适用
-/
def check_0aa6eda68f80_22 : Rule := ⟨.duty, "园林绿化施工应当符合下列扬尘污染防治要求：", ["绿化作业土壤不得倾倒路面，栽种土、弃土应当及时清运，不能及时清运的，采取覆盖、喷淋洒水等防尘措施", "栽植行道树时，所挖树穴在二十四小时内不能栽植的，对树穴和栽种土采取覆盖等防尘措施", "三千平方米以上的成片绿化建设作业，在绿化用地周围设置不低于一点八米的硬质密闭围挡，在施工工地出口内侧设置车辆清洗设施以及配套的排水、泥浆沉淀设施", "道路中心隔离带、分车带等，没有采取覆盖或者绿化的，回填土壤应当低于路缘石", "城市新建道路绿化带、行道树下的裸露泥地应当进行覆盖或者绿化"]⟩
theorem rule_0aa6eda68f80_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_22.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_22 e k s h a
example : tests check_0aa6eda68f80_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第二十八条（节选）　重污染天气Ⅲ级以上预警信息发布后，应当符合下列扬尘污染防治要求：（一）渣土、砂石、土方、灰浆、煤炭、水泥等运输车辆应当停止运输；（二）不得进行土石方挖填、转运和建构筑物拆除等易产生扬尘污染的作业；（三）不得在城乡规划确定的建设用地范围内进行土地平整、换土、原土过筛等作业。
清单义务适用
-/
def check_0aa6eda68f80_28 : Rule := ⟨.duty, "重污染天气Ⅲ级以上预警信息发布后，应当符合下列扬尘污染防治要求：", ["渣土、砂石、土方、灰浆、煤炭、水泥等运输车辆应当停止运输", "不得进行土石方挖填、转运和建构筑物拆除等易产生扬尘污染的作业", "不得在城乡规划确定的建设用地范围内进行土地平整、换土、原土过筛等作业"]⟩
theorem rule_0aa6eda68f80_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_0aa6eda68f80_28.items[k]? = some s) (a : eligible e s) :
    review check_0aa6eda68f80_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0aa6eda68f80_28 e k s h a
example : tests check_0aa6eda68f80_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
