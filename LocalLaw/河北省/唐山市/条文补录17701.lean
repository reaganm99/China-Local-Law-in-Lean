import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十九条（节选）　12345热线工作机构、承办单位和其他参与热线事项办理的单位及其工作人员，应当严格落实保密规定，对在履行职责中知悉的国家秘密、工作秘密、商业秘密、保密商务信息、个人隐私、个人信息等数据依法予以保密，不得泄露或者非法向他人提供。
相邻行为分别核对义务与禁止
-/
def check_1880feb9a82f_39 : Rule :=
  ⟨⟨"12345热线工作机构、承办单位和其他参与热线事项办理的单位及其工作人员，", .duty, "严格落实保密规定，对在履行职责中知悉的国家秘密、工作秘密、商业秘密、保密商务信息、个人隐私、个人信息等数据依法予以保密"⟩, ⟨"", .ban, "泄露或者非法向他人提供"⟩⟩
theorem rule_1880feb9a82f_39 (a b : Evidence) :
    review check_1880feb9a82f_39 a b =
      (interpret check_1880feb9a82f_39.first.mode .yes, interpret check_1880feb9a82f_39.second.mode .yes) ↔
      (a.applies check_1880feb9a82f_39.first = .yes ∧ a.occurrence check_1880feb9a82f_39.first = .yes) ∧
      (b.applies check_1880feb9a82f_39.second = .yes ∧ b.occurrence check_1880feb9a82f_39.second = .yes) :=
  review_iff check_1880feb9a82f_39 a b
example : tests check_1880feb9a82f_39 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
