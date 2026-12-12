import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十三条（节选）　公益活动参与者享有以下权利：（一）根据自己的意愿和时间、能力等条件，选择参加公益活动；（二）获得与所从事公益活动相关的信息和培训；（三）获得与所从事公益活动相关的必须条件和必要保障；（四）请求公益活动组织者帮助解决在公益活动中遇到的问题；（五）向公益活动组织者提出意见和建议；（六）其他依法享有的权利。
清单权利适用
-/
def check_503b1aa3c4d5_13 : Rule := ⟨.right, "公益活动参与者享有以下权利：", ["根据自己的意愿和时间、能力等条件，选择参加公益活动", "获得与所从事公益活动相关的信息和培训", "获得与所从事公益活动相关的必须条件和必要保障", "请求公益活动组织者帮助解决在公益活动中遇到的问题", "向公益活动组织者提出意见和建议", "其他依法享有的权利"]⟩
theorem rule_503b1aa3c4d5_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_503b1aa3c4d5_13.items[k]? = some s) (a : eligible e s) :
    review check_503b1aa3c4d5_13 e (k+1) = resolve .right (e.acted s) :=
  applicable check_503b1aa3c4d5_13 e k s h a
example : tests check_503b1aa3c4d5_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
