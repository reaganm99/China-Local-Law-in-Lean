import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十九条（节选）　供水、电力、燃气、通信等公共企事业单位自行设立政务服务场所提供公共服务,参照适用本条例。
文内指定范围与参照适用
-/
def check_8c04426c8c57_59 : Rule :=
  ⟨none, "供水、电力、燃气、通信等公共企事业单位自行设立政务服务场所提供公共服务,", .byReference, "本条例", false⟩
theorem rule_8c04426c8c57_59 (e : Evidence) :
    review check_8c04426c8c57_59 e = expected check_8c04426c8c57_59 ↔ applies check_8c04426c8c57_59 e :=
  conclusion_iff check_8c04426c8c57_59 e
example : tests check_8c04426c8c57_59 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第四十三条（节选）　法律、法规授权具有公共事务管理职能的组织实施的数据共享开放活动，适用本条例。
文内指定范围与直接适用
-/
def check_edf5d9e01731_43 : Rule :=
  ⟨none, "法律、法规授权具有公共事务管理职能的组织实施的数据共享开放活动", .direct, "本条例", false⟩
theorem rule_edf5d9e01731_43 (e : Evidence) :
    review check_edf5d9e01731_43 e = expected check_edf5d9e01731_43 ↔ applies check_edf5d9e01731_43 e :=
  conclusion_iff check_edf5d9e01731_43 e
example : tests check_edf5d9e01731_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
