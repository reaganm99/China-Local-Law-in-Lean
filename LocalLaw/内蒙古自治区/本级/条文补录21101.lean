import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第七条（节选）　人工影响天气作业单位在确保完成公益性人工影响天气工作任务的前提下，依法开展人工影响天气专项服务，所需费用由要求提供服务方负担。
地方治理明确措施的记录
-/
def check_7472505594c4_7 : Rule :=
  ⟨"人工影响天气作业单位在确保完成公益性人工影响天气工作任务的前提下，依法", ["开展"], "人工影响天气专项服务"⟩
theorem rule_7472505594c4_7 (e : Evidence) (f : String → Fact) :
    ((review check_7472505594c4_7 e).1 = .recorded ↔
      check_7472505594c4_7.verbs ≠ [] ∧ e.scope check_7472505594c4_7.context = .yes ∧
      e.sameSubject check_7472505594c4_7.subject = .yes ∧
      ∀ v ∈ check_7472505594c4_7.verbs, e.measure v check_7472505594c4_7.subject = .yes) ∧
    review check_7472505594c4_7 {e with outcome := f} = ((review check_7472505594c4_7 e).1, f check_7472505594c4_7.subject) :=
  ⟨recorded_iff check_7472505594c4_7 e, outcome_independent check_7472505594c4_7 e f⟩
example : tests check_7472505594c4_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第三条（节选）　代表议案工作，坚持以习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，以铸牢中华民族共同体意识为主线，充分发挥人民代表大会制度优势，践行全过程人民民主，健全吸纳民意、汇集民智工作机制，服务保障代表依法参加行使国家权力。
地方治理明确措施的记录
-/
def check_6e1a6b7767d7_3 : Rule :=
  ⟨"代表议案工作，坚持以习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，以铸牢中华民族共同体意识为主线，充分发挥人民代表大会制度优势，践行全过程人民民主，", ["健全"], "吸纳民意、汇集民智工作机制"⟩
theorem rule_6e1a6b7767d7_3 (e : Evidence) (f : String → Fact) :
    ((review check_6e1a6b7767d7_3 e).1 = .recorded ↔
      check_6e1a6b7767d7_3.verbs ≠ [] ∧ e.scope check_6e1a6b7767d7_3.context = .yes ∧
      e.sameSubject check_6e1a6b7767d7_3.subject = .yes ∧
      ∀ v ∈ check_6e1a6b7767d7_3.verbs, e.measure v check_6e1a6b7767d7_3.subject = .yes) ∧
    review check_6e1a6b7767d7_3 {e with outcome := f} = ((review check_6e1a6b7767d7_3 e).1, f check_6e1a6b7767d7_3.subject) :=
  ⟨recorded_iff check_6e1a6b7767d7_3 e, outcome_independent check_6e1a6b7767d7_3 e f⟩
example : tests check_6e1a6b7767d7_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第十五条（节选）　自治区人民代表大会常务委员会讨论决定重大事项，要重点加强对重大事项、重大决策草案的合法性审查，确保不与宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定相抵触。
地方治理明确措施的记录
-/
def check_6adf3da2e57b_15 : Rule :=
  ⟨"自治区人民代表大会常务委员会讨论决定重大事项，要重点", ["加强"], "对重大事项、重大决策草案的合法性审查"⟩
theorem rule_6adf3da2e57b_15 (e : Evidence) (f : String → Fact) :
    ((review check_6adf3da2e57b_15 e).1 = .recorded ↔
      check_6adf3da2e57b_15.verbs ≠ [] ∧ e.scope check_6adf3da2e57b_15.context = .yes ∧
      e.sameSubject check_6adf3da2e57b_15.subject = .yes ∧
      ∀ v ∈ check_6adf3da2e57b_15.verbs, e.measure v check_6adf3da2e57b_15.subject = .yes) ∧
    review check_6adf3da2e57b_15 {e with outcome := f} = ((review check_6adf3da2e57b_15 e).1, f check_6adf3da2e57b_15.subject) :=
  ⟨recorded_iff check_6adf3da2e57b_15 e, outcome_independent check_6adf3da2e57b_15 e f⟩
example : tests check_6adf3da2e57b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第四条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_b034799a37f9_4 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_b034799a37f9_4 (e : Evidence) (f : String → Fact) :
    ((review check_b034799a37f9_4 e).1 = .recorded ↔
      check_b034799a37f9_4.verbs ≠ [] ∧ e.scope check_b034799a37f9_4.context = .yes ∧
      e.sameSubject check_b034799a37f9_4.subject = .yes ∧
      ∀ v ∈ check_b034799a37f9_4.verbs, e.measure v check_b034799a37f9_4.subject = .yes) ∧
    review check_b034799a37f9_4 {e with outcome := f} = ((review check_b034799a37f9_4 e).1, f check_b034799a37f9_4.subject) :=
  ⟨recorded_iff check_b034799a37f9_4 e, outcome_independent check_b034799a37f9_4 e f⟩
example : tests check_b034799a37f9_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二十九条（节选）　自治区人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
地方治理明确措施的记录
-/
def check_f3c0ede61e6b_29 : Rule :=
  ⟨"自治区人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化"⟩
theorem rule_f3c0ede61e6b_29 (e : Evidence) (f : String → Fact) :
    ((review check_f3c0ede61e6b_29 e).1 = .recorded ↔
      check_f3c0ede61e6b_29.verbs ≠ [] ∧ e.scope check_f3c0ede61e6b_29.context = .yes ∧
      e.sameSubject check_f3c0ede61e6b_29.subject = .yes ∧
      ∀ v ∈ check_f3c0ede61e6b_29.verbs, e.measure v check_f3c0ede61e6b_29.subject = .yes) ∧
    review check_f3c0ede61e6b_29 {e with outcome := f} = ((review check_f3c0ede61e6b_29 e).1, f check_f3c0ede61e6b_29.subject) :=
  ⟨recorded_iff check_f3c0ede61e6b_29 e, outcome_independent check_f3c0ede61e6b_29 e f⟩
example : tests check_f3c0ede61e6b_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第十九条（节选）　全面加强国家通用语言文字教育，全面加强国家通用语言文字课程，全面推广国家通用语言文字，推行使用国家统编教材，确保少数民族学生基本掌握和使用国家通用语言文字，不断提高各族群众科学文化素质。
地方治理明确措施的记录
-/
def check_097263a8fa0a_19 : Rule :=
  ⟨"全面", ["加强"], "国家通用语言文字教育"⟩
theorem rule_097263a8fa0a_19 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_19 e).1 = .recorded ↔
      check_097263a8fa0a_19.verbs ≠ [] ∧ e.scope check_097263a8fa0a_19.context = .yes ∧
      e.sameSubject check_097263a8fa0a_19.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_19.verbs, e.measure v check_097263a8fa0a_19.subject = .yes) ∧
    review check_097263a8fa0a_19 {e with outcome := f} = ((review check_097263a8fa0a_19 e).1, f check_097263a8fa0a_19.subject) :=
  ⟨recorded_iff check_097263a8fa0a_19 e, outcome_independent check_097263a8fa0a_19 e f⟩
example : tests check_097263a8fa0a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十七条（节选）　围绕促进民族团结、改善民生推动经济社会发展，坚持走好以生态优先、绿色发展为导向的高质量发展新路子，加快建设现代化经济体系，服务融入新发展格局，推进治理体系和治理能力现代化，实现更高质量、更有效率、更加公平、更可持续、更为安全的发展。
方针原则的适用记录
-/
def check_097263a8fa0a_27 : Rule :=
  ⟨"围绕促进民族团结、改善民生推动经济社会发展，", ["坚持"], "走好以生态优先、绿色发展为导向的高质量发展新路子"⟩
theorem rule_097263a8fa0a_27 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_27 e).1 = .recorded ↔
      check_097263a8fa0a_27.verbs ≠ [] ∧ e.scope check_097263a8fa0a_27.context = .yes ∧
      e.sameSubject check_097263a8fa0a_27.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_27.verbs, e.measure v check_097263a8fa0a_27.subject = .yes) ∧
    review check_097263a8fa0a_27 {e with outcome := f} = ((review check_097263a8fa0a_27 e).1, f check_097263a8fa0a_27.subject) :=
  ⟨recorded_iff check_097263a8fa0a_27 e, outcome_independent check_097263a8fa0a_27 e f⟩
