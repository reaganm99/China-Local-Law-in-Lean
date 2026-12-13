import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十八条（节选）　邮政管理部门依法履行监督管理职责，可以采取下列监督检查措施：（一）进入邮政企业、快递企业或者涉嫌发生违法活动的其他场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关文件、资料、凭证；（四）经邮政管理部门负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
清单许可适用
-/
def check_4014c059d9c5_38 : Rule := ⟨.option, "邮政管理部门依法履行监督管理职责，可以采取下列监督检查措施：", ["进入邮政企业、快递企业或者涉嫌发生违法活动的其他场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关文件、资料、凭证", "经邮政管理部门负责人批准，查封与违法活动有关的场所，扣押用于违法活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查"]⟩
theorem rule_4014c059d9c5_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_4014c059d9c5_38.items[k]? = some s) (a : eligible e s) :
    review check_4014c059d9c5_38 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4014c059d9c5_38 e k s h a
example : tests check_4014c059d9c5_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
