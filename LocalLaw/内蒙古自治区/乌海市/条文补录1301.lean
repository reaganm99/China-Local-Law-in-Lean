import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第二十一条（节选）　本市实行犬只终身饲养制度，禁止遗弃犬只。
直接禁止行为
-/
def check_5e5821c84c33_21 : Rule := ⟨.direct, "本市实行犬只终身饲养制度，", "", "遗弃犬只"⟩
theorem rule_5e5821c84c33_21 (e : Evidence) :
    review check_5e5821c84c33_21 e = .conflict ↔ conflictFacts check_5e5821c84c33_21 e :=
  conflict_iff check_5e5821c84c33_21 e
example : tests check_5e5821c84c33_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十一条（节选）　地下水超采区不得新增机电井。
直接禁止行为
-/
def check_219fd1f3191a_11 : Rule := ⟨.direct, "地下水超采区", "", "新增机电井"⟩
theorem rule_219fd1f3191a_11 (e : Evidence) :
    review check_219fd1f3191a_11 e = .conflict ↔ conflictFacts check_219fd1f3191a_11 e :=
  conflict_iff check_219fd1f3191a_11 e
example : tests check_219fd1f3191a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十八条（节选）　禁止将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于采空区、地表沉陷区等土地复垦。
直接禁止行为
-/
def check_219fd1f3191a_18 : Rule := ⟨.direct, "", "", "将重金属或者其他有毒有害物质含量超标的工业固体废物、生活垃圾或者污染土壤用于采空区、地表沉陷区等土地复垦"⟩
theorem rule_219fd1f3191a_18 (e : Evidence) :
    review check_219fd1f3191a_18 e = .conflict ↔ conflictFacts check_219fd1f3191a_18 e :=
  conflict_iff check_219fd1f3191a_18 e
example : tests check_219fd1f3191a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十四条（节选）　配套设施验收不合格的，主体建设项目不得投入生产或者使用。
直接禁止行为
-/
def check_c28a15f0abe8_14 : Rule := ⟨.direct, "配套设施验收不合格的，主体建设项目", "", "投入生产或者使用"⟩
theorem rule_c28a15f0abe8_14 (e : Evidence) :
    review check_c28a15f0abe8_14 e = .conflict ↔ conflictFacts check_c28a15f0abe8_14 e :=
  conflict_iff check_c28a15f0abe8_14 e
example : tests check_c28a15f0abe8_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十九条（节选）　矿山企业及相关行业，均不得使用国家和自治区列入淘汰名录的技术、工艺、设备和材料。
直接禁止行为
-/
def check_57ba10c74ad3_29 : Rule := ⟨.direct, "矿山企业及相关行业，均", "", "使用国家和自治区列入淘汰名录的技术、工艺、设备和材料"⟩
theorem rule_57ba10c74ad3_29 (e : Evidence) :
    review check_57ba10c74ad3_29 e = .conflict ↔ conflictFacts check_57ba10c74ad3_29 e :=
  conflict_iff check_57ba10c74ad3_29 e
example : tests check_57ba10c74ad3_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第三十一条（节选）　用水实行计量收费，禁止实行包费制。
直接禁止行为
-/
def check_8e3948ef8961_31 : Rule := ⟨.direct, "用水实行计量收费，", "", "实行包费制"⟩
theorem rule_8e3948ef8961_31 (e : Evidence) :
    review check_8e3948ef8961_31 e = .conflict ↔ conflictFacts check_8e3948ef8961_31 e :=
  conflict_iff check_8e3948ef8961_31 e
example : tests check_8e3948ef8961_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
