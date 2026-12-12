import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十七条（节选）　立法说明应当包括以下内容：（一）需要立法解决的具体问题；（二）是否经过法定立法程序；（三）是否符合法律、行政法规、自治区级地方性法规；（四）与自治区人民政府规章是否一致，不一致的应当说明理由；（五）自治条例、单行条例有无变通规定情况及其变通内容和理由；（六）法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况；（七）其他需要说明的问题。
清单义务适用
-/
def check_a43a4efdddf9_57 : Rule := ⟨.duty, "立法说明应当包括以下内容：", ["需要立法解决的具体问题", "是否经过法定立法程序", "是否符合法律、行政法规、自治区级地方性法规", "与自治区人民政府规章是否一致，不一致的应当说明理由", "自治条例、单行条例有无变通规定情况及其变通内容和理由", "法规案设定行政许可、行政收费、行政处罚、行政强制以及涉及社会公众切身利益等内容的，应当具体说明依法举行听证会、论证会或者其他公开方式征求意见和意见采纳情况", "其他需要说明的问题"]⟩
theorem rule_a43a4efdddf9_57 (e : Evidence) (k : Nat) (s : String)
    (h : check_a43a4efdddf9_57.items[k]? = some s) (a : eligible e s) :
    review check_a43a4efdddf9_57 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a43a4efdddf9_57 e k s h a
example : tests check_a43a4efdddf9_57 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十三条（节选）　通信业务经营者应当采取下列措施保护通信设施：（一）在通信设施周围设置围墙、栅栏等安全保护设施，并设立明显警示标志；（二）建立通信设施保护和管理制度，落实安全保护措施，实行常态化巡查、维护和管理；（三）制定应对突发事件的通信保障应急预案，建立通信应急队伍，保障应急设备、物资储备，组织通信应急演练；（四）对共建共享的通信设施实行集中管理、统一维护，并与有关单位建立通信设施保护联防机制。
清单义务适用
-/
def check_3afcb192b6e7_23 : Rule := ⟨.duty, "通信业务经营者应当采取下列措施保护通信设施：", ["在通信设施周围设置围墙、栅栏等安全保护设施，并设立明显警示标志", "建立通信设施保护和管理制度，落实安全保护措施，实行常态化巡查、维护和管理", "制定应对突发事件的通信保障应急预案，建立通信应急队伍，保障应急设备、物资储备，组织通信应急演练", "对共建共享的通信设施实行集中管理、统一维护，并与有关单位建立通信设施保护联防机制"]⟩
theorem rule_3afcb192b6e7_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_3afcb192b6e7_23.items[k]? = some s) (a : eligible e s) :
    review check_3afcb192b6e7_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3afcb192b6e7_23 e k s h a
example : tests check_3afcb192b6e7_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
