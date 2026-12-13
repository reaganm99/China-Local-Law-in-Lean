import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十七条（节选）　物业服务人应当在物业管理区域显著位置，定期向业主如实公布下列信息：（一）物业服务人和项目负责人的基本情况；（二）物业服务内容和质量要求、收费项目、标准和方式及支出信息；（三）电梯、消防等专项设施设备保养单位信息、维修保养记录以及安全运行情况；（四）供水二次加压调节水箱清洗记录及水箱水质检测报告；（五）水、电等公共能耗总量及费用分摊情况；（六）物业管理区域内停车费、广告费等公共收益的收支情况；（七）按照相关规定和合同应当公示的其他信息。
连续编号分项核对·列举事项的分项归属
-/
def check_594403bd1123_27 : Rule :=
  ⟨"物业服务人应当在物业管理区域显著位置，定期向业主如实公布下列信息：", .candidate, ["物业服务人和项目负责人的基本情况", "物业服务内容和质量要求、收费项目、标准和方式及支出信息", "电梯、消防等专项设施设备保养单位信息、维修保养记录以及安全运行情况", "供水二次加压调节水箱清洗记录及水箱水质检测报告", "水、电等公共能耗总量及费用分摊情况", "物业管理区域内停车费、广告费等公共收益的收支情况", "按照相关规定和合同应当公示的其他信息"]⟩
theorem rule_594403bd1123_27 (e : Evidence) :
    confirmed check_594403bd1123_27 e = true ↔ e.sameCase = true ∧ e.common check_594403bd1123_27.head = .yes ∧
      (∃ s ∈ check_594403bd1123_27.items, matched check_594403bd1123_27 e s = true) ∧
      (requiresAll check_594403bd1123_27.mode = true → ∀ s ∈ check_594403bd1123_27.items, accounted check_594403bd1123_27 e s = true) :=
  confirmed_iff check_594403bd1123_27 e
set_option maxRecDepth 4096 in
example : tests check_594403bd1123_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第二十四条（节选）　城镇供热设施的维修、养护责任按下列规定划分：（一）在保修期内的供热设施，由施工单位负责管理维护；已过保修期但未办理验收移交手续的供热设施，由建设单位负责管理维护；保修期满已与供热单位办理验收移交手续的供热设施，由供热单位负责管理维护；（二）居民热用户的供热设施，已安装热计量表的以热计量表为界，未安装热计量表的以锁闭阀为界，热计量表或者锁闭阀以内的供热设施，由房屋产权人负责管理维护；热计量表或者锁闭阀以外（含热计量表和锁闭阀）的供热设施，按照本条第一项规定，由施工单位、建设单位或者供热单位负责管理维护；（三）非居民热用户的供热设施管理维护责任，由供热用热双方在合同中约定。
连续编号分项核对·列举事项的分项归属
-/
def check_8b75c0677101_24 : Rule :=
  ⟨"城镇供热设施的维修、养护责任按下列规定划分：", .candidate, ["在保修期内的供热设施，由施工单位负责管理维护；已过保修期但未办理验收移交手续的供热设施，由建设单位负责管理维护；保修期满已与供热单位办理验收移交手续的供热设施，由供热单位负责管理维护", "居民热用户的供热设施，已安装热计量表的以热计量表为界，未安装热计量表的以锁闭阀为界，热计量表或者锁闭阀以内的供热设施，由房屋产权人负责管理维护；热计量表或者锁闭阀以外（含热计量表和锁闭阀）的供热设施，按照本条第一项规定，由施工单位、建设单位或者供热单位负责管理维护", "非居民热用户的供热设施管理维护责任，由供热用热双方在合同中约定"]⟩
theorem rule_8b75c0677101_24 (e : Evidence) :
    confirmed check_8b75c0677101_24 e = true ↔ e.sameCase = true ∧ e.common check_8b75c0677101_24.head = .yes ∧
      (∃ s ∈ check_8b75c0677101_24.items, matched check_8b75c0677101_24 e s = true) ∧
      (requiresAll check_8b75c0677101_24.mode = true → ∀ s ∈ check_8b75c0677101_24.items, accounted check_8b75c0677101_24 e s = true) :=
  confirmed_iff check_8b75c0677101_24 e
set_option maxRecDepth 4096 in
example : tests check_8b75c0677101_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
