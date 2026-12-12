import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第三十条（节选）　筹备组成员应当符合下列相关条件：（一）具有完全民事行为能力；（二）本人、配偶及其亲属未在为本物业管理区域提供服务的物业服务企业任职；（三）无索取、非法收受建设单位、物业服务企业的利益或者报酬的行为；（四）法律、法规规定的其他条件。
清单义务适用
-/
def check_834934156f6d_30 : Rule := ⟨.duty, "筹备组成员应当符合下列相关条件：", ["具有完全民事行为能力", "本人、配偶及其亲属未在为本物业管理区域提供服务的物业服务企业任职", "无索取、非法收受建设单位、物业服务企业的利益或者报酬的行为", "法律、法规规定的其他条件"]⟩
theorem rule_834934156f6d_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_834934156f6d_30.items[k]? = some s) (a : eligible e s) :
    review check_834934156f6d_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_834934156f6d_30 e k s h a
example : tests check_834934156f6d_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第五十一条（节选）　物业服务企业享有以下权利：（一）根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）可以将专项服务事项委托给专业性服务组织或者其他第三人，但不得将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；（三）法律、法规规定和物业服务合同约定或者业主大会授予的其他权利。
清单权利适用
-/
def check_834934156f6d_51 : Rule := ⟨.right, "物业服务企业享有以下权利：", ["根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "可以将专项服务事项委托给专业性服务组织或者其他第三人，但不得将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人", "法律、法规规定和物业服务合同约定或者业主大会授予的其他权利"]⟩
theorem rule_834934156f6d_51 (e : Evidence) (k : Nat) (s : String)
    (h : check_834934156f6d_51.items[k]? = some s) (a : eligible e s) :
    review check_834934156f6d_51 e (k+1) = resolve .right (e.acted s) :=
  applicable check_834934156f6d_51 e k s h a
example : tests check_834934156f6d_51 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
