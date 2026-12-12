import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第十条（节选）　个人办理养犬登记应当提供下列材料：（一）个人身份证明、户口簿或者居住证；（二）不动产权属证明或者房屋租赁合同；（三）犬只狂犬病免疫证明；（四）饲养导盲犬、扶助犬的，应当提交残疾人证明等材料。
清单义务适用
-/
def check_04aa9fbc68e8_10 : Rule := ⟨.duty, "个人办理养犬登记应当提供下列材料：", ["个人身份证明、户口簿或者居住证", "不动产权属证明或者房屋租赁合同", "犬只狂犬病免疫证明", "饲养导盲犬、扶助犬的，应当提交残疾人证明等材料"]⟩
theorem rule_04aa9fbc68e8_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_04aa9fbc68e8_10.items[k]? = some s) (a : eligible e s) :
    review check_04aa9fbc68e8_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_04aa9fbc68e8_10 e k s h a
example : tests check_04aa9fbc68e8_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十二条（节选）　对无失信信息记录，且具有本条例第十二条列明的守信信息记录，可以采取下列激励措施：（一）在行政管理和公共服务中给予优先办理、简化程序等便利；（二）在实施财政资金补助、税收、招商引资、创业扶持、社会保障等优惠政策中，列为同等条件下优先选择对象或者给予重点支持；（三）在公共资源交易中，给予信用加分、提升信用等次；（四）在日常监督管理和专项检查中，优化检查方式，合理降低抽查比例，减少检查频次；（五）在克拉玛依信用门户网站或者相关媒体上进行宣传推介；（六）国家、自治区和本市规定的其他激励措施。
清单许可适用
-/
def check_7d8aeb5944ad_22 : Rule := ⟨.option, "对无失信信息记录，且具有本条例第十二条列明的守信信息记录，可以采取下列激励措施：", ["在行政管理和公共服务中给予优先办理、简化程序等便利", "在实施财政资金补助、税收、招商引资、创业扶持、社会保障等优惠政策中，列为同等条件下优先选择对象或者给予重点支持", "在公共资源交易中，给予信用加分、提升信用等次", "在日常监督管理和专项检查中，优化检查方式，合理降低抽查比例，减少检查频次", "在克拉玛依信用门户网站或者相关媒体上进行宣传推介", "国家、自治区和本市规定的其他激励措施"]⟩
theorem rule_7d8aeb5944ad_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_7d8aeb5944ad_22.items[k]? = some s) (a : eligible e s) :
    review check_7d8aeb5944ad_22 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7d8aeb5944ad_22 e k s h a
example : tests check_7d8aeb5944ad_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
