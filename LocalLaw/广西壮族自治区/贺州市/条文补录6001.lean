import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十二条（节选）　非机动车应当在规定的非机动车停放点停放，不得随意停放、影响市容环境。
同案履行及禁止核对
-/
def check_ba7e7447f6be_42 : Rule :=
  ⟨"非机动车应当", "在规定的非机动车停放点停放", "不得", "随意停放、影响市容环境", .mustNot⟩
theorem rule_ba7e7447f6be_42 (e : Evidence) :
    review check_ba7e7447f6be_42 e = .met ↔ complete check_ba7e7447f6be_42 e :=
  met_iff check_ba7e7447f6be_42 e
example : tests check_ba7e7447f6be_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十条（节选）　农贸市场中的建筑物（构筑物）应当用于或者服务于农产品、农副产品交易，不得挪作他用。
同案履行及禁止核对
-/
def check_70c63090629f_10 : Rule :=
  ⟨"农贸市场中的建筑物（构筑物）应当", "用于或者服务于农产品、农副产品交易", "不得", "挪作他用", .mustNot⟩
theorem rule_70c63090629f_10 (e : Evidence) :
    review check_70c63090629f_10 e = .met ↔ complete check_70c63090629f_10 e :=
  met_iff check_70c63090629f_10 e
example : tests check_70c63090629f_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门、乡镇人民政府和街道办事处应当开展秸秆露天禁烧宣传教育，普及秸秆综合利用知识。
并列行动分别核对
-/
def check_40c11a770837_8 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门、乡镇人民政府和街道办事处应当", "开展秸秆露天禁烧宣传教育", "", "普及秸秆综合利用知识", .must⟩
theorem rule_40c11a770837_8 (e : Evidence) :
    review check_40c11a770837_8 e = .met ↔ complete check_40c11a770837_8 e :=
  met_iff check_40c11a770837_8 e
example : tests check_40c11a770837_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三条（节选）　制定本市地方性法规应当维护社会主义法制的统一、尊严、权威，不得与宪法、法律、行政法规和自治区的地方性法规相抵触；
同案履行及禁止核对
-/
def check_89df44f09412_3 : Rule :=
  ⟨"制定本市地方性法规应当", "维护社会主义法制的统一、尊严、权威", "不得", "与宪法、法律、行政法规和自治区的地方性法规相抵触", .mustNot⟩
theorem rule_89df44f09412_3 (e : Evidence) :
    review check_89df44f09412_3 e = .met ↔ complete check_89df44f09412_3 e :=
  met_iff check_89df44f09412_3 e
example : tests check_89df44f09412_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
