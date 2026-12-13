import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第三十三条（节选）　拆除新建类城中村改造项目应当按照城市标准规划建设管理，可以选聘物业服务人或者专业服务企业对安置范围内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护。
同句分段核对义务与可选行为
-/
def check_b0f3d1000090_33 : Rule :=
  ⟨⟨"拆除新建类城中村改造项目", .duty, "按照城市标准规划建设管理"⟩, ⟨"", .option, "选聘物业服务人或者专业服务企业对安置范围内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护"⟩⟩
theorem rule_b0f3d1000090_33 (a b : Evidence) :
    review check_b0f3d1000090_33 a b =
      (interpret check_b0f3d1000090_33.first.mode .yes, interpret check_b0f3d1000090_33.second.mode .yes) ↔
      (a.applies check_b0f3d1000090_33.first = .yes ∧ a.occurrence check_b0f3d1000090_33.first = .yes) ∧
      (b.applies check_b0f3d1000090_33.second = .yes ∧ b.occurrence check_b0f3d1000090_33.second = .yes) :=
  review_iff check_b0f3d1000090_33 a b
example : tests check_b0f3d1000090_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
