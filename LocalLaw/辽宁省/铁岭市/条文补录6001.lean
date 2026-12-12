import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第八条（节选）　市、县（市、区）人民政府及其住房和城乡建设行政主管部门，人民团体，乡（镇）人民政府、街道办事处和村（居）民委员会，报刊、广播、电视、网络等媒体，应当加强农村生活垃圾分类及资源化利用工作的宣传、教育，督促、引导单位、家庭和个人参与生活垃圾分类及资源化利用工作。
并列行动分别核对
-/
def check_50c6c4896d6c_8 : Rule :=
  ⟨"市、县（市、区）人民政府及其住房和城乡建设行政主管部门，人民团体，乡（镇）人民政府、街道办事处和村（居）民委员会，报刊、广播、电视、网络等媒体，应当", "加强农村生活垃圾分类及资源化利用工作的宣传、教育", "", "督促、引导单位、家庭和个人参与生活垃圾分类及资源化利用工作", .must⟩
theorem rule_50c6c4896d6c_8 (e : Evidence) :
    review check_50c6c4896d6c_8 e = .met ↔ complete check_50c6c4896d6c_8 e :=
  met_iff check_50c6c4896d6c_8 e
example : tests check_50c6c4896d6c_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第三十六条（节选）　从事城市生活垃圾经营性清扫、收集、运输、处置的企业应当符合法定条件，并依法取得城市市容和环境卫生行政主管部门的行政许可证。
同案两步履行核对
-/
def check_833ce8ac83b0_36 : Rule :=
  ⟨"从事城市生活垃圾经营性清扫、收集、运输、处置的企业应当", "符合法定条件", "并", "依法取得城市市容和环境卫生行政主管部门的行政许可证", .must⟩
theorem rule_833ce8ac83b0_36 (e : Evidence) :
    review check_833ce8ac83b0_36 e = .met ↔ complete check_833ce8ac83b0_36 e :=
  met_iff check_833ce8ac83b0_36 e
example : tests check_833ce8ac83b0_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第三十三条（节选）　首次业主大会会议应当表决通过管理规约、业主大会议事规则，并选举产生业主委员会。
同案两步履行核对
-/
def check_834934156f6d_33 : Rule :=
  ⟨"首次业主大会会议应当", "表决通过管理规约、业主大会议事规则", "并", "选举产生业主委员会", .must⟩
theorem rule_834934156f6d_33 (e : Evidence) :
    review check_834934156f6d_33 e = .met ↔ complete check_834934156f6d_33 e :=
  met_iff check_834934156f6d_33 e
example : tests check_834934156f6d_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
