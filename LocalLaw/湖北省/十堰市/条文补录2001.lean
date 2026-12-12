import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第八条（节选）　户外广告设置专项规划应当包括以下内容：（一）户外广告种类、总量、布局的控制原则；（二）明确禁止、限制、适宜设置户外广告的区位；（三）对各区位内户外广告和招牌位置、形式、规格、色彩的整体要求；（四）公益广告设置的总量、区位。
清单义务适用
-/
def check_cc817380cd62_8 : Rule := ⟨.duty, "户外广告设置专项规划应当包括以下内容：", ["户外广告种类、总量、布局的控制原则", "明确禁止、限制、适宜设置户外广告的区位", "对各区位内户外广告和招牌位置、形式、规格、色彩的整体要求", "公益广告设置的总量、区位"]⟩
theorem rule_cc817380cd62_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_cc817380cd62_8.items[k]? = some s) (a : eligible e s) :
    review check_cc817380cd62_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_cc817380cd62_8 e k s h a
example : tests check_cc817380cd62_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第十九条（节选）　堆放工业物料、建筑堆料、建筑渣土、建筑垃圾等易产生扬尘污染的物料堆场，应当采取下列措施：（一）划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）设置高于堆放物高度的严密围挡或者其他封闭仓储设施，配备喷淋或者其他防尘抑尘设备；（三）生产用原料需要频繁装卸作业的，在密闭车间进行。
清单义务适用
-/
def check_9ac9a2dbc9d8_19 : Rule := ⟨.duty, "堆放工业物料、建筑堆料、建筑渣土、建筑垃圾等易产生扬尘污染的物料堆场，应当采取下列措施：", ["划分物料堆放区域与道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "设置高于堆放物高度的严密围挡或者其他封闭仓储设施，配备喷淋或者其他防尘抑尘设备", "生产用原料需要频繁装卸作业的，在密闭车间进行"]⟩
theorem rule_9ac9a2dbc9d8_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ac9a2dbc9d8_19.items[k]? = some s) (a : eligible e s) :
    review check_9ac9a2dbc9d8_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9ac9a2dbc9d8_19 e k s h a
example : tests check_9ac9a2dbc9d8_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
