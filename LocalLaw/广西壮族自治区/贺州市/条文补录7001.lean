import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二十九条（节选）　经营者不按照规定出具发票或者使用其他票据的，车辆停放者有权拒绝支付。
条件与规范方向核对
-/
def check_ba7e7447f6be_29 : Rule :=
  ⟨"经营者不按照规定出具发票或者使用其他票据", .condition, "车辆停放者", .right, "拒绝支付"⟩
theorem rule_ba7e7447f6be_29 (e : Evidence) :
    (review check_ba7e7447f6be_29 e = .missing ∨ review check_ba7e7447f6be_29 e = .prohibited) ↔
    conflict check_ba7e7447f6be_29 e := conflict_iff check_ba7e7447f6be_29 e
example : tests check_ba7e7447f6be_29 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十三条（节选）　地下管线工程开工前，地下管线工程建设单位应当按照建设工程规划许可的要求进行放线，并报市人民政府自然资源主管部门验线，验线合格后方可进行基础工程或者隐蔽工程施工。
事项发生阶段核对
-/
def check_aff1c7d77bbf_13 : Rule :=
  ⟨"地下管线工程开工", .before, "地下管线工程建设单位", .duty, "按照建设工程规划许可的要求进行放线，并报市人民政府自然资源主管部门验线，验线合格后方可进行基础工程或者隐蔽工程施工"⟩
theorem rule_aff1c7d77bbf_13 (e : Evidence) :
    (review check_aff1c7d77bbf_13 e = .missing ∨ review check_aff1c7d77bbf_13 e = .prohibited) ↔
    conflict check_aff1c7d77bbf_13 e := conflict_iff check_aff1c7d77bbf_13 e
example : tests check_aff1c7d77bbf_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十九条（节选）　新建、改建、扩建城市道路时，依附于道路建设的地下管线工程应当与道路工程同步建设。
事项发生阶段核对
-/
def check_aff1c7d77bbf_19 : Rule :=
  ⟨"新建、改建、扩建城市道路", .during, "依附于道路建设的地下管线工程", .duty, "与道路工程同步建设"⟩
theorem rule_aff1c7d77bbf_19 (e : Evidence) :
    (review check_aff1c7d77bbf_19 e = .missing ∨ review check_aff1c7d77bbf_19 e = .prohibited) ↔
    conflict check_aff1c7d77bbf_19 e := conflict_iff check_aff1c7d77bbf_19 e
example : tests check_aff1c7d77bbf_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十三条（节选）　地下管线施工过程中，因场地条件、地下空间占用、考古发现等原因需要变动地下管线平面位置、标高和规格的，应当按原审批程序办理变更手续后方可组织施工。
条件与规范方向核对
-/
def check_aff1c7d77bbf_23 : Rule :=
  ⟨"地下管线施工过程中，因场地条件、地下空间占用、考古发现等原因需要变动地下管线平面位置、标高和规格", .condition, "", .duty, "按原审批程序办理变更手续后方可组织施工"⟩
theorem rule_aff1c7d77bbf_23 (e : Evidence) :
    (review check_aff1c7d77bbf_23 e = .missing ∨ review check_aff1c7d77bbf_23 e = .prohibited) ↔
    conflict check_aff1c7d77bbf_23 e := conflict_iff check_aff1c7d77bbf_23 e
example : tests check_aff1c7d77bbf_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十九条（节选）　提请市人民代表大会及其常务委员会会议审议的法规案，在提请审议前，提案人应当对法规草案中有关执法主体的职责和权限划分做好协调工作；
事项发生阶段核对
-/
def check_89df44f09412_19 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会会议审议的法规案，在提请审议", .before, "提案人", .duty, "对法规草案中有关执法主体的职责和权限划分做好协调工作"⟩
theorem rule_89df44f09412_19 (e : Evidence) :
    (review check_89df44f09412_19 e = .missing ∨ review check_89df44f09412_19 e = .prohibited) ↔
    conflict check_89df44f09412_19 e := conflict_iff check_89df44f09412_19 e
example : tests check_89df44f09412_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
