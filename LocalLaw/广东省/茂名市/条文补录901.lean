import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第十二条（节选）　有关单位或者个人对古荔枝树鉴定结果有异议的，可以向古荔枝树主管部门提出。
条件许可行为
-/
def check_d84363101a41_12 : Rule := ⟨.may, some "有关单位或者个人对古荔枝树鉴定结果有异议的", none, "向古荔枝树主管部门提出"⟩
theorem rule_d84363101a41_12 (x : Request) :
    basis check_d84363101a41_12 x = .allowed ↔ established check_d84363101a41_12 x :=
  basis_iff check_d84363101a41_12 x
example : tests check_d84363101a41_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第三十四条（节选）　对获得绿色食品、有机产品认证或者被认定为中国驰名商标、地理标志、证明商标的，市、区（县级市）人民政府可以给予奖励或者在项目安排等方面优先予以支持。
条件许可行为
-/
def check_d84363101a41_34 : Rule := ⟨.may, some "对获得绿色食品、有机产品认证或者被认定为中国驰名商标、地理标志、证明商标的", some "市、区（县级市）人民政府", "给予奖励或者在项目安排等方面优先予以支持"⟩
theorem rule_d84363101a41_34 (x : Request) :
    basis check_d84363101a41_34 x = .allowed ↔ established check_d84363101a41_34 x :=
  basis_iff check_d84363101a41_34 x
example : tests check_d84363101a41_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第四十四条（节选）　区（县级市）人民政府及其部门可以根据实际情况对古荔枝树后备资源制定管理办法。
主体许可行为
-/
def check_d84363101a41_44 : Rule := ⟨.may, none, some "区（县级市）人民政府及其部门", "根据实际情况对古荔枝树后备资源制定管理办法"⟩
theorem rule_d84363101a41_44 (x : Request) :
    basis check_d84363101a41_44 x = .allowed ↔ established check_d84363101a41_44 x :=
  basis_iff check_d84363101a41_44 x
example : tests check_d84363101a41_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十三条（节选）　任何单位和个人有权向生态环境、城市管理和综合执法等有关部门举报畜禽养殖污染行为。
主体权利行使
-/
def check_4f70fd66c3ac_13 : Rule := ⟨.right, none, some "任何单位和个人", "向生态环境、城市管理和综合执法等有关部门举报畜禽养殖污染行为"⟩
theorem rule_4f70fd66c3ac_13 (x : Request) :
    basis check_4f70fd66c3ac_13 x = .entitled ↔ established check_4f70fd66c3ac_13 x :=
  basis_iff check_4f70fd66c3ac_13 x
example : tests check_4f70fd66c3ac_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
