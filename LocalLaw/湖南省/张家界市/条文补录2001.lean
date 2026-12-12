import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第十条（节选）　户外广告和招牌设置专项规划应当包括以下内容：（一）户外广告和招牌设置的布局、总量、种类等控制原则；（二）公益广告的设置位置和数量；（三）明确禁止、限制、适宜设置户外广告和招牌的区域；（四）对各区域内户外广告和招牌位置、规格、造型、色彩等具体要求。
清单义务适用
-/
def check_e14654e20914_10 : Rule := ⟨.duty, "户外广告和招牌设置专项规划应当包括以下内容：", ["户外广告和招牌设置的布局、总量、种类等控制原则", "公益广告的设置位置和数量", "明确禁止、限制、适宜设置户外广告和招牌的区域", "对各区域内户外广告和招牌位置、规格、造型、色彩等具体要求"]⟩
theorem rule_e14654e20914_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_e14654e20914_10.items[k]? = some s) (a : eligible e s) :
    review check_e14654e20914_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e14654e20914_10 e k s h a
example : tests check_e14654e20914_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十二条（节选）　房屋建筑工程施工除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：（一）施工工地的车行道路应当进行硬化，并采取洒水、喷洒抑尘剂等措施；（二）建筑施工脚手架外侧应当设置符合标准的密目防尘安全网或者防尘布，拆除时应当采取洒水、喷雾等防尘措施；（三）超过三个月不能开工的，建设单位应当进行场地绿化、铺装或者遮盖；（四）建筑垃圾、工程渣土应当在四十八小时内清运，不能及时清运的，施工单位应采取完全覆盖防尘网或者防尘布等措施；（五）土方作业阶段，施工单位应当采取洒水、覆盖等抑尘措施，达到作业区扬尘不扩散到界外，施工现场非作业区目测无扬尘的要求。
清单义务适用
-/
def check_9cc4ad6b4b80_12 : Rule := ⟨.duty, "房屋建筑工程施工除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：", ["施工工地的车行道路应当进行硬化，并采取洒水、喷洒抑尘剂等措施", "建筑施工脚手架外侧应当设置符合标准的密目防尘安全网或者防尘布，拆除时应当采取洒水、喷雾等防尘措施", "超过三个月不能开工的，建设单位应当进行场地绿化、铺装或者遮盖", "建筑垃圾、工程渣土应当在四十八小时内清运，不能及时清运的，施工单位应采取完全覆盖防尘网或者防尘布等措施", "土方作业阶段，施工单位应当采取洒水、覆盖等抑尘措施，达到作业区扬尘不扩散到界外，施工现场非作业区目测无扬尘的要求"]⟩
theorem rule_9cc4ad6b4b80_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_9cc4ad6b4b80_12.items[k]? = some s) (a : eligible e s) :
    review check_9cc4ad6b4b80_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9cc4ad6b4b80_12 e k s h a
example : tests check_9cc4ad6b4b80_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十三条（节选）　建筑装修装饰施工除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：（一）易产生扬尘污染的装饰装修材料应当采取覆盖措施，粉末状材料应当密封存放；（二）机械剔凿作业时应当采取局部覆盖、喷淋等防尘措施；（三）作业中产生的装修装饰垃圾应当及时清运，投放到指定地点。
清单义务适用
-/
def check_9cc4ad6b4b80_13 : Rule := ⟨.duty, "建筑装修装饰施工除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：", ["易产生扬尘污染的装饰装修材料应当采取覆盖措施，粉末状材料应当密封存放", "机械剔凿作业时应当采取局部覆盖、喷淋等防尘措施", "作业中产生的装修装饰垃圾应当及时清运，投放到指定地点"]⟩
theorem rule_9cc4ad6b4b80_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_9cc4ad6b4b80_13.items[k]? = some s) (a : eligible e s) :
    review check_9cc4ad6b4b80_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9cc4ad6b4b80_13 e k s h a
