import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十三条（节选）　信息安全系统应当与信息化工程同时设计、同时施工、同时投入使用，
配套多阶段核对
-/
def check_5116096802ad_43 : Rule := ⟨"信息安全系统", "信息化工程", .design, [.construct, .use]⟩
theorem rule_5116096802ad_43 (e : Evidence) :
    review check_5116096802ad_43 e = .met ↔ coordinated check_5116096802ad_43 e :=
  coordinated_iff check_5116096802ad_43 e
example : tests check_5116096802ad_43 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第三十七条（节选）　生态修复与保护工程应当与建设项目主体工程同时设计、同时施工、同时使用。
配套多阶段核对
-/
def check_900383ee45fc_37 : Rule := ⟨"生态修复与保护工程", "建设项目主体工程", .design, [.construct, .use]⟩
theorem rule_900383ee45fc_37 (e : Evidence) :
    review check_900383ee45fc_37 e = .met ↔ coordinated check_900383ee45fc_37 e :=
  coordinated_iff check_900383ee45fc_37 e
example : tests check_900383ee45fc_37 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第二十三条（节选）　可再生能源利用设施应当与建筑主体工程同步设计、同步施工、同步验收。
配套多阶段核对
-/
def check_604cbc00275b_23 : Rule := ⟨"可再生能源利用设施", "建筑主体工程", .design, [.construct, .inspect]⟩
theorem rule_604cbc00275b_23 (e : Evidence) :
    review check_604cbc00275b_23 e = .met ↔ coordinated check_604cbc00275b_23 e :=
  coordinated_iff check_604cbc00275b_23 e
example : tests check_604cbc00275b_23 =
    [.met, .unmet, .unmet, .pending, .unmet, .pending, .unmet, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
