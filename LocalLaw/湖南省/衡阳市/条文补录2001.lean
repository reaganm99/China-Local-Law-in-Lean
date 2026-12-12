import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第九条（节选）　施工单位在市政基础设施施工中除符合本条例第八条第一款的规定外，还应当采取下列扬尘污染防治措施：（一）实施路面挖掘、切割、铣刨等作业的，采取喷淋、洒水等防尘措施；（二）采取分段开挖、分段回填方式施工，回填后的沟槽采取覆盖、洒水等防尘措施；（三）施工现场采用人工洒水清扫或者使用车辆洒水冲洗；（四）路面基层养护期间采取洒水、覆盖等防尘措施；（五）道路或者绿地内管线敷设工程完工后，在四十八小时内恢复原貌，不得出现裸露地面；（六）城市主要道路、桥梁等工程施工时，对通行的临时道路进行硬化、洒水和清扫。
清单义务适用
-/
def check_0fa6217eeb6c_9 : Rule := ⟨.duty, "施工单位在市政基础设施施工中除符合本条例第八条第一款的规定外，还应当采取下列扬尘污染防治措施：", ["实施路面挖掘、切割、铣刨等作业的，采取喷淋、洒水等防尘措施", "采取分段开挖、分段回填方式施工，回填后的沟槽采取覆盖、洒水等防尘措施", "施工现场采用人工洒水清扫或者使用车辆洒水冲洗", "路面基层养护期间采取洒水、覆盖等防尘措施", "道路或者绿地内管线敷设工程完工后，在四十八小时内恢复原貌，不得出现裸露地面", "城市主要道路、桥梁等工程施工时，对通行的临时道路进行硬化、洒水和清扫"]⟩
theorem rule_0fa6217eeb6c_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_0fa6217eeb6c_9.items[k]? = some s) (a : eligible e s) :
    review check_0fa6217eeb6c_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0fa6217eeb6c_9 e k s h a
example : tests check_0fa6217eeb6c_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十二条（节选）　城市道路保洁作业单位应当采取下列扬尘污染防治措施：（一）城市主干道路推行清洁动力机械化清扫等低尘作业方式，并及时清理道路两侧的泥土、泥浆及垃圾；（二）采用人工方式清扫的，采取抑尘措施；（三）在干燥等容易产生扬尘的气象条件下，增加城市道路洒水、喷雾频次；（四）下水道清出的污泥当日清运。
清单义务适用
-/
def check_0fa6217eeb6c_12 : Rule := ⟨.duty, "城市道路保洁作业单位应当采取下列扬尘污染防治措施：", ["城市主干道路推行清洁动力机械化清扫等低尘作业方式，并及时清理道路两侧的泥土、泥浆及垃圾", "采用人工方式清扫的，采取抑尘措施", "在干燥等容易产生扬尘的气象条件下，增加城市道路洒水、喷雾频次", "下水道清出的污泥当日清运"]⟩
theorem rule_0fa6217eeb6c_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_0fa6217eeb6c_12.items[k]? = some s) (a : eligible e s) :
    review check_0fa6217eeb6c_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0fa6217eeb6c_12 e k s h a
example : tests check_0fa6217eeb6c_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
