import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第三条（节选）　对养犬实行限养严管的方针，坚持管理和服务相结合、行政机关执法和基层组织日常管理相结合、养犬人（包括养犬单位、个人）自律和社会公众监督相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_95c68c1d4b17_3 : Rule :=
  ⟨"对养犬", ["实行"], "限养严管的方针，坚持管理和服务相结合、行政机关执法和基层组织日常管理相结合、养犬人（包括养犬单位、个人）自律和社会公众监督相结合的原则"⟩
theorem rule_95c68c1d4b17_3 (e : Evidence) (f : String → Fact) :
    ((review check_95c68c1d4b17_3 e).1 = .recorded ↔
      check_95c68c1d4b17_3.verbs ≠ [] ∧ e.scope check_95c68c1d4b17_3.context = .yes ∧
      e.sameSubject check_95c68c1d4b17_3.subject = .yes ∧
      ∀ v ∈ check_95c68c1d4b17_3.verbs, e.measure v check_95c68c1d4b17_3.subject = .yes) ∧
    review check_95c68c1d4b17_3 {e with outcome := f} = ((review check_95c68c1d4b17_3 e).1, f check_95c68c1d4b17_3.subject) :=
  ⟨recorded_iff check_95c68c1d4b17_3 e, outcome_independent check_95c68c1d4b17_3 e f⟩
example : tests check_95c68c1d4b17_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第二十五条（节选）　地下综合管廊建设管理遵循政府主导、市场参与、规划先行、统筹建设、规范入廊、安全运行、有偿使用的原则。
制度和政策行动的记录与成效分核
-/
def check_935e61382b9c_25 : Rule :=
  ⟨"地下综合管廊建设管理", ["遵循"], "政府主导、市场参与、规划先行、统筹建设、规范入廊、安全运行、有偿使用的原则"⟩
theorem rule_935e61382b9c_25 (e : Evidence) (f : String → Fact) :
    ((review check_935e61382b9c_25 e).1 = .recorded ↔
      check_935e61382b9c_25.verbs ≠ [] ∧ e.scope check_935e61382b9c_25.context = .yes ∧
      e.sameSubject check_935e61382b9c_25.subject = .yes ∧
      ∀ v ∈ check_935e61382b9c_25.verbs, e.measure v check_935e61382b9c_25.subject = .yes) ∧
    review check_935e61382b9c_25 {e with outcome := f} = ((review check_935e61382b9c_25 e).1, f check_935e61382b9c_25.subject) :=
  ⟨recorded_iff check_935e61382b9c_25 e, outcome_independent check_935e61382b9c_25 e f⟩
example : tests check_935e61382b9c_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第二十七条（节选）　依托曹妃甸自由贸易（试验）片区，拓展港口贸易服务功能，发挥港口资源配置枢纽作用，推动基于港口的大宗商品交易平台、进出口贸易综合服务平台及海外仓建设。
制度和政策行动的记录与成效分核
-/
def check_931d96bd138a_27 : Rule :=
  ⟨"依托曹妃甸自由贸易（试验）片区，拓展港口贸易服务功能，发挥港口资源配置枢纽作用，", ["推动"], "基于港口的大宗商品交易平台、进出口贸易综合服务平台及海外仓建设"⟩
theorem rule_931d96bd138a_27 (e : Evidence) (f : String → Fact) :
    ((review check_931d96bd138a_27 e).1 = .recorded ↔
      check_931d96bd138a_27.verbs ≠ [] ∧ e.scope check_931d96bd138a_27.context = .yes ∧
      e.sameSubject check_931d96bd138a_27.subject = .yes ∧
      ∀ v ∈ check_931d96bd138a_27.verbs, e.measure v check_931d96bd138a_27.subject = .yes) ∧
    review check_931d96bd138a_27 {e with outcome := f} = ((review check_931d96bd138a_27 e).1, f check_931d96bd138a_27.subject) :=
  ⟨recorded_iff check_931d96bd138a_27 e, outcome_independent check_931d96bd138a_27 e f⟩
