import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第二十四条（节选）　市人民政府应当依法建立健全政府数据安全管理制度和共享开放保密审查机制，其他行政机关和共享开放平台运行、维护单位应当落实安全保护技术措施，保障数据安全。
并列分句核对义务与义务
-/
def check_d1a988b059d1_24 : Rule :=
  ⟨⟨"市人民政府", .duty, "依法建立健全政府数据安全管理制度和共享开放保密审查机制"⟩, ⟨"其他行政机关和共享开放平台运行、维护单位", .duty, "落实安全保护技术措施，保障数据安全"⟩⟩
theorem rule_d1a988b059d1_24 (a b : Evidence) :
    review check_d1a988b059d1_24 a b =
      (interpret check_d1a988b059d1_24.first.mode .yes, interpret check_d1a988b059d1_24.second.mode .yes) ↔
      (a.applies check_d1a988b059d1_24.first = .yes ∧ a.occurrence check_d1a988b059d1_24.first = .yes) ∧
      (b.applies check_d1a988b059d1_24.second = .yes ∧ b.occurrence check_d1a988b059d1_24.second = .yes) :=
  review_iff check_d1a988b059d1_24 a b
example : tests check_d1a988b059d1_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