example : tests check_097263a8fa0a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第二十八条（节选）　深度融入共建“一带一路”，深入落实新时代西部大开发、东北振兴、黄河流域生态保护和高质量发展战略，加强与京津冀交流合作，发挥联通俄蒙的区位优势，优化资源要素配置和生产力空间布局，统筹推进自治区东、中、西部形成优势互补的差异化协调发展新格局。
地方治理明确措施的记录
-/
def check_097263a8fa0a_28 : Rule :=
  ⟨"深度融入共建“一带一路”，深入落实新时代西部大开发、东北振兴、黄河流域生态保护和高质量发展战略，加强与京津冀交流合作，发挥联通俄蒙的区位优势，", ["优化"], "资源要素配置和生产力空间布局"⟩
theorem rule_097263a8fa0a_28 (e : Evidence) (f : String → Fact) :
    ((review check_097263a8fa0a_28 e).1 = .recorded ↔
      check_097263a8fa0a_28.verbs ≠ [] ∧ e.scope check_097263a8fa0a_28.context = .yes ∧
      e.sameSubject check_097263a8fa0a_28.subject = .yes ∧
      ∀ v ∈ check_097263a8fa0a_28.verbs, e.measure v check_097263a8fa0a_28.subject = .yes) ∧
    review check_097263a8fa0a_28 {e with outcome := f} = ((review check_097263a8fa0a_28 e).1, f check_097263a8fa0a_28.subject) :=
  ⟨recorded_iff check_097263a8fa0a_28 e, outcome_independent check_097263a8fa0a_28 e f⟩
example : tests check_097263a8fa0a_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第十四条（节选）　全面加强国家通用语言文字教育，全面推广普及国家通用语言文字，坚定不移全面推行使用国家统编教材，确保边境地区各民族青少年掌握和使用好国家通用语言文字，科学保护各民族语言文字，尊重和保障各少数民族语言文字学习和使用，鼓励边境地区各民族互相学习语言文字，积极推进各民族学生同校共班。
地方治理明确措施的记录
-/
def check_03e33d7493e5_14 : Rule :=
  ⟨"全面", ["加强"], "国家通用语言文字教育"⟩
theorem rule_03e33d7493e5_14 (e : Evidence) (f : String → Fact) :
    ((review check_03e33d7493e5_14 e).1 = .recorded ↔
      check_03e33d7493e5_14.verbs ≠ [] ∧ e.scope check_03e33d7493e5_14.context = .yes ∧
      e.sameSubject check_03e33d7493e5_14.subject = .yes ∧
      ∀ v ∈ check_03e33d7493e5_14.verbs, e.measure v check_03e33d7493e5_14.subject = .yes) ∧
    review check_03e33d7493e5_14 {e with outcome := f} = ((review check_03e33d7493e5_14 e).1, f check_03e33d7493e5_14.subject) :=
  ⟨recorded_iff check_03e33d7493e5_14 e, outcome_independent check_03e33d7493e5_14 e f⟩
example : tests check_03e33d7493e5_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第十条（节选）　自治区围绕推进高质量发展，完整、准确、全面贯彻新发展理念，积极融入和服务新发展格局，坚持以生态优先、绿色发展为导向，加快建成国家重要能源和战略资源基地、国家重要农畜产品生产基地和国家向北开放重要桥头堡，夯实推进中国式现代化建设的经济基础。
方针原则的适用记录
-/
def check_930d1af38599_10 : Rule :=
  ⟨"自治区围绕推进高质量发展，完整、准确、全面", ["贯彻"], "新发展理念"⟩
theorem rule_930d1af38599_10 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_10 e).1 = .recorded ↔
      check_930d1af38599_10.verbs ≠ [] ∧ e.scope check_930d1af38599_10.context = .yes ∧
      e.sameSubject check_930d1af38599_10.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_10.verbs, e.measure v check_930d1af38599_10.subject = .yes) ∧
    review check_930d1af38599_10 {e with outcome := f} = ((review check_930d1af38599_10 e).1, f check_930d1af38599_10.subject) :=
  ⟨recorded_iff check_930d1af38599_10 e, outcome_independent check_930d1af38599_10 e f⟩
example : tests check_930d1af38599_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第十九条（节选）　自治区坚定不移走中国特色社会主义政治发展道路，坚持党的领导、人民当家作主、依法治国有机统一，坚持人民主体地位，充分体现人民意志、保障人民权益、激发人民创造活力。
方针原则的适用记录
-/
def check_930d1af38599_19 : Rule :=
  ⟨"自治区坚定不移走中国特色社会主义政治发展道路，坚持党的领导、人民当家作主、依法治国有机统一，", ["坚持"], "人民主体地位"⟩
theorem rule_930d1af38599_19 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_19 e).1 = .recorded ↔
      check_930d1af38599_19.verbs ≠ [] ∧ e.scope check_930d1af38599_19.context = .yes ∧
      e.sameSubject check_930d1af38599_19.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_19.verbs, e.measure v check_930d1af38599_19.subject = .yes) ∧
    review check_930d1af38599_19 {e with outcome := f} = ((review check_930d1af38599_19 e).1, f check_930d1af38599_19.subject) :=
  ⟨recorded_iff check_930d1af38599_19 e, outcome_independent check_930d1af38599_19 e f⟩
example : tests check_930d1af38599_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第三十条（节选）　自治区全面普及国家通用语言文字，全面推行使用国家统编教材，确保各民族青少年掌握和使用好国家通用语言文字，不断提高各族人民科学文化素质。
地方治理明确措施的记录
-/
def check_930d1af38599_30 : Rule :=
  ⟨"自治区全面", ["普及"], "国家通用语言文字"⟩
theorem rule_930d1af38599_30 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_30 e).1 = .recorded ↔
      check_930d1af38599_30.verbs ≠ [] ∧ e.scope check_930d1af38599_30.context = .yes ∧
      e.sameSubject check_930d1af38599_30.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_30.verbs, e.measure v check_930d1af38599_30.subject = .yes) ∧
    review check_930d1af38599_30 {e with outcome := f} = ((review check_930d1af38599_30 e).1, f check_930d1af38599_30.subject) :=
  ⟨recorded_iff check_930d1af38599_30 e, outcome_independent check_930d1af38599_30 e f⟩
example : tests check_930d1af38599_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第三十九条（节选）　自治区坚持和发展新时代“枫桥经验”、“浦江经验”，健全矛盾纠纷多元化解机制，推行信访代办制，畅通和规范群众诉求表达、利益协调、权益保障通道。
地方治理明确措施的记录
-/
def check_930d1af38599_39 : Rule :=
  ⟨"自治区坚持和发展新时代“枫桥经验”、“浦江经验”，", ["健全"], "矛盾纠纷多元化解机制"⟩
theorem rule_930d1af38599_39 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_39 e).1 = .recorded ↔
      check_930d1af38599_39.verbs ≠ [] ∧ e.scope check_930d1af38599_39.context = .yes ∧
      e.sameSubject check_930d1af38599_39.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_39.verbs, e.measure v check_930d1af38599_39.subject = .yes) ∧
    review check_930d1af38599_39 {e with outcome := f} = ((review check_930d1af38599_39 e).1, f check_930d1af38599_39.subject) :=
  ⟨recorded_iff check_930d1af38599_39 e, outcome_independent check_930d1af38599_39 e f⟩
example : tests check_930d1af38599_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十二条（节选）　自治区全面创建铸牢中华民族共同体意识示范区，有形有感有效铸牢中华民族共同体意识，引导各族人民树立正确的国家观、历史观、民族观、文化观、宗教观，增强国家意识、公民意识、法治意识，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的高度认同，树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，巩固和发展自治区民族团结大局。
鼓励和支持措施的记录
-/
def check_930d1af38599_52 : Rule :=
  ⟨"自治区全面创建铸牢中华民族共同体意识示范区，有形有感有效铸牢中华民族共同体意识，", ["引导"], "各族人民树立正确的国家观、历史观、民族观、文化观、宗教观"⟩
theorem rule_930d1af38599_52 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_52 e).1 = .recorded ↔
      check_930d1af38599_52.verbs ≠ [] ∧ e.scope check_930d1af38599_52.context = .yes ∧
      e.sameSubject check_930d1af38599_52.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_52.verbs, e.measure v check_930d1af38599_52.subject = .yes) ∧
    review check_930d1af38599_52 {e with outcome := f} = ((review check_930d1af38599_52 e).1, f check_930d1af38599_52.subject) :=
  ⟨recorded_iff check_930d1af38599_52 e, outcome_independent check_930d1af38599_52 e f⟩
example : tests check_930d1af38599_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十三条（节选）　自治区围绕中华民族共有精神家园建设，坚持以社会主义核心价值观为引领，深入实施文明创建、公民道德建设、时代新人培育等工程，促进各族人民和睦相处、和衷共济、和谐发展，自觉维护国家统一和民族团结。
方针原则的适用记录
-/
def check_930d1af38599_53 : Rule :=
  ⟨"自治区围绕中华民族共有精神家园建设，", ["坚持"], "以社会主义核心价值观为引领"⟩
