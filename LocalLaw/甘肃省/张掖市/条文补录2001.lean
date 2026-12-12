import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第三十八条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，对诚实守信信用主体可以采取下列激励措施：（一）在实施行政许可中，给予优先办理、简化程序、容缺受理等便利服务措施；（二）在实施财政项目安排、资金补助、招商引资、社会保障等优惠政策中，同等条件下列为优先选择对象；（三）在公共资源交易中，给予信用加分、提升信用等次；（四）在日常监管中，优化检查频次；（五）在信用门户网站或者相关媒体上进行宣传推介；（六）国家、省、市规定的其他激励措施。
清单许可适用
-/
def check_409d5a319aa2_38 : Rule := ⟨.option, "国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，对诚实守信信用主体可以采取下列激励措施：", ["在实施行政许可中，给予优先办理、简化程序、容缺受理等便利服务措施", "在实施财政项目安排、资金补助、招商引资、社会保障等优惠政策中，同等条件下列为优先选择对象", "在公共资源交易中，给予信用加分、提升信用等次", "在日常监管中，优化检查频次", "在信用门户网站或者相关媒体上进行宣传推介", "国家、省、市规定的其他激励措施"]⟩
theorem rule_409d5a319aa2_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_409d5a319aa2_38.items[k]? = some s) (a : eligible e s) :
    review check_409d5a319aa2_38 e (k+1) = resolve .option (e.acted s) :=
  applicable check_409d5a319aa2_38 e k s h a
example : tests check_409d5a319aa2_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十二条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，对发生严重失信行为的信用主体应当采取以下惩戒措施：（一）限制或者禁止进入相关行业；（二）限制相关任职资格；（三）限制享受财政性资金和项目支持政策；（四）限制参加政府采购，政府投资项目招标投标，国有土地招标、拍卖、挂牌等公共资源交易活动；（五）限制高消费；（六）法律、法规和国家规定的其他惩戒措施。
清单义务适用
-/
def check_409d5a319aa2_42 : Rule := ⟨.duty, "国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，对发生严重失信行为的信用主体应当采取以下惩戒措施：", ["限制或者禁止进入相关行业", "限制相关任职资格", "限制享受财政性资金和项目支持政策", "限制参加政府采购，政府投资项目招标投标，国有土地招标、拍卖、挂牌等公共资源交易活动", "限制高消费", "法律、法规和国家规定的其他惩戒措施"]⟩
theorem rule_409d5a319aa2_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_409d5a319aa2_42.items[k]? = some s) (a : eligible e s) :
    review check_409d5a319aa2_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_409d5a319aa2_42 e k s h a
example : tests check_409d5a319aa2_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
