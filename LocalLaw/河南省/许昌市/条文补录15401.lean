import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第四十七条（节选）　第四十四条所称不能拆除的情形包括：（一）拆除未取得建设工程规划许可证的单体违法建筑，可能影响相邻建筑安全的；（二）已取得建设工程规划许可证但未按照许可规定建设，其建筑违法部分与合法部分混同，拆除后可能影响整体建筑安全的；（三）拆除将严重损害无过错利害关系人合法权益的；（四）拆除将影响公共配套设施功能或者对公共利益造成重大损害的；（五）不能拆除的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_751fefcb07a5_47 : Rule :=
  ⟨"第四十四条所称不能拆除的情形包括：", .candidate, ["拆除未取得建设工程规划许可证的单体违法建筑，可能影响相邻建筑安全的", "已取得建设工程规划许可证但未按照许可规定建设，其建筑违法部分与合法部分混同，拆除后可能影响整体建筑安全的", "拆除将严重损害无过错利害关系人合法权益的", "拆除将影响公共配套设施功能或者对公共利益造成重大损害的", "不能拆除的其他情形"]⟩
theorem rule_751fefcb07a5_47 (e : Evidence) :
    confirmed check_751fefcb07a5_47 e = true ↔ e.sameCase = true ∧ e.common check_751fefcb07a5_47.head = .yes ∧
      (∃ s ∈ check_751fefcb07a5_47.items, matched check_751fefcb07a5_47 e s = true) ∧
      (requiresAll check_751fefcb07a5_47.mode = true → ∀ s ∈ check_751fefcb07a5_47.items, accounted check_751fefcb07a5_47 e s = true) :=
  confirmed_iff check_751fefcb07a5_47 e
set_option maxRecDepth 4096 in
example : tests check_751fefcb07a5_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十一条（节选）　绿地建设责任按照下列规定确定：（一）城市道路绿地、公园绿地、游园绿地由城市绿化行政主管部门负责；（二）铁路、公路、河渠、湖泊等工程建设项目附属绿地由有关主管部门负责；（三）居住区绿地由建设单位负责，单位附属绿地由所在单位负责；（四）生产绿地由经营单位或者个人负责，防护绿地由有关单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_a4212af67cb9_11 : Rule :=
  ⟨"绿地建设责任按照下列规定确定：", .candidate, ["城市道路绿地、公园绿地、游园绿地由城市绿化行政主管部门负责", "铁路、公路、河渠、湖泊等工程建设项目附属绿地由有关主管部门负责", "居住区绿地由建设单位负责，单位附属绿地由所在单位负责", "生产绿地由经营单位或者个人负责，防护绿地由有关单位负责"]⟩
theorem rule_a4212af67cb9_11 (e : Evidence) :
    confirmed check_a4212af67cb9_11 e = true ↔ e.sameCase = true ∧ e.common check_a4212af67cb9_11.head = .yes ∧
      (∃ s ∈ check_a4212af67cb9_11.items, matched check_a4212af67cb9_11 e s = true) ∧
      (requiresAll check_a4212af67cb9_11.mode = true → ∀ s ∈ check_a4212af67cb9_11.items, accounted check_a4212af67cb9_11 e s = true) :=
  confirmed_iff check_a4212af67cb9_11 e
set_option maxRecDepth 4096 in
example : tests check_a4212af67cb9_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十六条（节选）　城市绿化的保护和管理按照下列规定确定责任人：（一）政府投资或者政府投资为主的城市绿地，由城市绿化行政主管部门或者其委托的养护管理单位负责；（二）铁路、公路、河渠、湖泊用地范围内的绿地，由有关部门或者其委托的养护管理单位负责；（三）单位所属绿地，由所在单位负责；（四）居住区内绿地，已实行物业管理的，由物业服务企业负责；未实行物业管理的，由所在地的街道办事处或者乡（镇）人民政府确定的责任主体负责；（五）生产绿地由经营单位或者个人负责，防护绿地由有关单位负责；（六）建设工程范围内保留的树木，建设期间由建设单位负责；（七）古树名木和古树后备资源，由城市绿化行政主管部门确定的责任主体负责。
连续编号分项核对·列举事项的分项归属
-/
def check_a4212af67cb9_16 : Rule :=
  ⟨"城市绿化的保护和管理按照下列规定确定责任人：", .candidate, ["政府投资或者政府投资为主的城市绿地，由城市绿化行政主管部门或者其委托的养护管理单位负责", "铁路、公路、河渠、湖泊用地范围内的绿地，由有关部门或者其委托的养护管理单位负责", "单位所属绿地，由所在单位负责", "居住区内绿地，已实行物业管理的，由物业服务企业负责；未实行物业管理的，由所在地的街道办事处或者乡（镇）人民政府确定的责任主体负责", "生产绿地由经营单位或者个人负责，防护绿地由有关单位负责", "建设工程范围内保留的树木，建设期间由建设单位负责", "古树名木和古树后备资源，由城市绿化行政主管部门确定的责任主体负责"]⟩
