import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十五条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_62d3c5eccecc_25 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_62d3c5eccecc_25 (e : Evidence) :
    review check_62d3c5eccecc_25 e = .met ↔ fulfilled check_62d3c5eccecc_25 e :=
  met_iff check_62d3c5eccecc_25 e
example : tests check_62d3c5eccecc_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第十条（节选）　广播电视、报刊、网络等媒体应当积极开展农村垃圾管理方面的公益宣传。
办理程度核对
-/
def check_78f27b9850b9_10 : Rule := ⟨"广播电视、报刊、网络等媒体", .quality, "积极", "开展农村垃圾管理方面的公益宣传"⟩
theorem rule_78f27b9850b9_10 (e : Evidence) :
    review check_78f27b9850b9_10 e = .met ↔ fulfilled check_78f27b9850b9_10 e :=
  met_iff check_78f27b9850b9_10 e
example : tests check_78f27b9850b9_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十一条（节选）　鸭绿江、凤凰山、大孤山等国家级、省级风景名胜区应当根据风景名胜区规划的要求进行开发利用，
行动与明示依据核对
-/
def check_afed4ad3c930_41 : Rule := ⟨"鸭绿江、凤凰山、大孤山等国家级、省级风景名胜区", .reference, "根据风景名胜区规划的要求", "进行开发利用"⟩
theorem rule_afed4ad3c930_41 (e : Evidence) :
    review check_afed4ad3c930_41 e = .met ↔ fulfilled check_afed4ad3c930_41 e :=
  met_iff check_afed4ad3c930_41 e
example : tests check_afed4ad3c930_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十五条（节选）　报纸、广播、电视、网络平台和手机客户端等传播媒介应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_2de90f02b8fc_35 : Rule := ⟨"报纸、广播、电视、网络平台和手机客户端等传播媒介", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_2de90f02b8fc_35 (e : Evidence) :
    review check_2de90f02b8fc_35 e = .met ↔ fulfilled check_2de90f02b8fc_35 e :=
  met_iff check_2de90f02b8fc_35 e
example : tests check_2de90f02b8fc_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十三条（节选）　市、县（市、区）农业农村主管部门应当依法受理并处理涉及草莓生产环节的质量安全投诉、举报，
行动合法性核对
-/
def check_b7136f5f1f43_33 : Rule := ⟨"市、县（市、区）农业农村主管部门", .lawful, "依法", "受理并处理涉及草莓生产环节的质量安全投诉、举报"⟩
theorem rule_b7136f5f1f43_33 (e : Evidence) :
    review check_b7136f5f1f43_33 e = .met ↔ fulfilled check_b7136f5f1f43_33 e :=
  met_iff check_b7136f5f1f43_33 e
example : tests check_b7136f5f1f43_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第九条（节选）　自然保护区应当严格控制外来物种引入。
办理程度核对
-/
def check_402e035083e1_9 : Rule := ⟨"自然保护区", .quality, "严格", "控制外来物种引入"⟩
theorem rule_402e035083e1_9 (e : Evidence) :
    review check_402e035083e1_9 e = .met ↔ fulfilled check_402e035083e1_9 e :=
  met_iff check_402e035083e1_9 e
example : tests check_402e035083e1_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十九条（节选）　自然保护区内的单位、个人和经批准进入自然保护区的人员，应当严格遵守自然保护区的有关规定,接受自然保护区管理机构的管理。
办理程度核对
-/
def check_402e035083e1_19 : Rule := ⟨"自然保护区内的单位、个人和经批准进入自然保护区的人员，", .quality, "严格", "遵守自然保护区的有关规定,接受自然保护区管理机构的管理"⟩
theorem rule_402e035083e1_19 (e : Evidence) :
    review check_402e035083e1_19 e = .met ↔ fulfilled check_402e035083e1_19 e :=
  met_iff check_402e035083e1_19 e
example : tests check_402e035083e1_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
