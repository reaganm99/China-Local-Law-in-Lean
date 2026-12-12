import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十一条（节选）　施工单位在市政基础设施、公路、桥梁、水利工程等施工中除符合本条例第十条的规定外，还应当采取下列防治措施：（一）实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施；（二）采取分段开挖、分段回填的，及时进行土方回填，回填后的沟槽采取覆盖、洒水等防尘措施；（三）使用风钻挖掘地面和清扫施工现场时，进行洒水抑尘；（四）道路路面破损的，及时修复；（五）法律、法规规定的其他措施。
清单义务适用
-/
def check_07c1cb5ad336_11 : Rule := ⟨.duty, "施工单位在市政基础设施、公路、桥梁、水利工程等施工中除符合本条例第十条的规定外，还应当采取下列防治措施：", ["实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施", "采取分段开挖、分段回填的，及时进行土方回填，回填后的沟槽采取覆盖、洒水等防尘措施", "使用风钻挖掘地面和清扫施工现场时，进行洒水抑尘", "道路路面破损的，及时修复", "法律、法规规定的其他措施"]⟩
theorem rule_07c1cb5ad336_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_07c1cb5ad336_11.items[k]? = some s) (a : eligible e s) :
    review check_07c1cb5ad336_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_07c1cb5ad336_11 e k s h a
example : tests check_07c1cb5ad336_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十三条（节选）　预拌混凝土和预拌砂浆生产企业应当采取下列防治措施：（一）设置密闭罩棚、挡风墙，防尘网或者防尘布覆盖等防尘措施；（二）装卸作业的操作区域进行密闭或者预湿、喷淋处理；（三）生产场地出入口设置车辆冲洗专用设施并保持正常使用；（四）罐车安装防止混凝土、砂浆遗撒的接料装置；（五）法律、法规规定的其他措施。
清单义务适用
-/
def check_07c1cb5ad336_13 : Rule := ⟨.duty, "预拌混凝土和预拌砂浆生产企业应当采取下列防治措施：", ["设置密闭罩棚、挡风墙，防尘网或者防尘布覆盖等防尘措施", "装卸作业的操作区域进行密闭或者预湿、喷淋处理", "生产场地出入口设置车辆冲洗专用设施并保持正常使用", "罐车安装防止混凝土、砂浆遗撒的接料装置", "法律、法规规定的其他措施"]⟩
theorem rule_07c1cb5ad336_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_07c1cb5ad336_13.items[k]? = some s) (a : eligible e s) :
    review check_07c1cb5ad336_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_07c1cb5ad336_13 e k s h a
example : tests check_07c1cb5ad336_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十六条（节选）　堆放易产生扬尘污染物料的场所应当采取下列防治措施：（一）物料堆场、道路应当进行硬化，大型堆场出入口设置车辆冲洗专用设施并保持正常使用；（二）堆放的物料应当密闭，不能密闭的，设置高于堆放物高度的硬质密闭围挡并进行覆盖；（三）划分物料堆放区域和道路的界线，及时清除遗撒的物料，保持物料堆放区域和道路整洁；（四）装卸物料作业应当密闭，不能密闭的，采取洒水、喷淋等降尘措施，采用密闭输送设备作业的，应当在装料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施正常使用；（五）法律、法规规定的其他措施。
清单义务适用
-/
def check_07c1cb5ad336_16 : Rule := ⟨.duty, "堆放易产生扬尘污染物料的场所应当采取下列防治措施：", ["物料堆场、道路应当进行硬化，大型堆场出入口设置车辆冲洗专用设施并保持正常使用", "堆放的物料应当密闭，不能密闭的，设置高于堆放物高度的硬质密闭围挡并进行覆盖", "划分物料堆放区域和道路的界线，及时清除遗撒的物料，保持物料堆放区域和道路整洁", "装卸物料作业应当密闭，不能密闭的，采取洒水、喷淋等降尘措施，采用密闭输送设备作业的，应当在装料、卸料处配备吸尘、喷淋等防尘设施，并保持防尘设施正常使用", "法律、法规规定的其他措施"]⟩
theorem rule_07c1cb5ad336_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_07c1cb5ad336_16.items[k]? = some s) (a : eligible e s) :
    review check_07c1cb5ad336_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_07c1cb5ad336_16 e k s h a
example : tests check_07c1cb5ad336_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十八条（节选）　矿产资源开采应当采取下列防治措施：（一）露天开采矿产资源，应当采取喷淋、集中开采、运输道路硬化等措施；（二）矿山、填埋场和消纳场实施分区作业，并采取有效的扬尘污染防治措施；（三）制定并落实生态修复计划，对停用的采矿、取土用地，应当及时回填、绿化，恢复生态环境；（四）法律、法规规定的其他措施。
清单义务适用
-/
def check_07c1cb5ad336_18 : Rule := ⟨.duty, "矿产资源开采应当采取下列防治措施：", ["露天开采矿产资源，应当采取喷淋、集中开采、运输道路硬化等措施", "矿山、填埋场和消纳场实施分区作业，并采取有效的扬尘污染防治措施", "制定并落实生态修复计划，对停用的采矿、取土用地，应当及时回填、绿化，恢复生态环境", "法律、法规规定的其他措施"]⟩
theorem rule_07c1cb5ad336_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_07c1cb5ad336_18.items[k]? = some s) (a : eligible e s) :
    review check_07c1cb5ad336_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_07c1cb5ad336_18 e k s h a
example : tests check_07c1cb5ad336_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第十七条（节选）　在长港河管理范围内，不得有以下行为：（一）乱扔果皮、纸屑、口香糖、包装物、塑料瓶等废弃物；（二）折损花木，损坏绿地、草坪；（三）在非指定区域野炊烧烤、游泳；（四）清洗车辆、洗涤衣物等；（五）擅自开展水上娱乐活动；（六）其他影响长港河保护的不文明行为。
清单禁止适用
-/
def check_749cfb72197b_17 : Rule := ⟨.prohibition, "在长港河管理范围内，不得有以下行为：", ["乱扔果皮、纸屑、口香糖、包装物、塑料瓶等废弃物", "折损花木，损坏绿地、草坪", "在非指定区域野炊烧烤、游泳", "清洗车辆、洗涤衣物等", "擅自开展水上娱乐活动", "其他影响长港河保护的不文明行为"]⟩
theorem rule_749cfb72197b_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_749cfb72197b_17.items[k]? = some s) (a : eligible e s) :
    review check_749cfb72197b_17 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_749cfb72197b_17 e k s h a
example : tests check_749cfb72197b_17 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
