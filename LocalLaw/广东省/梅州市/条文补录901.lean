import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第二十六条（节选）　社会力量参与农村生活垃圾公共服务设施建设、运营、管理的，可以依法享受税费减免等优惠政策。
条件许可行为
-/
def check_cf4c0f4f1741_26 : Rule := ⟨.may, some "社会力量参与农村生活垃圾公共服务设施建设、运营、管理的", none, "依法享受税费减免等优惠政策"⟩
theorem rule_cf4c0f4f1741_26 (x : Request) :
    basis check_cf4c0f4f1741_26 x = .allowed ↔ established check_cf4c0f4f1741_26 x :=
  basis_iff check_cf4c0f4f1741_26 x
example : tests check_cf4c0f4f1741_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第十条（节选）　任何单位和个人有权举报破坏客家围龙屋的行为。
主体权利行使
-/
def check_45641bf89798_10 : Rule := ⟨.right, none, some "任何单位和个人", "举报破坏客家围龙屋的行为"⟩
theorem rule_45641bf89798_10 (x : Request) :
    basis check_45641bf89798_10 x = .entitled ↔ established check_45641bf89798_10 x :=
  basis_iff check_45641bf89798_10 x
example : tests check_45641bf89798_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第十二条（节选）　任何单位和个人有权投诉、举报野外违规用火。
主体权利行使
-/
def check_5a80f99b64eb_12 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报野外违规用火"⟩
theorem rule_5a80f99b64eb_12 (x : Request) :
    basis check_5a80f99b64eb_12 x = .entitled ↔ established check_5a80f99b64eb_12 x :=
  basis_iff check_5a80f99b64eb_12 x
example : tests check_5a80f99b64eb_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十六条（节选）　交通运输、旅游、自然资源等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时，可以包含红色资源相关内容。
条件许可行为
-/
def check_dc5c40e35aa3_36 : Rule := ⟨.may, some "交通运输、旅游、自然资源等部门制作辖区地图、开发公众服务平台、建设公共交通站台、设置旅游交通标志和设施标牌时", none, "包含红色资源相关内容"⟩
theorem rule_dc5c40e35aa3_36 (x : Request) :
    basis check_dc5c40e35aa3_36 x = .allowed ↔ established check_dc5c40e35aa3_36 x :=
  basis_iff check_dc5c40e35aa3_36 x
example : tests check_dc5c40e35aa3_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
