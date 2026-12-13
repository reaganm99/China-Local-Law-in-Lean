import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第二十四条（节选）　违反本条例第十六条规定，擅自驾驶电动自行车或者机动车进入城市公园、广场的，由城市管理部门给予警告，并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_fce4dcc2ca80_24 : Rule :=
  ⟨"违反本条例第十六条规定，擅自驾驶电动自行车或者机动车进入城市公园、广场的", "由城市管理部门给予警告，并责令改正", .impose⟩
theorem rule_fce4dcc2ca80_24 (e : Evidence) :
    inspectCase check_fce4dcc2ca80_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fce4dcc2ca80_24.situation = .yes ∧ e.responseScope check_fce4dcc2ca80_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fce4dcc2ca80_24.branch e = .yes ∧
    e.record check_fce4dcc2ca80_24.branch check_fce4dcc2ca80_24.response = .yes :=
  documented_iff check_fce4dcc2ca80_24 e
example : tests check_fce4dcc2ca80_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十七条（节选）　违反本条例规定，实施随地吐痰、便溺，乱扔废弃物，侵占、损毁或者以不恰当方式使用公共设施，在公共绿地采花摘果折枝、踩踏草坪、圈地种菜，产生噪声干扰周围生活环境等行为的，依照《中华人民共和国治安管理处罚法》《邵阳市城市公园广场管理条例》《邵阳市城市绿化条例》《邵阳市乡村清洁条例》等法律法规的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_e495f8387536_27 : Rule :=
  ⟨"违反本条例规定，实施随地吐痰、便溺，乱扔废弃物，侵占、损毁或者以不恰当方式使用公共设施，在公共绿地采花摘果折枝、踩踏草坪、圈地种菜，产生噪声干扰周围生活环境等行为的", "依照《中华人民共和国治安管理处罚法》《邵阳市城市公园广场管理条例》《邵阳市城市绿化条例》《邵阳市乡村清洁条例》等法律法规的规定处罚", .refer⟩
theorem rule_e495f8387536_27 (e : Evidence) :
    inspectCase check_e495f8387536_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e495f8387536_27.situation = .yes ∧ e.responseScope check_e495f8387536_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e495f8387536_27.branch e = .yes ∧
    e.record check_e495f8387536_27.branch check_e495f8387536_27.response = .yes :=
  documented_iff check_e495f8387536_27 e
example : tests check_e495f8387536_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
