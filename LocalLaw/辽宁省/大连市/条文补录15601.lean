import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《大连区域性金融中心建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc6255f11
原文节选
第三十条（节选）　鼓励发展金融外包和后援服务，支持发展金融软件开发、数据处理、产品研发、客户服务、咨询和灾害备份、票据处理、电子支付等服务机构。
地方行动与政策成效分开记录
-/
def check_69e62f032dd4_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展金融外包和后援服务，支持发展金融软件开发、数据处理、产品研发、客户服务、咨询和灾害备份、票据处理、电子支付等服务机构"⟩
theorem rule_69e62f032dd4_30 (e : Evidence) (f : String → Fact) :
    ((review check_69e62f032dd4_30 e).1 = .recorded ↔
      check_69e62f032dd4_30.verbs ≠ [] ∧ e.scope check_69e62f032dd4_30.context = .yes ∧
      e.sameSubject check_69e62f032dd4_30.subject = .yes ∧
      ∀ v ∈ check_69e62f032dd4_30.verbs, e.measure v check_69e62f032dd4_30.subject = .yes) ∧
    review check_69e62f032dd4_30 {e with outcome := f} = ((review check_69e62f032dd4_30 e).1, f check_69e62f032dd4_30.subject) :=
  ⟨recorded_iff check_69e62f032dd4_30 e, outcome_independent check_69e62f032dd4_30 e f⟩
example : tests check_69e62f032dd4_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三条（节选）　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_212099df0f53_3 : Rule :=
  ⟨"市人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，对人民负责，受人民监督"⟩
theorem rule_212099df0f53_3 (e : Evidence) (f : String → Fact) :
    ((review check_212099df0f53_3 e).1 = .recorded ↔
      check_212099df0f53_3.verbs ≠ [] ∧ e.scope check_212099df0f53_3.context = .yes ∧
      e.sameSubject check_212099df0f53_3.subject = .yes ∧
      ∀ v ∈ check_212099df0f53_3.verbs, e.measure v check_212099df0f53_3.subject = .yes) ∧
    review check_212099df0f53_3 {e with outcome := f} = ((review check_212099df0f53_3 e).1, f check_212099df0f53_3.subject) :=
  ⟨recorded_iff check_212099df0f53_3 e, outcome_independent check_212099df0f53_3 e f⟩
example : tests check_212099df0f53_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十九条（节选）　鼓励高危险性体育项目经营者依法投保责任保险，鼓励消费者依法投保意外伤害保险。
地方行动与政策成效分开记录
-/
def check_94c101192deb_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "高危险性体育项目经营者依法投保责任保险，鼓励消费者依法投保意外伤害保险"⟩
theorem rule_94c101192deb_19 (e : Evidence) (f : String → Fact) :
    ((review check_94c101192deb_19 e).1 = .recorded ↔
      check_94c101192deb_19.verbs ≠ [] ∧ e.scope check_94c101192deb_19.context = .yes ∧
      e.sameSubject check_94c101192deb_19.subject = .yes ∧
      ∀ v ∈ check_94c101192deb_19.verbs, e.measure v check_94c101192deb_19.subject = .yes) ∧
    review check_94c101192deb_19 {e with outcome := f} = ((review check_94c101192deb_19 e).1, f check_94c101192deb_19.subject) :=
  ⟨recorded_iff check_94c101192deb_19 e, outcome_independent check_94c101192deb_19 e f⟩
example : tests check_94c101192deb_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第十三条（节选）　本市鼓励航运企业开辟远洋干线和“一带一路”沿线国家和地区航线，建设国际中转、环渤海内支线及内贸南北航线服务体系。
地方行动与政策成效分开记录
-/
def check_701ef0267459_13 : Rule :=
  ⟨"本市", ["鼓励"], "航运企业开辟远洋干线和“一带一路”沿线国家和地区航线，建设国际中转、环渤海内支线及内贸南北航线服务体系"⟩