theorem rule_930d1af38599_53 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_53 e).1 = .recorded ↔
      check_930d1af38599_53.verbs ≠ [] ∧ e.scope check_930d1af38599_53.context = .yes ∧
      e.sameSubject check_930d1af38599_53.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_53.verbs, e.measure v check_930d1af38599_53.subject = .yes) ∧
    review check_930d1af38599_53 {e with outcome := f} = ((review check_930d1af38599_53 e).1, f check_930d1af38599_53.subject) :=
  ⟨recorded_iff check_930d1af38599_53 e, outcome_independent check_930d1af38599_53 e f⟩
example : tests check_930d1af38599_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第五十五条（节选）　自治区全面深入持久开展民族团结进步创建，推动民族团结进步创建活动进机关、进企业、进社区、进苏木乡镇、进学校、进连队、进宗教活动场所、进网络等各领域。
地方治理明确措施的记录
-/
def check_930d1af38599_55 : Rule :=
  ⟨"自治区全面深入持久开展民族团结进步创建，", ["推动"], "民族团结进步创建活动进机关、进企业、进社区、进苏木乡镇、进学校、进连队、进宗教活动场所、进网络等各领域"⟩
theorem rule_930d1af38599_55 (e : Evidence) (f : String → Fact) :
    ((review check_930d1af38599_55 e).1 = .recorded ↔
      check_930d1af38599_55.verbs ≠ [] ∧ e.scope check_930d1af38599_55.context = .yes ∧
      e.sameSubject check_930d1af38599_55.subject = .yes ∧
      ∀ v ∈ check_930d1af38599_55.verbs, e.measure v check_930d1af38599_55.subject = .yes) ∧
    review check_930d1af38599_55 {e with outcome := f} = ((review check_930d1af38599_55 e).1, f check_930d1af38599_55.subject) :=
  ⟨recorded_iff check_930d1af38599_55 e, outcome_independent check_930d1af38599_55 e f⟩
example : tests check_930d1af38599_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第四十八条（节选）　统筹地区人民政府成立由用人单位代表、参保人员代表，以及工会代表、专家等组成的医疗保险监督委员会，掌握、分析医疗保险基金收支、管理和投资运营情况，对基本医疗保险工作提出咨询意见和建议，实施社会监督。
地方治理明确措施的记录
-/
def check_0900a18a86fb_48 : Rule :=
  ⟨"统筹地区人民政府成立由用人单位代表、参保人员代表，以及工会代表、专家等组成的医疗保险监督委员会，掌握、分析医疗保险基金收支、管理和投资运营情况，对基本医疗保险工作提出咨询意见和建议，", ["实施"], "社会监督"⟩
theorem rule_0900a18a86fb_48 (e : Evidence) (f : String → Fact) :
    ((review check_0900a18a86fb_48 e).1 = .recorded ↔
      check_0900a18a86fb_48.verbs ≠ [] ∧ e.scope check_0900a18a86fb_48.context = .yes ∧
      e.sameSubject check_0900a18a86fb_48.subject = .yes ∧
      ∀ v ∈ check_0900a18a86fb_48.verbs, e.measure v check_0900a18a86fb_48.subject = .yes) ∧
    review check_0900a18a86fb_48 {e with outcome := f} = ((review check_0900a18a86fb_48 e).1, f check_0900a18a86fb_48.subject) :=
  ⟨recorded_iff check_0900a18a86fb_48 e, outcome_independent check_0900a18a86fb_48 e f⟩
example : tests check_0900a18a86fb_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第十一条（节选）　自治区坚持山水林田湖草沙一体化保护和系统治理，按照自然生态系统特性和内在规律，对保护区实行整体保护、系统修复、综合治理。
方针原则的适用记录
-/
def check_f312c8f03281_11 : Rule :=
  ⟨"自治区", ["坚持"], "山水林田湖草沙一体化保护和系统治理"⟩
theorem rule_f312c8f03281_11 (e : Evidence) (f : String → Fact) :
    ((review check_f312c8f03281_11 e).1 = .recorded ↔
      check_f312c8f03281_11.verbs ≠ [] ∧ e.scope check_f312c8f03281_11.context = .yes ∧
      e.sameSubject check_f312c8f03281_11.subject = .yes ∧
      ∀ v ∈ check_f312c8f03281_11.verbs, e.measure v check_f312c8f03281_11.subject = .yes) ∧
    review check_f312c8f03281_11 {e with outcome := f} = ((review check_f312c8f03281_11 e).1, f check_f312c8f03281_11.subject) :=
  ⟨recorded_iff check_f312c8f03281_11 e, outcome_independent check_f312c8f03281_11 e f⟩
example : tests check_f312c8f03281_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第三十三条（节选）　健全和完善奶业全产业链标准体系建设，鼓励乳制品生产者参与国际标准、国家标准、行业标准、地方标准的制定，鼓励地方特色乳制品生产者、协会、商会依法制定高于推荐性标准相关技术要求的企业标准、团体标准，提升乳制品标准化水平。
鼓励和支持措施的记录
-/
def check_2c16d4a8301a_33 : Rule :=
  ⟨"健全和完善奶业全产业链标准体系建设，", ["鼓励"], "乳制品生产者参与国际标准、国家标准、行业标准、地方标准的制定"⟩
theorem rule_2c16d4a8301a_33 (e : Evidence) (f : String → Fact) :
    ((review check_2c16d4a8301a_33 e).1 = .recorded ↔
      check_2c16d4a8301a_33.verbs ≠ [] ∧ e.scope check_2c16d4a8301a_33.context = .yes ∧
      e.sameSubject check_2c16d4a8301a_33.subject = .yes ∧
      ∀ v ∈ check_2c16d4a8301a_33.verbs, e.measure v check_2c16d4a8301a_33.subject = .yes) ∧
    review check_2c16d4a8301a_33 {e with outcome := f} = ((review check_2c16d4a8301a_33 e).1, f check_2c16d4a8301a_33.subject) :=
  ⟨recorded_iff check_2c16d4a8301a_33 e, outcome_independent check_2c16d4a8301a_33 e f⟩
example : tests check_2c16d4a8301a_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第三条（节选）　自治区各级人民代表大会代表坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，以铸牢中华民族共同体意识为主线，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
方针原则的适用记录
-/
def check_527de15b9cc5_3 : Rule :=
  ⟨"自治区各级人民代表大会代表坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，以铸牢中华民族共同体意识为主线，依照宪法和法律赋予本级人民代表大会的各项职权，", ["遵循"], "民主集中制原则"⟩
theorem rule_527de15b9cc5_3 (e : Evidence) (f : String → Fact) :
    ((review check_527de15b9cc5_3 e).1 = .recorded ↔
      check_527de15b9cc5_3.verbs ≠ [] ∧ e.scope check_527de15b9cc5_3.context = .yes ∧
      e.sameSubject check_527de15b9cc5_3.subject = .yes ∧
      ∀ v ∈ check_527de15b9cc5_3.verbs, e.measure v check_527de15b9cc5_3.subject = .yes) ∧
    review check_527de15b9cc5_3 {e with outcome := f} = ((review check_527de15b9cc5_3 e).1, f check_527de15b9cc5_3.subject) :=
  ⟨recorded_iff check_527de15b9cc5_3 e, outcome_independent check_527de15b9cc5_3 e f⟩
example : tests check_527de15b9cc5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十三条（节选）　自治区保障妇女享有与男子平等的政治权利。
地方治理明确措施的记录
-/
def check_f4b089e6a679_13 : Rule :=
  ⟨"自治区", ["保障"], "妇女享有与男子平等的政治权利"⟩
theorem rule_f4b089e6a679_13 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_13 e).1 = .recorded ↔
      check_f4b089e6a679_13.verbs ≠ [] ∧ e.scope check_f4b089e6a679_13.context = .yes ∧
      e.sameSubject check_f4b089e6a679_13.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_13.verbs, e.measure v check_f4b089e6a679_13.subject = .yes) ∧
    review check_f4b089e6a679_13 {e with outcome := f} = ((review check_f4b089e6a679_13 e).1, f check_f4b089e6a679_13.subject) :=
  ⟨recorded_iff check_f4b089e6a679_13 e, outcome_independent check_f4b089e6a679_13 e f⟩
example : tests check_f4b089e6a679_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第十九条（节选）　自治区保障妇女享有与男子平等的人身和人格权益。
地方治理明确措施的记录
-/
def check_f4b089e6a679_19 : Rule :=
  ⟨"自治区", ["保障"], "妇女享有与男子平等的人身和人格权益"⟩
