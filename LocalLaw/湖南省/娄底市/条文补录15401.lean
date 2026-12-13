import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文节选
第十五条（节选）　下列机动车应当免收停车费：（一）在政府全额投资建设的或者占主导地位建设的公共停车场和道路临时停车泊位停车时间45分钟以内的车辆或者在价格主管部门明确的其他免费时段停放的车辆；（二）进入国家机关、社会团体及其他公益、公用企事业单位办理业务并能提供相关凭证的车辆，但进入医院、学校的免费时间由价格主管部门确定；（三）执行任务期间的军、警车辆和消防车、有标识的行政执法车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车；（四）在公共停车场或者道路临时停车泊位停放的由残疾人驾驶的残疾人专用车辆；（五）法律法规规定应当免收停车费的其他车辆。
连续编号分项核对·列举事项的分项归属
-/
def check_a03aa7bff4ff_15 : Rule :=
  ⟨"下列机动车应当免收停车费：", .candidate, ["在政府全额投资建设的或者占主导地位建设的公共停车场和道路临时停车泊位停车时间45分钟以内的车辆或者在价格主管部门明确的其他免费时段停放的车辆", "进入国家机关、社会团体及其他公益、公用企事业单位办理业务并能提供相关凭证的车辆，但进入医院、学校的免费时间由价格主管部门确定", "执行任务期间的军、警车辆和消防车、有标识的行政执法车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车", "在公共停车场或者道路临时停车泊位停放的由残疾人驾驶的残疾人专用车辆", "法律法规规定应当免收停车费的其他车辆"]⟩
theorem rule_a03aa7bff4ff_15 (e : Evidence) :
    confirmed check_a03aa7bff4ff_15 e = true ↔ e.sameCase = true ∧ e.common check_a03aa7bff4ff_15.head = .yes ∧
      (∃ s ∈ check_a03aa7bff4ff_15.items, matched check_a03aa7bff4ff_15 e s = true) ∧
      (requiresAll check_a03aa7bff4ff_15.mode = true → ∀ s ∈ check_a03aa7bff4ff_15.items, accounted check_a03aa7bff4ff_15 e s = true) :=
  confirmed_iff check_a03aa7bff4ff_15 e
set_option maxRecDepth 4096 in
example : tests check_a03aa7bff4ff_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十七条（节选）　本条例下列用语的含义：（一）本条例所称资江干流是指资江从冷水江市流入至新化县流出，流经金竹山镇、禾青镇、沙塘湾街道、冷水江街道、布溪街道、石冲口镇、桑梓镇、枫林街道、上渡街道、上梅街道、游家镇、曹家镇、油溪乡、白溪镇、琅瑭镇、荣华乡的主河段；（二）本条例所称资江支流，是指直接或者间接流入资江干流的河流，支流可以分为一级支流、二级支流等；（三）本条例所称资江主要支流是指流域面积超过一百平方公里的支流，包括球溪、麻溪、青峰河、大洋江、小洋溪、油溪、白溪、沙田溪、渠江。
连续编号分项核对·列举事项的分项归属
-/
def check_38abec50d712_47 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["本条例所称资江干流是指资江从冷水江市流入至新化县流出，流经金竹山镇、禾青镇、沙塘湾街道、冷水江街道、布溪街道、石冲口镇、桑梓镇、枫林街道、上渡街道、上梅街道、游家镇、曹家镇、油溪乡、白溪镇、琅瑭镇、荣华乡的主河段", "本条例所称资江支流，是指直接或者间接流入资江干流的河流，支流可以分为一级支流、二级支流等", "本条例所称资江主要支流是指流域面积超过一百平方公里的支流，包括球溪、麻溪、青峰河、大洋江、小洋溪、油溪、白溪、沙田溪、渠江"]⟩
theorem rule_38abec50d712_47 (e : Evidence) :
    confirmed check_38abec50d712_47 e = true ↔ e.sameCase = true ∧ e.common check_38abec50d712_47.head = .yes ∧
      (∃ s ∈ check_38abec50d712_47.items, matched check_38abec50d712_47 e s = true) ∧
      (requiresAll check_38abec50d712_47.mode = true → ∀ s ∈ check_38abec50d712_47.items, accounted check_38abec50d712_47 e s = true) :=
  confirmed_iff check_38abec50d712_47 e
set_option maxRecDepth 4096 in
example : tests check_38abec50d712_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
