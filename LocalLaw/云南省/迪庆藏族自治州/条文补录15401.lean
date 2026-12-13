import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十七条（节选）　有下列情形之一，需要对古树名木进行移植的，应当向古树名木行政主管部门提出书面申请，提交相关材料：（一）原生长环境已不适宜古树名木继续生长，可能导致古树名木死亡的；（二）国家和省、自治州重点工程项目建设、大型基础设施建设，无法避让或者无法进行有效保护的；（三）有科学研究等特殊需要的；（四）古树名木的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除危害的。
连续编号分项核对·择一事由的触发
-/
def check_20a2868f4a04_17 : Rule :=
  ⟨"有下列情形之一，需要对古树名木进行移植的，应当向古树名木行政主管部门提出书面申请，提交相关材料：", .reason, ["原生长环境已不适宜古树名木继续生长，可能导致古树名木死亡的", "国家和省、自治州重点工程项目建设、大型基础设施建设，无法避让或者无法进行有效保护的", "有科学研究等特殊需要的", "古树名木的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除危害的"]⟩
theorem rule_20a2868f4a04_17 (e : Evidence) :
    confirmed check_20a2868f4a04_17 e = true ↔ e.sameCase = true ∧ e.common check_20a2868f4a04_17.head = .yes ∧
      (∃ s ∈ check_20a2868f4a04_17.items, matched check_20a2868f4a04_17 e s = true) ∧
      (requiresAll check_20a2868f4a04_17.mode = true → ∀ s ∈ check_20a2868f4a04_17.items, accounted check_20a2868f4a04_17 e s = true) :=
  confirmed_iff check_20a2868f4a04_17 e
set_option maxRecDepth 4096 in
example : tests check_20a2868f4a04_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十七条（节选）　代表性传承人应当履行下列义务：（一）开展传承活动，培养后继人才；（二）妥善保存相关的实物、资料；（三）配合自治州、县（市）文化主管部门和其他有关部门进行非物质文化遗产调查；（四）参与非物质文化遗产公益性宣传等活动。
连续编号分项核对·逐项要求的履行记录
-/
def check_5ec0b2def8e8_17 : Rule :=
  ⟨"代表性传承人应当履行下列义务：", .duty, ["开展传承活动，培养后继人才", "妥善保存相关的实物、资料", "配合自治州、县（市）文化主管部门和其他有关部门进行非物质文化遗产调查", "参与非物质文化遗产公益性宣传等活动"]⟩
theorem rule_5ec0b2def8e8_17 (e : Evidence) :
    confirmed check_5ec0b2def8e8_17 e = true ↔ e.sameCase = true ∧ e.common check_5ec0b2def8e8_17.head = .yes ∧
      (∃ s ∈ check_5ec0b2def8e8_17.items, matched check_5ec0b2def8e8_17 e s = true) ∧
      (requiresAll check_5ec0b2def8e8_17.mode = true → ∀ s ∈ check_5ec0b2def8e8_17.items, accounted check_5ec0b2def8e8_17 e s = true) :=
  confirmed_iff check_5ec0b2def8e8_17 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
