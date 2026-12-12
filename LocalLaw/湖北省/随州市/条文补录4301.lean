import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第七条（节选）　公民应当热爱祖国，遵守下列行为规范：（一）维护国家安全、荣誉和利益；（二）维护国家统一和民族团结；（三）尊重和爱护国旗，正确使用国徽，规范奏唱、播放、使用国歌；（四）其他热爱祖国的行为规范。
逐项履行核对
-/
def check_33408a3b4faf_7 : Rule := ⟨.duty, "公民应当热爱祖国，遵守下列行为规范：", ["维护国家安全、荣誉和利益", "维护国家统一和民族团结", "尊重和爱护国旗，正确使用国徽，规范奏唱、播放、使用国歌", "其他热爱祖国的行为规范"]⟩
theorem rule_33408a3b4faf_7 (e : Evidence) (k : Nat) (s : String) (h : check_33408a3b4faf_7.items[k]? = some s) :
    (review check_33408a3b4faf_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_33408a3b4faf_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_33408a3b4faf_7 e k s h, applicable check_33408a3b4faf_7 e k s h⟩
example : probes check_33408a3b4faf_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十二条（节选）　公民应当维护乡风文明，遵守下列行为规范：（一）遵守村规民约，邻里和谐互助；（二）保持房前屋后卫生、整洁，不乱丢乱堆；（三）圈养家禽家畜，避免干扰他人；（四）遵守道路安全规定，不在公路打场晒粮；（五）其他维护乡风文明的行为规范。
逐项履行核对
-/
def check_33408a3b4faf_12 : Rule := ⟨.duty, "公民应当维护乡风文明，遵守下列行为规范：", ["遵守村规民约，邻里和谐互助", "保持房前屋后卫生、整洁，不乱丢乱堆", "圈养家禽家畜，避免干扰他人", "遵守道路安全规定，不在公路打场晒粮", "其他维护乡风文明的行为规范"]⟩
theorem rule_33408a3b4faf_12 (e : Evidence) (k : Nat) (s : String) (h : check_33408a3b4faf_12.items[k]? = some s) :
    (review check_33408a3b4faf_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_33408a3b4faf_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_33408a3b4faf_12 e k s h, applicable check_33408a3b4faf_12 e k s h⟩
example : probes check_33408a3b4faf_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十三条（节选）　公民应当弘扬家庭美德，遵守下列行为规范：（一）尊敬长辈，赡养父母；（二）夫妻之间平等相待、相互扶持、互敬互爱；（三）关心爱护未成年子女，教育和引导未成年子女遵守文明行为规范；（四）不实施家庭暴力，不虐待、遗弃家庭成员；（五）其他弘扬家庭美德的行为规范。
逐项履行核对
-/
def check_33408a3b4faf_13 : Rule := ⟨.duty, "公民应当弘扬家庭美德，遵守下列行为规范：", ["尊敬长辈，赡养父母", "夫妻之间平等相待、相互扶持、互敬互爱", "关心爱护未成年子女，教育和引导未成年子女遵守文明行为规范", "不实施家庭暴力，不虐待、遗弃家庭成员", "其他弘扬家庭美德的行为规范"]⟩
theorem rule_33408a3b4faf_13 (e : Evidence) (k : Nat) (s : String) (h : check_33408a3b4faf_13.items[k]? = some s) :
    (review check_33408a3b4faf_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_33408a3b4faf_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_33408a3b4faf_13 e k s h, applicable check_33408a3b4faf_13 e k s h⟩
example : probes check_33408a3b4faf_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十四条（节选）　公民应当维护旅游文明，遵守下列行为规范：（一）遵守旅游从业人员职业道德规范，态度友善，服务热情，不从事虚假宣传、强制消费、欺客宰客等活动；（二）尊重当地风俗习惯、文化传统和宗教信仰；（三）遵守中国公民出国(境)旅游文明行为指南，自觉维护国家形象；（四）爱护文物古迹、革命遗址遗迹、自然遗迹，不违规拍照、摄像；（五）其他维护旅游文明的行为规范。
逐项履行核对
-/
def check_33408a3b4faf_14 : Rule := ⟨.duty, "公民应当维护旅游文明，遵守下列行为规范：", ["遵守旅游从业人员职业道德规范，态度友善，服务热情，不从事虚假宣传、强制消费、欺客宰客等活动", "尊重当地风俗习惯、文化传统和宗教信仰", "遵守中国公民出国(境)旅游文明行为指南，自觉维护国家形象", "爱护文物古迹、革命遗址遗迹、自然遗迹，不违规拍照、摄像", "其他维护旅游文明的行为规范"]⟩
theorem rule_33408a3b4faf_14 (e : Evidence) (k : Nat) (s : String) (h : check_33408a3b4faf_14.items[k]? = some s) :
    (review check_33408a3b4faf_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_33408a3b4faf_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_33408a3b4faf_14 e k s h, applicable check_33408a3b4faf_14 e k s h⟩
example : probes check_33408a3b4faf_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十六条（节选）　公民应当维护网络文明，遵守下列行为规范：（一）文明互动，理性表达；（二）尊重他人权利，拒绝网络暴力；（三）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；（四）其他维护网络文明的行为规范。
逐项履行核对
-/
def check_33408a3b4faf_16 : Rule := ⟨.duty, "公民应当维护网络文明，遵守下列行为规范：", ["文明互动，理性表达", "尊重他人权利，拒绝网络暴力", "抵制网络谣言和不良信息，不造谣、不信谣、不传谣", "其他维护网络文明的行为规范"]⟩
theorem rule_33408a3b4faf_16 (e : Evidence) (k : Nat) (s : String) (h : check_33408a3b4faf_16.items[k]? = some s) :
    (review check_33408a3b4faf_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_33408a3b4faf_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_33408a3b4faf_16 e k s h, applicable check_33408a3b4faf_16 e k s h⟩
example : probes check_33408a3b4faf_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