theorem rule_f4b089e6a679_19 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_19 e).1 = .recorded ↔
      check_f4b089e6a679_19.verbs ≠ [] ∧ e.scope check_f4b089e6a679_19.context = .yes ∧
      e.sameSubject check_f4b089e6a679_19.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_19.verbs, e.measure v check_f4b089e6a679_19.subject = .yes) ∧
    review check_f4b089e6a679_19 {e with outcome := f} = ((review check_f4b089e6a679_19 e).1, f check_f4b089e6a679_19.subject) :=
  ⟨recorded_iff check_f4b089e6a679_19 e, outcome_independent check_f4b089e6a679_19 e f⟩
example : tests check_f4b089e6a679_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第三十二条（节选）　自治区保障妇女享有与男子平等的文化教育权利。
地方治理明确措施的记录
-/
def check_f4b089e6a679_32 : Rule :=
  ⟨"自治区", ["保障"], "妇女享有与男子平等的文化教育权利"⟩
theorem rule_f4b089e6a679_32 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_32 e).1 = .recorded ↔
      check_f4b089e6a679_32.verbs ≠ [] ∧ e.scope check_f4b089e6a679_32.context = .yes ∧
      e.sameSubject check_f4b089e6a679_32.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_32.verbs, e.measure v check_f4b089e6a679_32.subject = .yes) ∧
    review check_f4b089e6a679_32 {e with outcome := f} = ((review check_f4b089e6a679_32 e).1, f check_f4b089e6a679_32.subject) :=
  ⟨recorded_iff check_f4b089e6a679_32 e, outcome_independent check_f4b089e6a679_32 e f⟩
example : tests check_f4b089e6a679_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第四十八条（节选）　自治区保障妇女享有与男子平等的财产权利。
地方治理明确措施的记录
-/
def check_f4b089e6a679_48 : Rule :=
  ⟨"自治区", ["保障"], "妇女享有与男子平等的财产权利"⟩
theorem rule_f4b089e6a679_48 (e : Evidence) (f : String → Fact) :
    ((review check_f4b089e6a679_48 e).1 = .recorded ↔
      check_f4b089e6a679_48.verbs ≠ [] ∧ e.scope check_f4b089e6a679_48.context = .yes ∧
      e.sameSubject check_f4b089e6a679_48.subject = .yes ∧
      ∀ v ∈ check_f4b089e6a679_48.verbs, e.measure v check_f4b089e6a679_48.subject = .yes) ∧
    review check_f4b089e6a679_48 {e with outcome := f} = ((review check_f4b089e6a679_48 e).1, f check_f4b089e6a679_48.subject) :=
  ⟨recorded_iff check_f4b089e6a679_48 e, outcome_independent check_f4b089e6a679_48 e f⟩
example : tests check_f4b089e6a679_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第三条（节选）　自治区对水资源依法实行取水许可制度和有偿使用制度。
地方治理明确措施的记录
-/
def check_f3810f119ebd_3 : Rule :=
  ⟨"自治区对水资源依法", ["实行"], "取水许可制度和有偿使用制度"⟩
theorem rule_f3810f119ebd_3 (e : Evidence) (f : String → Fact) :
    ((review check_f3810f119ebd_3 e).1 = .recorded ↔
      check_f3810f119ebd_3.verbs ≠ [] ∧ e.scope check_f3810f119ebd_3.context = .yes ∧
      e.sameSubject check_f3810f119ebd_3.subject = .yes ∧
      ∀ v ∈ check_f3810f119ebd_3.verbs, e.measure v check_f3810f119ebd_3.subject = .yes) ∧
    review check_f3810f119ebd_3 {e with outcome := f} = ((review check_f3810f119ebd_3 e).1, f check_f3810f119ebd_3.subject) :=
  ⟨recorded_iff check_f3810f119ebd_3 e, outcome_independent check_f3810f119ebd_3 e f⟩
example : tests check_f3810f119ebd_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第七条（节选）　自治区制定、落实促进就业的产业、税费、财政、金融等政策，统筹城乡各类群体就业，促进以创业带动就业，加强职业技能培训，健全公共就业服务体系，全方位扩大就业。
地方治理明确措施的记录
-/
def check_2f69495977ac_7 : Rule :=
  ⟨"自治区制定、落实促进就业的产业、税费、财政、金融等政策，", ["统筹"], "城乡各类群体就业"⟩
theorem rule_2f69495977ac_7 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_7 e).1 = .recorded ↔
      check_2f69495977ac_7.verbs ≠ [] ∧ e.scope check_2f69495977ac_7.context = .yes ∧
      e.sameSubject check_2f69495977ac_7.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_7.verbs, e.measure v check_2f69495977ac_7.subject = .yes) ∧
    review check_2f69495977ac_7 {e with outcome := f} = ((review check_2f69495977ac_7 e).1, f check_2f69495977ac_7.subject) :=
  ⟨recorded_iff check_2f69495977ac_7 e, outcome_independent check_2f69495977ac_7 e f⟩
example : tests check_2f69495977ac_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b50e301d94b58
原文节选
第二十五条（节选）　树立和宣传自主创业的先进典型，总结推广先进经验，鼓励劳动者自主创业、自谋职业。
鼓励和支持措施的记录
-/
def check_2f69495977ac_25 : Rule :=
  ⟨"树立和宣传自主创业的先进典型，总结推广先进经验，", ["鼓励"], "劳动者自主创业、自谋职业"⟩
theorem rule_2f69495977ac_25 (e : Evidence) (f : String → Fact) :
    ((review check_2f69495977ac_25 e).1 = .recorded ↔
      check_2f69495977ac_25.verbs ≠ [] ∧ e.scope check_2f69495977ac_25.context = .yes ∧
      e.sameSubject check_2f69495977ac_25.subject = .yes ∧
      ∀ v ∈ check_2f69495977ac_25.verbs, e.measure v check_2f69495977ac_25.subject = .yes) ∧
    review check_2f69495977ac_25 {e with outcome := f} = ((review check_2f69495977ac_25 e).1, f check_2f69495977ac_25.subject) :=
  ⟨recorded_iff check_2f69495977ac_25 e, outcome_independent check_2f69495977ac_25 e f⟩
example : tests check_2f69495977ac_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十三条（节选）　自治区创新区域经济合作模式和运行机制，加强优势产业、重点园区、重大项目、科技和人才等领域合作，推动产业链与国内大市场全面对接、深度融合。
地方治理明确措施的记录
-/
def check_2f8fc2b24433_33 : Rule :=
  ⟨"自治区创新区域经济合作模式和运行机制，加强优势产业、重点园区、重大项目、科技和人才等领域合作，", ["推动"], "产业链与国内大市场全面对接、深度融合"⟩
