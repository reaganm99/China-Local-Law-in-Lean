import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十条（节选）　市、县（区）人民政府和国家级开发区管理委员会（以下简称开发区管委会）应当设置集中审批办证场所,组织有关行政管理部门在集中审批办证场所办理审批办证事项。
同一记录办理事项核对
-/
def check_f9422a839238_20 : Rule :=
  ⟨"市、县（区）人民政府和国家级开发区管理委员会（以下简称开发区管委会）应当", false, .actSetUp, "集中审批办证场所,组织有关行政管理部门在集中审批办证场所办理审批办证事项"⟩
theorem rule_f9422a839238_20 (e : Evidence) :
    review check_f9422a839238_20 e = .matched ↔ backed check_f9422a839238_20 e :=
  matched_iff check_f9422a839238_20 e
example : tests check_f9422a839238_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十三条（节选）　行政管理部门对企业的违法行为实施处罚，应当遵循依法、公正、公开的原则。
同一记录办理事项核对
-/
def check_f9422a839238_43 : Rule :=
  ⟨"行政管理部门对企业的违法行为实施处罚，应当", false, .actFollow, "依法、公正、公开的原则"⟩
theorem rule_f9422a839238_43 (e : Evidence) :
    review check_f9422a839238_43 e = .matched ↔ backed check_f9422a839238_43 e :=
  matched_iff check_f9422a839238_43 e
example : tests check_f9422a839238_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十四条（节选）　行政管理部门在作出行政处罚决定之前，应当告知企业作出行政处罚决定的事实、理由及其依据，
同一记录办理事项核对
-/
def check_f9422a839238_44 : Rule :=
  ⟨"行政管理部门在作出行政处罚决定之前，应当", false, .actInform, "企业作出行政处罚决定的事实、理由及其依据"⟩
theorem rule_f9422a839238_44 (e : Evidence) :
    review check_f9422a839238_44 e = .matched ↔ backed check_f9422a839238_44 e :=
  matched_iff check_f9422a839238_44 e
example : tests check_f9422a839238_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
