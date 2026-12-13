import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第五十二条（节选）　违反本条例第三十四条第二款规定，乘客无乘车凭证，使用无效、伪造、变造的乘车凭证，冒用他人优惠乘车凭证或者采取其他逃票方式乘车的，由城市轨道交通运营单位按照线网最高票价补收票款，处以线网最高票价5倍金额的罚款。
同版引款前件
-/
def check_eb030e4753ed_52 : Rule :=
  ⟨⟨"eb030e4753ed", 34, 2, 0⟩, "乘客无乘车凭证，使用无效、伪造、变造的乘车凭证，冒用他人优惠乘车凭证或者采取其他逃票方式乘车的，由城市轨道交通运营单位按照线网最高票价补收票款，处以线网最高票价5倍金额的罚款"⟩
theorem rule_eb030e4753ed_52 (e : Evidence) :
    review check_eb030e4753ed_52 e = .triggerMatched ↔
      e.basis = check_eb030e4753ed_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_eb030e4753ed_52.remainder = .yes :=
  trigger_iff check_eb030e4753ed_52 e
example : tests check_eb030e4753ed_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第三十六条（节选）　违反本办法第二十三条的规定，经营殡葬设备、丧葬用品未办理营业执照，制造、销售封建迷信的丧葬用品，或者在禁止区域设置殡葬设备、丧葬用品销售点的，由民政部门会同市场监管主管部门依据有关法律、法规予以处罚。
同版引条前件
-/
def check_db227fe0cec8_36 : Rule :=
  ⟨⟨"db227fe0cec8", 23, 0, 0⟩, "经营殡葬设备、丧葬用品未办理营业执照，制造、销售封建迷信的丧葬用品，或者在禁止区域设置殡葬设备、丧葬用品销售点的，由民政部门会同市场监管主管部门依据有关法律、法规予以处罚"⟩
theorem rule_db227fe0cec8_36 (e : Evidence) :
    review check_db227fe0cec8_36 e = .triggerMatched ↔
      e.basis = check_db227fe0cec8_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_db227fe0cec8_36.remainder = .yes :=
  trigger_iff check_db227fe0cec8_36 e
example : tests check_db227fe0cec8_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十四条（节选）　违反本规定第九条规定，进行选择性人工终止妊娠的，由县级以上人民政府卫生和计划生育行政主管部门处以1000元以上3000元以上罚款。
同版引条前件
-/
def check_4eca6855f486_14 : Rule :=
  ⟨⟨"4eca6855f486", 9, 0, 0⟩, "进行选择性人工终止妊娠的，由县级以上人民政府卫生和计划生育行政主管部门处以1000元以上3000元以上罚款"⟩
theorem rule_4eca6855f486_14 (e : Evidence) :
    review check_4eca6855f486_14 e = .triggerMatched ↔
      e.basis = check_4eca6855f486_14.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4eca6855f486_14.remainder = .yes :=
  trigger_iff check_4eca6855f486_14 e
example : tests check_4eca6855f486_14 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
