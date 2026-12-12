import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第八条（节选）　建设单位应当采取下列扬尘污染防治措施：（一）将扬尘污染防治费用列入工程造价，做到专款专用，并在施工承包合同中明确施工单位扬尘污染防治责任；（二）依法进行环境影响评价的，在建设项目环境影响评价文件中，应当包括扬尘污染的评价内容和防治措施；（三）对不能开工的建设用地的裸露地面采取覆盖、绿化、铺装或者遮盖等扬尘污染防治措施；（四）监督施工单位制定扬尘污染防治实施方案、落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监督管理责任。
清单义务适用
-/
def check_a75f9036b285_8 : Rule := ⟨.duty, "建设单位应当采取下列扬尘污染防治措施：", ["将扬尘污染防治费用列入工程造价，做到专款专用，并在施工承包合同中明确施工单位扬尘污染防治责任", "依法进行环境影响评价的，在建设项目环境影响评价文件中，应当包括扬尘污染的评价内容和防治措施", "对不能开工的建设用地的裸露地面采取覆盖、绿化、铺装或者遮盖等扬尘污染防治措施", "监督施工单位制定扬尘污染防治实施方案、落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监督管理责任"]⟩
theorem rule_a75f9036b285_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_a75f9036b285_8.items[k]? = some s) (a : eligible e s) :
    review check_a75f9036b285_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a75f9036b285_8 e k s h a
example : tests check_a75f9036b285_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十条（节选）　建（构）筑物拆除施工时，除符合本条例第九条第一款第一项、第二项、第四项、第五项规定外，还应当符合下列扬尘污染防治要求：（一）全程采取加压洒水或者喷淋洒水等措施，达到施工现场作业区扬尘不扩散到界外、非作业区目测无扬尘的要求；（二）在人口密集区及临街区域拆除作业的，应当设置防护排架并外挂密闭式防尘网；（三）拆除工程完毕后应当及时对裸露地面进行覆盖、绿化或者铺装。
清单义务适用
-/
def check_a75f9036b285_10 : Rule := ⟨.duty, "建（构）筑物拆除施工时，除符合本条例第九条第一款第一项、第二项、第四项、第五项规定外，还应当符合下列扬尘污染防治要求：", ["全程采取加压洒水或者喷淋洒水等措施，达到施工现场作业区扬尘不扩散到界外、非作业区目测无扬尘的要求", "在人口密集区及临街区域拆除作业的，应当设置防护排架并外挂密闭式防尘网", "拆除工程完毕后应当及时对裸露地面进行覆盖、绿化或者铺装"]⟩
theorem rule_a75f9036b285_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_a75f9036b285_10.items[k]? = some s) (a : eligible e s) :
    review check_a75f9036b285_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a75f9036b285_10 e k s h a
example : tests check_a75f9036b285_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十三条（节选）　预拌混凝土、预拌砂浆生产场所，除符合本条例第十二条规定外，还应当采取以下大气颗粒物污染防治措施：（一）建立大气颗粒物污染防治管理制度，并由专人负责大气颗粒物污染防治工作；（二）粉料仓上料口应当采用密闭性良好的接口装置，加强对粉料仓收尘装置的维护保养；（三）设置砂石分离机，污水浆通过沉淀处理后重复使用，对撒漏的固体物料进行资源化利用；（四）罐车筒体外观、进料口、出料槽等部位均不得有砼结块和积垢，并应当安装防止水泥浆撒漏的接料装置，保持车体整洁。
清单义务适用
-/
def check_a75f9036b285_13 : Rule := ⟨.duty, "预拌混凝土、预拌砂浆生产场所，除符合本条例第十二条规定外，还应当采取以下大气颗粒物污染防治措施：", ["建立大气颗粒物污染防治管理制度，并由专人负责大气颗粒物污染防治工作", "粉料仓上料口应当采用密闭性良好的接口装置，加强对粉料仓收尘装置的维护保养", "设置砂石分离机，污水浆通过沉淀处理后重复使用，对撒漏的固体物料进行资源化利用", "罐车筒体外观、进料口、出料槽等部位均不得有砼结块和积垢，并应当安装防止水泥浆撒漏的接料装置，保持车体整洁"]⟩
theorem rule_a75f9036b285_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_a75f9036b285_13.items[k]? = some s) (a : eligible e s) :
    review check_a75f9036b285_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a75f9036b285_13 e k s h a
example : tests check_a75f9036b285_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十五条（节选）　城市道路保洁应当符合下列扬尘污染防治要求：（一）城市主要道路应当实行清洁动力机械化清扫等低尘作业方式，并及时清理道路两侧的泥土、泥浆及垃圾，其他道路应当逐步推广；（二）采用人工方式清扫的，应当采取洒水等抑尘措施；（三）在干燥等易产生扬尘的气象条件下，应当增加城市主要道路的洒水次数。
清单义务适用
-/
def check_a75f9036b285_15 : Rule := ⟨.duty, "城市道路保洁应当符合下列扬尘污染防治要求：", ["城市主要道路应当实行清洁动力机械化清扫等低尘作业方式，并及时清理道路两侧的泥土、泥浆及垃圾，其他道路应当逐步推广", "采用人工方式清扫的，应当采取洒水等抑尘措施", "在干燥等易产生扬尘的气象条件下，应当增加城市主要道路的洒水次数"]⟩
theorem rule_a75f9036b285_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a75f9036b285_15.items[k]? = some s) (a : eligible e s) :
    review check_a75f9036b285_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a75f9036b285_15 e k s h a
example : tests check_a75f9036b285_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