theorem rule_2f8fc2b24433_33 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_33 e).1 = .recorded ↔
      check_2f8fc2b24433_33.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_33.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_33.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_33.verbs, e.measure v check_2f8fc2b24433_33.subject = .yes) ∧
    review check_2f8fc2b24433_33 {e with outcome := f} = ((review check_2f8fc2b24433_33 e).1, f check_2f8fc2b24433_33.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_33 e, outcome_independent check_2f8fc2b24433_33 e f⟩
example : tests check_2f8fc2b24433_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十六条（节选）　自治区加强与东部沿海地区交流合作，聚焦长三角、粤港澳大湾区，利用沪蒙、苏蒙、粤蒙等战略合作平台，推动全方位互联互通，吸引集聚资本、技术、人才等高端要素，以合作促开放，积极承接先进产业转移，探索飞地经济等利益共享模式。
地方治理明确措施的记录
-/
def check_2f8fc2b24433_36 : Rule :=
  ⟨"自治区加强与东部沿海地区交流合作，聚焦长三角、粤港澳大湾区，利用沪蒙、苏蒙、粤蒙等战略合作平台，", ["推动"], "全方位互联互通"⟩
theorem rule_2f8fc2b24433_36 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_36 e).1 = .recorded ↔
      check_2f8fc2b24433_36.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_36.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_36.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_36.verbs, e.measure v check_2f8fc2b24433_36.subject = .yes) ∧
    review check_2f8fc2b24433_36 {e with outcome := f} = ((review check_2f8fc2b24433_36 e).1, f check_2f8fc2b24433_36.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_36 e, outcome_independent check_2f8fc2b24433_36 e f⟩
example : tests check_2f8fc2b24433_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十七条（节选）　自治区深度融入东北振兴，完善与东北三省区域合作与协同发展机制，推进产城融合，连接整合各自对外开放优势，相互支撑、相互补充，推动吉南辽北蒙东联动发展。
地方治理明确措施的记录
-/
def check_2f8fc2b24433_37 : Rule :=
  ⟨"自治区深度融入东北振兴，完善与东北三省区域合作与协同发展机制，", ["推进"], "产城融合"⟩
theorem rule_2f8fc2b24433_37 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_37 e).1 = .recorded ↔
      check_2f8fc2b24433_37.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_37.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_37.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_37.verbs, e.measure v check_2f8fc2b24433_37.subject = .yes) ∧
    review check_2f8fc2b24433_37 {e with outcome := f} = ((review check_2f8fc2b24433_37 e).1, f check_2f8fc2b24433_37.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_37 e, outcome_independent check_2f8fc2b24433_37 e f⟩
example : tests check_2f8fc2b24433_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十九条（节选）　自治区加强与相关城市群分工协作，建立健全一体化协调发展机制和成本共担、利益共享机制，统筹推进基础设施协调布局、产业分工协作、公共服务共享、生态共建环境共治和协同联动开放。
地方治理明确措施的记录
-/
def check_2f8fc2b24433_39 : Rule :=
  ⟨"自治区加强与相关城市群分工协作，", ["建立"], "健全一体化协调发展机制和成本共担、利益共享机制"⟩
theorem rule_2f8fc2b24433_39 (e : Evidence) (f : String → Fact) :
    ((review check_2f8fc2b24433_39 e).1 = .recorded ↔
      check_2f8fc2b24433_39.verbs ≠ [] ∧ e.scope check_2f8fc2b24433_39.context = .yes ∧
      e.sameSubject check_2f8fc2b24433_39.subject = .yes ∧
      ∀ v ∈ check_2f8fc2b24433_39.verbs, e.measure v check_2f8fc2b24433_39.subject = .yes) ∧
    review check_2f8fc2b24433_39 {e with outcome := f} = ((review check_2f8fc2b24433_39 e).1, f check_2f8fc2b24433_39.subject) :=
  ⟨recorded_iff check_2f8fc2b24433_39 e, outcome_independent check_2f8fc2b24433_39 e f⟩
example : tests check_2f8fc2b24433_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第二十七条（节选）　自治区落实肉牛、肉羊调出大县奖励政策，推动肉牛扩群增量，扩大基础母牛饲养规模，推广良种冻精冷配、胚胎移植应用；
地方治理明确措施的记录
-/
def check_27724aaca072_27 : Rule :=
  ⟨"自治区", ["落实"], "肉牛、肉羊调出大县奖励政策"⟩
theorem rule_27724aaca072_27 (e : Evidence) (f : String → Fact) :
    ((review check_27724aaca072_27 e).1 = .recorded ↔
      check_27724aaca072_27.verbs ≠ [] ∧ e.scope check_27724aaca072_27.context = .yes ∧
      e.sameSubject check_27724aaca072_27.subject = .yes ∧
      ∀ v ∈ check_27724aaca072_27.verbs, e.measure v check_27724aaca072_27.subject = .yes) ∧
    review check_27724aaca072_27 {e with outcome := f} = ((review check_27724aaca072_27 e).1, f check_27724aaca072_27.subject) :=
  ⟨recorded_iff check_27724aaca072_27 e, outcome_independent check_27724aaca072_27 e f⟩
example : tests check_27724aaca072_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四条（节选）　自治区深入推进能源革命，加强煤炭清洁高效利用，加大油气资源勘探开发和增储上产力度，加快规划建设新型能源体系，完善产供储销体系。
地方治理明确措施的记录
-/
def check_ef5c8663406c_4 : Rule :=
  ⟨"自治区深入推进能源革命，", ["加强"], "煤炭清洁高效利用"⟩
theorem rule_ef5c8663406c_4 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_4 e).1 = .recorded ↔
      check_ef5c8663406c_4.verbs ≠ [] ∧ e.scope check_ef5c8663406c_4.context = .yes ∧
      e.sameSubject check_ef5c8663406c_4.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_4.verbs, e.measure v check_ef5c8663406c_4.subject = .yes) ∧
    review check_ef5c8663406c_4 {e with outcome := f} = ((review check_ef5c8663406c_4 e).1, f check_ef5c8663406c_4.subject) :=
  ⟨recorded_iff check_ef5c8663406c_4 e, outcome_independent check_ef5c8663406c_4 e f⟩
example : tests check_ef5c8663406c_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第二十九条（节选）　自治区将新能源的开发利用列为能源发展的优先领域，科学合理制定新能源开发利用总量目标，采取相应措施，推动新能源市场的建立，发挥新能源产业优势，全力发展现代能源经济。
地方治理明确措施的记录
-/
def check_ef5c8663406c_29 : Rule :=
  ⟨"自治区将新能源的开发利用列为能源发展的优先领域，科学合理制定新能源开发利用总量目标，", ["采取"], "相应措施"⟩
theorem rule_ef5c8663406c_29 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_29 e).1 = .recorded ↔
      check_ef5c8663406c_29.verbs ≠ [] ∧ e.scope check_ef5c8663406c_29.context = .yes ∧
      e.sameSubject check_ef5c8663406c_29.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_29.verbs, e.measure v check_ef5c8663406c_29.subject = .yes) ∧
    review check_ef5c8663406c_29 {e with outcome := f} = ((review check_ef5c8663406c_29 e).1, f check_ef5c8663406c_29.subject) :=
  ⟨recorded_iff check_ef5c8663406c_29 e, outcome_independent check_ef5c8663406c_29 e f⟩
example : tests check_ef5c8663406c_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第三十条（节选）　自治区创新新能源开发利用模式，加快构建以新能源为主体的新型电力系统，深化新能源领域放管服改革，完善支持新能源发展的相关配套政策，支持引导新能源产业健康有序发展，保障新能源发展合理空间需求，充分发挥新能源的生态环境保护效益。
地方治理明确措施的记录
-/
def check_ef5c8663406c_30 : Rule :=
  ⟨"自治区创新新能源开发利用模式，加快构建以新能源为主体的新型电力系统，深化新能源领域放管服改革，", ["完善"], "支持新能源发展的相关配套政策"⟩
theorem rule_ef5c8663406c_30 (e : Evidence) (f : String → Fact) :
    ((review check_ef5c8663406c_30 e).1 = .recorded ↔
      check_ef5c8663406c_30.verbs ≠ [] ∧ e.scope check_ef5c8663406c_30.context = .yes ∧
      e.sameSubject check_ef5c8663406c_30.subject = .yes ∧
      ∀ v ∈ check_ef5c8663406c_30.verbs, e.measure v check_ef5c8663406c_30.subject = .yes) ∧
    review check_ef5c8663406c_30 {e with outcome := f} = ((review check_ef5c8663406c_30 e).1, f check_ef5c8663406c_30.subject) :=
  ⟨recorded_iff check_ef5c8663406c_30 e, outcome_independent check_ef5c8663406c_30 e f⟩
example : tests check_ef5c8663406c_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第七条（节选）　各级河湖长负责协调上下游、跨行政区域间的联防联控工作，协调解决输水干线管理和保护重大问题，研究部署水资源水环境水生态保护重大事项。
地方治理明确措施的记录
-/
def check_41255d3280e0_7 : Rule :=
  ⟨"各级河湖长负责", ["协调"], "上下游、跨行政区域间的联防联控工作"⟩
theorem rule_41255d3280e0_7 (e : Evidence) (f : String → Fact) :
    ((review check_41255d3280e0_7 e).1 = .recorded ↔
      check_41255d3280e0_7.verbs ≠ [] ∧ e.scope check_41255d3280e0_7.context = .yes ∧
      e.sameSubject check_41255d3280e0_7.subject = .yes ∧
      ∀ v ∈ check_41255d3280e0_7.verbs, e.measure v check_41255d3280e0_7.subject = .yes) ∧
    review check_41255d3280e0_7 {e with outcome := f} = ((review check_41255d3280e0_7 e).1, f check_41255d3280e0_7.subject) :=
  ⟨recorded_iff check_41255d3280e0_7 e, outcome_independent check_41255d3280e0_7 e f⟩
example : tests check_41255d3280e0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第六十五条（节选）　自治区建立健全职业学校教育和职业培训并举，职业教育与普通教育相互融通，各层级职业教育有效贯通，服务全民终身学习的现代职业教育体系。
地方治理明确措施的记录
-/
def check_b3f9693070ff_65 : Rule :=
  ⟨"自治区", ["建立"], "健全职业学校教育和职业培训并举"⟩
