import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第八条（节选）　本市规划建设以张店区为核心的主城区，打造两条环绕主城区的绿地和串联山、水、城的三条生态风光带，发展南山、北水、东齐、西商四个片区，形成山水交汇、城园相融的一心、两环、三带、四片区全域公园城市空间格局。
地方行动与政策成效分开记录
-/
def check_4e77e667146b_8 : Rule :=
  ⟨"本市", ["规划建设"], "以张店区为核心的主城区，打造两条环绕主城区的绿地和串联山、水、城的三条生态风光带，发展南山、北水、东齐、西商四个片区，形成山水交汇、城园相融的一心、两环、三带、四片区全域公园城市空间格局"⟩
theorem rule_4e77e667146b_8 (e : Evidence) (f : String → Fact) :
    ((review check_4e77e667146b_8 e).1 = .recorded ↔
      check_4e77e667146b_8.verbs ≠ [] ∧ e.scope check_4e77e667146b_8.context = .yes ∧
      e.sameSubject check_4e77e667146b_8.subject = .yes ∧
      ∀ v ∈ check_4e77e667146b_8.verbs, e.measure v check_4e77e667146b_8.subject = .yes) ∧
    review check_4e77e667146b_8 {e with outcome := f} = ((review check_4e77e667146b_8 e).1, f check_4e77e667146b_8.subject) :=
  ⟨recorded_iff check_4e77e667146b_8 e, outcome_independent check_4e77e667146b_8 e f⟩
example : tests check_4e77e667146b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第五条（节选）　鼓励、支持社会力量参与消防宣传教育、消防队伍建设、消防志愿服务、消防公益捐赠等公益活动。
同一事项的两项地方行动记录
-/
def check_7e20130375a1_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量参与消防宣传教育、消防队伍建设、消防志愿服务、消防公益捐赠等公益活动"⟩
theorem rule_7e20130375a1_5 (e : Evidence) (f : String → Fact) :
    ((review check_7e20130375a1_5 e).1 = .recorded ↔
      check_7e20130375a1_5.verbs ≠ [] ∧ e.scope check_7e20130375a1_5.context = .yes ∧
      e.sameSubject check_7e20130375a1_5.subject = .yes ∧
      ∀ v ∈ check_7e20130375a1_5.verbs, e.measure v check_7e20130375a1_5.subject = .yes) ∧
    review check_7e20130375a1_5 {e with outcome := f} = ((review check_7e20130375a1_5 e).1, f check_7e20130375a1_5.subject) :=
  ⟨recorded_iff check_7e20130375a1_5 e, outcome_independent check_7e20130375a1_5 e f⟩
example : tests check_7e20130375a1_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第三条（节选）　建立健全社区党组织领导下的居民委员会、业主委员会、业主、物业服务人等共同参与的治理架构。
地方行动与政策成效分开记录
-/
def check_a19fcb1ab656_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区党组织领导下的居民委员会、业主委员会、业主、物业服务人等共同参与的治理架构"⟩
theorem rule_a19fcb1ab656_3 (e : Evidence) (f : String → Fact) :
    ((review check_a19fcb1ab656_3 e).1 = .recorded ↔
      check_a19fcb1ab656_3.verbs ≠ [] ∧ e.scope check_a19fcb1ab656_3.context = .yes ∧
      e.sameSubject check_a19fcb1ab656_3.subject = .yes ∧
      ∀ v ∈ check_a19fcb1ab656_3.verbs, e.measure v check_a19fcb1ab656_3.subject = .yes) ∧
    review check_a19fcb1ab656_3 {e with outcome := f} = ((review check_a19fcb1ab656_3 e).1, f check_a19fcb1ab656_3.subject) :=
  ⟨recorded_iff check_a19fcb1ab656_3 e, outcome_independent check_a19fcb1ab656_3 e f⟩
example : tests check_a19fcb1ab656_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第十三条（节选）　鼓励现制现售饮用水经营者运用二维码等信息化手段公示上述信息。
地方行动与政策成效分开记录
-/
def check_7b057df54041_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "现制现售饮用水经营者运用二维码等信息化手段公示上述信息"⟩
theorem rule_7b057df54041_13 (e : Evidence) (f : String → Fact) :
    ((review check_7b057df54041_13 e).1 = .recorded ↔
      check_7b057df54041_13.verbs ≠ [] ∧ e.scope check_7b057df54041_13.context = .yes ∧
      e.sameSubject check_7b057df54041_13.subject = .yes ∧
      ∀ v ∈ check_7b057df54041_13.verbs, e.measure v check_7b057df54041_13.subject = .yes) ∧
    review check_7b057df54041_13 {e with outcome := f} = ((review check_7b057df54041_13 e).1, f check_7b057df54041_13.subject) :=
  ⟨recorded_iff check_7b057df54041_13 e, outcome_independent check_7b057df54041_13 e f⟩
example : tests check_7b057df54041_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第三十九条（节选）　鼓励村（社区）依托党群服务中心、警务站等场所，因地制宜建设社会治安综合治理中心（站），完善硬件设施配套，设置调解、心理疏导等功能室，健全网格排查、治安协管、群防群治等工作制度，建强村级矛盾纠纷排查化解工作阵地。
地方行动与政策成效分开记录
-/
def check_20d9fd2edc59_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "村（社区）依托党群服务中心、警务站等场所，因地制宜建设社会治安综合治理中心（站），完善硬件设施配套，设置调解、心理疏导等功能室，健全网格排查、治安协管、群防群治等工作制度，建强村级矛盾纠纷排查化解工作阵地"⟩
theorem rule_20d9fd2edc59_39 (e : Evidence) (f : String → Fact) :
    ((review check_20d9fd2edc59_39 e).1 = .recorded ↔
      check_20d9fd2edc59_39.verbs ≠ [] ∧ e.scope check_20d9fd2edc59_39.context = .yes ∧
      e.sameSubject check_20d9fd2edc59_39.subject = .yes ∧
      ∀ v ∈ check_20d9fd2edc59_39.verbs, e.measure v check_20d9fd2edc59_39.subject = .yes) ∧
    review check_20d9fd2edc59_39 {e with outcome := f} = ((review check_20d9fd2edc59_39 e).1, f check_20d9fd2edc59_39.subject) :=
  ⟨recorded_iff check_20d9fd2edc59_39 e, outcome_independent check_20d9fd2edc59_39 e f⟩
example : tests check_20d9fd2edc59_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第四十条（节选）　推行电力需求侧管理，利用经济、技术等政策措施，鼓励节约用电和电力消费削峰填谷，提高用电效率。
地方行动与政策成效分开记录
-/
def check_95c5e029e881_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "电力需求侧管理，利用经济、技术等政策措施，鼓励节约用电和电力消费削峰填谷，提高用电效率"⟩
theorem rule_95c5e029e881_40 (e : Evidence) (f : String → Fact) :
    ((review check_95c5e029e881_40 e).1 = .recorded ↔
      check_95c5e029e881_40.verbs ≠ [] ∧ e.scope check_95c5e029e881_40.context = .yes ∧
      e.sameSubject check_95c5e029e881_40.subject = .yes ∧
      ∀ v ∈ check_95c5e029e881_40.verbs, e.measure v check_95c5e029e881_40.subject = .yes) ∧
    review check_95c5e029e881_40 {e with outcome := f} = ((review check_95c5e029e881_40 e).1, f check_95c5e029e881_40.subject) :=
  ⟨recorded_iff check_95c5e029e881_40 e, outcome_independent check_95c5e029e881_40 e f⟩
example : tests check_95c5e029e881_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
