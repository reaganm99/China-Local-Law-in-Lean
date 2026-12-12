import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第五条（节选）　市、县（市、区）人大常委会应当根据数字化改革要求，加强人大代表联络站有关应用场景建设，
依明示要求办理
-/
def check_599152f2ac93_5 : Rule := ⟨"市、县（市、区）人大常委会", .instruction, "根据数字化改革要求", "加强人大代表联络站有关应用场景建设"⟩
theorem rule_599152f2ac93_5 (e : Evidence) :
    review check_599152f2ac93_5 e = .missing ↔ gap check_599152f2ac93_5 e :=
  gap_iff check_599152f2ac93_5 e
example : tests check_599152f2ac93_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当根据需要，制定、完善和落实企业各类各层次人才落户、住房租购、医疗服务、配偶就业、子女入学、生活补贴等方面的优惠政策。
根据实际情况办理
-/
def check_99ca78556179_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .circumstance, "根据需要", "制定、完善和落实企业各类各层次人才落户、住房租购、医疗服务、配偶就业、子女入学、生活补贴等方面的优惠政策"⟩
theorem rule_99ca78556179_19 (e : Evidence) :
    review check_99ca78556179_19 e = .missing ↔ gap check_99ca78556179_19 e :=
  gap_iff check_99ca78556179_19 e
example : tests check_99ca78556179_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二十二条（节选）　市场监督管理、人力资源社会保障、税务、海关等部门应当按照国家和省有关规定，整合精简报表、指标，
依明示要求办理
-/
def check_99ca78556179_22 : Rule := ⟨"市场监督管理、人力资源社会保障、税务、海关等部门", .instruction, "按照国家和省有关规定", "整合精简报表、指标"⟩
theorem rule_99ca78556179_22 (e : Evidence) :
    review check_99ca78556179_22 e = .missing ↔ gap check_99ca78556179_22 e :=
  gap_iff check_99ca78556179_22 e
example : tests check_99ca78556179_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当按照构建亲清政商关系的要求，建立规范化常态化的政企沟通机制和营商环境观察员制度，
依明示要求办理
-/
def check_99ca78556179_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .instruction, "按照构建亲清政商关系的要求", "建立规范化常态化的政企沟通机制和营商环境观察员制度"⟩
theorem rule_99ca78556179_29 (e : Evidence) :
    review check_99ca78556179_29 e = .missing ↔ gap check_99ca78556179_29 e :=
  gap_iff check_99ca78556179_29 e
example : tests check_99ca78556179_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第七条（节选）　县（市、区）人民政府应当根据国土空间规划，统筹安排农村住房的布局和风貌，
依明示要求办理
-/
def check_b7005fb61a04_7 : Rule := ⟨"县（市、区）人民政府", .instruction, "根据国土空间规划", "统筹安排农村住房的布局和风貌"⟩
theorem rule_b7005fb61a04_7 (e : Evidence) :
    review check_b7005fb61a04_7 e = .missing ↔ gap check_b7005fb61a04_7 e :=
  gap_iff check_b7005fb61a04_7 e
example : tests check_b7005fb61a04_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第九条（节选）　市、县（市、区）人民政府应当按照工业固体废物就近处置的原则，优化工业固体废物处置布局，
依明示要求办理
-/
def check_411f5f8d79e5_9 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照工业固体废物就近处置的原则", "优化工业固体废物处置布局"⟩
theorem rule_411f5f8d79e5_9 (e : Evidence) :
    review check_411f5f8d79e5_9 e = .missing ↔ gap check_411f5f8d79e5_9 e :=
  gap_iff check_411f5f8d79e5_9 e
example : tests check_411f5f8d79e5_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第五十条（节选）　专项维修资金账户余额不足首期筹集金额百分之三十的，业主委员会应当按照国家和省、市有关标准，拟订专项维修资金筹集方案，
依明示要求办理
-/
def check_40bd46e35bce_50 : Rule := ⟨"专项维修资金账户余额不足首期筹集金额百分之三十的，业主委员会", .instruction, "按照国家和省、市有关标准", "拟订专项维修资金筹集方案"⟩
theorem rule_40bd46e35bce_50 (e : Evidence) :
    review check_40bd46e35bce_50 e = .missing ↔ gap check_40bd46e35bce_50 e :=
  gap_iff check_40bd46e35bce_50 e
example : tests check_40bd46e35bce_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
