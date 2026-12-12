import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第十五条（节选）　建设项目配套建设的供热设施应当与建筑主体工程同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_9ebeece0cf03_15 : Rule := ⟨"建设项目配套建设的供热设施", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_9ebeece0cf03_15 (e : Evidence) :
    review check_9ebeece0cf03_15 e = .met ↔ coordinated check_9ebeece0cf03_15 e :=
  coordinated_iff check_9ebeece0cf03_15 e
example : tests check_9ebeece0cf03_15 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第十九条（节选）　配套建设的节约用水设施,应当与主体工程同时设计、同时施工、同时投产使用。
配套多阶段核对
-/
def check_4d2331ec7b76_19 : Rule := ⟨"配套建设的节约用水设施,", "主体工程", .design, [.construct, .putInService]⟩
theorem rule_4d2331ec7b76_19 (e : Evidence) :
    review check_4d2331ec7b76_19 e = .met ↔ coordinated check_4d2331ec7b76_19 e :=
  coordinated_iff check_4d2331ec7b76_19 e
example : tests check_4d2331ec7b76_19 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十四条（节选）　配套建设的无障碍设施应当与建设项目同步规划、同步设计、同步施工、同步验收、同步交付使用，
配套多阶段核对
-/
def check_99d386e0fb91_44 : Rule := ⟨"配套建设的无障碍设施", "建设项目", .plan, [.design, .construct, .inspect, .deliverAndUse]⟩
theorem rule_99d386e0fb91_44 (e : Evidence) :
    review check_99d386e0fb91_44 e = .met ↔ coordinated check_99d386e0fb91_44 e :=
  coordinated_iff check_99d386e0fb91_44 e
example : tests check_99d386e0fb91_44 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十六条（节选）　使用中央空调系统的民用建筑，其中央空调系统应当与建筑主体工程同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_f571ba7bf12b_16 : Rule := ⟨"使用中央空调系统的民用建筑，其中央空调系统", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_f571ba7bf12b_16 (e : Evidence) :
    review check_f571ba7bf12b_16 e = .met ↔ coordinated check_f571ba7bf12b_16 e :=
  coordinated_iff check_f571ba7bf12b_16 e
example : tests check_f571ba7bf12b_16 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
