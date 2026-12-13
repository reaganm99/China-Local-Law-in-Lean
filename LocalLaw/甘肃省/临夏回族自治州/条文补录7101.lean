import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，改善人居环境，促进社会和谐，根据《中华人民共和国民法典》、国务院《物业管理条例》等有关法律法规规定，结合自治州实际，制定本条例。
并列立法目的与制定依据
-/
def check_964f80f2700f_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["改善人居环境", "促进社会和谐"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》等有关法律法规规定"), (some "结合自治州实际")⟩
theorem rule_964f80f2700f_1 (e : Evidence) :
    review check_964f80f2700f_1 e = .allSupported ↔ aligned check_964f80f2700f_1 e :=
  allSupported_iff check_964f80f2700f_1 e
example : tests check_964f80f2700f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
