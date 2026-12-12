import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第八条（节选）　郊区城镇单位除组织参加所在地义务植树劳动、搞好本单位的园林绿地建设外，有条件的也应当建立义务植树基地。
同一记录办理事项核对
-/
def check_dfee331216e8_8 : Rule :=
  ⟨"郊区城镇单位除组织参加所在地义务植树劳动、搞好本单位的园林绿地建设外，有条件的也应当", false, .actBuild, "义务植树基地"⟩
theorem rule_dfee331216e8_8 (e : Evidence) :
    review check_dfee331216e8_8 e = .matched ↔ backed check_dfee331216e8_8 e :=
  matched_iff check_dfee331216e8_8 e
example : tests check_dfee331216e8_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第九条（节选）　农村以乡（镇）、村、社为单位建立义务植树基地，或者组织村民到国有、集体林场（站）义务植树，也可以参加重点生态工程建设等与绿化有关的义务劳动。
同一记录可选事项核对
-/
def check_dfee331216e8_9 : Rule :=
  ⟨"农村以乡（镇）、村、社为单位建立义务植树基地，或者组织村民到国有、集体林场（站）义务植树，也可以", true, .actAttend, "重点生态工程建设等与绿化有关的义务劳动"⟩
theorem rule_dfee331216e8_9 (e : Evidence) :
    review check_dfee331216e8_9 e = .matched ↔ backed check_dfee331216e8_9 e :=
  matched_iff check_dfee331216e8_9 e
example : tests check_dfee331216e8_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五条（节选）　城市安全发展工作应当建立党委领导、政府主导、部门联动、单位负责、行业自律、公众参与、社会监督的共建共治共享的城市安全发展治理格局。
同一记录办理事项核对
-/
def check_8329ec8dcfcf_5 : Rule :=
  ⟨"城市安全发展工作应当", false, .actBuild, "党委领导、政府主导、部门联动、单位负责、行业自律、公众参与、社会监督的共建共治共享的城市安全发展治理格局"⟩
theorem rule_8329ec8dcfcf_5 (e : Evidence) :
    review check_8329ec8dcfcf_5 e = .matched ↔ backed check_8329ec8dcfcf_5 e :=
  matched_iff check_8329ec8dcfcf_5 e
example : tests check_8329ec8dcfcf_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十二条（节选）　高层公共建筑的业主、使用人、受委托的物业服务人或者消防技术服务机构等专业服务单位应当明确专人担任消防安全经理人，
同一记录办理事项核对
-/
def check_8329ec8dcfcf_42 : Rule :=
  ⟨"高层公共建筑的业主、使用人、受委托的物业服务人或者消防技术服务机构等专业服务单位应当", false, .actSpecify, "专人担任消防安全经理人"⟩
theorem rule_8329ec8dcfcf_42 (e : Evidence) :
    review check_8329ec8dcfcf_42 e = .matched ↔ backed check_8329ec8dcfcf_42 e :=
  matched_iff check_8329ec8dcfcf_42 e
example : tests check_8329ec8dcfcf_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第三十条（节选）　在本市行政区域内居住、工作、学习以及从事其他活动的个人，应当遵守法律法规、公民道德准则、行业规范、行为公约，
同一记录办理事项核对
-/
def check_24ab4220355f_30 : Rule :=
  ⟨"在本市行政区域内居住、工作、学习以及从事其他活动的个人，应当", false, .actObserve, "法律法规、公民道德准则、行业规范、行为公约"⟩
theorem rule_24ab4220355f_30 (e : Evidence) :
    review check_24ab4220355f_30 e = .matched ↔ backed check_24ab4220355f_30 e :=
  matched_iff check_24ab4220355f_30 e
example : tests check_24ab4220355f_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三十二条（节选）　瓶装燃气用户应当遵守安全规定，
同一记录办理事项核对
-/
def check_5e104a6dae02_32 : Rule :=
  ⟨"瓶装燃气用户应当", false, .actObserve, "安全规定"⟩
theorem rule_5e104a6dae02_32 (e : Evidence) :
    review check_5e104a6dae02_32 e = .matched ↔ backed check_5e104a6dae02_32 e :=
  matched_iff check_5e104a6dae02_32 e
example : tests check_5e104a6dae02_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第七条（节选）　自然资源、水务、住建等部门制定行业专项规划或者进行工程设计时，涉及航道的应当征求市交通运输主管部门的意见。
同一记录办理事项核对
-/
def check_4f5ac9f18c67_7 : Rule :=
  ⟨"自然资源、水务、住建等部门制定行业专项规划或者进行工程设计时，涉及航道的应当", false, .actSeek, "市交通运输主管部门的意见"⟩
theorem rule_4f5ac9f18c67_7 (e : Evidence) :
    review check_4f5ac9f18c67_7 e = .matched ↔ backed check_4f5ac9f18c67_7 e :=
  matched_iff check_4f5ac9f18c67_7 e
example : tests check_4f5ac9f18c67_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十条（节选）　大景区规划的编制应当落实黄河流域生态保护和高质量发展战略，
同一记录办理事项核对
-/
def check_02bf2fd9aeaf_10 : Rule :=
  ⟨"大景区规划的编制应当", false, .actImplement, "黄河流域生态保护和高质量发展战略"⟩
theorem rule_02bf2fd9aeaf_10 (e : Evidence) :
    review check_02bf2fd9aeaf_10 e = .matched ↔ backed check_02bf2fd9aeaf_10 e :=
  matched_iff check_02bf2fd9aeaf_10 e
example : tests check_02bf2fd9aeaf_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第七条（节选）　高新区应当执行发展高新技术产业的各项法律、法规和有关政策，
同一记录办理事项核对
-/
def check_946244cafcce_7 : Rule :=
  ⟨"高新区应当", false, .actExecute, "发展高新技术产业的各项法律、法规和有关政策"⟩
theorem rule_946244cafcce_7 (e : Evidence) :
    review check_946244cafcce_7 e = .matched ↔ backed check_946244cafcce_7 e :=
  matched_iff check_946244cafcce_7 e
example : tests check_946244cafcce_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
