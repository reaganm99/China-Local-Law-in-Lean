import Std

/- 《湘西土家族苗族自治州文明行为促进条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州文明行为促进条例»

/- 原文
第十六条　禁止下列旅游不文明行为：
（一）毁损文物古迹、风景名胜等旅游资源；
（二）违反景区、景点管理规定，扰乱旅游秩序；
（三）向游客索取小费，诱导、欺骗、强迫或者变相强迫游客购物或者参加额外付费旅游项目；
（四）法律、法规禁止的其他旅游不文明行为。
-/

/- 第十六条第二项。违反景区或景点管理规定且扰乱旅游秩序的行为属于本项禁止情形。 -/
def art16SecondItem (breachesSiteRules disruptsTourismOrder : Bool) : Bool :=
  breachesSiteRules && disruptsTourismOrder

theorem art16_site_rule_and_disruption {breachesSiteRules disruptsTourismOrder : Bool}
    (breach : breachesSiteRules = true) (disruption : disruptsTourismOrder = true) :
    art16SecondItem breachesSiteRules disruptsTourismOrder = true := by
  simp [art16SecondItem, breach, disruption]

example : art16SecondItem true true = true := by decide
example : art16SecondItem true false = false := by decide
example : art16SecondItem false true = false := by decide

/- 原文
第十七条　禁止下列网络不文明行为：
（一）利用互联网发布和传播虚假、低俗、淫秽、暴力等不良信息；
（二）通过发帖、评论、人肉搜索等方式攻击、诽谤、谩骂他人，实施网络暴力；
（三）通过电话、短信、微信等方式向不特定人发送商业信息，干扰他人正常生活；
（四）法律、法规禁止的其他网络不文明行为。
-/

/- 第十七条第三项。通过电话、短信、微信等方式向不特定人发送商业信息并干扰他人正常生活的，属于本项禁止情形。 -/
def art17ThirdItem (usesCoveredChannel sendsCommercialMessage recipientsUnspecified
    disruptsNormalLife : Bool) : Bool :=
  usesCoveredChannel && sendsCommercialMessage && recipientsUnspecified && disruptsNormalLife

theorem art17_commercial_message_disruption {channel commercial unspecified disruption : Bool}
    (hc : channel = true) (hm : commercial = true)
    (hu : unspecified = true) (hd : disruption = true) :
    art17ThirdItem channel commercial unspecified disruption = true := by
  simp [art17ThirdItem, hc, hm, hu, hd]

example : art17ThirdItem true true true true = true := by decide
example : art17ThirdItem true true false true = false := by decide
example : art17ThirdItem true true true false = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州文明行为促进条例»
