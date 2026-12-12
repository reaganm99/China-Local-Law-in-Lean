import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十二条（节选）　工程施工应当符合下列扬尘污染防治要求：（一）施工工地周围按照规范要求设置硬质密闭围挡；（二）施工工地出入口、主要道路、加工区等场地进行硬化处理；（三）施工工地采取洒水、喷淋、覆盖、铺装、绿化等防尘措施；（四）施工工地的出入口通道及其周边道路应当保持清洁，安装车辆冲洗设施，保持出场车辆干净；（五）易产生扬尘污染的建筑材料应当密闭存放或者采取覆盖、洒水、仓储等防尘措施，集中、分类堆放，并封闭运输；（六）建筑垃圾、工程渣土不得高处抛撒，应当及时封闭清运到指定的场所处理；（七）外脚手架设置悬挂清洁、无破损的密闭式防尘网封闭，拆除时应当采取洒水、喷淋等防尘措施；（八）启动Ⅲ级（黄色）预警或者气象预报风速达到四级以上时，不得进行土方挖填、转运和拆除等易产生扬尘污染的作业。
清单义务适用
-/
def check_ad7f44e6dc70_12 : Rule := ⟨.duty, "工程施工应当符合下列扬尘污染防治要求：", ["施工工地周围按照规范要求设置硬质密闭围挡", "施工工地出入口、主要道路、加工区等场地进行硬化处理", "施工工地采取洒水、喷淋、覆盖、铺装、绿化等防尘措施", "施工工地的出入口通道及其周边道路应当保持清洁，安装车辆冲洗设施，保持出场车辆干净", "易产生扬尘污染的建筑材料应当密闭存放或者采取覆盖、洒水、仓储等防尘措施，集中、分类堆放，并封闭运输", "建筑垃圾、工程渣土不得高处抛撒，应当及时封闭清运到指定的场所处理", "外脚手架设置悬挂清洁、无破损的密闭式防尘网封闭，拆除时应当采取洒水、喷淋等防尘措施", "启动Ⅲ级（黄色）预警或者气象预报风速达到四级以上时，不得进行土方挖填、转运和拆除等易产生扬尘污染的作业"]⟩
theorem rule_ad7f44e6dc70_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad7f44e6dc70_12.items[k]? = some s) (a : eligible e s) :
    review check_ad7f44e6dc70_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad7f44e6dc70_12 e k s h a
example : tests check_ad7f44e6dc70_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十三条（节选）　市政基础设施工程施工，除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：（一）实施路面挖掘、切割、铣刨等作业时，采取喷淋、洒水等防尘措施；（二）采取分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施；（三）施工现场采用人工洒水清扫或者使用车辆洒水冲洗，施工吹灰不得采用鼓风机吹扫；（四）路面基层养护期间采取洒水、覆盖等防尘措施；（五）道路或者绿地内管线敷设工程完工后，一周内恢复原貌，不得留裸露地面；（六）城市主要道路、桥梁等工程施工时，施工单位应当对同步通行机动车辆的临时道路实施硬化、洒水和清扫。
清单义务适用
-/
def check_ad7f44e6dc70_13 : Rule := ⟨.duty, "市政基础设施工程施工，除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：", ["实施路面挖掘、切割、铣刨等作业时，采取喷淋、洒水等防尘措施", "采取分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施", "施工现场采用人工洒水清扫或者使用车辆洒水冲洗，施工吹灰不得采用鼓风机吹扫", "路面基层养护期间采取洒水、覆盖等防尘措施", "道路或者绿地内管线敷设工程完工后，一周内恢复原貌，不得留裸露地面", "城市主要道路、桥梁等工程施工时，施工单位应当对同步通行机动车辆的临时道路实施硬化、洒水和清扫"]⟩
theorem rule_ad7f44e6dc70_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad7f44e6dc70_13.items[k]? = some s) (a : eligible e s) :
    review check_ad7f44e6dc70_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad7f44e6dc70_13 e k s h a