theorem rule_b3f9693070ff_65 (e : Evidence) (f : String → Fact) :
    ((review check_b3f9693070ff_65 e).1 = .recorded ↔
      check_b3f9693070ff_65.verbs ≠ [] ∧ e.scope check_b3f9693070ff_65.context = .yes ∧
      e.sameSubject check_b3f9693070ff_65.subject = .yes ∧
      ∀ v ∈ check_b3f9693070ff_65.verbs, e.measure v check_b3f9693070ff_65.subject = .yes) ∧
    review check_b3f9693070ff_65 {e with outcome := f} = ((review check_b3f9693070ff_65 e).1, f check_b3f9693070ff_65.subject) :=
  ⟨recorded_iff check_b3f9693070ff_65 e, outcome_independent check_b3f9693070ff_65 e f⟩
example : tests check_b3f9693070ff_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四条（节选）　自治区统筹规划数字经济空间布局、功能定位和产业发展，加快建设数字经济一体化发展引领区，着力打造数字经济创新发展核心区，重点发展一批基础良好优势鲜明的特色示范点，部署实施数字经济重大工程和重大项目，加强数据应用产品研发及产业化，延伸产业链条，加大对数字经济人才引进培养力度，建立健全数字经济人才评价机制，推动自治区数字经济高质量发展。
地方治理明确措施的记录
-/
def check_dcd531c30732_4 : Rule :=
  ⟨"自治区", ["统筹"], "规划数字经济空间布局、功能定位和产业发展"⟩
theorem rule_dcd531c30732_4 (e : Evidence) (f : String → Fact) :
    ((review check_dcd531c30732_4 e).1 = .recorded ↔
      check_dcd531c30732_4.verbs ≠ [] ∧ e.scope check_dcd531c30732_4.context = .yes ∧
      e.sameSubject check_dcd531c30732_4.subject = .yes ∧
      ∀ v ∈ check_dcd531c30732_4.verbs, e.measure v check_dcd531c30732_4.subject = .yes) ∧
    review check_dcd531c30732_4 {e with outcome := f} = ((review check_dcd531c30732_4 e).1, f check_dcd531c30732_4.subject) :=
  ⟨recorded_iff check_dcd531c30732_4 e, outcome_independent check_dcd531c30732_4 e f⟩
example : tests check_dcd531c30732_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五条（节选）　常务委员会践行以人民为中心的发展思想，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_af4a7468d5b3_5 : Rule :=
  ⟨"常务委员会践行以人民为中心的发展思想，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_af4a7468d5b3_5 (e : Evidence) (f : String → Fact) :
    ((review check_af4a7468d5b3_5 e).1 = .recorded ↔
      check_af4a7468d5b3_5.verbs ≠ [] ∧ e.scope check_af4a7468d5b3_5.context = .yes ∧
      e.sameSubject check_af4a7468d5b3_5.subject = .yes ∧
      ∀ v ∈ check_af4a7468d5b3_5.verbs, e.measure v check_af4a7468d5b3_5.subject = .yes) ∧
    review check_af4a7468d5b3_5 {e with outcome := f} = ((review check_af4a7468d5b3_5 e).1, f check_af4a7468d5b3_5.subject) :=
  ⟨recorded_iff check_af4a7468d5b3_5 e, outcome_independent check_af4a7468d5b3_5 e f⟩
example : tests check_af4a7468d5b3_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十七条（节选）　常务委员会要密切联系本级人民代表大会代表，尊重代表主体地位，发挥代表的主体作用。
地方治理明确措施的记录
-/
def check_af4a7468d5b3_47 : Rule :=
  ⟨"常务委员会要密切联系本级人民代表大会代表，", ["尊重"], "代表主体地位"⟩
theorem rule_af4a7468d5b3_47 (e : Evidence) (f : String → Fact) :
    ((review check_af4a7468d5b3_47 e).1 = .recorded ↔
      check_af4a7468d5b3_47.verbs ≠ [] ∧ e.scope check_af4a7468d5b3_47.context = .yes ∧
      e.sameSubject check_af4a7468d5b3_47.subject = .yes ∧
      ∀ v ∈ check_af4a7468d5b3_47.verbs, e.measure v check_af4a7468d5b3_47.subject = .yes) ∧
    review check_af4a7468d5b3_47 {e with outcome := f} = ((review check_af4a7468d5b3_47 e).1, f check_af4a7468d5b3_47.subject) :=
  ⟨recorded_iff check_af4a7468d5b3_47 e, outcome_independent check_af4a7468d5b3_47 e f⟩
example : tests check_af4a7468d5b3_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第三条（节选）　无线电频谱资源属于国家所有，实行统一规划、合理开发、科学管理和有偿使用。
地方治理明确措施的记录
-/
def check_d214ececace4_3 : Rule :=
  ⟨"无线电频谱资源属于国家所有，", ["实行"], "统一规划、合理开发、科学管理和有偿使用"⟩
theorem rule_d214ececace4_3 (e : Evidence) (f : String → Fact) :
    ((review check_d214ececace4_3 e).1 = .recorded ↔
      check_d214ececace4_3.verbs ≠ [] ∧ e.scope check_d214ececace4_3.context = .yes ∧
      e.sameSubject check_d214ececace4_3.subject = .yes ∧
      ∀ v ∈ check_d214ececace4_3.verbs, e.measure v check_d214ececace4_3.subject = .yes) ∧
    review check_d214ececace4_3 {e with outcome := f} = ((review check_d214ececace4_3 e).1, f check_d214ececace4_3.subject) :=
  ⟨recorded_iff check_d214ececace4_3 e, outcome_independent check_d214ececace4_3 e f⟩
example : tests check_d214ececace4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第三条（节选）　未成年人保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持未成年人优先发展和最有利于未成年人的原则，建立政府主责、部门联动、家庭和学校尽责、社会协同、公众参与的工作机制。
地方治理明确措施的记录
-/
def check_061993441a02_3 : Rule :=
  ⟨"未成年人保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持未成年人优先发展和最有利于未成年人的原则，", ["建立"], "政府主责、部门联动、家庭和学校尽责、社会协同、公众参与的工作机制"⟩
theorem rule_061993441a02_3 (e : Evidence) (f : String → Fact) :
    ((review check_061993441a02_3 e).1 = .recorded ↔
      check_061993441a02_3.verbs ≠ [] ∧ e.scope check_061993441a02_3.context = .yes ∧
      e.sameSubject check_061993441a02_3.subject = .yes ∧
      ∀ v ∈ check_061993441a02_3.verbs, e.measure v check_061993441a02_3.subject = .yes) ∧
    review check_061993441a02_3 {e with outcome := f} = ((review check_061993441a02_3 e).1, f check_061993441a02_3.subject) :=
  ⟨recorded_iff check_061993441a02_3 e, outcome_independent check_061993441a02_3 e f⟩
example : tests check_061993441a02_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第十六条（节选）　按照国家有关规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立和落实档案工作责任制，依法健全档案管理制度，健全单位主要负责人组织研究和协调解决档案工作重大事项相关机制，确定本单位或者本系统档案工作组织架构、职责分工，明确档案基础设施、档案管理以及信息化建设等工作要求。
地方治理明确措施的记录
-/
def check_83290b3f8b79_16 : Rule :=
  ⟨"按照国家有关规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立和落实档案工作责任制，依法", ["健全"], "档案管理制度"⟩
theorem rule_83290b3f8b79_16 (e : Evidence) (f : String → Fact) :
    ((review check_83290b3f8b79_16 e).1 = .recorded ↔
      check_83290b3f8b79_16.verbs ≠ [] ∧ e.scope check_83290b3f8b79_16.context = .yes ∧
      e.sameSubject check_83290b3f8b79_16.subject = .yes ∧
      ∀ v ∈ check_83290b3f8b79_16.verbs, e.measure v check_83290b3f8b79_16.subject = .yes) ∧
    review check_83290b3f8b79_16 {e with outcome := f} = ((review check_83290b3f8b79_16 e).1, f check_83290b3f8b79_16.subject) :=
  ⟨recorded_iff check_83290b3f8b79_16 e, outcome_independent check_83290b3f8b79_16 e f⟩
example : tests check_83290b3f8b79_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第十五条（节选）　各级人民政府统一组织领导本行政区域内的气象灾害防御工作，根据气象台站提供的灾害性天气预报、警报，制定应急预案，采取必要的预防措施，防止可能造成的损失。
地方治理明确措施的记录
-/
def check_eb56db333575_15 : Rule :=
  ⟨"各级人民政府统一组织领导本行政区域内的气象灾害防御工作，根据气象台站提供的灾害性天气预报、警报，", ["制定"], "应急预案"⟩
