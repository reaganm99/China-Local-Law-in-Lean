import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第三十一条（节选）　禁止采伐古树名木。
直接禁止行为
-/
def check_bd3a2edd12a5_31 : Rule := ⟨.direct, "", "", "采伐古树名木"⟩
theorem rule_bd3a2edd12a5_31 (e : Evidence) :
    review check_bd3a2edd12a5_31 e = .conflict ↔ conflictFacts check_bd3a2edd12a5_31 e :=
  conflict_iff check_bd3a2edd12a5_31 e
example : tests check_bd3a2edd12a5_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十四条（节选）　禁止施工和运行维护车辆另辟临时道路行驶。
直接禁止行为
-/
def check_7b82deb6ddfb_24 : Rule := ⟨.direct, "", "", "施工和运行维护车辆另辟临时道路行驶"⟩
theorem rule_7b82deb6ddfb_24 (e : Evidence) :
    review check_7b82deb6ddfb_24 e = .conflict ↔ conflictFacts check_7b82deb6ddfb_24 e :=
  conflict_iff check_7b82deb6ddfb_24 e
example : tests check_7b82deb6ddfb_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十二条（节选）　任何单位或者个人不得买卖、伪造、变造或者使用伪造、变造的电动车号牌、行驶证；
直接禁止行为
-/
def check_dd769864939c_22 : Rule := ⟨.direct, "任何单位或者个人", "", "买卖、伪造、变造或者使用伪造、变造的电动车号牌、行驶证"⟩
theorem rule_dd769864939c_22 (e : Evidence) :
    review check_dd769864939c_22 e = .conflict ↔ conflictFacts check_dd769864939c_22 e :=
  conflict_iff check_dd769864939c_22 e
example : tests check_dd769864939c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十五条（节选）　禁止驾驶拼装、加装、改装的电动车上道路行驶。
直接禁止行为
-/
def check_dd769864939c_25 : Rule := ⟨.direct, "", "", "驾驶拼装、加装、改装的电动车上道路行驶"⟩
theorem rule_dd769864939c_25 (e : Evidence) :
    review check_dd769864939c_25 e = .conflict ↔ conflictFacts check_dd769864939c_25 e :=
  conflict_iff check_dd769864939c_25 e
example : tests check_dd769864939c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十九条（节选）　驾驶电动车不得在人行道行驶。
直接禁止行为
-/
def check_dd769864939c_29 : Rule := ⟨.direct, "驾驶电动车", "", "在人行道行驶"⟩
theorem rule_dd769864939c_29 (e : Evidence) :
    review check_dd769864939c_29 e = .conflict ↔ conflictFacts check_dd769864939c_29 e :=
  conflict_iff check_dd769864939c_29 e
example : tests check_dd769864939c_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第十九条（节选）　在锁阳城遗址建设控制地带内进行建设工程，不得破坏锁阳城遗址的历史风貌；
直接禁止行为
-/
def check_a9636c9b0856_19 : Rule := ⟨.direct, "在锁阳城遗址建设控制地带内进行建设工程，", "", "破坏锁阳城遗址的历史风貌"⟩
theorem rule_a9636c9b0856_19 (e : Evidence) :
    review check_a9636c9b0856_19 e = .conflict ↔ conflictFacts check_a9636c9b0856_19 e :=
  conflict_iff check_a9636c9b0856_19 e
example : tests check_a9636c9b0856_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十六条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_0d34ae0a35ec_16 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_0d34ae0a35ec_16 (e : Evidence) :
    review check_0d34ae0a35ec_16 e = .conflict ↔ conflictFacts check_0d34ae0a35ec_16 e :=
  conflict_iff check_0d34ae0a35ec_16 e
example : tests check_0d34ae0a35ec_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第二十一条（节选）　新建公路、铁路、桥梁、输油输气管线、输变电工程、通讯工程等基础设施，不得穿越饮用水水源一级保护区；
直接禁止行为
-/
def check_0d34ae0a35ec_21 : Rule := ⟨.direct, "新建公路、铁路、桥梁、输油输气管线、输变电工程、通讯工程等基础设施，", "", "穿越饮用水水源一级保护区"⟩
theorem rule_0d34ae0a35ec_21 (e : Evidence) :
    review check_0d34ae0a35ec_21 e = .conflict ↔ conflictFacts check_0d34ae0a35ec_21 e :=
  conflict_iff check_0d34ae0a35ec_21 e
example : tests check_0d34ae0a35ec_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
