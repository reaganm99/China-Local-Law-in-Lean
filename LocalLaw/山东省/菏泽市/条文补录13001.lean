import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第三十三条（节选）　地下管线建设单位应当在地下管线工程竣工验收备案前，向城建档案管理机构移交工程档案资料，工程档案资料应当真实、准确、完整。
同句分段核对义务与义务
-/
def check_8097b877f607_33 : Rule :=
  ⟨⟨"地下管线建设单位", .duty, "在地下管线工程竣工验收备案前，向城建档案管理机构移交工程档案资料"⟩, ⟨"工程档案资料", .duty, "真实、准确、完整"⟩⟩
theorem rule_8097b877f607_33 (a b : Evidence) :
    review check_8097b877f607_33 a b =
      (interpret check_8097b877f607_33.first.mode .yes, interpret check_8097b877f607_33.second.mode .yes) ↔
      (a.applies check_8097b877f607_33.first = .yes ∧ a.occurrence check_8097b877f607_33.first = .yes) ∧
      (b.applies check_8097b877f607_33.second = .yes ∧ b.occurrence check_8097b877f607_33.second = .yes) :=
  review_iff check_8097b877f607_33 a b
example : tests check_8097b877f607_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
