import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第二十条（节选）　利用待建土地设立临时停车场并提供有偿停车服务的，其管理参照本条例有关公共停车场的规定执行。
按参照援引核对办理
-/
def check_ba7e7447f6be_20 : Rule :=
  ⟨"利用待建土地设立临时停车场并提供有偿停车服务的，其管理", "参照", "本条例有关公共停车场的规定", "执行", .analogous⟩
theorem rule_ba7e7447f6be_20 (e : Evidence) :
    review check_ba7e7447f6be_20 e = success check_ba7e7447f6be_20.mode ↔
    e.scope check_ba7e7447f6be_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba7e7447f6be_20.authority = .yes ∧ e.version check_ba7e7447f6be_20.authority = .yes ∧
    route check_ba7e7447f6be_20 e = .yes ∧ e.performed check_ba7e7447f6be_20.act = .yes ∧
    e.conformity check_ba7e7447f6be_20.authority check_ba7e7447f6be_20.act = .yes :=
  success_iff check_ba7e7447f6be_20 e
example : tests check_ba7e7447f6be_20 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第三十一条（节选）　专用停车场向社会提供有偿停车服务的，其管理参照本条例有关公共停车场的规定执行。
按参照援引核对办理
-/
def check_ba7e7447f6be_31 : Rule :=
  ⟨"专用停车场向社会提供有偿停车服务的，其管理", "参照", "本条例有关公共停车场的规定", "执行", .analogous⟩
theorem rule_ba7e7447f6be_31 (e : Evidence) :
    review check_ba7e7447f6be_31 e = success check_ba7e7447f6be_31.mode ↔
    e.scope check_ba7e7447f6be_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba7e7447f6be_31.authority = .yes ∧ e.version check_ba7e7447f6be_31.authority = .yes ∧
    route check_ba7e7447f6be_31 e = .yes ∧ e.performed check_ba7e7447f6be_31.act = .yes ∧
    e.conformity check_ba7e7447f6be_31.authority check_ba7e7447f6be_31.act = .yes :=
  success_iff check_ba7e7447f6be_31 e
example : tests check_ba7e7447f6be_31 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十五条（节选）　非机动车停放收费，按照市人民政府制定的有关停车服务收费管理规定执行。
按明文援引核对办理
-/
def check_ba7e7447f6be_45 : Rule :=
  ⟨"非机动车停放收费，", "按照", "市人民政府制定的有关停车服务收费管理规定", "执行", .direct⟩
theorem rule_ba7e7447f6be_45 (e : Evidence) :
    review check_ba7e7447f6be_45 e = success check_ba7e7447f6be_45.mode ↔
    e.scope check_ba7e7447f6be_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba7e7447f6be_45.authority = .yes ∧ e.version check_ba7e7447f6be_45.authority = .yes ∧
    route check_ba7e7447f6be_45 e = .yes ∧ e.performed check_ba7e7447f6be_45.act = .yes ∧
    e.conformity check_ba7e7447f6be_45.authority check_ba7e7447f6be_45.act = .yes :=
  success_iff check_ba7e7447f6be_45 e
example : tests check_ba7e7447f6be_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
