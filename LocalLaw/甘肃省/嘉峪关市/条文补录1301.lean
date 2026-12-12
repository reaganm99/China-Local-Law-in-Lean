import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第十五条（节选）　禁止饲养禁养犬。
直接禁止行为
-/
def check_16ad97ea7912_15 : Rule := ⟨.direct, "", "", "饲养禁养犬"⟩
theorem rule_16ad97ea7912_15 (e : Evidence) :
    review check_16ad97ea7912_15 e = .conflict ↔ conflictFacts check_16ad97ea7912_15 e :=
  conflict_iff check_16ad97ea7912_15 e
example : tests check_16ad97ea7912_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第十七条（节选）　禁止制作、发布、传播量大多吃、暴饮暴食等浪费食品的节目或者音视频信息。
直接禁止行为
-/
def check_67362e82c276_17 : Rule := ⟨.direct, "", "", "制作、发布、传播量大多吃、暴饮暴食等浪费食品的节目或者音视频信息"⟩
theorem rule_67362e82c276_17 (e : Evidence) :
    review check_67362e82c276_17 e = .conflict ↔ conflictFacts check_67362e82c276_17 e :=
  conflict_iff check_67362e82c276_17 e
example : tests check_67362e82c276_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第九条（节选）　规划城市道路、城市公共绿地、城市河道等公共区域不得划入物业服务管理区域。
直接禁止行为
-/
def check_7aabbf2f887c_9 : Rule := ⟨.direct, "规划城市道路、城市公共绿地、城市河道等公共区域", "", "划入物业服务管理区域"⟩
theorem rule_7aabbf2f887c_9 (e : Evidence) :
    review check_7aabbf2f887c_9 e = .conflict ↔ conflictFacts check_7aabbf2f887c_9 e :=
  conflict_iff check_7aabbf2f887c_9 e
example : tests check_7aabbf2f887c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十六条（节选）　临时管理规约不得侵害物业买受人的合法权益。
直接禁止行为
-/
def check_7aabbf2f887c_16 : Rule := ⟨.direct, "临时管理规约", "", "侵害物业买受人的合法权益"⟩
theorem rule_7aabbf2f887c_16 (e : Evidence) :
    review check_7aabbf2f887c_16 e = .conflict ↔ conflictFacts check_7aabbf2f887c_16 e :=
  conflict_iff check_7aabbf2f887c_16 e
example : tests check_7aabbf2f887c_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第十三条（节选）　在黑山岩画建设控制地带内禁止进行可能损害岩画安全、环境和历史风貌的行为。
直接禁止行为
-/
def check_15c215a38152_13 : Rule := ⟨.direct, "在黑山岩画建设控制地带内", "", "进行可能损害岩画安全、环境和历史风貌的行为"⟩
theorem rule_15c215a38152_13 (e : Evidence) :
    review check_15c215a38152_13 e = .conflict ↔ conflictFacts check_15c215a38152_13 e :=
  conflict_iff check_15c215a38152_13 e
example : tests check_15c215a38152_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
