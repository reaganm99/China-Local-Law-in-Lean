import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十六条（节选）　住房和城乡建设主管部门、业主大会、业主委员会可以委托第三方评估机构对物业项目交接和承接查验、物业服务标准、物业服务质量、物业服务费用测算、参与社区治理情况等事项进行评估。
主体许可行为
-/
def check_d5f2004d02a6_36 : Rule := ⟨.may, none, some "住房和城乡建设主管部门、业主大会、业主委员会", "委托第三方评估机构对物业项目交接和承接查验、物业服务标准、物业服务质量、物业服务费用测算、参与社区治理情况等事项进行评估"⟩
theorem rule_d5f2004d02a6_36 (x : Request) :
    basis check_d5f2004d02a6_36 x = .allowed ↔ established check_d5f2004d02a6_36 x :=
  basis_iff check_d5f2004d02a6_36 x
example : tests check_d5f2004d02a6_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第八条（节选）　任何单位和个人有权举报违法养犬行为。
主体权利行使
-/
def check_97f30cab418c_8 : Rule := ⟨.right, none, some "任何单位和个人", "举报违法养犬行为"⟩
theorem rule_97f30cab418c_8 (x : Request) :
    basis check_97f30cab418c_8 x = .entitled ↔ established check_97f30cab418c_8 x :=
  basis_iff check_97f30cab418c_8 x
example : tests check_97f30cab418c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十二条（节选）　高考、中考等重大社会活动期间，市、县、区人民政府可以对噪声控制采取临时性管理措施。
条件许可行为
-/
def check_9ddf1a8e5ec8_32 : Rule := ⟨.may, some "高考、中考等重大社会活动期间", some "市、县、区人民政府", "对噪声控制采取临时性管理措施"⟩
theorem rule_9ddf1a8e5ec8_32 (x : Request) :
    basis check_9ddf1a8e5ec8_32 x = .allowed ↔ established check_9ddf1a8e5ec8_32 x :=
  basis_iff check_9ddf1a8e5ec8_32 x
example : tests check_9ddf1a8e5ec8_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十八条（节选）　公民有权劝阻、举报不文明行为。
主体权利行使
-/
def check_13d2d2e04aa2_28 : Rule := ⟨.right, none, some "公民", "劝阻、举报不文明行为"⟩
theorem rule_13d2d2e04aa2_28 (x : Request) :
    basis check_13d2d2e04aa2_28 x = .entitled ↔ established check_13d2d2e04aa2_28 x :=
  basis_iff check_13d2d2e04aa2_28 x
example : tests check_13d2d2e04aa2_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
