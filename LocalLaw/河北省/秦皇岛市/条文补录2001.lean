import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十五条（节选）　地方性法规解释要求应当说明下列事项：（一）地方性法规名称以及需要解释的具体条款；（二）主要争议内容及其理由；（三）提议人名称以及提议日期；（四）常务委员会法制工作机构认为需要了解的其他情况。
清单义务适用
-/
def check_cc8a510eee99_55 : Rule := ⟨.duty, "地方性法规解释要求应当说明下列事项：", ["地方性法规名称以及需要解释的具体条款", "主要争议内容及其理由", "提议人名称以及提议日期", "常务委员会法制工作机构认为需要了解的其他情况"]⟩
theorem rule_cc8a510eee99_55 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc8a510eee99_55.items[k]? = some s) (a : eligible e s) :
    review check_cc8a510eee99_55 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cc8a510eee99_55 e k s h a
example : tests check_cc8a510eee99_55 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十四条（节选）　户外广告的设置应当符合以下要求：（一）符合户外广告设置规划，外观形式应当与街景协调，并保持完好、整洁；（二）内容真实、健康，符合社会主义核心价值观和有关法律、法规的要求；（三）出现破损、陈旧、污迹影响市容的，设置人应当及时维修、清洗、更换或者拆除；（四）设置大型户外广告或者利用悬挂物、充气装置、实物造型等载体设置广告，应当符合《河北省城市市容和环境卫生条例》的相关要求；（五）国家、省其他有关规定。
清单义务适用
-/
def check_8187ee855d7d_14 : Rule := ⟨.duty, "户外广告的设置应当符合以下要求：", ["符合户外广告设置规划，外观形式应当与街景协调，并保持完好、整洁", "内容真实、健康，符合社会主义核心价值观和有关法律、法规的要求", "出现破损、陈旧、污迹影响市容的，设置人应当及时维修、清洗、更换或者拆除", "设置大型户外广告或者利用悬挂物、充气装置、实物造型等载体设置广告，应当符合《河北省城市市容和环境卫生条例》的相关要求", "国家、省其他有关规定"]⟩
theorem rule_8187ee855d7d_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_8187ee855d7d_14.items[k]? = some s) (a : eligible e s) :
    review check_8187ee855d7d_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8187ee855d7d_14 e k s h a
example : tests check_8187ee855d7d_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十五条（节选）　禁止以下户外广告设置、发布行为：（一）在城市道路、桥梁、隧道、绿地和河道护栏等公共设施，以及车站、码头、广场、公园和学校周边等公共场所张贴小广告；（二）跨街巷悬挂或者在杆柱间凌空悬挂横幅、条幅或者设置过街门楣；（三）在建（构）筑物的外立面、市政公用设施箱体、管线和树木上张贴、涂写、刻画、吊挂商业广告或者利用建（构）筑物阳台、门窗发布信息；（四）法律、法规禁止的其他户外广告设置、发布行为。
清单禁止适用
-/
def check_8187ee855d7d_15 : Rule := ⟨.prohibition, "禁止以下户外广告设置、发布行为：", ["在城市道路、桥梁、隧道、绿地和河道护栏等公共设施，以及车站、码头、广场、公园和学校周边等公共场所张贴小广告", "跨街巷悬挂或者在杆柱间凌空悬挂横幅、条幅或者设置过街门楣", "在建（构）筑物的外立面、市政公用设施箱体、管线和树木上张贴、涂写、刻画、吊挂商业广告或者利用建（构）筑物阳台、门窗发布信息", "法律、法规禁止的其他户外广告设置、发布行为"]⟩
theorem rule_8187ee855d7d_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_8187ee855d7d_15.items[k]? = some s) (a : eligible e s) :
    review check_8187ee855d7d_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_8187ee855d7d_15 e k s h a