theorem rule_eb56db333575_15 (e : Evidence) (f : String → Fact) :
    ((review check_eb56db333575_15 e).1 = .recorded ↔
      check_eb56db333575_15.verbs ≠ [] ∧ e.scope check_eb56db333575_15.context = .yes ∧
      e.sameSubject check_eb56db333575_15.subject = .yes ∧
      ∀ v ∈ check_eb56db333575_15.verbs, e.measure v check_eb56db333575_15.subject = .yes) ∧
    review check_eb56db333575_15 {e with outcome := f} = ((review check_eb56db333575_15 e).1, f check_eb56db333575_15.subject) :=
  ⟨recorded_iff check_eb56db333575_15 e, outcome_independent check_eb56db333575_15 e f⟩
example : tests check_eb56db333575_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第九条（节选）　在每年四月的全国爱国卫生月和每年六月第三周的自治区爱国卫生宣传周，全区集中开展爱国卫生活动。
地方治理明确措施的记录
-/
def check_4cac192cc90b_9 : Rule :=
  ⟨"在每年四月的全国爱国卫生月和每年六月第三周的自治区爱国卫生宣传周，全区集中", ["开展"], "爱国卫生活动"⟩
theorem rule_4cac192cc90b_9 (e : Evidence) (f : String → Fact) :
    ((review check_4cac192cc90b_9 e).1 = .recorded ↔
      check_4cac192cc90b_9.verbs ≠ [] ∧ e.scope check_4cac192cc90b_9.context = .yes ∧
      e.sameSubject check_4cac192cc90b_9.subject = .yes ∧
      ∀ v ∈ check_4cac192cc90b_9.verbs, e.measure v check_4cac192cc90b_9.subject = .yes) ∧
    review check_4cac192cc90b_9 {e with outcome := f} = ((review check_4cac192cc90b_9 e).1, f check_4cac192cc90b_9.subject) :=
  ⟨recorded_iff check_4cac192cc90b_9 e, outcome_independent check_4cac192cc90b_9 e f⟩
example : tests check_4cac192cc90b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第七条（节选）　自治区鼓励畜禽养殖、屠宰、加工、配送、销售一体化发展，推行畜禽产品加工标准化建设，支持建设冷链流通和配送体系。
鼓励和支持措施的记录
-/
def check_d307f81e550e_7 : Rule :=
  ⟨"自治区", ["鼓励"], "畜禽养殖、屠宰、加工、配送、销售一体化发展"⟩
theorem rule_d307f81e550e_7 (e : Evidence) (f : String → Fact) :
    ((review check_d307f81e550e_7 e).1 = .recorded ↔
      check_d307f81e550e_7.verbs ≠ [] ∧ e.scope check_d307f81e550e_7.context = .yes ∧
      e.sameSubject check_d307f81e550e_7.subject = .yes ∧
      ∀ v ∈ check_d307f81e550e_7.verbs, e.measure v check_d307f81e550e_7.subject = .yes) ∧
    review check_d307f81e550e_7 {e with outcome := f} = ((review check_d307f81e550e_7 e).1, f check_d307f81e550e_7.subject) :=
  ⟨recorded_iff check_d307f81e550e_7 e, outcome_independent check_d307f81e550e_7 e f⟩
example : tests check_d307f81e550e_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第三条（节选）　社会科学普及事业坚持中国共产党的领导，坚持政府主导、全民参与、统筹协调、资源共享、鼓励创新、务求实效的原则。
方针原则的适用记录
-/
def check_2b2d1807d4ea_3 : Rule :=
  ⟨"社会科学普及事业坚持中国共产党的领导，", ["坚持"], "政府主导、全民参与、统筹协调、资源共享、鼓励创新、务求实效的原则"⟩
theorem rule_2b2d1807d4ea_3 (e : Evidence) (f : String → Fact) :
    ((review check_2b2d1807d4ea_3 e).1 = .recorded ↔
      check_2b2d1807d4ea_3.verbs ≠ [] ∧ e.scope check_2b2d1807d4ea_3.context = .yes ∧
      e.sameSubject check_2b2d1807d4ea_3.subject = .yes ∧
      ∀ v ∈ check_2b2d1807d4ea_3.verbs, e.measure v check_2b2d1807d4ea_3.subject = .yes) ∧
    review check_2b2d1807d4ea_3 {e with outcome := f} = ((review check_2b2d1807d4ea_3 e).1, f check_2b2d1807d4ea_3.subject) :=
  ⟨recorded_iff check_2b2d1807d4ea_3 e, outcome_independent check_2b2d1807d4ea_3 e f⟩
example : tests check_2b2d1807d4ea_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第八条（节选）　科学技术协会是科普工作的主要社会力量，负责组织开展群众性、社会性和经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动，协助政府科学技术行政部门制定科普工作规划，提供决策建议。
地方治理明确措施的记录
-/
def check_f6e0eb5eba3b_8 : Rule :=
  ⟨"科学技术协会是科普工作的主要社会力量，负责", ["组织开展"], "群众性、社会性和经常性的科普活动"⟩
theorem rule_f6e0eb5eba3b_8 (e : Evidence) (f : String → Fact) :
    ((review check_f6e0eb5eba3b_8 e).1 = .recorded ↔
      check_f6e0eb5eba3b_8.verbs ≠ [] ∧ e.scope check_f6e0eb5eba3b_8.context = .yes ∧
      e.sameSubject check_f6e0eb5eba3b_8.subject = .yes ∧
      ∀ v ∈ check_f6e0eb5eba3b_8.verbs, e.measure v check_f6e0eb5eba3b_8.subject = .yes) ∧
    review check_f6e0eb5eba3b_8 {e with outcome := f} = ((review check_f6e0eb5eba3b_8 e).1, f check_f6e0eb5eba3b_8.subject) :=
  ⟨recorded_iff check_f6e0eb5eba3b_8 e, outcome_independent check_f6e0eb5eba3b_8 e f⟩
example : tests check_f6e0eb5eba3b_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第四条（节选）　自治区将科技创新作为高质量发展的核心驱动力，聚焦建设我国北方重要生态安全屏障、祖国北疆安全稳定屏障、国家重要能源和战略资源基地、国家重要农畜产品生产基地、我国向北开放重要桥头堡，加快构建基础研究、技术攻关、成果转化、科技金融、人才支撑的全过程创新链，促进科技创新和产业创新深度融合，因地制宜加快高水平科技自立自强。
地方治理明确措施的记录
-/
def check_455e1f8db19a_4 : Rule :=
  ⟨"自治区将科技创新作为高质量发展的核心驱动力，聚焦建设我国北方重要生态安全屏障、祖国北疆安全稳定屏障、国家重要能源和战略资源基地、国家重要农畜产品生产基地、我国向北开放重要桥头堡，加快构建基础研究、技术攻关、成果转化、科技金融、人才支撑的全过程创新链，", ["促进"], "科技创新和产业创新深度融合"⟩
theorem rule_455e1f8db19a_4 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_4 e).1 = .recorded ↔
      check_455e1f8db19a_4.verbs ≠ [] ∧ e.scope check_455e1f8db19a_4.context = .yes ∧
      e.sameSubject check_455e1f8db19a_4.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_4.verbs, e.measure v check_455e1f8db19a_4.subject = .yes) ∧
    review check_455e1f8db19a_4 {e with outcome := f} = ((review check_455e1f8db19a_4 e).1, f check_455e1f8db19a_4.subject) :=
  ⟨recorded_iff check_455e1f8db19a_4 e, outcome_independent check_455e1f8db19a_4 e f⟩
example : tests check_455e1f8db19a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第二十七条（节选）　自治区人民政府统筹规划和组织推进自治区科技成果转化工作。
地方治理明确措施的记录
-/
def check_455e1f8db19a_27 : Rule :=
  ⟨"自治区人民政府", ["统筹"], "规划和组织推进自治区科技成果转化工作"⟩
theorem rule_455e1f8db19a_27 (e : Evidence) (f : String → Fact) :
    ((review check_455e1f8db19a_27 e).1 = .recorded ↔
      check_455e1f8db19a_27.verbs ≠ [] ∧ e.scope check_455e1f8db19a_27.context = .yes ∧
      e.sameSubject check_455e1f8db19a_27.subject = .yes ∧
      ∀ v ∈ check_455e1f8db19a_27.verbs, e.measure v check_455e1f8db19a_27.subject = .yes) ∧
    review check_455e1f8db19a_27 {e with outcome := f} = ((review check_455e1f8db19a_27 e).1, f check_455e1f8db19a_27.subject) :=
  ⟨recorded_iff check_455e1f8db19a_27 e, outcome_independent check_455e1f8db19a_27 e f⟩
