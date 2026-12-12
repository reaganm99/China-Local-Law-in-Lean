import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四条（节选）　制定地方性法规应当遵循立法法规定的基本原则，
同一记录办理事项核对
-/
def check_53d701852949_4 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "立法法规定的基本原则"⟩
theorem rule_53d701852949_4 (e : Evidence) :
    review check_53d701852949_4 e = .matched ↔ backed check_53d701852949_4 e :=
  matched_iff check_53d701852949_4 e
example : tests check_53d701852949_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第十九条（节选）　城市轨道交通沿线应当设立安全保护区。
同一记录办理事项核对
-/
def check_b709531ec42e_19 : Rule :=
  ⟨"城市轨道交通沿线应当", false, .actCreate, "安全保护区"⟩
theorem rule_b709531ec42e_19 (e : Evidence) :
    review check_b709531ec42e_19 e = .matched ↔ backed check_b709531ec42e_19 e :=
  matched_iff check_b709531ec42e_19 e
example : tests check_b709531ec42e_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其相关部门、金融机构、地方金融组织、金融行业协会和金融学会等应当开展小微企业普惠金融服务宣传教育，
同一记录办理事项核对
-/
def check_bc11b548a2a2_37 : Rule :=
  ⟨"市、县（市、区）人民政府及其相关部门、金融机构、地方金融组织、金融行业协会和金融学会等应当", false, .actCarryOut, "小微企业普惠金融服务宣传教育"⟩
theorem rule_bc11b548a2a2_37 (e : Evidence) :
    review check_bc11b548a2a2_37 e = .matched ↔ backed check_bc11b548a2a2_37 e :=
  matched_iff check_bc11b548a2a2_37 e
example : tests check_bc11b548a2a2_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文节选
第十一条（节选）　乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心应当设置统一的标志、标识。
同一记录办理事项核对
-/
def check_173307afd12c_11 : Rule :=
  ⟨"乡镇（街道）居家养老服务中心、村（社区）居家养老服务照料中心应当", false, .actSetUp, "统一的标志、标识"⟩
theorem rule_173307afd12c_11 (e : Evidence) :
    review check_173307afd12c_11 e = .matched ↔ backed check_173307afd12c_11 e :=
  matched_iff check_173307afd12c_11 e
example : tests check_173307afd12c_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
