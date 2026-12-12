import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第三十条（节选）　禁止任何单位和个人实施下列盗水行为：（一）擅自在城市供水管道及其附属设施上接管取水；（二）擅自转供城市公共供水或者将居民生活用水改作其他用水；（三）绕过注册水表取水或者改动注册水表封印取水；（四）人为致使注册水表停滞、失灵、逆行等，使注册水表少计量或者不计量取水；（五）违反规定使用城市公共消火栓取水；（六）其他盗用城市供水的行为。
逐项禁令核对
-/
def check_ec39fe8976c3_30 : Rule := ⟨.prohibition, "禁止任何单位和个人实施下列盗水行为：", ["擅自在城市供水管道及其附属设施上接管取水", "擅自转供城市公共供水或者将居民生活用水改作其他用水", "绕过注册水表取水或者改动注册水表封印取水", "人为致使注册水表停滞、失灵、逆行等，使注册水表少计量或者不计量取水", "违反规定使用城市公共消火栓取水", "其他盗用城市供水的行为"]⟩
theorem rule_ec39fe8976c3_30 (e : Evidence) (k : Nat) (s : String) (h : check_ec39fe8976c3_30.items[k]? = some s) :
    (review check_ec39fe8976c3_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ec39fe8976c3_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ec39fe8976c3_30 e k s h, applicable check_ec39fe8976c3_30 e k s h⟩
example : probes check_ec39fe8976c3_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十条（节选）　公民应当文明旅游,自觉遵守下列规范：（一）尊重当地风俗习惯、文化传统，尊重英雄人物和历史文化名人；（二）爱护文物古迹、风景名胜、旅游设施；（三）服从景区、景点工作人员引导和管理；（四）文明旅游应当遵守的其他规范。
逐项履行核对
-/
def check_441ce5c388cc_20 : Rule := ⟨.duty, "公民应当文明旅游,自觉遵守下列规范：", ["尊重当地风俗习惯、文化传统，尊重英雄人物和历史文化名人", "爱护文物古迹、风景名胜、旅游设施", "服从景区、景点工作人员引导和管理", "文明旅游应当遵守的其他规范"]⟩
theorem rule_441ce5c388cc_20 (e : Evidence) (k : Nat) (s : String) (h : check_441ce5c388cc_20.items[k]? = some s) :
    (review check_441ce5c388cc_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_441ce5c388cc_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_441ce5c388cc_20 e k s h, applicable check_441ce5c388cc_20 e k s h⟩
example : probes check_441ce5c388cc_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