theorem rule_a4212af67cb9_16 (e : Evidence) :
    confirmed check_a4212af67cb9_16 e = true ↔ e.sameCase = true ∧ e.common check_a4212af67cb9_16.head = .yes ∧
      (∃ s ∈ check_a4212af67cb9_16.items, matched check_a4212af67cb9_16 e s = true) ∧
      (requiresAll check_a4212af67cb9_16.mode = true → ∀ s ∈ check_a4212af67cb9_16.items, accounted check_a4212af67cb9_16 e s = true) :=
  confirmed_iff check_a4212af67cb9_16 e
set_option maxRecDepth 4096 in
example : tests check_a4212af67cb9_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十六条（节选）　市、县（市）、区人民政府应当明确相关部门职责，建立健全线上线下一体的帮办代办服务体系，为申请人提供以下服务：（一）为重点投资建设项目、招商引资重大项目和科技创新类、国家鼓励类等投资建设项目，提供全程帮办代办服务；（二）为企业开办、工程建设等复杂事项提供咨询、指导、协调服务和全程帮办代办服务；（三）为老年人、残疾人、孕妇、军人等特殊群体提供陪同办、代理办、优先办等帮办代办服务；（四）其他确需提供的帮办代办服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_c8ebe208d210_26 : Rule :=
  ⟨"市、县（市）、区人民政府应当明确相关部门职责，建立健全线上线下一体的帮办代办服务体系，为申请人提供以下服务：", .duty, ["为重点投资建设项目、招商引资重大项目和科技创新类、国家鼓励类等投资建设项目，提供全程帮办代办服务", "为企业开办、工程建设等复杂事项提供咨询、指导、协调服务和全程帮办代办服务", "为老年人、残疾人、孕妇、军人等特殊群体提供陪同办、代理办、优先办等帮办代办服务", "其他确需提供的帮办代办服务"]⟩
theorem rule_c8ebe208d210_26 (e : Evidence) :
    confirmed check_c8ebe208d210_26 e = true ↔ e.sameCase = true ∧ e.common check_c8ebe208d210_26.head = .yes ∧
      (∃ s ∈ check_c8ebe208d210_26.items, matched check_c8ebe208d210_26 e s = true) ∧
      (requiresAll check_c8ebe208d210_26.mode = true → ∀ s ∈ check_c8ebe208d210_26.items, accounted check_c8ebe208d210_26 e s = true) :=
  confirmed_iff check_c8ebe208d210_26 e
set_option maxRecDepth 4096 in
example : tests check_c8ebe208d210_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十七条（节选）　政务服务管理部门、政务服务部门为申请人提供以下便利化服务：（一）合理提供错时、延时、预约服务；（二）为确实行动不便的群众提供上门服务；（三）依托市一体化在线政务服务平台和政务服务移动端，提供线上申请辅导、远程办理等便利化服务。
连续编号分项核对·列举事项的分项归属
-/
def check_c8ebe208d210_27 : Rule :=
  ⟨"政务服务管理部门、政务服务部门为申请人提供以下便利化服务：", .candidate, ["合理提供错时、延时、预约服务", "为确实行动不便的群众提供上门服务", "依托市一体化在线政务服务平台和政务服务移动端，提供线上申请辅导、远程办理等便利化服务"]⟩
