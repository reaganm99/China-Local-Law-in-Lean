import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第三十五条（节选）　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的报告，由分组会议或者全体会议对法规草案二审稿进行审议。
明列事项的承办核对
-/
def check_a7ab5fc4ae73_35 : Rule :=
  ⟨"常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的报告", .matter, "分组会议或者全体会议对法规草案二审稿进行审议"⟩
theorem rule_a7ab5fc4ae73_35 (e : Evidence) :
    review check_a7ab5fc4ae73_35 e = .recorded ↔ e.scope check_a7ab5fc4ae73_35.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a7ab5fc4ae73_35 e = .yes ∧ e.office check_a7ab5fc4ae73_35.handling = .yes ∧
      e.action check_a7ab5fc4ae73_35.handling = .yes :=
  recorded_iff check_a7ab5fc4ae73_35 e
example : tests check_a7ab5fc4ae73_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第三十六条（节选）　常务委员会会议第三次审议法规案，在全体会议上听取关于法规草案修改情况的报告，由分组会议或者全体会议对法规草案三审稿进行审议，法制委员会根据审议意见提出审议结果的报告和法规草案表决稿。
明列事项的承办核对
-/
def check_a7ab5fc4ae73_36 : Rule :=
  ⟨"常务委员会会议第三次审议法规案，在全体会议上听取关于法规草案修改情况的报告", .matter, "分组会议或者全体会议对法规草案三审稿进行审议，法制委员会根据审议意见提出审议结果的报告和法规草案表决稿"⟩
theorem rule_a7ab5fc4ae73_36 (e : Evidence) :
    review check_a7ab5fc4ae73_36 e = .recorded ↔ e.scope check_a7ab5fc4ae73_36.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a7ab5fc4ae73_36 e = .yes ∧ e.office check_a7ab5fc4ae73_36.handling = .yes ∧
      e.action check_a7ab5fc4ae73_36.handling = .yes :=
  recorded_iff check_a7ab5fc4ae73_36 e
example : tests check_a7ab5fc4ae73_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四十六条（节选）　省人民代表大会常务委员会在批准决定中要求修改的，由市人民代表大会常务委员会按要求修改后公布并报省人民代表大会常务委员会。
明示前提的承办核对
-/
def check_a7ab5fc4ae73_46 : Rule :=
  ⟨"省人民代表大会常务委员会在批准决定中要求修改的", .ifCase, "市人民代表大会常务委员会按要求修改后公布并报省人民代表大会常务委员会"⟩
theorem rule_a7ab5fc4ae73_46 (e : Evidence) :
    review check_a7ab5fc4ae73_46 e = .recorded ↔ e.scope check_a7ab5fc4ae73_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a7ab5fc4ae73_46 e = .yes ∧ e.office check_a7ab5fc4ae73_46.handling = .yes ∧
      e.action check_a7ab5fc4ae73_46.handling = .yes :=
  recorded_iff check_a7ab5fc4ae73_46 e
example : tests check_a7ab5fc4ae73_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第十四条（节选）　责任区或者责任人不明确的，由县（区）市容和环境卫生管理部门确定。
明示前提的承办核对
-/
def check_70b5883bd33c_14 : Rule :=
  ⟨"责任区或者责任人不明确的", .ifCase, "县（区）市容和环境卫生管理部门确定"⟩
theorem rule_70b5883bd33c_14 (e : Evidence) :
    review check_70b5883bd33c_14 e = .recorded ↔ e.scope check_70b5883bd33c_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_70b5883bd33c_14 e = .yes ∧ e.office check_70b5883bd33c_14.handling = .yes ∧
      e.action check_70b5883bd33c_14.handling = .yes :=
  recorded_iff check_70b5883bd33c_14 e
example : tests check_70b5883bd33c_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十三条（节选）　改装、拆卸、迁移或连接供热设施的，或者在供热管道及设施保护范围内从事施工作业的，须到设施管理单位办理相关手续后，由专业人员按规范要求施工。
所列节点之后的承办核对
-/
def check_cf855e6c3864_33 : Rule :=
  ⟨"改装、拆卸、迁移或连接供热设施的，或者在供热管道及设施保护范围内从事施工作业的，须到设施管理单位办理相关手续后", .later, "专业人员按规范要求施工"⟩
theorem rule_cf855e6c3864_33 (e : Evidence) :
    review check_cf855e6c3864_33 e = .recorded ↔ e.scope check_cf855e6c3864_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cf855e6c3864_33 e = .yes ∧ e.office check_cf855e6c3864_33.handling = .yes ∧
      e.action check_cf855e6c3864_33.handling = .yes :=
  recorded_iff check_cf855e6c3864_33 e
example : tests check_cf855e6c3864_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
