import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第十八条（节选）　违反本办法第八条规定的，依照有关法律、法规的规定办理。
同版引条前件
-/
def check_36bd767f9057_18 : Rule :=
  ⟨⟨"36bd767f9057", 8, 0, 0⟩, "依照有关法律、法规的规定办理"⟩
theorem rule_36bd767f9057_18 (e : Evidence) :
    review check_36bd767f9057_18 e = .triggerMatched ↔
      e.basis = check_36bd767f9057_18.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_36bd767f9057_18.remainder = .yes :=
  trigger_iff check_36bd767f9057_18 e
example : tests check_36bd767f9057_18 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《济南市公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285904bc1863
原文节选
第二十二条（节选）　违反本办法第十三条规定的，没收违法所得，处违法所得一至三倍的罚款。
同版引条前件
-/
def check_36bd767f9057_22 : Rule :=
  ⟨⟨"36bd767f9057", 13, 0, 0⟩, "没收违法所得，处违法所得一至三倍的罚款"⟩
theorem rule_36bd767f9057_22 (e : Evidence) :
    review check_36bd767f9057_22 e = .triggerMatched ↔
      e.basis = check_36bd767f9057_22.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_36bd767f9057_22.remainder = .yes :=
  trigger_iff check_36bd767f9057_22 e
example : tests check_36bd767f9057_22 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四十四条（节选）　违反本条例第二十九条规定的，应当恢复原状，造成损失的应当予以赔偿。
同版引条前件
-/
def check_85792f03d51e_44 : Rule :=
  ⟨⟨"85792f03d51e", 29, 0, 0⟩, "应当恢复原状，造成损失的应当予以赔偿"⟩
theorem rule_85792f03d51e_44 (e : Evidence) :
    review check_85792f03d51e_44 e = .triggerMatched ↔
      e.basis = check_85792f03d51e_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_85792f03d51e_44.remainder = .yes :=
  trigger_iff check_85792f03d51e_44 e
example : tests check_85792f03d51e_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第二十六条（节选）　违反本办法第十八条规定，开发建设项目的水土保持设施未经水行政主管部门验收或者验收不合格，主体工程即投入生产或者使用的，由水行政主管部门责令停止生产或者使用。
同版引条前件
-/
def check_6dd2040e348e_26 : Rule :=
  ⟨⟨"6dd2040e348e", 18, 0, 0⟩, "开发建设项目的水土保持设施未经水行政主管部门验收或者验收不合格，主体工程即投入生产或者使用的，由水行政主管部门责令停止生产或者使用"⟩
theorem rule_6dd2040e348e_26 (e : Evidence) :
    review check_6dd2040e348e_26 e = .triggerMatched ↔
      e.basis = check_6dd2040e348e_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6dd2040e348e_26.remainder = .yes :=
  trigger_iff check_6dd2040e348e_26 e
example : tests check_6dd2040e348e_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十一条（节选）　违反本条例第十二条第三款规定，违法占用电力设施用地、架空电力线路走廊和地下电缆通道（含管线共同沟）的，由国土资源管理部门、城市管理行政执法部门依照有关法律、法规的规定给予处罚。
同版引款前件
-/
def check_65a54c721f6f_61 : Rule :=
  ⟨⟨"65a54c721f6f", 12, 3, 0⟩, "违法占用电力设施用地、架空电力线路走廊和地下电缆通道（含管线共同沟）的，由国土资源管理部门、城市管理行政执法部门依照有关法律、法规的规定给予处罚"⟩
theorem rule_65a54c721f6f_61 (e : Evidence) :
    review check_65a54c721f6f_61 e = .triggerMatched ↔
      e.basis = check_65a54c721f6f_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_65a54c721f6f_61.remainder = .yes :=
  trigger_iff check_65a54c721f6f_61 e
example : tests check_65a54c721f6f_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十五条（节选）　违反本条例第二十九条规定，电力供应企业指定设计、施工和设备材料供应单位的，由市工商行政管理部门根据《中华人民共和国反不正当竞争法》等规定依法给予处罚。
同版引条前件
-/
def check_65a54c721f6f_65 : Rule :=
  ⟨⟨"65a54c721f6f", 29, 0, 0⟩, "电力供应企业指定设计、施工和设备材料供应单位的，由市工商行政管理部门根据《中华人民共和国反不正当竞争法》等规定依法给予处罚"⟩
theorem rule_65a54c721f6f_65 (e : Evidence) :
    review check_65a54c721f6f_65 e = .triggerMatched ↔
      e.basis = check_65a54c721f6f_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_65a54c721f6f_65.remainder = .yes :=
  trigger_iff check_65a54c721f6f_65 e
example : tests check_65a54c721f6f_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第六十六条（节选）　违反本条例第四十九条第一款规定，用电计量装置未经国家法定计量检定机构检定的，由质量技术监督部门依法给予处罚。
同版引款前件
-/
def check_65a54c721f6f_66 : Rule :=
  ⟨⟨"65a54c721f6f", 49, 1, 0⟩, "用电计量装置未经国家法定计量检定机构检定的，由质量技术监督部门依法给予处罚"⟩
theorem rule_65a54c721f6f_66 (e : Evidence) :
    review check_65a54c721f6f_66 e = .triggerMatched ↔
      e.basis = check_65a54c721f6f_66.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_65a54c721f6f_66.remainder = .yes :=
  trigger_iff check_65a54c721f6f_66 e
example : tests check_65a54c721f6f_66 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
