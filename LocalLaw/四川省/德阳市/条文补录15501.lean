import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第四十条（节选）　违反本条例规定，实施不按照交通信号规则通行，随地吐痰、便溺，乱扔垃圾，不清理犬便，乱贴小广告，露天焚烧秸秆等行为的，依照《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》、《中华人民共和国道路交通安全法》等法律法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_75944c281c74_40 : Rule :=
  ⟨"违反本条例规定，实施不按照交通信号规则通行，随地吐痰、便溺，乱扔垃圾，不清理犬便，乱贴小广告，露天焚烧秸秆等行为的", "依照《中华人民共和国生态环境法典》、《中华人民共和国治安管理处罚法》、《中华人民共和国道路交通安全法》等法律法规的规定处理", .refer⟩
theorem rule_75944c281c74_40 (e : Evidence) :
    inspectCase check_75944c281c74_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_75944c281c74_40.situation = .yes ∧ e.responseScope check_75944c281c74_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_75944c281c74_40.branch e = .yes ∧
    e.record check_75944c281c74_40.branch check_75944c281c74_40.response = .yes :=
  documented_iff check_75944c281c74_40 e
example : tests check_75944c281c74_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
