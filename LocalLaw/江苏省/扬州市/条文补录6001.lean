import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十条（节选）　市古城办应当每三年对扬州古城保护名录组织一次全面评估，并依据评估情况进行调整。
同案两步履行核对
-/
def check_234192e19514_20 : Rule :=
  ⟨"市古城办应当", "每三年对扬州古城保护名录组织一次全面评估", "并", "依据评估情况进行调整", .must⟩
theorem rule_234192e19514_20 (e : Evidence) :
    review check_234192e19514_20 e = .met ↔ complete check_234192e19514_20 e :=
  met_iff check_234192e19514_20 e
example : tests check_234192e19514_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第二十一条（节选）　政府采购和招标投标应当依法保障各类市场主体平等权利，不得以不合理条件限制或者排斥潜在投标人、供应商。
同案履行及禁止核对
-/
def check_e58a39aaac9d_21 : Rule :=
  ⟨"政府采购和招标投标应当", "依法保障各类市场主体平等权利", "不得", "以不合理条件限制或者排斥潜在投标人、供应商", .mustNot⟩
theorem rule_e58a39aaac9d_21 (e : Evidence) :
    review check_e58a39aaac9d_21 e = .met ↔ complete check_e58a39aaac9d_21 e :=
  met_iff check_e58a39aaac9d_21 e
example : tests check_e58a39aaac9d_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二十七条（节选）　住宅区的物业服务企业或者其他管理人应当完善物业管理区域内停车管理制度，维护车辆停放秩序。
并列行动分别核对
-/
def check_0512061ac914_27 : Rule :=
  ⟨"住宅区的物业服务企业或者其他管理人应当", "完善物业管理区域内停车管理制度", "", "维护车辆停放秩序", .must⟩
theorem rule_0512061ac914_27 (e : Evidence) :
    review check_0512061ac914_27 e = .met ↔ complete check_0512061ac914_27 e :=
  met_iff check_0512061ac914_27 e
example : tests check_0512061ac914_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四十条（节选）　报刊、广播、电视、网络等媒体应当开展老年人优待政策的宣传，引导树立尊重、关心、帮助老年人的社会风尚。
并列行动分别核对
-/
def check_cf29c02bb1a5_40 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体应当", "开展老年人优待政策的宣传", "", "引导树立尊重、关心、帮助老年人的社会风尚", .must⟩
theorem rule_cf29c02bb1a5_40 (e : Evidence) :
    review check_cf29c02bb1a5_40 e = .met ↔ complete check_cf29c02bb1a5_40 e :=
  met_iff check_cf29c02bb1a5_40 e
example : tests check_cf29c02bb1a5_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
