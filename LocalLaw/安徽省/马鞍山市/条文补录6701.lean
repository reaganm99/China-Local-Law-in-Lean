import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第二十七条（节选）　有关部门应当建立政务服务事项容缺受理工作机制，
同一记录办理事项核对
-/
def check_1135e221887c_27 : Rule :=
  ⟨"有关部门应当", false, .actBuild, "政务服务事项容缺受理工作机制"⟩
theorem rule_1135e221887c_27 (e : Evidence) :
    review check_1135e221887c_27 e = .matched ↔ backed check_1135e221887c_27 e :=
  matched_iff check_1135e221887c_27 e
example : tests check_1135e221887c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第三十条（节选）　市人民政府及有关部门办理建筑许可应当落实全流程、全覆盖改革要求，
同一记录办理事项核对
-/
def check_1135e221887c_30 : Rule :=
  ⟨"市人民政府及有关部门办理建筑许可应当", false, .actImplement, "全流程、全覆盖改革要求"⟩
theorem rule_1135e221887c_30 (e : Evidence) :
    review check_1135e221887c_30 e = .matched ↔ backed check_1135e221887c_30 e :=
  matched_iff check_1135e221887c_30 e
example : tests check_1135e221887c_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第十条（节选）　新安装的载人电梯，建设单位应当完成电梯轿厢内公共移动通信网络信号覆盖；
同一记录办理事项核对
-/
def check_65c545c4f346_10 : Rule :=
  ⟨"新安装的载人电梯，建设单位应当", false, .actComplete, "电梯轿厢内公共移动通信网络信号覆盖"⟩
theorem rule_65c545c4f346_10 (e : Evidence) :
    review check_65c545c4f346_10 e = .matched ↔ backed check_65c545c4f346_10 e :=
  matched_iff check_65c545c4f346_10 e
example : tests check_65c545c4f346_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十一条（节选）　利用非物质文化遗产资源，应当处理好保护、传承和利用的关系，
同一记录办理事项核对
-/
def check_db93bfc20414_21 : Rule :=
  ⟨"利用非物质文化遗产资源，应当", false, .actHandle, "好保护、传承和利用的关系"⟩
theorem rule_db93bfc20414_21 (e : Evidence) :
    review check_db93bfc20414_21 e = .matched ↔ backed check_db93bfc20414_21 e :=
  matched_iff check_db93bfc20414_21 e
example : tests check_db93bfc20414_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
