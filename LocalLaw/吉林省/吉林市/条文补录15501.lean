import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十六条（节选）　贪污、挪用、私分、截留、拖欠征收补偿费用的，责令改正，追回有关款项，限期退还违法所得，对有关责任单位通报批评、给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_8504fb5c92d5_66 : Rule :=
  ⟨"贪污、挪用、私分、截留、拖欠征收补偿费用的", "责令改正，追回有关款项，限期退还违法所得，对有关责任单位通报批评、给予警告", .impose⟩
theorem rule_8504fb5c92d5_66 (e : Evidence) :
    inspectCase check_8504fb5c92d5_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8504fb5c92d5_66.situation = .yes ∧ e.responseScope check_8504fb5c92d5_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8504fb5c92d5_66.branch e = .yes ∧
    e.record check_8504fb5c92d5_66.branch check_8504fb5c92d5_66.response = .yes :=
  documented_iff check_8504fb5c92d5_66 e
example : tests check_8504fb5c92d5_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十七条（节选）　被征收人采取伪造文书、恶意串通等违法方式骗取征收补偿，构成违反治安管理行为的，依法给予治安管理处罚；
明示条件分句·处罚条件及认定核对
-/
def check_8504fb5c92d5_67 : Rule :=
  ⟨"被征收人采取伪造文书、恶意串通等违法方式骗取征收补偿，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_8504fb5c92d5_67 (e : Evidence) :
    inspectCase check_8504fb5c92d5_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8504fb5c92d5_67.situation = .yes ∧ e.responseScope check_8504fb5c92d5_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8504fb5c92d5_67.branch e = .yes ∧
    e.record check_8504fb5c92d5_67.branch check_8504fb5c92d5_67.response = .yes :=
  documented_iff check_8504fb5c92d5_67 e
example : tests check_8504fb5c92d5_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十八条（节选）　评估机构或者估价师出具虚假或者有重大差错的评估报告的，按相关法律规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_8504fb5c92d5_68 : Rule :=
  ⟨"评估机构或者估价师出具虚假或者有重大差错的评估报告的", "按相关法律规定予以处罚", .refer⟩
theorem rule_8504fb5c92d5_68 (e : Evidence) :
    inspectCase check_8504fb5c92d5_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8504fb5c92d5_68.situation = .yes ∧ e.responseScope check_8504fb5c92d5_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8504fb5c92d5_68.branch e = .yes ∧
    e.record check_8504fb5c92d5_68.branch check_8504fb5c92d5_68.response = .yes :=
  documented_iff check_8504fb5c92d5_68 e
example : tests check_8504fb5c92d5_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十一条（节选）　被惊吓人或者被伤害人受到严重精神损害的，有权请求精神损害赔偿，具体额度由双方协商确定。
明示条件分句·赔偿和致损归属核对
-/
def check_c3481f729050_11 : Rule :=
  ⟨"被惊吓人或者被伤害人受到严重精神损害的", "有权请求精神损害赔偿，具体额度由双方协商确定", .compensate⟩
theorem rule_c3481f729050_11 (e : Evidence) :
    inspectCase check_c3481f729050_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c3481f729050_11.situation = .yes ∧ e.responseScope check_c3481f729050_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c3481f729050_11.branch e = .yes ∧
    e.record check_c3481f729050_11.branch check_c3481f729050_11.response = .yes :=
  documented_iff check_c3481f729050_11 e
example : tests check_c3481f729050_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第三十一条（节选）　拒绝、阻碍节能监督管理人员依法执行公务的，由工业节能主管部门予以警告，责令立即改正；
明示条件分句·处罚条件及认定核对
-/
def check_0939d49d0a2d_31 : Rule :=
  ⟨"拒绝、阻碍节能监督管理人员依法执行公务的", "由工业节能主管部门予以警告，责令立即改正", .impose⟩
theorem rule_0939d49d0a2d_31 (e : Evidence) :
    inspectCase check_0939d49d0a2d_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0939d49d0a2d_31.situation = .yes ∧ e.responseScope check_0939d49d0a2d_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0939d49d0a2d_31.branch e = .yes ∧
    e.record check_0939d49d0a2d_31.branch check_0939d49d0a2d_31.response = .yes :=
  documented_iff check_0939d49d0a2d_31 e
example : tests check_0939d49d0a2d_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十一条（节选）　对围攻、谩骂、殴打市政公用设施管理人员和监察人员，妨碍执行公务及其它违反治安管理行为的，由公安机关依据《中华人民共和国治安管理处罚法》的规定，予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_0ecadfda04d0_61 : Rule :=
  ⟨"对围攻、谩骂、殴打市政公用设施管理人员和监察人员，妨碍执行公务及其它违反治安管理行为的", "由公安机关依据《中华人民共和国治安管理处罚法》的规定，予以处罚", .impose⟩
theorem rule_0ecadfda04d0_61 (e : Evidence) :
    inspectCase check_0ecadfda04d0_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ecadfda04d0_61.situation = .yes ∧ e.responseScope check_0ecadfda04d0_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ecadfda04d0_61.branch e = .yes ∧
    e.record check_0ecadfda04d0_61.branch check_0ecadfda04d0_61.response = .yes :=
  documented_iff check_0ecadfda04d0_61 e
example : tests check_0ecadfda04d0_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462
原文节选
第二十七条（节选）　违反本条例其他规定的，由食品药品监督管理、环境保护等部门按照有关法律、法规的规定予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_dd1d8ebdf679_27 : Rule :=
  ⟨"违反本条例其他规定的", "由食品药品监督管理、环境保护等部门按照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_dd1d8ebdf679_27 (e : Evidence) :
    inspectCase check_dd1d8ebdf679_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd1d8ebdf679_27.situation = .yes ∧ e.responseScope check_dd1d8ebdf679_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd1d8ebdf679_27.branch e = .yes ∧
    e.record check_dd1d8ebdf679_27.branch check_dd1d8ebdf679_27.response = .yes :=
  documented_iff check_dd1d8ebdf679_27 e
example : tests check_dd1d8ebdf679_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
