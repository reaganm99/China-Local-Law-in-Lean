import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第三十一条（节选）　有关单位及其工作人员在乡村环境卫生管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_a2992bc77491_31 : Rule :=
  ⟨"有关单位及其工作人员在乡村环境卫生管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a2992bc77491_31 (e : Evidence) :
    inspectCase check_a2992bc77491_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2992bc77491_31.situation = .yes ∧ e.responseScope check_a2992bc77491_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2992bc77491_31.branch e = .yes ∧
    e.record check_a2992bc77491_31.branch check_a2992bc77491_31.response = .yes :=
  documented_iff check_a2992bc77491_31 e
example : tests check_a2992bc77491_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第二十五条（节选）　违反本条例规定，侵占、破坏公共体育场地设施的，由县级以上地方人民政府体育行政部门会同有关部门予以制止，责令改正，并可处实际损失五倍以下的罚款。
责令事项及前提核对
-/
def check_00e1b4ab477f_25 : Rule :=
  ⟨"违反本条例规定，侵占、破坏公共体育场地设施的", "由县级以上地方人民政府体育行政部门会同有关部门予以制止，责令改正，并可处实际损失五倍以下的罚款", .rectify⟩
theorem rule_00e1b4ab477f_25 (e : Evidence) :
    inspectCase check_00e1b4ab477f_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_00e1b4ab477f_25.situation = .yes ∧ e.responseScope check_00e1b4ab477f_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_00e1b4ab477f_25.branch e = .yes ∧
    e.record check_00e1b4ab477f_25.branch check_00e1b4ab477f_25.response = .yes :=
  documented_iff check_00e1b4ab477f_25 e
example : tests check_00e1b4ab477f_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第二十五条（节选）　有关部门及其工作人员违反本条例规定，未履行城市公园和广场监督管理职责，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_04dc8b47d38f_25 : Rule :=
  ⟨"有关部门及其工作人员违反本条例规定，未履行城市公园和广场监督管理职责，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_04dc8b47d38f_25 (e : Evidence) :
    inspectCase check_04dc8b47d38f_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04dc8b47d38f_25.situation = .yes ∧ e.responseScope check_04dc8b47d38f_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04dc8b47d38f_25.branch e = .yes ∧
    e.record check_04dc8b47d38f_25.branch check_04dc8b47d38f_25.response = .yes :=
  documented_iff check_04dc8b47d38f_25 e
example : tests check_04dc8b47d38f_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第三十条（节选）　国家机关及其工作人员在海绵城市建设管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象及认定核对
-/
def check_fa3347508eea_30 : Rule :=
  ⟨"国家机关及其工作人员在海绵城市建设管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_fa3347508eea_30 (e : Evidence) :
    inspectCase check_fa3347508eea_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fa3347508eea_30.situation = .yes ∧ e.responseScope check_fa3347508eea_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fa3347508eea_30.branch e = .yes ∧
    e.record check_fa3347508eea_30.branch check_fa3347508eea_30.response = .yes :=
  documented_iff check_fa3347508eea_30 e
example : tests check_fa3347508eea_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第三十五条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，物业所在地县级人民政府住房城乡建设主管部门、街道办事处或者乡镇人民政府应当责令其限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_b1a783e046e3_35 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "物业所在地县级人民政府住房城乡建设主管部门、街道办事处或者乡镇人民政府应当责令其限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_b1a783e046e3_35 (e : Evidence) :
    inspectCase check_b1a783e046e3_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1a783e046e3_35.situation = .yes ∧ e.responseScope check_b1a783e046e3_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1a783e046e3_35.branch e = .yes ∧
    e.record check_b1a783e046e3_35.branch check_b1a783e046e3_35.response = .yes :=
  documented_iff check_b1a783e046e3_35 e
example : tests check_b1a783e046e3_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第三十九条（节选）　国家机关及其工作人员在物业管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象及认定核对
-/
def check_b1a783e046e3_39 : Rule :=
  ⟨"国家机关及其工作人员在物业管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_b1a783e046e3_39 (e : Evidence) :
    inspectCase check_b1a783e046e3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b1a783e046e3_39.situation = .yes ∧ e.responseScope check_b1a783e046e3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b1a783e046e3_39.branch e = .yes ∧
    e.record check_b1a783e046e3_39.branch check_b1a783e046e3_39.response = .yes :=
  documented_iff check_b1a783e046e3_39 e
example : tests check_b1a783e046e3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第三十九条（节选）　织金古城管理机构、相关行政部门及其工作人员，违反本条例规定，不依法履行监督管理职责，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_3ce9f09745cc_39 : Rule :=
  ⟨"织金古城管理机构、相关行政部门及其工作人员，违反本条例规定，不依法履行监督管理职责，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_3ce9f09745cc_39 (e : Evidence) :
    inspectCase check_3ce9f09745cc_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ce9f09745cc_39.situation = .yes ∧ e.responseScope check_3ce9f09745cc_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ce9f09745cc_39.branch e = .yes ∧
    e.record check_3ce9f09745cc_39.branch check_3ce9f09745cc_39.response = .yes :=
  documented_iff check_3ce9f09745cc_39 e
example : tests check_3ce9f09745cc_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第三十二条（节选）　行政主管职能部门及其工作人员在景区管理活动中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_cf28c853c3ef_32 : Rule :=
  ⟨"行政主管职能部门及其工作人员在景区管理活动中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_cf28c853c3ef_32 (e : Evidence) :
    inspectCase check_cf28c853c3ef_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf28c853c3ef_32.situation = .yes ∧ e.responseScope check_cf28c853c3ef_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf28c853c3ef_32.branch e = .yes ∧
    e.record check_cf28c853c3ef_32.branch check_cf28c853c3ef_32.response = .yes :=
  documented_iff check_cf28c853c3ef_32 e
example : tests check_cf28c853c3ef_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第二十一条（节选）　有关单位及其工作人员在餐厨垃圾监督管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_b7b60aeb3e06_21 : Rule :=
  ⟨"有关单位及其工作人员在餐厨垃圾监督管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_b7b60aeb3e06_21 (e : Evidence) :
    inspectCase check_b7b60aeb3e06_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7b60aeb3e06_21.situation = .yes ∧ e.responseScope check_b7b60aeb3e06_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7b60aeb3e06_21.branch e = .yes ∧
    e.record check_b7b60aeb3e06_21.branch check_b7b60aeb3e06_21.response = .yes :=
  documented_iff check_b7b60aeb3e06_21 e
example : tests check_b7b60aeb3e06_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
