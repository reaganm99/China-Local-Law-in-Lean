import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十九条（节选）　起草地方性法规草案，应当就地方性法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调查研究和论证评估，广泛征求市人民代表大会代表、相关部门、人民团体、基层单位、社会组织、行政相对人和有关专家的意见。
主语或事项与履行记录
-/
def check_ad4a4313dbf9_19 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当就地方性法规的调整范围、涉及的主要问题和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接、立法的成本效益、对不同群体的影响等问题进行调查研究和论证评估，广泛征求市人民代表大会代表、相关部门、人民团体、基层单位、社会组织、行政相对人和有关专家的意见"⟩
theorem rule_ad4a4313dbf9_19 (e : Evidence) :
    review check_ad4a4313dbf9_19 e = .supports ↔ e.scope check_ad4a4313dbf9_19.lead = .yes ∧
      e.subject check_ad4a4313dbf9_19.lead = .yes ∧ frameMatches check_ad4a4313dbf9_19 e = .yes ∧ e.excepted = .no ∧
      found check_ad4a4313dbf9_19 e true = true ∧ found check_ad4a4313dbf9_19 e false = false :=
  support_iff check_ad4a4313dbf9_19 e
set_option maxRecDepth 4096 in
example : tests check_ad4a4313dbf9_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十五条（节选）　乡（镇）人民政府和街道办事处设置的公共信息发布栏应当整洁完好。
主语或事项与履行记录
-/
def check_758078a36296_25 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处设置的公共信息发布栏", .subject, "应当整洁完好"⟩
theorem rule_758078a36296_25 (e : Evidence) :
    review check_758078a36296_25 e = .supports ↔ e.scope check_758078a36296_25.lead = .yes ∧
      e.subject check_758078a36296_25.lead = .yes ∧ frameMatches check_758078a36296_25 e = .yes ∧ e.excepted = .no ∧
      found check_758078a36296_25 e true = true ∧ found check_758078a36296_25 e false = false :=
  support_iff check_758078a36296_25 e
example : tests check_758078a36296_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
