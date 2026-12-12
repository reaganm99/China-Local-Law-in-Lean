import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第十二条（节选）　在查处属于重点治理的不文明行为时，行政执法人员可以依法采用拍照、录像、调取视频监控、笔录等方式取证。
条件许可行为
-/
def check_1b32cbeff3d9_12 : Rule := ⟨.may, some "在查处属于重点治理的不文明行为时", some "行政执法人员", "依法采用拍照、录像、调取视频监控、笔录等方式取证"⟩
theorem rule_1b32cbeff3d9_12 (x : Request) :
    basis check_1b32cbeff3d9_12 x = .allowed ↔ established check_1b32cbeff3d9_12 x :=
  basis_iff check_1b32cbeff3d9_12 x
example : tests check_1b32cbeff3d9_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十五条（节选）　查证属实的，可以按照规定给予举报投诉人适当奖励。
条件许可行为
-/
def check_1b32cbeff3d9_25 : Rule := ⟨.may, some "查证属实的", none, "按照规定给予举报投诉人适当奖励"⟩
theorem rule_1b32cbeff3d9_25 (x : Request) :
    basis check_1b32cbeff3d9_25 x = .allowed ↔ established check_1b32cbeff3d9_25 x :=
  basis_iff check_1b32cbeff3d9_25 x
example : tests check_1b32cbeff3d9_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第十八条（节选）　任何单位和个人有权对餐厨垃圾产生、收运、处置活动中的违法行为进行投诉和举报。
主体权利行使
-/
def check_c34574dd3030_18 : Rule := ⟨.right, none, some "任何单位和个人", "对餐厨垃圾产生、收运、处置活动中的违法行为进行投诉和举报"⟩
theorem rule_c34574dd3030_18 (x : Request) :
    basis check_c34574dd3030_18 x = .entitled ↔ established check_c34574dd3030_18 x :=
  basis_iff check_c34574dd3030_18 x
example : tests check_c34574dd3030_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
