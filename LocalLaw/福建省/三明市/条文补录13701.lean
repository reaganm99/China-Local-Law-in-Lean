import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《三明市公共文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352
原文节选
第二十八条（节选）　违反本条例规定，实施机动车乱停放、人行横道前不礼让行人，非机动车随意变道、逆行，行人闯红灯、跨越道路隔离设施，乱丢垃圾，随地吐痰、便溺，在禁烟场所吸烟，携犬出户不清理犬粪，社会生活噪声扰民，乱排油烟等行为的，依照《中华人民共和国生态环境法典》、《中华人民共和国道路交通安全法》等有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_1ad5a704dfeb_28 : Rule :=
  ⟨"违反本条例规定，实施机动车乱停放、人行横道前不礼让行人，非机动车随意变道、逆行，行人闯红灯、跨越道路隔离设施，乱丢垃圾，随地吐痰、便溺，在禁烟场所吸烟，携犬出户不清理犬粪，社会生活噪声扰民，乱排油烟等行为的", "依照《中华人民共和国生态环境法典》、《中华人民共和国道路交通安全法》等有关法律、法规的规定处罚", .refer⟩
theorem rule_1ad5a704dfeb_28 (e : Evidence) :
    inspectCase check_1ad5a704dfeb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1ad5a704dfeb_28.situation = .yes ∧ e.responseScope check_1ad5a704dfeb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1ad5a704dfeb_28.branch e = .yes ∧
    e.record check_1ad5a704dfeb_28.branch check_1ad5a704dfeb_28.response = .yes :=
  documented_iff check_1ad5a704dfeb_28 e
example : tests check_1ad5a704dfeb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
