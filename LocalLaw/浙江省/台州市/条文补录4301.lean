import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第三十四条（节选）　禁止下列影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为：（一）在车站或者车厢内随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；（二）在车站、列车内或者其他城市轨道交通设施设备上任意刻画、涂写、张贴或者放置广告；（三）在车站或者车厢内使用滑板、溜冰鞋、平衡车、电动车（不包括残疾人助力车）、自行车等；（四）在车站或者车厢内大声喧哗、吵闹，使用电子设备外放声音；（五）在车站或者车厢内躺卧、乞讨、卖艺；（六）其他影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为。
逐项禁令核对
-/
def check_b709531ec42e_34 : Rule := ⟨.prohibition, "禁止下列影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为：", ["在车站或者车厢内随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物", "在车站、列车内或者其他城市轨道交通设施设备上任意刻画、涂写、张贴或者放置广告", "在车站或者车厢内使用滑板、溜冰鞋、平衡车、电动车（不包括残疾人助力车）、自行车等", "在车站或者车厢内大声喧哗、吵闹，使用电子设备外放声音", "在车站或者车厢内躺卧、乞讨、卖艺", "其他影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为"]⟩
theorem rule_b709531ec42e_34 (e : Evidence) (k : Nat) (s : String) (h : check_b709531ec42e_34.items[k]? = some s) :
    (review check_b709531ec42e_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b709531ec42e_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b709531ec42e_34 e k s h, applicable check_b709531ec42e_34 e k s h⟩
example : probes check_b709531ec42e_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文节选
第九条（节选）　公民应当遵守下列交通秩序文明行为规范：（一）驾驶机动车按照规定礼让行人，行经积水路段减速慢行，夜间会车或者在路灯照明良好路段行驶应当使用近光灯；（二）驾驶机动车时，不得随意停车、变道、穿插、加塞，不得以手持方式使用电话，不得在禁止鸣喇叭的区域或者路段鸣喇叭；（三）机动车按照停车泊位的标识方向停放；（四）电动自行车驾驶人和乘坐人员应当正确佩戴安全头盔，不得违反规定进入机动车道、人行道行驶，不得逆向行驶，非机动车停放应当规范有序；（五）不得以摆放物品、安装地锁、设置路障等方式妨碍道路公共停车泊位的使用；（六）乘坐公共交通工具有序上下，主动为老、弱、病、残、孕、幼和怀抱婴儿乘客让座，不得妨碍驾驶员安全驾驶；（七）行人通过路口或者横过道路时，不得浏览手机等电子设备、嬉闹、停留，不得跨越、倚坐道路隔离设施；（八）驾驶或者乘坐机动车，不得向车外抛撒物品；（九）其他交通秩序文明行为规范。
逐项履行核对
-/
def check_25db63ff0069_9 : Rule := ⟨.duty, "公民应当遵守下列交通秩序文明行为规范：", ["驾驶机动车按照规定礼让行人，行经积水路段减速慢行，夜间会车或者在路灯照明良好路段行驶应当使用近光灯", "驾驶机动车时，不得随意停车、变道、穿插、加塞，不得以手持方式使用电话，不得在禁止鸣喇叭的区域或者路段鸣喇叭", "机动车按照停车泊位的标识方向停放", "电动自行车驾驶人和乘坐人员应当正确佩戴安全头盔，不得违反规定进入机动车道、人行道行驶，不得逆向行驶，非机动车停放应当规范有序", "不得以摆放物品、安装地锁、设置路障等方式妨碍道路公共停车泊位的使用", "乘坐公共交通工具有序上下，主动为老、弱、病、残、孕、幼和怀抱婴儿乘客让座，不得妨碍驾驶员安全驾驶", "行人通过路口或者横过道路时，不得浏览手机等电子设备、嬉闹、停留，不得跨越、倚坐道路隔离设施", "驾驶或者乘坐机动车，不得向车外抛撒物品", "其他交通秩序文明行为规范"]⟩
theorem rule_25db63ff0069_9 (e : Evidence) (k : Nat) (s : String) (h : check_25db63ff0069_9.items[k]? = some s) :
    (review check_25db63ff0069_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_25db63ff0069_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_25db63ff0069_9 e k s h, applicable check_25db63ff0069_9 e k s h⟩
example : probes check_25db63ff0069_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
