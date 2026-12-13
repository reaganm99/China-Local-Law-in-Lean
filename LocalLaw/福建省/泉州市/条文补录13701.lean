import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第三十五条（节选）　违反本条例规定，相关市场主体在从事文化旅游活动中损害消费者合法权益、扰乱社会秩序、妨害公共安全的，由有关主管部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_046eb2027b2f_35 : Rule :=
  ⟨"违反本条例规定，相关市场主体在从事文化旅游活动中损害消费者合法权益、扰乱社会秩序、妨害公共安全的", "由有关主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_046eb2027b2f_35 (e : Evidence) :
    inspectCase check_046eb2027b2f_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_046eb2027b2f_35.situation = .yes ∧ e.responseScope check_046eb2027b2f_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_046eb2027b2f_35.branch e = .yes ∧
    e.record check_046eb2027b2f_35.branch check_046eb2027b2f_35.response = .yes :=
  documented_iff check_046eb2027b2f_35 e
example : tests check_046eb2027b2f_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第四十二条（节选）　违反本条例第二十六条第一款规定,擅自改变停车场用途功能的，由城市管理主管部门依照《中华人民共和国城乡规划法》等有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_e27151783690_42 : Rule :=
  ⟨"违反本条例第二十六条第一款规定,擅自改变停车场用途功能的", "由城市管理主管部门依照《中华人民共和国城乡规划法》等有关法律、法规予以处罚", .impose⟩
theorem rule_e27151783690_42 (e : Evidence) :
    inspectCase check_e27151783690_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e27151783690_42.situation = .yes ∧ e.responseScope check_e27151783690_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e27151783690_42.branch e = .yes ∧
    e.record check_e27151783690_42.branch check_e27151783690_42.response = .yes :=
  documented_iff check_e27151783690_42 e
example : tests check_e27151783690_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
