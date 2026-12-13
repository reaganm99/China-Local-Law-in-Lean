import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第二十三条（节选）　采暖补贴由市、县区人民政府民政、财政等部门按照有关规定在每年5月31日前发放到位。
按明文援引核对办理
-/
def check_bc7809cddabc_23 : Rule :=
  ⟨"采暖补贴由市、县区人民政府民政、财政等部门", "按照", "有关规定", "在每年5月31日前发放到位", .direct⟩
theorem rule_bc7809cddabc_23 (e : Evidence) :
    review check_bc7809cddabc_23 e = success check_bc7809cddabc_23.mode ↔
    e.scope check_bc7809cddabc_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc7809cddabc_23.authority = .yes ∧ e.version check_bc7809cddabc_23.authority = .yes ∧
    route check_bc7809cddabc_23 e = .yes ∧ e.performed check_bc7809cddabc_23.act = .yes ∧
    e.conformity check_bc7809cddabc_23.authority check_bc7809cddabc_23.act = .yes :=
  success_iff check_bc7809cddabc_23 e
example : tests check_bc7809cddabc_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第二十七条（节选）　新建供热设施的最低保修期为二个采暖期，供热设施的保修期限按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_bc7809cddabc_27 : Rule :=
  ⟨"新建供热设施的最低保修期为二个采暖期，供热设施的保修期限", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_bc7809cddabc_27 (e : Evidence) :
    review check_bc7809cddabc_27 e = success check_bc7809cddabc_27.mode ↔
    e.scope check_bc7809cddabc_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bc7809cddabc_27.authority = .yes ∧ e.version check_bc7809cddabc_27.authority = .yes ∧
    route check_bc7809cddabc_27 e = .yes ∧ e.performed check_bc7809cddabc_27.act = .yes ∧
    e.conformity check_bc7809cddabc_27.authority check_bc7809cddabc_27.act = .yes :=
  success_iff check_bc7809cddabc_27 e
example : tests check_bc7809cddabc_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十八条（节选）　乡村建设规划许可决定前的公示、乡村规划许可内容的变更、乡村工程建设项目的验线和竣工规划勘验参照本条例第三章第三节的有关规定办理。
按参照援引核对办理
-/
def check_9565b474d907_48 : Rule :=
  ⟨"乡村建设规划许可决定前的公示、乡村规划许可内容的变更、乡村工程建设项目的验线和竣工规划勘验", "参照", "本条例第三章第三节的有关规定", "办理", .analogous⟩
theorem rule_9565b474d907_48 (e : Evidence) :
    review check_9565b474d907_48 e = success check_9565b474d907_48.mode ↔
    e.scope check_9565b474d907_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9565b474d907_48.authority = .yes ∧ e.version check_9565b474d907_48.authority = .yes ∧
    route check_9565b474d907_48 e = .yes ∧ e.performed check_9565b474d907_48.act = .yes ∧
    e.conformity check_9565b474d907_48.authority check_9565b474d907_48.act = .yes :=
  success_iff check_9565b474d907_48 e
example : tests check_9565b474d907_48 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
