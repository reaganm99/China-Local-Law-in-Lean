import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第二十五条（节选）　未安装供热设施的既有住宅具备集中供热条件，且申请安装供热设施户数达到单元总户数百分之六十以上的，供热单位应当安装供热设施并供热，申请人应当按照规定承担相关供热设施配套建设费用。
同句分段核对义务与义务
-/
def check_9ebeece0cf03_25 : Rule :=
  ⟨⟨"未安装供热设施的既有住宅具备集中供热条件，且申请安装供热设施户数达到单元总户数百分之六十以上的，供热单位", .duty, "安装供热设施并供热"⟩, ⟨"申请人", .duty, "按照规定承担相关供热设施配套建设费用"⟩⟩
theorem rule_9ebeece0cf03_25 (a b : Evidence) :
    review check_9ebeece0cf03_25 a b =
      (interpret check_9ebeece0cf03_25.first.mode .yes, interpret check_9ebeece0cf03_25.second.mode .yes) ↔
      (a.applies check_9ebeece0cf03_25.first = .yes ∧ a.occurrence check_9ebeece0cf03_25.first = .yes) ∧
      (b.applies check_9ebeece0cf03_25.second = .yes ∧ b.occurrence check_9ebeece0cf03_25.second = .yes) :=
  review_iff check_9ebeece0cf03_25 a b
example : tests check_9ebeece0cf03_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十五条（节选）　在市或者区（市）人民政府作出房屋征收决定前，用于房屋征收的货币补偿资金、房屋补偿房源应当足额到位，补偿资金应当专户储存、专款专用。
同句分段核对义务与义务
-/
def check_a5073362bb07_15 : Rule :=
  ⟨⟨"在市或者区（市）人民政府作出房屋征收决定前，用于房屋征收的货币补偿资金、房屋补偿房源", .duty, "足额到位"⟩, ⟨"补偿资金", .duty, "专户储存、专款专用"⟩⟩
theorem rule_a5073362bb07_15 (a b : Evidence) :
    review check_a5073362bb07_15 a b =
      (interpret check_a5073362bb07_15.first.mode .yes, interpret check_a5073362bb07_15.second.mode .yes) ↔
      (a.applies check_a5073362bb07_15.first = .yes ∧ a.occurrence check_a5073362bb07_15.first = .yes) ∧
      (b.applies check_a5073362bb07_15.second = .yes ∧ b.occurrence check_a5073362bb07_15.second = .yes) :=
  review_iff check_a5073362bb07_15 a b
example : tests check_a5073362bb07_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三十四条（节选）　婚姻关系存续期间，男方对女方或者子女不履行扶养或者抚养义务，女方或者子女有权依法追索扶养费或者抚养费，人民法院应当依法予以支持。
同句分段核对权利与义务
-/
def check_aecad8dee743_34 : Rule :=
  ⟨⟨"婚姻关系存续期间，男方对女方或者子女不履行扶养或者抚养义务，女方或者子女", .right, "依法追索扶养费或者抚养费"⟩, ⟨"人民法院", .duty, "依法予以支持"⟩⟩
theorem rule_aecad8dee743_34 (a b : Evidence) :
    review check_aecad8dee743_34 a b =
      (interpret check_aecad8dee743_34.first.mode .yes, interpret check_aecad8dee743_34.second.mode .yes) ↔
      (a.applies check_aecad8dee743_34.first = .yes ∧ a.occurrence check_aecad8dee743_34.first = .yes) ∧
      (b.applies check_aecad8dee743_34.second = .yes ∧ b.occurrence check_aecad8dee743_34.second = .yes) :=
  review_iff check_aecad8dee743_34 a b
example : tests check_aecad8dee743_34 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