theorem rule_c8ebe208d210_27 (e : Evidence) :
    confirmed check_c8ebe208d210_27 e = true ↔ e.sameCase = true ∧ e.common check_c8ebe208d210_27.head = .yes ∧
      (∃ s ∈ check_c8ebe208d210_27.items, matched check_c8ebe208d210_27 e s = true) ∧
      (requiresAll check_c8ebe208d210_27.mode = true → ∀ s ∈ check_c8ebe208d210_27.items, accounted check_c8ebe208d210_27 e s = true) :=
  confirmed_iff check_c8ebe208d210_27 e
set_option maxRecDepth 4096 in
example : tests check_c8ebe208d210_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第九条（节选）　公民应当爱护公共环境卫生，遵守下列规定：（一）不在城市市区公共场所、工作场所的室内区域和公共电梯间、公共交通工具内吸烟；非禁烟场所有未成年人、孕妇在场时不吸烟；（二）文明如厕，不占用残疾人士专用卫生设施；（三）开展野外徒步、宿营、垂钓和观看演出等活动，自行清理废弃物；（四）自觉减少生活垃圾产生，按照规定分类投放；（五）法律、法规规定的其他情形。
连续编号分项核对·逐项要求的履行记录
-/
def check_f5baf8e9b95c_9 : Rule :=
  ⟨"公民应当爱护公共环境卫生，遵守下列规定：", .duty, ["不在城市市区公共场所、工作场所的室内区域和公共电梯间、公共交通工具内吸烟；非禁烟场所有未成年人、孕妇在场时不吸烟", "文明如厕，不占用残疾人士专用卫生设施", "开展野外徒步、宿营、垂钓和观看演出等活动，自行清理废弃物", "自觉减少生活垃圾产生，按照规定分类投放", "法律、法规规定的其他情形"]⟩
theorem rule_f5baf8e9b95c_9 (e : Evidence) :
    confirmed check_f5baf8e9b95c_9 e = true ↔ e.sameCase = true ∧ e.common check_f5baf8e9b95c_9.head = .yes ∧
      (∃ s ∈ check_f5baf8e9b95c_9.items, matched check_f5baf8e9b95c_9 e s = true) ∧
      (requiresAll check_f5baf8e9b95c_9.mode = true → ∀ s ∈ check_f5baf8e9b95c_9.items, accounted check_f5baf8e9b95c_9 e s = true) :=
  confirmed_iff check_f5baf8e9b95c_9 e
set_option maxRecDepth 4096 in
example : tests check_f5baf8e9b95c_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十条（节选）　本条例第九条规定范围以外，符合下列条件的，经申请可以列入钧瓷文化资源保护名录：（一）能够反映钧瓷烧制技艺的窑址、作坊、矿址等；（二）具有钧瓷文化价值的实物、艺术品、文献、手稿、图书和影像资料等；（三）熟练掌握、运用和传承钧瓷烧制技艺的专业代表人员（以下简称“技艺代表人”）；（四）具有钧瓷文化价值的民间文学、艺术和民俗等；（五）其他需要保护的钧瓷文化资源。
连续编号分项核对·列举事项的分项归属
-/
def check_947351cf4aa2_10 : Rule :=
  ⟨"本条例第九条规定范围以外，符合下列条件的，经申请可以列入钧瓷文化资源保护名录：", .candidate, ["能够反映钧瓷烧制技艺的窑址、作坊、矿址等", "具有钧瓷文化价值的实物、艺术品、文献、手稿、图书和影像资料等", "熟练掌握、运用和传承钧瓷烧制技艺的专业代表人员（以下简称“技艺代表人”）", "具有钧瓷文化价值的民间文学、艺术和民俗等", "其他需要保护的钧瓷文化资源"]⟩
theorem rule_947351cf4aa2_10 (e : Evidence) :
    confirmed check_947351cf4aa2_10 e = true ↔ e.sameCase = true ∧ e.common check_947351cf4aa2_10.head = .yes ∧
      (∃ s ∈ check_947351cf4aa2_10.items, matched check_947351cf4aa2_10 e s = true) ∧
      (requiresAll check_947351cf4aa2_10.mode = true → ∀ s ∈ check_947351cf4aa2_10.items, accounted check_947351cf4aa2_10 e s = true) :=
  confirmed_iff check_947351cf4aa2_10 e
set_option maxRecDepth 4096 in
example : tests check_947351cf4aa2_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
