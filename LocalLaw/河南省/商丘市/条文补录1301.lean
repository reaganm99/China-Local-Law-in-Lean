import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二十五条（节选）　禁止在归德府古城内乱搭、乱堆、乱扯、乱挂、乱晒等影响古城风貌的行为。
直接禁止行为
-/
def check_a385226236e7_25 : Rule := ⟨.direct, "", "", "在归德府古城内乱搭、乱堆、乱扯、乱挂、乱晒等影响古城风貌的行为"⟩
theorem rule_a385226236e7_25 (e : Evidence) :
    review check_a385226236e7_25 e = .conflict ↔ conflictFacts check_a385226236e7_25 e :=
  conflict_iff check_a385226236e7_25 e
example : tests check_a385226236e7_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文节选
第二十六条（节选）　禁止在归德府古城内使用高音设备开展经营活动。
直接禁止行为
-/
def check_a385226236e7_26 : Rule := ⟨.direct, "", "", "在归德府古城内使用高音设备开展经营活动"⟩
theorem rule_a385226236e7_26 (e : Evidence) :
    review check_a385226236e7_26 e = .conflict ↔ conflictFacts check_a385226236e7_26 e :=
  conflict_iff check_a385226236e7_26 e
example : tests check_a385226236e7_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十八条（节选）　市、县（市、区）人民政府及其有关部门应保持政策的连续性和稳定性，依法作出的规划、行政决定等不得随意改变。
直接禁止行为
-/
def check_fb1d9cc573bc_18 : Rule := ⟨.direct, "市、县（市、区）人民政府及其有关部门应保持政策的连续性和稳定性，依法作出的规划、行政决定等", "", "随意改变"⟩
theorem rule_fb1d9cc573bc_18 (e : Evidence) :
    review check_fb1d9cc573bc_18 e = .conflict ↔ conflictFacts check_fb1d9cc573bc_18 e :=
  conflict_iff check_fb1d9cc573bc_18 e
example : tests check_fb1d9cc573bc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第二十条（节选）　不得向市场主体强制收费或者变相强制收费；
直接禁止行为
-/
def check_fb1d9cc573bc_20 : Rule := ⟨.direct, "", "", "向市场主体强制收费或者变相强制收费"⟩
theorem rule_fb1d9cc573bc_20 (e : Evidence) :
    review check_fb1d9cc573bc_20 e = .conflict ↔ conflictFacts check_fb1d9cc573bc_20 e :=
  conflict_iff check_fb1d9cc573bc_20 e
example : tests check_fb1d9cc573bc_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第九条（节选）　禁止无资质证书或者超越资质证书规定的经营范围承担城市供水工程的设计、施工任务。
直接禁止行为
-/
def check_ec39fe8976c3_9 : Rule := ⟨.direct, "", "", "无资质证书或者超越资质证书规定的经营范围承担城市供水工程的设计、施工任务"⟩
theorem rule_ec39fe8976c3_9 (e : Evidence) :
    review check_ec39fe8976c3_9 e = .conflict ↔ conflictFacts check_ec39fe8976c3_9 e :=
  conflict_iff check_ec39fe8976c3_9 e
example : tests check_ec39fe8976c3_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十八条（节选）　禁止在车行道内兜售、发送物品或者乞讨。
直接禁止行为
-/
def check_441ce5c388cc_18 : Rule := ⟨.direct, "", "", "在车行道内兜售、发送物品或者乞讨"⟩
theorem rule_441ce5c388cc_18 (e : Evidence) :
    review check_441ce5c388cc_18 e = .conflict ↔ conflictFacts check_441ce5c388cc_18 e :=
  conflict_iff check_441ce5c388cc_18 e
example : tests check_441ce5c388cc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第十九条（节选）　不得妨碍驾驶员安全驾驶；
直接禁止行为
-/
def check_441ce5c388cc_19 : Rule := ⟨.direct, "", "", "妨碍驾驶员安全驾驶"⟩
theorem rule_441ce5c388cc_19 (e : Evidence) :
    review check_441ce5c388cc_19 e = .conflict ↔ conflictFacts check_441ce5c388cc_19 e :=
  conflict_iff check_441ce5c388cc_19 e
example : tests check_441ce5c388cc_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十五条（节选）　其他任何单位和个人不得以任何形式向社会发布气象灾害预报预警信息。
直接禁止行为
-/
def check_ee5e55183f5b_15 : Rule := ⟨.direct, "其他任何单位和个人", "", "以任何形式向社会发布气象灾害预报预警信息"⟩
theorem rule_ee5e55183f5b_15 (e : Evidence) :
    review check_ee5e55183f5b_15 e = .conflict ↔ conflictFacts check_ee5e55183f5b_15 e :=
  conflict_iff check_ee5e55183f5b_15 e
example : tests check_ee5e55183f5b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文节选
第十六条（节选）　禁止在黄河故道湿地保护范围内实施追逐、惊扰、引诱拍摄、制造高分贝噪声、闪烁射灯等干扰野生动物生息繁衍的行为。
直接禁止行为
-/
def check_7594c013bc0d_16 : Rule := ⟨.direct, "", "", "在黄河故道湿地保护范围内实施追逐、惊扰、引诱拍摄、制造高分贝噪声、闪烁射灯等干扰野生动物生息繁衍的行为"⟩
theorem rule_7594c013bc0d_16 (e : Evidence) :
    review check_7594c013bc0d_16 e = .conflict ↔ conflictFacts check_7594c013bc0d_16 e :=
  conflict_iff check_7594c013bc0d_16 e
example : tests check_7594c013bc0d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