example : tests check_8187ee855d7d_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第十七条（节选）　农村环境卫生应当符合下列要求：（一）道路平整，环境整洁，无明显坑洼积水，无垃圾死角；（二）墙壁、门面、电线杆、树木无乱贴乱画；（三）庭院内外卫生清洁，物品堆放整齐，无侵街占道现象；（四）河道、水塘、水沟等水体无漂浮垃圾；（五）使用无害化卫生厕所；（六）推行城乡一体化垃圾处理。
清单义务适用
-/
def check_56ab34e53f30_17 : Rule := ⟨.duty, "农村环境卫生应当符合下列要求：", ["道路平整，环境整洁，无明显坑洼积水，无垃圾死角", "墙壁、门面、电线杆、树木无乱贴乱画", "庭院内外卫生清洁，物品堆放整齐，无侵街占道现象", "河道、水塘、水沟等水体无漂浮垃圾", "使用无害化卫生厕所", "推行城乡一体化垃圾处理"]⟩
theorem rule_56ab34e53f30_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_56ab34e53f30_17.items[k]? = some s) (a : eligible e s) :
    review check_56ab34e53f30_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_56ab34e53f30_17 e k s h a
example : tests check_56ab34e53f30_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第二十条（节选）　个人应当遵守下列社会卫生规范：（一）不随地吐痰、便溺；（二）不乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）等废弃物；（三）按照规定倾倒垃圾、污水或者粪便；（四）不在禁止吸烟的场所吸烟；（五）不从事其他有碍社会卫生的行为。
清单义务适用
-/
def check_56ab34e53f30_20 : Rule := ⟨.duty, "个人应当遵守下列社会卫生规范：", ["不随地吐痰、便溺", "不乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、饮料瓶（盒）等废弃物", "按照规定倾倒垃圾、污水或者粪便", "不在禁止吸烟的场所吸烟", "不从事其他有碍社会卫生的行为"]⟩
theorem rule_56ab34e53f30_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_56ab34e53f30_20.items[k]? = some s) (a : eligible e s) :
    review check_56ab34e53f30_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_56ab34e53f30_20 e k s h a
example : tests check_56ab34e53f30_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文节选
第十七条（节选）　使用昌黎葡萄酒国家地理标志专用标志应当符合以下条件：（一）采用本产区种植的酿酒葡萄；（二）在本产区内生产、灌装葡萄酒；（三）葡萄酒酿造工艺、感官、理化指标等符合《地理标志产品昌黎葡萄酒》相关要求。
清单义务适用
-/
def check_f0eaa9326ff2_17 : Rule := ⟨.duty, "使用昌黎葡萄酒国家地理标志专用标志应当符合以下条件：", ["采用本产区种植的酿酒葡萄", "在本产区内生产、灌装葡萄酒", "葡萄酒酿造工艺、感官、理化指标等符合《地理标志产品昌黎葡萄酒》相关要求"]⟩
theorem rule_f0eaa9326ff2_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0eaa9326ff2_17.items[k]? = some s) (a : eligible e s) :
    review check_f0eaa9326ff2_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0eaa9326ff2_17 e k s h a
example : tests check_f0eaa9326ff2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第十四条（节选）　餐厨废弃物产生者应当遵守下列规定：（一）使用专用收集容器对餐厨废弃物进行单独存放，不得混入餐具、废纸等其他垃圾；（二）与餐厨废弃物收集、运输企业签订书面协议；（三）在经营场所适当位置设置专用收集容器存放点，保持餐厨废弃物收集容器密闭整洁以及周边环境干净卫生，不得影响食品卫生安全和市容环境卫生；（四）在餐厨废弃物产生后二十四小时内交给收集、运输企业，不得交给收集、运输企业之外的其他单位或者个人。
清单义务适用
-/
def check_20ee58507ca0_14 : Rule := ⟨.duty, "餐厨废弃物产生者应当遵守下列规定：", ["使用专用收集容器对餐厨废弃物进行单独存放，不得混入餐具、废纸等其他垃圾", "与餐厨废弃物收集、运输企业签订书面协议", "在经营场所适当位置设置专用收集容器存放点，保持餐厨废弃物收集容器密闭整洁以及周边环境干净卫生，不得影响食品卫生安全和市容环境卫生", "在餐厨废弃物产生后二十四小时内交给收集、运输企业，不得交给收集、运输企业之外的其他单位或者个人"]⟩
theorem rule_20ee58507ca0_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_20ee58507ca0_14.items[k]? = some s) (a : eligible e s) :
    review check_20ee58507ca0_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_20ee58507ca0_14 e k s h a
example : tests check_20ee58507ca0_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