example : tests check_931d96bd138a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十三条（节选）　坚持陆域海域协同治理，加强海水养殖生态环境监管，推进重点海域生态系统保护修复，推进海洋环境风险排查整治和应急能力建设，持续改善海洋生态环境质量，维护海洋生态安全。
制度和政策行动的记录与成效分核
-/
def check_f9474c35c808_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["坚持"], "陆域海域协同治理，加强海水养殖生态环境监管，推进重点海域生态系统保护修复，推进海洋环境风险排查整治和应急能力建设，持续改善海洋生态环境质量，维护海洋生态安全"⟩
theorem rule_f9474c35c808_23 (e : Evidence) (f : String → Fact) :
    ((review check_f9474c35c808_23 e).1 = .recorded ↔
      check_f9474c35c808_23.verbs ≠ [] ∧ e.scope check_f9474c35c808_23.context = .yes ∧
      e.sameSubject check_f9474c35c808_23.subject = .yes ∧
      ∀ v ∈ check_f9474c35c808_23.verbs, e.measure v check_f9474c35c808_23.subject = .yes) ∧
    review check_f9474c35c808_23 {e with outcome := f} = ((review check_f9474c35c808_23 e).1, f check_f9474c35c808_23.subject) :=
  ⟨recorded_iff check_f9474c35c808_23 e, outcome_independent check_f9474c35c808_23 e f⟩
example : tests check_f9474c35c808_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十七条（节选）　防治污染和其他公害坚持全民共治、源头防控，加强水、气、声、渣、光等环境污染要素综合治理，实施大气、水、土壤、固废、海洋等污染系统防治，切实保障生态环境安全。
制度和政策行动的记录与成效分核
-/
def check_f9474c35c808_27 : Rule :=
  ⟨"防治污染和其他公害", ["坚持"], "全民共治、源头防控，加强水、气、声、渣、光等环境污染要素综合治理，实施大气、水、土壤、固废、海洋等污染系统防治，切实保障生态环境安全"⟩
theorem rule_f9474c35c808_27 (e : Evidence) (f : String → Fact) :
    ((review check_f9474c35c808_27 e).1 = .recorded ↔
      check_f9474c35c808_27.verbs ≠ [] ∧ e.scope check_f9474c35c808_27.context = .yes ∧
      e.sameSubject check_f9474c35c808_27.subject = .yes ∧
      ∀ v ∈ check_f9474c35c808_27.verbs, e.measure v check_f9474c35c808_27.subject = .yes) ∧
    review check_f9474c35c808_27 {e with outcome := f} = ((review check_f9474c35c808_27 e).1, f check_f9474c35c808_27.subject) :=
  ⟨recorded_iff check_f9474c35c808_27 e, outcome_independent check_f9474c35c808_27 e f⟩
example : tests check_f9474c35c808_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第六条（节选）　逐步建立区域信用合作机制，促进与周边区域的信用信息共享和信用评价结果互认，加强跨区域联合激励和惩戒。
制度和政策行动的记录与成效分核
-/
def check_a34b40b41280_6 : Rule :=
  ⟨"逐步", ["建立"], "区域信用合作机制，促进与周边区域的信用信息共享和信用评价结果互认，加强跨区域联合激励和惩戒"⟩
theorem rule_a34b40b41280_6 (e : Evidence) (f : String → Fact) :
    ((review check_a34b40b41280_6 e).1 = .recorded ↔
      check_a34b40b41280_6.verbs ≠ [] ∧ e.scope check_a34b40b41280_6.context = .yes ∧
      e.sameSubject check_a34b40b41280_6.subject = .yes ∧
      ∀ v ∈ check_a34b40b41280_6.verbs, e.measure v check_a34b40b41280_6.subject = .yes) ∧
    review check_a34b40b41280_6 {e with outcome := f} = ((review check_a34b40b41280_6 e).1, f check_a34b40b41280_6.subject) :=
  ⟨recorded_iff check_a34b40b41280_6 e, outcome_independent check_a34b40b41280_6 e f⟩
example : tests check_a34b40b41280_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