example : tests check_ad7f44e6dc70_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十四条（节选）　城乡规划确定的建设用地范围内拆除房屋或者其他建（构）筑物，除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：（一）全程采取持续加压洒水或者喷淋等防尘措施；（二）人口密集区及临街区域拆除作业，设置防护排架并外挂密闭式防尘网。
清单义务适用
-/
def check_ad7f44e6dc70_14 : Rule := ⟨.duty, "城乡规划确定的建设用地范围内拆除房屋或者其他建（构）筑物，除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：", ["全程采取持续加压洒水或者喷淋等防尘措施", "人口密集区及临街区域拆除作业，设置防护排架并外挂密闭式防尘网"]⟩
theorem rule_ad7f44e6dc70_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad7f44e6dc70_14.items[k]? = some s) (a : eligible e s) :
    review check_ad7f44e6dc70_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad7f44e6dc70_14 e k s h a
example : tests check_ad7f44e6dc70_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十五条（节选）　城市建筑物装饰装修工程，除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：（一）易产生扬尘污染的装饰装修材料采取覆盖措施；（二）墙体拆改、开槽切割等采取局部覆盖、喷淋等防尘措施；（三）及时封闭清运装饰装修垃圾，不得高处抛撒。
清单义务适用
-/
def check_ad7f44e6dc70_15 : Rule := ⟨.duty, "城市建筑物装饰装修工程，除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：", ["易产生扬尘污染的装饰装修材料采取覆盖措施", "墙体拆改、开槽切割等采取局部覆盖、喷淋等防尘措施", "及时封闭清运装饰装修垃圾，不得高处抛撒"]⟩
theorem rule_ad7f44e6dc70_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad7f44e6dc70_15.items[k]? = some s) (a : eligible e s) :
    review check_ad7f44e6dc70_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad7f44e6dc70_15 e k s h a
example : tests check_ad7f44e6dc70_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十六条（节选）　园林绿化施工应当符合下列扬尘污染防治要求：（一）绿化作业土壤不得倾倒路面，种植土、弃土应当及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等防尘措施；（三）道路中心隔离带、分车带等，没有采取绿化覆盖的，回填土边缘应当低于道牙；（四）绿化带、行道树下的裸露土地应当覆盖或者绿化。
清单义务适用
-/
def check_ad7f44e6dc70_16 : Rule := ⟨.duty, "园林绿化施工应当符合下列扬尘污染防治要求：", ["绿化作业土壤不得倾倒路面，种植土、弃土应当及时清运，不能及时清运的，采取覆盖、洒水等防尘措施", "栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等防尘措施", "道路中心隔离带、分车带等，没有采取绿化覆盖的，回填土边缘应当低于道牙", "绿化带、行道树下的裸露土地应当覆盖或者绿化"]⟩
theorem rule_ad7f44e6dc70_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad7f44e6dc70_16.items[k]? = some s) (a : eligible e s) :
    review check_ad7f44e6dc70_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad7f44e6dc70_16 e k s h a
example : tests check_ad7f44e6dc70_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十二条（节选）　城市建成区露天货运机动车停车场应当符合下列扬尘污染防治要求：（一）停车场周围采用高大乔木、绿植作为隔离，或者设置硬质密闭围挡；（二）停车地面采取硬化处理，场内裸露地面采取绿化或者透水铺装等措施；（三）配备车辆冲洗设施，保持出场车辆干净。
清单义务适用
-/
def check_ad7f44e6dc70_22 : Rule := ⟨.duty, "城市建成区露天货运机动车停车场应当符合下列扬尘污染防治要求：", ["停车场周围采用高大乔木、绿植作为隔离，或者设置硬质密闭围挡", "停车地面采取硬化处理，场内裸露地面采取绿化或者透水铺装等措施", "配备车辆冲洗设施，保持出场车辆干净"]⟩
theorem rule_ad7f44e6dc70_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad7f44e6dc70_22.items[k]? = some s) (a : eligible e s) :
    review check_ad7f44e6dc70_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad7f44e6dc70_22 e k s h a
example : tests check_ad7f44e6dc70_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
