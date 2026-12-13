import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第三十条（节选）　红海湾经济开发区管委会、华侨管理区管委会在各自的职责范围内依据本条例规定做好乡村振兴示范带相关工作。
按明文援引核对办理
-/
def check_39234059e347_30 : Rule :=
  ⟨"红海湾经济开发区管委会、华侨管理区管委会在各自的职责范围内", "依据", "本条例规定", "做好乡村振兴示范带相关工作", .direct⟩
theorem rule_39234059e347_30 (e : Evidence) :
    review check_39234059e347_30 e = success check_39234059e347_30.mode ↔
    e.scope check_39234059e347_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_39234059e347_30.authority = .yes ∧ e.version check_39234059e347_30.authority = .yes ∧
    route check_39234059e347_30 e = .yes ∧ e.performed check_39234059e347_30.act = .yes ∧
    e.conformity check_39234059e347_30.authority check_39234059e347_30.act = .yes :=
  success_iff check_39234059e347_30 e
example : tests check_39234059e347_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十四条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当参照本条例第二十四条的规定提交文件和资料。
按参照援引核对办理
-/
def check_689b32c685c6_34 : Rule :=
  ⟨"向市人民代表大会常务委员会提出地方性法规案，应当", "参照", "本条例第二十四条的规定", "提交文件和资料", .analogous⟩
theorem rule_689b32c685c6_34 (e : Evidence) :
    review check_689b32c685c6_34 e = success check_689b32c685c6_34.mode ↔
    e.scope check_689b32c685c6_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_689b32c685c6_34.authority = .yes ∧ e.version check_689b32c685c6_34.authority = .yes ∧
    route check_689b32c685c6_34 e = .yes ∧ e.performed check_689b32c685c6_34.act = .yes ∧
    e.conformity check_689b32c685c6_34.authority check_689b32c685c6_34.act = .yes :=
  success_iff check_689b32c685c6_34 e
example : tests check_689b32c685c6_34 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第二十七条（节选）　公共场所的经营管理单位，参照前款规定进行清扫保洁，防治扬尘。
按参照援引核对办理
-/
def check_6f3808e8ec6e_27 : Rule :=
  ⟨"公共场所的经营管理单位，", "参照", "前款规定", "进行清扫保洁，防治扬尘", .analogous⟩
theorem rule_6f3808e8ec6e_27 (e : Evidence) :
    review check_6f3808e8ec6e_27 e = success check_6f3808e8ec6e_27.mode ↔
    e.scope check_6f3808e8ec6e_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6f3808e8ec6e_27.authority = .yes ∧ e.version check_6f3808e8ec6e_27.authority = .yes ∧
    route check_6f3808e8ec6e_27 e = .yes ∧ e.performed check_6f3808e8ec6e_27.act = .yes ∧
    e.conformity check_6f3808e8ec6e_27.authority check_6f3808e8ec6e_27.act = .yes :=
  success_iff check_6f3808e8ec6e_27 e
example : tests check_6f3808e8ec6e_27 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
