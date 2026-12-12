import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十六条（节选）　高等院校、研究开发机构可以聘请区内企业及其他组织的科技人员兼职从事教学和科研工作，
可选委托、授权及邀请
-/
def check_06886133f445_26 : Rule := ⟨"高等院校、研究开发机构", none, none, .entrust, "聘请", "区内企业及其他组织的科技人员兼职从事教学和科研工作"⟩
theorem rule_06886133f445_26 (e : Evidence) (c : Claim) :
    review check_06886133f445_26 e c = .supported ↔ supported check_06886133f445_26 e c :=
  supported_iff check_06886133f445_26 e c
example : tests check_06886133f445_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第二十三条（节选）　国有历史建筑可以依法通过公开招租等方式进行合理利用。
可选办理方式
-/
def check_37a0abc9ece6_23 : Rule := ⟨"国有历史建筑", none, some "依法", .method, "通过", "公开招租等方式进行合理利用"⟩
theorem rule_37a0abc9ece6_23 (e : Evidence) (c : Claim) :
    review check_37a0abc9ece6_23 e c = .supported ↔ supported check_37a0abc9ece6_23 e c :=
  supported_iff check_37a0abc9ece6_23 e c
example : tests check_37a0abc9ece6_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
