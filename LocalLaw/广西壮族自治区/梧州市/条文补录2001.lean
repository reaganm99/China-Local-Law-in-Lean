import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第五条（节选）　文化主管部门负责本行政区域内六堡茶文化保护工作，履行以下职责：（一）宣传、组织实施六堡茶文化保护的法律法规；（二）编制、实施六堡茶文化保护规划；（三）指导、监督六堡茶文化保护工作；（四）组织开展六堡茶文化调查、保存、研究、传承、传播、交流、利用等工作；（五）编制、管理六堡茶文化保护名录；（六）依照职权组织评审、推荐六堡茶文化申报各级文物保护单位、非物质文化遗产代表性项目，认定非物质文化遗产代表性项目保护单位和代表性传承人；（七）开展与六堡茶文化保护有关的其他工作。
清单职责适用
-/
def check_679791455ea8_5 : Rule := ⟨.responsibility, "文化主管部门负责本行政区域内六堡茶文化保护工作，履行以下职责：", ["宣传、组织实施六堡茶文化保护的法律法规", "编制、实施六堡茶文化保护规划", "指导、监督六堡茶文化保护工作", "组织开展六堡茶文化调查、保存、研究、传承、传播、交流、利用等工作", "编制、管理六堡茶文化保护名录", "依照职权组织评审、推荐六堡茶文化申报各级文物保护单位、非物质文化遗产代表性项目，认定非物质文化遗产代表性项目保护单位和代表性传承人", "开展与六堡茶文化保护有关的其他工作"]⟩
theorem rule_679791455ea8_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_679791455ea8_5.items[k]? = some s) (a : eligible e s) :
    review check_679791455ea8_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_679791455ea8_5 e k s h a
example : tests check_679791455ea8_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第九条（节选）　餐厨垃圾产生者应当遵守以下规定：（一）将餐厨垃圾与其他城市生活垃圾分开投放；（二）配合使用符合标准的餐厨垃圾全密闭专用收集容器，并保持容器完好、密闭、整洁；（三）将餐厨垃圾交由取得相关许可的餐厨垃圾收集、运输单位收集、运输；（四）法律、法规规定的其他要求。
清单义务适用
-/
def check_5656dd855527_9 : Rule := ⟨.duty, "餐厨垃圾产生者应当遵守以下规定：", ["将餐厨垃圾与其他城市生活垃圾分开投放", "配合使用符合标准的餐厨垃圾全密闭专用收集容器，并保持容器完好、密闭、整洁", "将餐厨垃圾交由取得相关许可的餐厨垃圾收集、运输单位收集、运输", "法律、法规规定的其他要求"]⟩
theorem rule_5656dd855527_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_5656dd855527_9.items[k]? = some s) (a : eligible e s) :
    review check_5656dd855527_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5656dd855527_9 e k s h a
example : tests check_5656dd855527_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第十条（节选）　餐厨垃圾收集、运输、处置单位应当遵守以下规定：（一）及时收集、运输餐厨垃圾和清理干净场地；（二）用于收集、运输餐厨垃圾的交通工具、容器应当标有“餐厨垃圾专用”字样；（三）处置餐厨垃圾时应当按照要求健全安全管理制度，配备安全设施，在处置过程中应当采取有效的污染防治措施；（四）法律、法规规定的其他要求。
清单义务适用
-/
def check_5656dd855527_10 : Rule := ⟨.duty, "餐厨垃圾收集、运输、处置单位应当遵守以下规定：", ["及时收集、运输餐厨垃圾和清理干净场地", "用于收集、运输餐厨垃圾的交通工具、容器应当标有“餐厨垃圾专用”字样", "处置餐厨垃圾时应当按照要求健全安全管理制度，配备安全设施，在处置过程中应当采取有效的污染防治措施", "法律、法规规定的其他要求"]⟩
theorem rule_5656dd855527_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_5656dd855527_10.items[k]? = some s) (a : eligible e s) :
    review check_5656dd855527_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5656dd855527_10 e k s h a
example : tests check_5656dd855527_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
