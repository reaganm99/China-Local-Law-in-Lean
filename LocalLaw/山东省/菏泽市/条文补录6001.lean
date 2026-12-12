import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第五条（节选）　市、县区人民政府应当利用清洁能源和可再生能源发展供热事业，鼓励和扶持安全、高效、节能环保供热新技术、新工艺、新材料、新设备的研究开发和推广使用。
并列行动分别核对
-/
def check_bc7809cddabc_5 : Rule :=
  ⟨"市、县区人民政府应当", "利用清洁能源和可再生能源发展供热事业", "", "鼓励和扶持安全、高效、节能环保供热新技术、新工艺、新材料、新设备的研究开发和推广使用", .must⟩
theorem rule_bc7809cddabc_5 (e : Evidence) :
    review check_bc7809cddabc_5 e = .met ↔ complete check_bc7809cddabc_5 e :=
  met_iff check_bc7809cddabc_5 e
example : tests check_bc7809cddabc_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，不得同宪法、法律、行政法规和省的地方性法规相抵触；
同案履行及禁止核对
-/
def check_fa0e2ee84748_4 : Rule :=
  ⟨"制定地方性法规应当", "符合宪法的规定、原则和精神", "不得", "同宪法、法律、行政法规和省的地方性法规相抵触", .mustNot⟩
theorem rule_fa0e2ee84748_4 (e : Evidence) :
    review check_fa0e2ee84748_4 e = .met ↔ complete check_fa0e2ee84748_4 e :=
  met_iff check_fa0e2ee84748_4 e
example : tests check_fa0e2ee84748_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