theorem rule_701ef0267459_13 (e : Evidence) (f : String → Fact) :
    ((review check_701ef0267459_13 e).1 = .recorded ↔
      check_701ef0267459_13.verbs ≠ [] ∧ e.scope check_701ef0267459_13.context = .yes ∧
      e.sameSubject check_701ef0267459_13.subject = .yes ∧
      ∀ v ∈ check_701ef0267459_13.verbs, e.measure v check_701ef0267459_13.subject = .yes) ∧
    review check_701ef0267459_13 {e with outcome := f} = ((review check_701ef0267459_13 e).1, f check_701ef0267459_13.subject) :=
  ⟨recorded_iff check_701ef0267459_13 e, outcome_independent check_701ef0267459_13 e f⟩
example : tests check_701ef0267459_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第十八条（节选）　弘扬尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，培养和传承优良家风家训。
地方行动与政策成效分开记录
-/
def check_32261f92ae51_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["弘扬"], "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里团结的家庭美德，培养和传承优良家风家训"⟩
theorem rule_32261f92ae51_18 (e : Evidence) (f : String → Fact) :
    ((review check_32261f92ae51_18 e).1 = .recorded ↔
      check_32261f92ae51_18.verbs ≠ [] ∧ e.scope check_32261f92ae51_18.context = .yes ∧
      e.sameSubject check_32261f92ae51_18.subject = .yes ∧
      ∀ v ∈ check_32261f92ae51_18.verbs, e.measure v check_32261f92ae51_18.subject = .yes) ∧
    review check_32261f92ae51_18 {e with outcome := f} = ((review check_32261f92ae51_18 e).1, f check_32261f92ae51_18.subject) :=
  ⟨recorded_iff check_32261f92ae51_18 e, outcome_independent check_32261f92ae51_18 e f⟩
example : tests check_32261f92ae51_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第二十三条（节选）　建立由公安、司法行政、民政、教育、卫生、人力资源和社会保障等部门和残疾人联合会组成的残疾人服务工作联系制度，协调解决残疾人在法律等方面遇到的困难。
地方行动与政策成效分开记录
-/
def check_074fdcd7c4ad_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "由公安、司法行政、民政、教育、卫生、人力资源和社会保障等部门和残疾人联合会组成的残疾人服务工作联系制度，协调解决残疾人在法律等方面遇到的困难"⟩
theorem rule_074fdcd7c4ad_23 (e : Evidence) (f : String → Fact) :
    ((review check_074fdcd7c4ad_23 e).1 = .recorded ↔
      check_074fdcd7c4ad_23.verbs ≠ [] ∧ e.scope check_074fdcd7c4ad_23.context = .yes ∧
      e.sameSubject check_074fdcd7c4ad_23.subject = .yes ∧
      ∀ v ∈ check_074fdcd7c4ad_23.verbs, e.measure v check_074fdcd7c4ad_23.subject = .yes) ∧
    review check_074fdcd7c4ad_23 {e with outcome := f} = ((review check_074fdcd7c4ad_23 e).1, f check_074fdcd7c4ad_23.subject) :=
  ⟨recorded_iff check_074fdcd7c4ad_23 e, outcome_independent check_074fdcd7c4ad_23 e f⟩
example : tests check_074fdcd7c4ad_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第二十二条（节选）　建立健全各项规章制度，完善内部管控机制。
地方行动与政策成效分开记录
-/
def check_146540e08c10_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "各项规章制度，完善内部管控机制"⟩
theorem rule_146540e08c10_22 (e : Evidence) (f : String → Fact) :
    ((review check_146540e08c10_22 e).1 = .recorded ↔
      check_146540e08c10_22.verbs ≠ [] ∧ e.scope check_146540e08c10_22.context = .yes ∧
      e.sameSubject check_146540e08c10_22.subject = .yes ∧
      ∀ v ∈ check_146540e08c10_22.verbs, e.measure v check_146540e08c10_22.subject = .yes) ∧
    review check_146540e08c10_22 {e with outcome := f} = ((review check_146540e08c10_22 e).1, f check_146540e08c10_22.subject) :=
  ⟨recorded_iff check_146540e08c10_22 e, outcome_independent check_146540e08c10_22 e f⟩
example : tests check_146540e08c10_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
