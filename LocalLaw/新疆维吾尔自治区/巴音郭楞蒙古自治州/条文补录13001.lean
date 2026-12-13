import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第二十三条（节选）　博斯腾湖周边区域旅游景区应当配套建设环境保护基础设施，出水水质应当满足敏感流域排放要求。
同句分段核对义务与义务
-/
def check_a6f8fc744702_23 : Rule :=
  ⟨⟨"博斯腾湖周边区域旅游景区", .duty, "配套建设环境保护基础设施"⟩, ⟨"出水水质", .duty, "满足敏感流域排放要求"⟩⟩
theorem rule_a6f8fc744702_23 (a b : Evidence) :
    review check_a6f8fc744702_23 a b =
      (interpret check_a6f8fc744702_23.first.mode .yes, interpret check_a6f8fc744702_23.second.mode .yes) ↔
      (a.applies check_a6f8fc744702_23.first = .yes ∧ a.occurrence check_a6f8fc744702_23.first = .yes) ∧
      (b.applies check_a6f8fc744702_23.second = .yes ∧ b.occurrence check_a6f8fc744702_23.second = .yes) :=
  review_iff check_a6f8fc744702_23 a b
example : tests check_a6f8fc744702_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