example : tests check_455e1f8db19a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第六条（节选）　自治区红十字会在中国红十字会总会指导下，发展同各国地方红十字会或者红新月会的友好合作关系；
地方治理明确措施的记录
-/
def check_6d56e5c5938b_6 : Rule :=
  ⟨"自治区红十字会在中国红十字会总会指导下，", ["发展"], "同各国地方红十字会或者红新月会的友好合作关系"⟩
theorem rule_6d56e5c5938b_6 (e : Evidence) (f : String → Fact) :
    ((review check_6d56e5c5938b_6 e).1 = .recorded ↔
      check_6d56e5c5938b_6.verbs ≠ [] ∧ e.scope check_6d56e5c5938b_6.context = .yes ∧
      e.sameSubject check_6d56e5c5938b_6.subject = .yes ∧
      ∀ v ∈ check_6d56e5c5938b_6.verbs, e.measure v check_6d56e5c5938b_6.subject = .yes) ∧
    review check_6d56e5c5938b_6 {e with outcome := f} = ((review check_6d56e5c5938b_6 e).1, f check_6d56e5c5938b_6.subject) :=
  ⟨recorded_iff check_6d56e5c5938b_6 e, outcome_independent check_6d56e5c5938b_6 e f⟩
example : tests check_6d56e5c5938b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第二十四条（节选）　旗县级以上人民政府对所属各部门和下一级人民政府实行目标责任制的考核，以统计机关提供的统计数据为依据。
地方治理明确措施的记录
-/
def check_1ff5b670963e_24 : Rule :=
  ⟨"旗县级以上人民政府对所属各部门和下一级人民政府", ["实行"], "目标责任制的考核"⟩
theorem rule_1ff5b670963e_24 (e : Evidence) (f : String → Fact) :
    ((review check_1ff5b670963e_24 e).1 = .recorded ↔
      check_1ff5b670963e_24.verbs ≠ [] ∧ e.scope check_1ff5b670963e_24.context = .yes ∧
      e.sameSubject check_1ff5b670963e_24.subject = .yes ∧
      ∀ v ∈ check_1ff5b670963e_24.verbs, e.measure v check_1ff5b670963e_24.subject = .yes) ∧
    review check_1ff5b670963e_24 {e with outcome := f} = ((review check_1ff5b670963e_24 e).1, f check_1ff5b670963e_24.subject) :=
  ⟨recorded_iff check_1ff5b670963e_24 e, outcome_independent check_1ff5b670963e_24 e f⟩
example : tests check_1ff5b670963e_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二十二条（节选）　自治区人民政府农牧行政主管部门根据国家畜禽屠宰质量安全风险监测计划，结合实际情况，制定本行政区域畜禽屠宰质量安全风险监测方案并组织实施。
地方治理明确措施的记录
-/
def check_8c196b277867_22 : Rule :=
  ⟨"自治区人民政府农牧行政主管部门根据国家畜禽屠宰质量安全风险监测计划，结合实际情况，", ["制定"], "本行政区域畜禽屠宰质量安全风险监测方案并组织实施"⟩
theorem rule_8c196b277867_22 (e : Evidence) (f : String → Fact) :
    ((review check_8c196b277867_22 e).1 = .recorded ↔
      check_8c196b277867_22.verbs ≠ [] ∧ e.scope check_8c196b277867_22.context = .yes ∧
      e.sameSubject check_8c196b277867_22.subject = .yes ∧
      ∀ v ∈ check_8c196b277867_22.verbs, e.measure v check_8c196b277867_22.subject = .yes) ∧
    review check_8c196b277867_22 {e with outcome := f} = ((review check_8c196b277867_22 e).1, f check_8c196b277867_22.subject) :=
  ⟨recorded_iff check_8c196b277867_22 e, outcome_independent check_8c196b277867_22 e f⟩
example : tests check_8c196b277867_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第二十六条（节选）　自治区支持企业开展养殖、屠宰、加工、配送、销售一体化经营，提高精深加工和副产品综合利用水平，鼓励配套建设畜禽产品精细分割、预制菜、冷链运输、贮藏及配送体系。
鼓励和支持措施的记录
-/
def check_8c196b277867_26 : Rule :=
  ⟨"自治区", ["支持"], "企业开展养殖、屠宰、加工、配送、销售一体化经营"⟩
theorem rule_8c196b277867_26 (e : Evidence) (f : String → Fact) :
    ((review check_8c196b277867_26 e).1 = .recorded ↔
      check_8c196b277867_26.verbs ≠ [] ∧ e.scope check_8c196b277867_26.context = .yes ∧
      e.sameSubject check_8c196b277867_26.subject = .yes ∧
      ∀ v ∈ check_8c196b277867_26.verbs, e.measure v check_8c196b277867_26.subject = .yes) ∧
    review check_8c196b277867_26 {e with outcome := f} = ((review check_8c196b277867_26 e).1, f check_8c196b277867_26.subject) :=
  ⟨recorded_iff check_8c196b277867_26 e, outcome_independent check_8c196b277867_26 e f⟩
example : tests check_8c196b277867_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五十二条（节选）　自治区保护、修复和合理利用草原，在保护草原生态的基础上，引导科学开展草原生态旅游、生态教育、科研等活动，发挥草原生态价值。
鼓励和支持措施的记录
-/
def check_0a9b6a3c3d84_52 : Rule :=
  ⟨"自治区保护、修复和合理利用草原，在保护草原生态的基础上，", ["引导"], "科学开展草原生态旅游、生态教育、科研等活动"⟩
theorem rule_0a9b6a3c3d84_52 (e : Evidence) (f : String → Fact) :
    ((review check_0a9b6a3c3d84_52 e).1 = .recorded ↔
      check_0a9b6a3c3d84_52.verbs ≠ [] ∧ e.scope check_0a9b6a3c3d84_52.context = .yes ∧
      e.sameSubject check_0a9b6a3c3d84_52.subject = .yes ∧
      ∀ v ∈ check_0a9b6a3c3d84_52.verbs, e.measure v check_0a9b6a3c3d84_52.subject = .yes) ∧
    review check_0a9b6a3c3d84_52 {e with outcome := f} = ((review check_0a9b6a3c3d84_52 e).1, f check_0a9b6a3c3d84_52.subject) :=
  ⟨recorded_iff check_0a9b6a3c3d84_52 e, outcome_independent check_0a9b6a3c3d84_52 e f⟩
example : tests check_0a9b6a3c3d84_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第五条（节选）　鼓励、支持和规范多种所有制快递企业发展，推进快递服务体系建设，满足社会各方面需求。
地方治理明确措施的记录
-/
def check_af706742a885_5 : Rule :=
  ⟨"鼓励、支持和规范多种所有制快递企业发展，", ["推进"], "快递服务体系建设"⟩
theorem rule_af706742a885_5 (e : Evidence) (f : String → Fact) :
    ((review check_af706742a885_5 e).1 = .recorded ↔
      check_af706742a885_5.verbs ≠ [] ∧ e.scope check_af706742a885_5.context = .yes ∧
      e.sameSubject check_af706742a885_5.subject = .yes ∧
      ∀ v ∈ check_af706742a885_5.verbs, e.measure v check_af706742a885_5.subject = .yes) ∧
    review check_af706742a885_5 {e with outcome := f} = ((review check_af706742a885_5 e).1, f check_af706742a885_5.subject) :=
  ⟨recorded_iff check_af706742a885_5 e, outcome_independent check_af706742a885_5 e f⟩
example : tests check_af706742a885_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第四十八条（节选）　在各级人民政府投资的防沙治沙建设项目中，鼓励和推广以工代赈模式，优先吸纳就业困难人员参与造林种草、植被管护等，带动农牧民就业增收，促进乡村振兴。
地方治理明确措施的记录
-/
def check_25760ed43daa_48 : Rule :=
  ⟨"在各级人民政府投资的防沙治沙建设项目中，鼓励和推广以工代赈模式，优先吸纳就业困难人员参与造林种草、植被管护等，带动农牧民就业增收，", ["促进"], "乡村振兴"⟩
theorem rule_25760ed43daa_48 (e : Evidence) (f : String → Fact) :
    ((review check_25760ed43daa_48 e).1 = .recorded ↔
      check_25760ed43daa_48.verbs ≠ [] ∧ e.scope check_25760ed43daa_48.context = .yes ∧
      e.sameSubject check_25760ed43daa_48.subject = .yes ∧
      ∀ v ∈ check_25760ed43daa_48.verbs, e.measure v check_25760ed43daa_48.subject = .yes) ∧
    review check_25760ed43daa_48 {e with outcome := f} = ((review check_25760ed43daa_48 e).1, f check_25760ed43daa_48.subject) :=
  ⟨recorded_iff check_25760ed43daa_48 e, outcome_independent check_25760ed43daa_48 e f⟩
example : tests check_25760ed43daa_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