example : tests check_9cc4ad6b4b80_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十四条（节选）　市政公用设施、城市道路、地下管线等工程施工除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：（一）实施路面切割、破碎等作业时，采取洒水、喷雾等抑尘措施；（二）采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖或者洒水等抑尘措施；（三）挖掘地面和清扫施工现场时，进行洒水降尘；（四）对机动车辆通行的临时道路实施硬化、洒水和清扫。
清单义务适用
-/
def check_9cc4ad6b4b80_14 : Rule := ⟨.duty, "市政公用设施、城市道路、地下管线等工程施工除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：", ["实施路面切割、破碎等作业时，采取洒水、喷雾等抑尘措施", "采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖或者洒水等抑尘措施", "挖掘地面和清扫施工现场时，进行洒水降尘", "对机动车辆通行的临时道路实施硬化、洒水和清扫"]⟩
theorem rule_9cc4ad6b4b80_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_9cc4ad6b4b80_14.items[k]? = some s) (a : eligible e s) :
    review check_9cc4ad6b4b80_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9cc4ad6b4b80_14 e k s h a
example : tests check_9cc4ad6b4b80_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十五条（节选）　城乡规划确定的建设用地范围内的拆除工程施工应当符合下列扬尘污染防治要求：（一）采取全封闭作业，并采取洒水、喷淋等防尘措施；（二）建筑垃圾应当集中堆放，采取覆盖、密封、洒水等防尘措施，及时清运，不得在工地围挡外堆放；（三）已拆除完工的待建工地暂时不能开工建设的应当设置围墙或者围挡，对裸露地面采取绿化、铺装或者遮盖等防尘措施。
清单义务适用
-/
def check_9cc4ad6b4b80_15 : Rule := ⟨.duty, "城乡规划确定的建设用地范围内的拆除工程施工应当符合下列扬尘污染防治要求：", ["采取全封闭作业，并采取洒水、喷淋等防尘措施", "建筑垃圾应当集中堆放，采取覆盖、密封、洒水等防尘措施，及时清运，不得在工地围挡外堆放", "已拆除完工的待建工地暂时不能开工建设的应当设置围墙或者围挡，对裸露地面采取绿化、铺装或者遮盖等防尘措施"]⟩
theorem rule_9cc4ad6b4b80_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_9cc4ad6b4b80_15.items[k]? = some s) (a : eligible e s) :
    review check_9cc4ad6b4b80_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9cc4ad6b4b80_15 e k s h a
example : tests check_9cc4ad6b4b80_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第十六条（节选）　实施绿化作业除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：（一）绿化作业土壤不得直接倾倒在道路上，种植土、弃土应当及时清运，不能及时清运的，应当覆盖、洒水防尘；（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等防尘措施；（三）道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路缘石五厘米以上；（四）绿化带、行道树下的裸露土地应当覆盖或者绿化。
清单义务适用
-/
def check_9cc4ad6b4b80_16 : Rule := ⟨.duty, "实施绿化作业除符合本条例第十一条的规定外，还应当符合下列扬尘污染防治要求：", ["绿化作业土壤不得直接倾倒在道路上，种植土、弃土应当及时清运，不能及时清运的，应当覆盖、洒水防尘", "栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等防尘措施", "道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路缘石五厘米以上", "绿化带、行道树下的裸露土地应当覆盖或者绿化"]⟩
theorem rule_9cc4ad6b4b80_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_9cc4ad6b4b80_16.items[k]? = some s) (a : eligible e s) :
    review check_9cc4ad6b4b80_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9cc4ad6b4b80_16 e k s h a
example : tests check_9cc4ad6b4b80_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第二十条（节选）　堆放工业物料、工业固体废弃物、建筑物料、建筑渣土、建筑垃圾等易产生扬尘污染物料的堆场，应当符合下列扬尘污染防治要求：（一）物料堆场、露天仓库应当划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）场地地面应当硬化；（三）采用不低于堆放物高度的严密围挡或者其他封闭仓储设施，配备喷淋或者其他抑尘设施；（四）需要频繁装卸作业的，应在密闭车间进行。
清单义务适用
-/
def check_9cc4ad6b4b80_20 : Rule := ⟨.duty, "堆放工业物料、工业固体废弃物、建筑物料、建筑渣土、建筑垃圾等易产生扬尘污染物料的堆场，应当符合下列扬尘污染防治要求：", ["物料堆场、露天仓库应当划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "场地地面应当硬化", "采用不低于堆放物高度的严密围挡或者其他封闭仓储设施，配备喷淋或者其他抑尘设施", "需要频繁装卸作业的，应在密闭车间进行"]⟩
theorem rule_9cc4ad6b4b80_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_9cc4ad6b4b80_20.items[k]? = some s) (a : eligible e s) :
    review check_9cc4ad6b4b80_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9cc4ad6b4b80_20 e k s h a
example : tests check_9cc4ad6b4b80_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
