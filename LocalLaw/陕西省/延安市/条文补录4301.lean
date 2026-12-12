import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《延安市安塞腰鼓保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6
原文节选
第十一条（节选）　安塞腰鼓代表性传承人享有下列权利：（一）开展展示技艺、讲学以及学术研究等传播活动；（二）选择传承对象；（三）依法使用有关原始资料、实物、场所等；（四）获得代表性传承人补助费；（五）提出安塞腰鼓保护传承发展的意见、建议；（六）其他与安塞腰鼓保护传承发展相关的权利。
逐项权利核对
-/
def check_dc808ef86621_11 : Rule := ⟨.right, "安塞腰鼓代表性传承人享有下列权利：", ["开展展示技艺、讲学以及学术研究等传播活动", "选择传承对象", "依法使用有关原始资料、实物、场所等", "获得代表性传承人补助费", "提出安塞腰鼓保护传承发展的意见、建议", "其他与安塞腰鼓保护传承发展相关的权利"]⟩
theorem rule_dc808ef86621_11 (e : Evidence) (k : Nat) (s : String) (h : check_dc808ef86621_11.items[k]? = some s) :
    (review check_dc808ef86621_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dc808ef86621_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_dc808ef86621_11 e k s h, applicable check_dc808ef86621_11 e k s h⟩
example : probes check_dc808ef86621_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第三十二条（节选）　用户不得有下列影响供热设施正常运行的行为：（一）擅自接通管网、改动共用管网、安装管道泵等；（二）擅自改变供热运行方式、扩大用热面积、改变用热性质；（三）擅自排放、取用供热管道中的热水、蒸汽；（四）擅自改动或者破坏用热控制装置、计量器具、铅封及其他供热设施；（五）私自占用、锁闭、改造公共管道井；（六）其他影响供热设施正常运行的行为。
逐项禁令核对
-/
def check_670cafe70ca9_32 : Rule := ⟨.prohibition, "用户不得有下列影响供热设施正常运行的行为：", ["擅自接通管网、改动共用管网、安装管道泵等", "擅自改变供热运行方式、扩大用热面积、改变用热性质", "擅自排放、取用供热管道中的热水、蒸汽", "擅自改动或者破坏用热控制装置、计量器具、铅封及其他供热设施", "私自占用、锁闭、改造公共管道井", "其他影响供热设施正常运行的行为"]⟩
theorem rule_670cafe70ca9_32 (e : Evidence) (k : Nat) (s : String) (h : check_670cafe70ca9_32.items[k]? = some s) :
    (review check_670cafe70ca9_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_670cafe70ca9_32 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_670cafe70ca9_32 e k s h, applicable check_670cafe70ca9_32 e k s h⟩
example : probes check_670cafe70ca9_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立本级代表性项目名录，将符合下列条件的非物质文化遗产代表性项目列入名录予以保护：（一）具有典型性、代表性，体现中华优秀传统文化；（二）具有历史、文学、艺术、科学价值；（三）具有在一定群体或者地域范围世代相传的特点，仍以活态形式存在；（四）具有鲜明特点，在本行政区域内有较大影响，对传承地方文化具有重要意义。
逐项履行核对
-/
def check_1a8d9de1585a_9 : Rule := ⟨.duty, "市、县（市、区）人民政府应当建立本级代表性项目名录，将符合下列条件的非物质文化遗产代表性项目列入名录予以保护：", ["具有典型性、代表性，体现中华优秀传统文化", "具有历史、文学、艺术、科学价值", "具有在一定群体或者地域范围世代相传的特点，仍以活态形式存在", "具有鲜明特点，在本行政区域内有较大影响，对传承地方文化具有重要意义"]⟩
theorem rule_1a8d9de1585a_9 (e : Evidence) (k : Nat) (s : String) (h : check_1a8d9de1585a_9.items[k]? = some s) :
    (review check_1a8d9de1585a_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1a8d9de1585a_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1a8d9de1585a_9 e k s h, applicable check_1a8d9de1585a_9 e k s h⟩
example : probes check_1a8d9de1585a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
