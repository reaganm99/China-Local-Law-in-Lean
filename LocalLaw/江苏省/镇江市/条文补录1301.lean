import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第四十九条（节选）　专业经营单位不得因部分最终用户未履行交费义务停止已交费用户和共用部分的服务。
直接禁止行为
-/
def check_d7f796a17a9e_49 : Rule := ⟨.direct, "专业经营单位", "", "因部分最终用户未履行交费义务停止已交费用户和共用部分的服务"⟩
theorem rule_d7f796a17a9e_49 (e : Evidence) :
    review check_d7f796a17a9e_49 e = .conflict ↔ conflictFacts check_d7f796a17a9e_49 e :=
  conflict_iff check_d7f796a17a9e_49 e
example : tests check_d7f796a17a9e_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第十六条（节选）　禁止擅自移动、毁损界桩、界牌、路网。
擅自行为限制
-/
def check_f497d4000a5c_16 : Rule := ⟨.unilateral, "", "擅自", "移动、毁损界桩、界牌、路网"⟩
theorem rule_f497d4000a5c_16 (e : Evidence) :
    review check_f497d4000a5c_16 e = .conflict ↔ conflictFacts check_f497d4000a5c_16 e :=
  conflict_iff check_f497d4000a5c_16 e
example : tests check_f497d4000a5c_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镇江市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f24c26360c
原文节选
第二十条（节选）　禁止围垦、侵占、填埋河道。
直接禁止行为
-/
def check_1fdde00d4b74_20 : Rule := ⟨.direct, "", "", "围垦、侵占、填埋河道"⟩
theorem rule_1fdde00d4b74_20 (e : Evidence) :
    review check_1fdde00d4b74_20 e = .conflict ↔ conflictFacts check_1fdde00d4b74_20 e :=
  conflict_iff check_1fdde00d4b74_20 e
example : tests check_1fdde00d4b74_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十四条（节选）　学校、幼儿园、教育培训机构、社会福利机构和医疗卫生机构等公共场所中供住宿的房间内不得使用明火。
直接禁止行为
-/
def check_5f98bc38da1f_24 : Rule := ⟨.direct, "学校、幼儿园、教育培训机构、社会福利机构和医疗卫生机构等公共场所中供住宿的房间内", "", "使用明火"⟩
theorem rule_5f98bc38da1f_24 (e : Evidence) :
    review check_5f98bc38da1f_24 e = .conflict ↔ conflictFacts check_5f98bc38da1f_24 e :=
  conflict_iff check_5f98bc38da1f_24 e
example : tests check_5f98bc38da1f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第二十七条（节选）　联网设施和传输网络不得擅自拆除或者停用。
擅自行为限制
-/
def check_5f98bc38da1f_27 : Rule := ⟨.unilateral, "联网设施和传输网络", "擅自", "拆除或者停用"⟩
theorem rule_5f98bc38da1f_27 (e : Evidence) :
    review check_5f98bc38da1f_27 e = .conflict ↔ conflictFacts check_5f98bc38da1f_27 e :=
  conflict_iff check_5f98bc38da1f_27 e
example : tests check_5f98bc38da1f_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第八条（节选）　禁止将报废的零部件用于电梯生产。
直接禁止行为
-/
def check_e68a25aa4d11_8 : Rule := ⟨.direct, "", "", "将报废的零部件用于电梯生产"⟩
theorem rule_e68a25aa4d11_8 (e : Evidence) :
    review check_e68a25aa4d11_8 e = .conflict ↔ conflictFacts check_e68a25aa4d11_8 e :=
  conflict_iff check_e68a25aa4d11_8 e
example : tests check_e68a25aa4d11_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
