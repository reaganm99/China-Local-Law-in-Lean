import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第三十九条（节选）　本条例下列用语的含义是：（一）供热企业，是指取得特许经营许可证，利用政府提供的热源或者自行生产的热能从事供热经营的单位；（二）热用户，是指有偿使用供热企业提供的生产和生活用热以及相关服务的单位和个人；（三）供热设施，是指用于城市供热的各种设施设备，包括热源、供热管网、换热站、泵站、阀门室（井）、计量器具、室内供热管道、散热设备及附件等。
连续编号分项核对·列举事项的分项归属
-/
def check_787e04958ef7_39 : Rule :=
  ⟨"本条例下列用语的含义是：", .candidate, ["供热企业，是指取得特许经营许可证，利用政府提供的热源或者自行生产的热能从事供热经营的单位", "热用户，是指有偿使用供热企业提供的生产和生活用热以及相关服务的单位和个人", "供热设施，是指用于城市供热的各种设施设备，包括热源、供热管网、换热站、泵站、阀门室（井）、计量器具、室内供热管道、散热设备及附件等"]⟩
theorem rule_787e04958ef7_39 (e : Evidence) :
    confirmed check_787e04958ef7_39 e = true ↔ e.sameCase = true ∧ e.common check_787e04958ef7_39.head = .yes ∧
      (∃ s ∈ check_787e04958ef7_39.items, matched check_787e04958ef7_39 e s = true) ∧
      (requiresAll check_787e04958ef7_39.mode = true → ∀ s ∈ check_787e04958ef7_39.items, accounted check_787e04958ef7_39 e s = true) :=
  confirmed_iff check_787e04958ef7_39 e
set_option maxRecDepth 4096 in
example : tests check_787e04958ef7_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十六条（节选）　有下列情形之一的，提供收费服务的机动车停车场应当免收车辆停放服务费：（一）执行任务的军车、警车、消防车、救灾抢险车、医疗救护车，市政设施维护维修车和殡葬车；（二）残疾人专用车辆；（三）肢体残疾人使用无障碍停车泊位的；（四）国家和自治区、自治州规定应当免收车辆停放服务费的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_f50eb2e5cae2_16 : Rule :=
  ⟨"有下列情形之一的，提供收费服务的机动车停车场应当免收车辆停放服务费：", .reason, ["执行任务的军车、警车、消防车、救灾抢险车、医疗救护车，市政设施维护维修车和殡葬车", "残疾人专用车辆", "肢体残疾人使用无障碍停车泊位的", "国家和自治区、自治州规定应当免收车辆停放服务费的其他情形"]⟩
theorem rule_f50eb2e5cae2_16 (e : Evidence) :
    confirmed check_f50eb2e5cae2_16 e = true ↔ e.sameCase = true ∧ e.common check_f50eb2e5cae2_16.head = .yes ∧
      (∃ s ∈ check_f50eb2e5cae2_16.items, matched check_f50eb2e5cae2_16 e s = true) ∧
      (requiresAll check_f50eb2e5cae2_16.mode = true → ∀ s ∈ check_f50eb2e5cae2_16.items, accounted check_f50eb2e5cae2_16 e s = true) :=
  confirmed_iff check_f50eb2e5cae2_16 e
set_option maxRecDepth 4096 in
example : tests check_f50eb2e5cae2_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十四条（节选）　车用燃气经营者应当遵守下列规定：（一）在加气场所的醒目位置张贴安全须知；（二）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；（三）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气；（四）引导进入加气场所的储气瓶拖车或者槽车在划定区域内停放，站内拖车或者槽车储气瓶（罐）总容量不得超过核定的容量；（五）定期检验燃气泄漏报警系统；（六）法律、法规、规章规定的其他内容。
连续编号分项核对·逐项要求的履行记录
-/
def check_3751c6989b44_14 : Rule :=
  ⟨"车用燃气经营者应当遵守下列规定：", .duty, ["在加气场所的醒目位置张贴安全须知", "不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶", "不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气", "引导进入加气场所的储气瓶拖车或者槽车在划定区域内停放，站内拖车或者槽车储气瓶（罐）总容量不得超过核定的容量", "定期检验燃气泄漏报警系统", "法律、法规、规章规定的其他内容"]⟩
theorem rule_3751c6989b44_14 (e : Evidence) :
    confirmed check_3751c6989b44_14 e = true ↔ e.sameCase = true ∧ e.common check_3751c6989b44_14.head = .yes ∧
      (∃ s ∈ check_3751c6989b44_14.items, matched check_3751c6989b44_14 e s = true) ∧
      (requiresAll check_3751c6989b44_14.mode = true → ∀ s ∈ check_3751c6989b44_14.items, accounted check_3751c6989b44_14 e s = true) :=
  confirmed_iff check_3751c6989b44_14 e
set_option maxRecDepth 4096 in
example : tests check_3751c6989b44_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
