import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第三十条（节选）　法律、法规对本条例规定的不文明行为已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_d797307f3cdf_30 : Rule :=
  ⟨"法律、法规对本条例规定的不文明行为已有处罚规定的", "从其规定", .refer⟩
theorem rule_d797307f3cdf_30 (e : Evidence) :
    inspectCase check_d797307f3cdf_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d797307f3cdf_30.situation = .yes ∧ e.responseScope check_d797307f3cdf_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d797307f3cdf_30.branch e = .yes ∧
    e.record check_d797307f3cdf_30.branch check_d797307f3cdf_30.response = .yes :=
  documented_iff check_d797307f3cdf_30 e
example : tests check_d797307f3cdf_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十八条（节选）　本市各级人民政府以及市、县（市、区）人民政府生态环境主管部门、农业农村主管部门、其他负有监督管理职责的部门未依照法律法规和本条例规定履行职责的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_212ff0d5ddb7_28 : Rule :=
  ⟨"本市各级人民政府以及市、县（市、区）人民政府生态环境主管部门、农业农村主管部门、其他负有监督管理职责的部门未依照法律法规和本条例规定履行职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_212ff0d5ddb7_28 (e : Evidence) :
    inspectCase check_212ff0d5ddb7_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_212ff0d5ddb7_28.situation = .yes ∧ e.responseScope check_212ff0d5ddb7_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_212ff0d5ddb7_28.branch e = .yes ∧
    e.record check_212ff0d5ddb7_28.branch check_212ff0d5ddb7_28.response = .yes :=
  documented_iff check_212ff0d5ddb7_28 e
example : tests check_212ff0d5ddb7_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第二十九条（节选）　本市各级人民政府、生态环境主管部门或者其他负有石材生产加工污染防治监督管理职责的部门未依照法律法规和本条例规定履行职责的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4f588c050059_29 : Rule :=
  ⟨"本市各级人民政府、生态环境主管部门或者其他负有石材生产加工污染防治监督管理职责的部门未依照法律法规和本条例规定履行职责的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_4f588c050059_29 (e : Evidence) :
    inspectCase check_4f588c050059_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f588c050059_29.situation = .yes ∧ e.responseScope check_4f588c050059_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f588c050059_29.branch e = .yes ∧
    e.record check_4f588c050059_29.branch check_4f588c050059_29.response = .yes :=
  documented_iff check_4f588c050059_29 e
example : tests check_4f588c050059_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第三十五条（节选）　违反本条例第二十三条第二款规定，擅自倾倒、堆放、丢弃、遗撒石材废物的，由生态环境主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
责令事项及前提核对
-/
def check_4f588c050059_35 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，擅自倾倒、堆放、丢弃、遗撒石材废物的", "由生态环境主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款", .rectify⟩
theorem rule_4f588c050059_35 (e : Evidence) :
    inspectCase check_4f588c050059_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4f588c050059_35.situation = .yes ∧ e.responseScope check_4f588c050059_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4f588c050059_35.branch e = .yes ∧
    e.record check_4f588c050059_35.branch check_4f588c050059_35.response = .yes :=
  documented_iff check_4f588c050059_35 e
example : tests check_4f588c050059_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
