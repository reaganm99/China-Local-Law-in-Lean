import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十二条（节选）　建设单位不得擅自变更规划条件，
擅自行为禁止核对
-/
def check_06da40a84176_32 : Rule :=
  ⟨"建设单位不得擅自", "", none, true, "变更规划条件"⟩
theorem rule_06da40a84176_32 (e : Evidence) :
    review check_06da40a84176_32 e = .triggered ↔ triggered check_06da40a84176_32 e :=
  triggered_iff check_06da40a84176_32 e
example : tests check_06da40a84176_32 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第十九条（节选）　湿地范围内已有的交通、通信、能源管道、输电线路、水利等基础设施，按照相关法律法规的规定进行管理、运行和维护，不得擅自扩大规模与范围。
擅自行为禁止核对
-/
def check_5b2da4494e73_19 : Rule :=
  ⟨"湿地范围内已有的交通、通信、能源管道、输电线路、水利等基础设施，按照相关法律法规的规定进行管理、运行和维护，不得擅自", "", none, true, "扩大规模与范围"⟩
theorem rule_5b2da4494e73_19 (e : Evidence) :
    review check_5b2da4494e73_19 e = .triggered ↔ triggered check_5b2da4494e73_19 e :=
  triggered_iff check_5b2da4494e73_19 e
example : tests check_5b2da4494e73_19 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十二条（节选）　物业服务用房属于全体业主共有，任何单位和个人不得擅自变更用途，
擅自行为禁止核对
-/
def check_e5747f0801cf_12 : Rule :=
  ⟨"物业服务用房属于全体业主共有，任何单位和个人不得擅自", "", none, true, "变更用途"⟩
theorem rule_e5747f0801cf_12 (e : Evidence) :
    review check_e5747f0801cf_12 e = .triggered ↔ triggered check_e5747f0801cf_12 e :=
  triggered_iff check_e5747f0801cf_12 e
example : tests check_e5747f0801cf_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十一条（节选）　行政机构的编制确定后，不得擅自增加编制，
擅自行为禁止核对
-/
def check_889904a46535_21 : Rule :=
  ⟨"行政机构的编制确定后，不得擅自", "", none, true, "增加编制"⟩
theorem rule_889904a46535_21 (e : Evidence) :
    review check_889904a46535_21 e = .triggered ↔ triggered check_889904a46535_21 e :=
  triggered_iff check_889904a46535_21 e
example : tests check_889904a46535_21 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十六条（节选）　绩效目标批复后，不得擅自调整，
擅自行为禁止核对
-/
def check_90d2ae39de53_16 : Rule :=
  ⟨"绩效目标批复后，不得擅自", "", none, true, "调整"⟩
theorem rule_90d2ae39de53_16 (e : Evidence) :
    review check_90d2ae39de53_16 e = .triggered ↔ triggered check_90d2ae39de53_16 e :=
  triggered_iff check_90d2ae39de53_16 e
example : tests check_90d2ae39de53_16 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
