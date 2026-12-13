import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十六条（节选）　城市绿地按照下列规定确定养护责任人：（一）政府投资建设的城市绿地，养护责任人为城市园林绿化行政主管部门或者镇（乡）人民政府；（二）单位或者个人投资建设的城市绿地，养护责任人为投资建设的单位或者个人；（三）单位或者个人捐资、认建的城市绿地，养护责任人为城市园林绿化行政主管部门；（四）铁路、高压走廊、公路防护绿地，养护责任人为相应的管理机构或者经营者；（五）城市园林、苗圃、草圃、花圃等区域绿地，养护责任人为相应的管理机构或者经营者；（六）森林公园、湿地公园、风景游憩绿地等区域绿地，养护责任人为相应的管理机构或者经营者；（七）居住区内的附属绿地，物业服务合同有约定的，按照合同约定确定养护责任人；物业服务合同没有约定或者未实行物业管理的，业主或者业主委员会为养护责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_381d4f5ef043_16 : Rule :=
  ⟨"城市绿地按照下列规定确定养护责任人：", .candidate, ["政府投资建设的城市绿地，养护责任人为城市园林绿化行政主管部门或者镇（乡）人民政府", "单位或者个人投资建设的城市绿地，养护责任人为投资建设的单位或者个人", "单位或者个人捐资、认建的城市绿地，养护责任人为城市园林绿化行政主管部门", "铁路、高压走廊、公路防护绿地，养护责任人为相应的管理机构或者经营者", "城市园林、苗圃、草圃、花圃等区域绿地，养护责任人为相应的管理机构或者经营者", "森林公园、湿地公园、风景游憩绿地等区域绿地，养护责任人为相应的管理机构或者经营者", "居住区内的附属绿地，物业服务合同有约定的，按照合同约定确定养护责任人；物业服务合同没有约定或者未实行物业管理的，业主或者业主委员会为养护责任人"]⟩
theorem rule_381d4f5ef043_16 (e : Evidence) :
    confirmed check_381d4f5ef043_16 e = true ↔ e.sameCase = true ∧ e.common check_381d4f5ef043_16.head = .yes ∧
      (∃ s ∈ check_381d4f5ef043_16.items, matched check_381d4f5ef043_16 e s = true) ∧
      (requiresAll check_381d4f5ef043_16.mode = true → ∀ s ∈ check_381d4f5ef043_16.items, accounted check_381d4f5ef043_16 e s = true) :=
  confirmed_iff check_381d4f5ef043_16 e
set_option maxRecDepth 4096 in
example : tests check_381d4f5ef043_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第十八条（节选）　公民应当文明就医，自觉遵守下列文明行为：（一）尊重医学规律，遵守就医秩序和医疗场所有关规章制度，配合医护工作者工作，不得危害医护工作者人身安全，不得损害医护工作者合法权益；（二）不得在医疗机构焚烧祭祀用品、搭建灵堂、摆放花圈挽幛以及法律法规规定的其他扰乱医疗机构正常秩序的行为；（三）其他文明就医行为。
连续编号分项核对·逐项要求的履行记录
-/
def check_f2c5ccbe066d_18 : Rule :=
  ⟨"公民应当文明就医，自觉遵守下列文明行为：", .duty, ["尊重医学规律，遵守就医秩序和医疗场所有关规章制度，配合医护工作者工作，不得危害医护工作者人身安全，不得损害医护工作者合法权益", "不得在医疗机构焚烧祭祀用品、搭建灵堂、摆放花圈挽幛以及法律法规规定的其他扰乱医疗机构正常秩序的行为", "其他文明就医行为"]⟩
theorem rule_f2c5ccbe066d_18 (e : Evidence) :
    confirmed check_f2c5ccbe066d_18 e = true ↔ e.sameCase = true ∧ e.common check_f2c5ccbe066d_18.head = .yes ∧
      (∃ s ∈ check_f2c5ccbe066d_18.items, matched check_f2c5ccbe066d_18 e s = true) ∧
      (requiresAll check_f2c5ccbe066d_18.mode = true → ∀ s ∈ check_f2c5ccbe066d_18.items, accounted check_f2c5ccbe066d_18 e s = true) :=
  confirmed_iff check_f2c5ccbe066d_18 e
set_option maxRecDepth 4096 in
example : tests check_f2c5ccbe066d_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十五条（节选）　鼓励、倡导公民采取适当的方式实施下列见义勇为行为：（一）制止正在危害国家安全、公共安全或者扰乱社会秩序的违法犯罪行为；（二）制止正在侵害国家、集体财产或者他人人身、财产安全的违法犯罪行为；（三）抢险、救灾、救人，保护国家、集体的财产或者他人人身、财产安全；（四）其他见义勇为行为。
连续编号分项核对·列举事项的分项归属
-/
def check_f2c5ccbe066d_25 : Rule :=
  ⟨"鼓励、倡导公民采取适当的方式实施下列见义勇为行为：", .candidate, ["制止正在危害国家安全、公共安全或者扰乱社会秩序的违法犯罪行为", "制止正在侵害国家、集体财产或者他人人身、财产安全的违法犯罪行为", "抢险、救灾、救人，保护国家、集体的财产或者他人人身、财产安全", "其他见义勇为行为"]⟩
theorem rule_f2c5ccbe066d_25 (e : Evidence) :
    confirmed check_f2c5ccbe066d_25 e = true ↔ e.sameCase = true ∧ e.common check_f2c5ccbe066d_25.head = .yes ∧
      (∃ s ∈ check_f2c5ccbe066d_25.items, matched check_f2c5ccbe066d_25 e s = true) ∧
      (requiresAll check_f2c5ccbe066d_25.mode = true → ∀ s ∈ check_f2c5ccbe066d_25.items, accounted check_f2c5ccbe066d_25 e s = true) :=
  confirmed_iff check_f2c5ccbe066d_25 e
set_option maxRecDepth 4096 in
example : tests check_f2c5ccbe066d_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
