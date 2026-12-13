import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十四条（节选）　自然资源部门应当依据中心城区山体保护专项规划对山体周边的开发建设实行规划控制，开发建设应当与周围山体景观、自然风貌相协调。
同句分段核对义务与义务
-/
def check_3672ba66ac04_14 : Rule :=
  ⟨⟨"自然资源部门", .duty, "依据中心城区山体保护专项规划对山体周边的开发建设实行规划控制"⟩, ⟨"开发建设", .duty, "与周围山体景观、自然风貌相协调"⟩⟩
theorem rule_3672ba66ac04_14 (a b : Evidence) :
    review check_3672ba66ac04_14 a b =
      (interpret check_3672ba66ac04_14.first.mode .yes, interpret check_3672ba66ac04_14.second.mode .yes) ↔
      (a.applies check_3672ba66ac04_14.first = .yes ∧ a.occurrence check_3672ba66ac04_14.first = .yes) ∧
      (b.applies check_3672ba66ac04_14.second = .yes ∧ b.occurrence check_3672ba66ac04_14.second = .yes) :=
  review_iff check_3672ba66ac04_14 a b
example : tests check_3672ba66ac04_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第三十七条（节选）　设有蓄水池、游泳池和浴池的单位，应当错开用水高峰时间蓄水，锅炉应当配有24小时补给量的贮水设施。
同句分段核对义务与义务
-/
def check_2e50890532d3_37 : Rule :=
  ⟨⟨"设有蓄水池、游泳池和浴池的单位，", .duty, "错开用水高峰时间蓄水"⟩, ⟨"锅炉", .duty, "配有24小时补给量的贮水设施"⟩⟩
theorem rule_2e50890532d3_37 (a b : Evidence) :
    review check_2e50890532d3_37 a b =
      (interpret check_2e50890532d3_37.first.mode .yes, interpret check_2e50890532d3_37.second.mode .yes) ↔
      (a.applies check_2e50890532d3_37.first = .yes ∧ a.occurrence check_2e50890532d3_37.first = .yes) ∧
      (b.applies check_2e50890532d3_37.second = .yes ∧ b.occurrence check_2e50890532d3_37.second = .yes) :=
  review_iff check_2e50890532d3_37 a b
example : tests check_2e50890532d3_37 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十九条（节选）　未取得《规划设计条件通知单》的建设工程，设计单位不得予以设计；未取得《建设工程规划许可证》的建设工程，有关部门和单位不得为其施工、拨款、供水、供电。
同句分段核对禁止与禁止
-/
def check_2665932de1b0_39 : Rule :=
  ⟨⟨"未取得《规划设计条件通知单》的建设工程，设计单位", .ban, "予以设计"⟩, ⟨"未取得《建设工程规划许可证》的建设工程，有关部门和单位", .ban, "为其施工、拨款、供水、供电"⟩⟩
theorem rule_2665932de1b0_39 (a b : Evidence) :
    review check_2665932de1b0_39 a b =
      (interpret check_2665932de1b0_39.first.mode .yes, interpret check_2665932de1b0_39.second.mode .yes) ↔
      (a.applies check_2665932de1b0_39.first = .yes ∧ a.occurrence check_2665932de1b0_39.first = .yes) ∧
      (b.applies check_2665932de1b0_39.second = .yes ∧ b.occurrence check_2665932de1b0_39.second = .yes) :=
  review_iff check_2665932de1b0_39 a b
example : tests check_2665932de1b0_39 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
