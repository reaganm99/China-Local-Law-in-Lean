import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十一条（节选）　企业可以通过一体化政务服务平台申请注销。
主体许可行为
-/
def check_d65569935e14_21 : Rule := ⟨.may, none, some "企业", "通过一体化政务服务平台申请注销"⟩
theorem rule_d65569935e14_21 (x : Request) :
    basis check_d65569935e14_21 x = .allowed ↔ established check_d65569935e14_21 x :=
  basis_iff check_d65569935e14_21 x
example : tests check_d65569935e14_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十一条（节选）　符合国土空间规划的，可以依法在集体建设用地上建设公共停车场。
条件许可行为
-/
def check_222aa06450e5_11 : Rule := ⟨.may, some "符合国土空间规划的", none, "依法在集体建设用地上建设公共停车场"⟩
theorem rule_222aa06450e5_11 (x : Request) :
    basis check_222aa06450e5_11 x = .allowed ↔ established check_222aa06450e5_11 x :=
  basis_iff check_222aa06450e5_11 x
example : tests check_222aa06450e5_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十条（节选）　居住区现有停车泊位不能满足业主停车需要的，可以依法利用物业管理范围内业主共有的区域施划停车泊位。
条件许可行为
-/
def check_222aa06450e5_20 : Rule := ⟨.may, some "居住区现有停车泊位不能满足业主停车需要的", none, "依法利用物业管理范围内业主共有的区域施划停车泊位"⟩
theorem rule_222aa06450e5_20 (x : Request) :
    basis check_222aa06450e5_20 x = .allowed ↔ established check_222aa06450e5_20 x :=
  basis_iff check_222aa06450e5_20 x
example : tests check_222aa06450e5_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
