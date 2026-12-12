import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第十七条（节选）　业主在住宅物业管理中，履行下列义务：（一）遵守临时管理规约、管理规约、业主大会议事规则；（二）遵守物业共用部分和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照相关规定交纳住宅专项维修资金；（五）按照约定支付物业费；（六）不得损害公共利益和他人合法权益；（七）配合物业服务企业执行政府依法实施的应急处置措施和其他管理措施；（八）相关行为应当符合节约资源、保护生态环境的要求；（九）法律、法规规定的其他义务。
清单义务适用
-/
def check_103ab5ba880e_17 : Rule := ⟨.duty, "业主在住宅物业管理中，履行下列义务：", ["遵守临时管理规约、管理规约、业主大会议事规则", "遵守物业共用部分和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照相关规定交纳住宅专项维修资金", "按照约定支付物业费", "不得损害公共利益和他人合法权益", "配合物业服务企业执行政府依法实施的应急处置措施和其他管理措施", "相关行为应当符合节约资源、保护生态环境的要求", "法律、法规规定的其他义务"]⟩
theorem rule_103ab5ba880e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_103ab5ba880e_17.items[k]? = some s) (a : eligible e s) :
    review check_103ab5ba880e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_103ab5ba880e_17 e k s h a
example : tests check_103ab5ba880e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
