import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十一条（节选）　由政府确定的主要街道和重点区域公共场所上空不得新建架空管线设施。
直接禁止行为
-/
def check_a084b2183d8e_21 : Rule := ⟨.direct, "由政府确定的主要街道和重点区域公共场所上空", "", "新建架空管线设施"⟩
theorem rule_a084b2183d8e_21 (e : Evidence) :
    review check_a084b2183d8e_21 e = .conflict ↔ conflictFacts check_a084b2183d8e_21 e :=
  conflict_iff check_a084b2183d8e_21 e
example : tests check_a084b2183d8e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第三十一条（节选）　严禁砍伐或者迁移古树名木及古树后续资源。
直接禁止行为
-/
def check_ef3f9f89286a_31 : Rule := ⟨.direct, "", "", "砍伐或者迁移古树名木及古树后续资源"⟩
theorem rule_ef3f9f89286a_31 (e : Evidence) :
    review check_ef3f9f89286a_31 e = .conflict ↔ conflictFacts check_ef3f9f89286a_31 e :=
  conflict_iff check_ef3f9f89286a_31 e
example : tests check_ef3f9f89286a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《佳木斯市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6
原文节选
第九条（节选）　本市行政区域内禁止制造、销售违反法律法规或者违背公序良俗的祭祀用品。
直接禁止行为
-/
def check_7f0e6b209e7f_9 : Rule := ⟨.direct, "本市行政区域内", "", "制造、销售违反法律法规或者违背公序良俗的祭祀用品"⟩
theorem rule_7f0e6b209e7f_9 (e : Evidence) :
    review check_7f0e6b209e7f_9 e = .conflict ↔ conflictFacts check_7f0e6b209e7f_9 e :=
  conflict_iff check_7f0e6b209e7f_9 e
example : tests check_7f0e6b209e7f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十四条（节选）　禁止歪曲、贬损、丑化红色文化资源。
直接禁止行为
-/
def check_1215724c5a0a_24 : Rule := ⟨.direct, "", "", "歪曲、贬损、丑化红色文化资源"⟩
theorem rule_1215724c5a0a_24 (e : Evidence) :
    review check_1215724c5a0a_24 e = .conflict ↔ conflictFacts check_1215724c5a0a_24 e :=
  conflict_iff check_1215724c5a0a_24 e
example : tests check_1215724c5a0a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
