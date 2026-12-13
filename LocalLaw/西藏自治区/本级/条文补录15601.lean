import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三条（节选）　促进乡村振兴坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，全面贯彻落实新时代党的治藏方略，完整准确全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以产业兴旺、生态宜居、乡风文明、治理有效、生活富裕为总要求，围绕稳定、发展、生态、强边四件大事，着力推进“四个创建”，统筹推进农牧区产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，深入推进边境振兴，全面建设富裕乡村、美丽乡村、文明乡村、和谐乡村、戍边乡村。
地方行动与政策成效分开记录
-/
def check_6de1e1ec983d_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "乡村振兴坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，全面贯彻落实新时代党的治藏方略，完整准确全面贯彻新发展理念，以铸牢中华民族共同体意识为主线，以产业兴旺、生态宜居、乡风文明、治理有效、生活富裕为总要求，围绕稳定、发展、生态、强边四件大事，着力推进“四个创建”，统筹推进农牧区产业振兴、人才振兴、文化振兴、生态振兴、组织振兴，深入推进边境振兴，全面建设富裕乡村、美丽乡村、文明乡村、和谐乡村、戍边乡村"⟩
theorem rule_6de1e1ec983d_3 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_3 e).1 = .recorded ↔
      check_6de1e1ec983d_3.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_3.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_3.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_3.verbs, e.measure v check_6de1e1ec983d_3.subject = .yes) ∧
    review check_6de1e1ec983d_3 {e with outcome := f} = ((review check_6de1e1ec983d_3 e).1, f check_6de1e1ec983d_3.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_3 e, outcome_independent check_6de1e1ec983d_3 e f⟩
example : tests check_6de1e1ec983d_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十一条（节选）　加强农牧区饮用水水源地保护，逐步推行自来水入户项目建设，全面提升供水保障和管理水平。
地方行动与政策成效分开记录
-/
def check_6de1e1ec983d_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "农牧区饮用水水源地保护，逐步推行自来水入户项目建设，全面提升供水保障和管理水平"⟩
theorem rule_6de1e1ec983d_21 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_21 e).1 = .recorded ↔
      check_6de1e1ec983d_21.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_21.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_21.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_21.verbs, e.measure v check_6de1e1ec983d_21.subject = .yes) ∧
    review check_6de1e1ec983d_21 {e with outcome := f} = ((review check_6de1e1ec983d_21 e).1, f check_6de1e1ec983d_21.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_21 e, outcome_independent check_6de1e1ec983d_21 e f⟩
example : tests check_6de1e1ec983d_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十四条（节选）　自治区坚持以社会主义核心价值观为引领，加强农牧区精神文明建设，组织开展新时代文明实践活动，实施公民思想道德建设工程，弘扬“两路”精神、老西藏精神、孔繁森精神、青藏铁路精神，开展中国共产党党史、新中国史、改革开放史、社会主义发展史、西藏地方与祖国关系史教育，引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，培育文明乡风、良好家风、淳朴民风，建设文明乡村。
地方行动与政策成效分开记录
-/
def check_6de1e1ec983d_24 : Rule :=
  ⟨"自治区", ["坚持"], "以社会主义核心价值观为引领，加强农牧区精神文明建设，组织开展新时代文明实践活动，实施公民思想道德建设工程，弘扬“两路”精神、老西藏精神、孔繁森精神、青藏铁路精神，开展中国共产党党史、新中国史、改革开放史、社会主义发展史、西藏地方与祖国关系史教育，引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，培育文明乡风、良好家风、淳朴民风，建设文明乡村"⟩
theorem rule_6de1e1ec983d_24 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_24 e).1 = .recorded ↔
      check_6de1e1ec983d_24.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_24.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_24.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_24.verbs, e.measure v check_6de1e1ec983d_24.subject = .yes) ∧
    review check_6de1e1ec983d_24 {e with outcome := f} = ((review check_6de1e1ec983d_24 e).1, f check_6de1e1ec983d_24.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_24 e, outcome_independent check_6de1e1ec983d_24 e f⟩
example : tests check_6de1e1ec983d_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十八条（节选）　健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，促进社会稳定，建设和谐乡村。
地方行动与政策成效分开记录
-/
def check_6de1e1ec983d_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制和自治、法治、德治相结合的乡村社会治理体系，促进社会稳定，建设和谐乡村"⟩
theorem rule_6de1e1ec983d_28 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_28 e).1 = .recorded ↔
      check_6de1e1ec983d_28.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_28.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_28.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_28.verbs, e.measure v check_6de1e1ec983d_28.subject = .yes) ∧
    review check_6de1e1ec983d_28 {e with outcome := f} = ((review check_6de1e1ec983d_28 e).1, f check_6de1e1ec983d_28.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_28 e, outcome_independent check_6de1e1ec983d_28 e f⟩
example : tests check_6de1e1ec983d_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十条（节选）　鼓励党员大学生到村（居）“两委”任职。
地方行动与政策成效分开记录
-/
def check_6de1e1ec983d_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "党员大学生到村（居）“两委”任职"⟩
theorem rule_6de1e1ec983d_30 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_30 e).1 = .recorded ↔
      check_6de1e1ec983d_30.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_30.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_30.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_30.verbs, e.measure v check_6de1e1ec983d_30.subject = .yes) ∧
    review check_6de1e1ec983d_30 {e with outcome := f} = ((review check_6de1e1ec983d_30 e).1, f check_6de1e1ec983d_30.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_30 e, outcome_independent check_6de1e1ec983d_30 e f⟩
example : tests check_6de1e1ec983d_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十八条（节选）　自治区实施边境人才专项计划，加强边境乡镇公务员队伍建设，充实教育、文化、卫生、农牧科技、工程技术等人员力量，优先培养使用边境一线干部，统筹充实护边员、巡边员等岗位，鼓励边境地区高校毕业生返乡就业创业。
地方行动与政策成效分开记录
-/
def check_6de1e1ec983d_38 : Rule :=
  ⟨"自治区", ["实施"], "边境人才专项计划，加强边境乡镇公务员队伍建设，充实教育、文化、卫生、农牧科技、工程技术等人员力量，优先培养使用边境一线干部，统筹充实护边员、巡边员等岗位，鼓励边境地区高校毕业生返乡就业创业"⟩
theorem rule_6de1e1ec983d_38 (e : Evidence) (f : String → Fact) :
    ((review check_6de1e1ec983d_38 e).1 = .recorded ↔
      check_6de1e1ec983d_38.verbs ≠ [] ∧ e.scope check_6de1e1ec983d_38.context = .yes ∧
      e.sameSubject check_6de1e1ec983d_38.subject = .yes ∧
      ∀ v ∈ check_6de1e1ec983d_38.verbs, e.measure v check_6de1e1ec983d_38.subject = .yes) ∧
    review check_6de1e1ec983d_38 {e with outcome := f} = ((review check_6de1e1ec983d_38 e).1, f check_6de1e1ec983d_38.subject) :=
  ⟨recorded_iff check_6de1e1ec983d_38 e, outcome_independent check_6de1e1ec983d_38 e f⟩
example : tests check_6de1e1ec983d_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作。
地方行动与政策成效分开记录
-/
def check_fa0928595963_2 : Rule :=
  ⟨"常务委员会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照法定职权和法定程序举行会议、开展工作"⟩
theorem rule_fa0928595963_2 (e : Evidence) (f : String → Fact) :
    ((review check_fa0928595963_2 e).1 = .recorded ↔
      check_fa0928595963_2.verbs ≠ [] ∧ e.scope check_fa0928595963_2.context = .yes ∧
      e.sameSubject check_fa0928595963_2.subject = .yes ∧
      ∀ v ∈ check_fa0928595963_2.verbs, e.measure v check_fa0928595963_2.subject = .yes) ∧
    review check_fa0928595963_2 {e with outcome := f} = ((review check_fa0928595963_2 e).1, f check_fa0928595963_2.subject) :=
  ⟨recorded_iff check_fa0928595963_2 e, outcome_independent check_fa0928595963_2 e f⟩
example : tests check_fa0928595963_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三条（节选）　常务委员会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方行动与政策成效分开记录
-/
def check_fa0928595963_3 : Rule :=
  ⟨"常务委员会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益"⟩
theorem rule_fa0928595963_3 (e : Evidence) (f : String → Fact) :
    ((review check_fa0928595963_3 e).1 = .recorded ↔
      check_fa0928595963_3.verbs ≠ [] ∧ e.scope check_fa0928595963_3.context = .yes ∧
      e.sameSubject check_fa0928595963_3.subject = .yes ∧
      ∀ v ∈ check_fa0928595963_3.verbs, e.measure v check_fa0928595963_3.subject = .yes) ∧
    review check_fa0928595963_3 {e with outcome := f} = ((review check_fa0928595963_3 e).1, f check_fa0928595963_3.subject) :=
  ⟨recorded_iff check_fa0928595963_3 e, outcome_independent check_fa0928595963_3 e f⟩
example : tests check_fa0928595963_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二条（节选）　自治区人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，实行民主集中制原则，充分发扬民主，集体行使宪法和法律赋予的职权。
地方行动与政策成效分开记录
-/
def check_e0f536742ce6_2 : Rule :=
  ⟨"自治区人民代表大会", ["坚持"], "中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持和完善人民代表大会制度，实行民主集中制原则，充分发扬民主，集体行使宪法和法律赋予的职权"⟩
theorem rule_e0f536742ce6_2 (e : Evidence) (f : String → Fact) :
    ((review check_e0f536742ce6_2 e).1 = .recorded ↔
      check_e0f536742ce6_2.verbs ≠ [] ∧ e.scope check_e0f536742ce6_2.context = .yes ∧
      e.sameSubject check_e0f536742ce6_2.subject = .yes ∧
      ∀ v ∈ check_e0f536742ce6_2.verbs, e.measure v check_e0f536742ce6_2.subject = .yes) ∧
    review check_e0f536742ce6_2 {e with outcome := f} = ((review check_e0f536742ce6_2 e).1, f check_e0f536742ce6_2.subject) :=
  ⟨recorded_iff check_e0f536742ce6_2 e, outcome_independent check_e0f536742ce6_2 e f⟩
example : tests check_e0f536742ce6_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第三条（节选）　自治区人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_e0f536742ce6_3 : Rule :=
  ⟨"自治区人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_e0f536742ce6_3 (e : Evidence) (f : String → Fact) :
    ((review check_e0f536742ce6_3 e).1 = .recorded ↔
      check_e0f536742ce6_3.verbs ≠ [] ∧ e.scope check_e0f536742ce6_3.context = .yes ∧
      e.sameSubject check_e0f536742ce6_3.subject = .yes ∧
      ∀ v ∈ check_e0f536742ce6_3.verbs, e.measure v check_e0f536742ce6_3.subject = .yes) ∧
    review check_e0f536742ce6_3 {e with outcome := f} = ((review check_e0f536742ce6_3 e).1, f check_e0f536742ce6_3.subject) :=
  ⟨recorded_iff check_e0f536742ce6_3 e, outcome_independent check_e0f536742ce6_3 e f⟩
example : tests check_e0f536742ce6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第五十三条（节选）　自治区加强知识产权保护，完善知识产权综合管理和行政保护、司法保护、协同保护的体制机制，落实知识产权侵权惩罚性赔偿制度，建立健全知识产权纠纷多元化解决机制和知识产权维权援助机制，及时查处侵犯知识产权和制售假冒伪劣商品的行为，规范地理标志使用，遏制恶意诉讼、不正当竞争等行为，保护市场主体合法权益。
地方行动与政策成效分开记录
-/
def check_dcc6233eef38_53 : Rule :=
  ⟨"自治区", ["加强"], "知识产权保护，完善知识产权综合管理和行政保护、司法保护、协同保护的体制机制，落实知识产权侵权惩罚性赔偿制度，建立健全知识产权纠纷多元化解决机制和知识产权维权援助机制，及时查处侵犯知识产权和制售假冒伪劣商品的行为，规范地理标志使用，遏制恶意诉讼、不正当竞争等行为，保护市场主体合法权益"⟩
theorem rule_dcc6233eef38_53 (e : Evidence) (f : String → Fact) :
    ((review check_dcc6233eef38_53 e).1 = .recorded ↔
      check_dcc6233eef38_53.verbs ≠ [] ∧ e.scope check_dcc6233eef38_53.context = .yes ∧
      e.sameSubject check_dcc6233eef38_53.subject = .yes ∧
      ∀ v ∈ check_dcc6233eef38_53.verbs, e.measure v check_dcc6233eef38_53.subject = .yes) ∧
    review check_dcc6233eef38_53 {e with outcome := f} = ((review check_dcc6233eef38_53 e).1, f check_dcc6233eef38_53.subject) :=
  ⟨recorded_iff check_dcc6233eef38_53 e, outcome_independent check_dcc6233eef38_53 e f⟩
example : tests check_dcc6233eef38_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第三条（节选）　自治区建立政府主导、企业主责、行业自律和社会参与的工作机制。
地方行动与政策成效分开记录
-/
def check_9996afb87eda_3 : Rule :=
  ⟨"自治区", ["建立"], "政府主导、企业主责、行业自律和社会参与的工作机制"⟩
theorem rule_9996afb87eda_3 (e : Evidence) (f : String → Fact) :
    ((review check_9996afb87eda_3 e).1 = .recorded ↔
      check_9996afb87eda_3.verbs ≠ [] ∧ e.scope check_9996afb87eda_3.context = .yes ∧
      e.sameSubject check_9996afb87eda_3.subject = .yes ∧
      ∀ v ∈ check_9996afb87eda_3.verbs, e.measure v check_9996afb87eda_3.subject = .yes) ∧
    review check_9996afb87eda_3 {e with outcome := f} = ((review check_9996afb87eda_3 e).1, f check_9996afb87eda_3.subject) :=
  ⟨recorded_iff check_9996afb87eda_3 e, outcome_independent check_9996afb87eda_3 e f⟩
example : tests check_9996afb87eda_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第四十五条（节选）　自治区加强边境地区乡村振兴工作的考核和激励，巩固拓展脱贫攻坚成果，建立健全边境地区防止返贫动态监测和精准帮扶机制。
地方行动与政策成效分开记录
-/
def check_a6a525d62e0b_45 : Rule :=
  ⟨"自治区", ["加强"], "边境地区乡村振兴工作的考核和激励，巩固拓展脱贫攻坚成果，建立健全边境地区防止返贫动态监测和精准帮扶机制"⟩
theorem rule_a6a525d62e0b_45 (e : Evidence) (f : String → Fact) :
    ((review check_a6a525d62e0b_45 e).1 = .recorded ↔
      check_a6a525d62e0b_45.verbs ≠ [] ∧ e.scope check_a6a525d62e0b_45.context = .yes ∧
      e.sameSubject check_a6a525d62e0b_45.subject = .yes ∧
      ∀ v ∈ check_a6a525d62e0b_45.verbs, e.measure v check_a6a525d62e0b_45.subject = .yes) ∧
    review check_a6a525d62e0b_45 {e with outcome := f} = ((review check_a6a525d62e0b_45 e).1, f check_a6a525d62e0b_45.subject) :=
  ⟨recorded_iff check_a6a525d62e0b_45 e, outcome_independent check_a6a525d62e0b_45 e f⟩
example : tests check_a6a525d62e0b_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第四十六条（节选）　自治区加强边境地区法治建设，开展国家安全、涉外等方面的法治宣传教育，强化执法司法协作，加强涉外法治人才培养，提升涉外法律服务能力，加强边境贸易、旅游、生态保护等方面的法治保障。
地方行动与政策成效分开记录
-/
def check_a6a525d62e0b_46 : Rule :=
  ⟨"自治区", ["加强"], "边境地区法治建设，开展国家安全、涉外等方面的法治宣传教育，强化执法司法协作，加强涉外法治人才培养，提升涉外法律服务能力，加强边境贸易、旅游、生态保护等方面的法治保障"⟩
theorem rule_a6a525d62e0b_46 (e : Evidence) (f : String → Fact) :
    ((review check_a6a525d62e0b_46 e).1 = .recorded ↔
      check_a6a525d62e0b_46.verbs ≠ [] ∧ e.scope check_a6a525d62e0b_46.context = .yes ∧
      e.sameSubject check_a6a525d62e0b_46.subject = .yes ∧
      ∀ v ∈ check_a6a525d62e0b_46.verbs, e.measure v check_a6a525d62e0b_46.subject = .yes) ∧
    review check_a6a525d62e0b_46 {e with outcome := f} = ((review check_a6a525d62e0b_46 e).1, f check_a6a525d62e0b_46.subject) :=
  ⟨recorded_iff check_a6a525d62e0b_46 e, outcome_independent check_a6a525d62e0b_46 e f⟩
example : tests check_a6a525d62e0b_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第十三条（节选）　自治区全面实行河湖长制，划定河湖岸线保护范围，加强水源涵养能力建设，防范和治理水污染，保护江河、湖泊、饮用水水源地等水生态和水安全，守护好亚洲水塔。
地方行动与政策成效分开记录
-/
def check_a6481f2fc140_13 : Rule :=
  ⟨"自治区全面", ["实行"], "河湖长制，划定河湖岸线保护范围，加强水源涵养能力建设，防范和治理水污染，保护江河、湖泊、饮用水水源地等水生态和水安全，守护好亚洲水塔"⟩
theorem rule_a6481f2fc140_13 (e : Evidence) (f : String → Fact) :
    ((review check_a6481f2fc140_13 e).1 = .recorded ↔
      check_a6481f2fc140_13.verbs ≠ [] ∧ e.scope check_a6481f2fc140_13.context = .yes ∧
      e.sameSubject check_a6481f2fc140_13.subject = .yes ∧
      ∀ v ∈ check_a6481f2fc140_13.verbs, e.measure v check_a6481f2fc140_13.subject = .yes) ∧
    review check_a6481f2fc140_13 {e with outcome := f} = ((review check_a6481f2fc140_13 e).1, f check_a6481f2fc140_13.subject) :=
  ⟨recorded_iff check_a6481f2fc140_13 e, outcome_independent check_a6481f2fc140_13 e f⟩
example : tests check_a6481f2fc140_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十九条（节选）　自治区人民政府建立重点区域重污染天气监测预警机制。
地方行动与政策成效分开记录
-/
def check_1c5e40ec8ca9_19 : Rule :=
  ⟨"自治区人民政府", ["建立"], "重点区域重污染天气监测预警机制"⟩
theorem rule_1c5e40ec8ca9_19 (e : Evidence) (f : String → Fact) :
    ((review check_1c5e40ec8ca9_19 e).1 = .recorded ↔
      check_1c5e40ec8ca9_19.verbs ≠ [] ∧ e.scope check_1c5e40ec8ca9_19.context = .yes ∧
      e.sameSubject check_1c5e40ec8ca9_19.subject = .yes ∧
      ∀ v ∈ check_1c5e40ec8ca9_19.verbs, e.measure v check_1c5e40ec8ca9_19.subject = .yes) ∧
    review check_1c5e40ec8ca9_19 {e with outcome := f} = ((review check_1c5e40ec8ca9_19 e).1, f check_1c5e40ec8ca9_19.subject) :=
  ⟨recorded_iff check_1c5e40ec8ca9_19 e, outcome_independent check_1c5e40ec8ca9_19 e f⟩
example : tests check_1c5e40ec8ca9_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十三条（节选）　鼓励相关行业协会加强对生产经营单位安全生产工作的指导，提供安全生产管理和技术咨询等服务，推广应用安全生产的先进技术，提升行业安全生产水平。
地方行动与政策成效分开记录
-/
def check_c565314c7ae0_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "相关行业协会加强对生产经营单位安全生产工作的指导，提供安全生产管理和技术咨询等服务，推广应用安全生产的先进技术，提升行业安全生产水平"⟩
theorem rule_c565314c7ae0_13 (e : Evidence) (f : String → Fact) :
    ((review check_c565314c7ae0_13 e).1 = .recorded ↔
      check_c565314c7ae0_13.verbs ≠ [] ∧ e.scope check_c565314c7ae0_13.context = .yes ∧
      e.sameSubject check_c565314c7ae0_13.subject = .yes ∧
      ∀ v ∈ check_c565314c7ae0_13.verbs, e.measure v check_c565314c7ae0_13.subject = .yes) ∧
    review check_c565314c7ae0_13 {e with outcome := f} = ((review check_c565314c7ae0_13 e).1, f check_c565314c7ae0_13.subject) :=
  ⟨recorded_iff check_c565314c7ae0_13 e, outcome_independent check_c565314c7ae0_13 e f⟩
example : tests check_c565314c7ae0_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第七条（节选）　自治区建立健全国家安全重点领域和重要专项工作协调机制、跨部门会商工作机制以及地区之间、部门之间、军地之间国家安全协同联动机制，统筹推进国家安全工作。
地方行动与政策成效分开记录
-/
def check_c64de994d8bc_7 : Rule :=
  ⟨"自治区", ["建立健全"], "国家安全重点领域和重要专项工作协调机制、跨部门会商工作机制以及地区之间、部门之间、军地之间国家安全协同联动机制，统筹推进国家安全工作"⟩
theorem rule_c64de994d8bc_7 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_7 e).1 = .recorded ↔
      check_c64de994d8bc_7.verbs ≠ [] ∧ e.scope check_c64de994d8bc_7.context = .yes ∧
      e.sameSubject check_c64de994d8bc_7.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_7.verbs, e.measure v check_c64de994d8bc_7.subject = .yes) ∧
    review check_c64de994d8bc_7 {e with outcome := f} = ((review check_c64de994d8bc_7 e).1, f check_c64de994d8bc_7.subject) :=
  ⟨recorded_iff check_c64de994d8bc_7 e, outcome_independent check_c64de994d8bc_7 e f⟩
example : tests check_c64de994d8bc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十一条（节选）　自治区加强土地、森林、草原、河流、湖泊、湿地、冰川、野生动植物等自然资源的保护。
地方行动与政策成效分开记录
-/
def check_c64de994d8bc_21 : Rule :=
  ⟨"自治区", ["加强"], "土地、森林、草原、河流、湖泊、湿地、冰川、野生动植物等自然资源的保护"⟩
theorem rule_c64de994d8bc_21 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_21 e).1 = .recorded ↔
      check_c64de994d8bc_21.verbs ≠ [] ∧ e.scope check_c64de994d8bc_21.context = .yes ∧
      e.sameSubject check_c64de994d8bc_21.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_21.verbs, e.measure v check_c64de994d8bc_21.subject = .yes) ∧
    review check_c64de994d8bc_21 {e with outcome := f} = ((review check_c64de994d8bc_21 e).1, f check_c64de994d8bc_21.subject) :=
  ⟨recorded_iff check_c64de994d8bc_21 e, outcome_independent check_c64de994d8bc_21 e f⟩
example : tests check_c64de994d8bc_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十六条（节选）　自治区坚持预防为主、预防与应急相结合，建立健全公共安全风险预防控制体系，强化基层应急基础和力量，推动公共安全治理模式向事前预防转型；
地方行动与政策成效分开记录
-/
def check_c64de994d8bc_26 : Rule :=
  ⟨"自治区", ["坚持"], "预防为主、预防与应急相结合，建立健全公共安全风险预防控制体系，强化基层应急基础和力量，推动公共安全治理模式向事前预防转型"⟩
theorem rule_c64de994d8bc_26 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_26 e).1 = .recorded ↔
      check_c64de994d8bc_26.verbs ≠ [] ∧ e.scope check_c64de994d8bc_26.context = .yes ∧
      e.sameSubject check_c64de994d8bc_26.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_26.verbs, e.measure v check_c64de994d8bc_26.subject = .yes) ∧
    review check_c64de994d8bc_26 {e with outcome := f} = ((review check_c64de994d8bc_26 e).1, f check_c64de994d8bc_26.subject) :=
  ⟨recorded_iff check_c64de994d8bc_26 e, outcome_independent check_c64de994d8bc_26 e f⟩
example : tests check_c64de994d8bc_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十八条（节选）　自治区坚持以数据开发利用和产业发展促进数据安全、以数据安全保障数据开发利用和产业发展，加强数据安全治理体系建设，制定完善数据安全政策措施和地方标准，建立数据分类分级保护制度和风险评估、监测预警等机制，规范数据收集、提供、使用和处理活动，依法保障数据安全。
地方行动与政策成效分开记录
-/
def check_c64de994d8bc_28 : Rule :=
  ⟨"自治区", ["坚持"], "以数据开发利用和产业发展促进数据安全、以数据安全保障数据开发利用和产业发展，加强数据安全治理体系建设，制定完善数据安全政策措施和地方标准，建立数据分类分级保护制度和风险评估、监测预警等机制，规范数据收集、提供、使用和处理活动，依法保障数据安全"⟩
theorem rule_c64de994d8bc_28 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_28 e).1 = .recorded ↔
      check_c64de994d8bc_28.verbs ≠ [] ∧ e.scope check_c64de994d8bc_28.context = .yes ∧
      e.sameSubject check_c64de994d8bc_28.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_28.verbs, e.measure v check_c64de994d8bc_28.subject = .yes) ∧
    review check_c64de994d8bc_28 {e with outcome := f} = ((review check_c64de994d8bc_28 e).1, f check_c64de994d8bc_28.subject) :=
  ⟨recorded_iff check_c64de994d8bc_28 e, outcome_independent check_c64de994d8bc_28 e f⟩
example : tests check_c64de994d8bc_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十二条（节选）　自治区实行国家安全工作督促检查和责任追究制度，将落实国家安全责任情况作为领导班子和领导干部考核评价的内容。
地方行动与政策成效分开记录
-/
def check_c64de994d8bc_32 : Rule :=
  ⟨"自治区", ["实行"], "国家安全工作督促检查和责任追究制度，将落实国家安全责任情况作为领导班子和领导干部考核评价的内容"⟩
theorem rule_c64de994d8bc_32 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_32 e).1 = .recorded ↔
      check_c64de994d8bc_32.verbs ≠ [] ∧ e.scope check_c64de994d8bc_32.context = .yes ∧
      e.sameSubject check_c64de994d8bc_32.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_32.verbs, e.measure v check_c64de994d8bc_32.subject = .yes) ∧
    review check_c64de994d8bc_32 {e with outcome := f} = ((review check_c64de994d8bc_32 e).1, f check_c64de994d8bc_32.subject) :=
  ⟨recorded_iff check_c64de994d8bc_32 e, outcome_independent check_c64de994d8bc_32 e f⟩
example : tests check_c64de994d8bc_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第三十五条（节选）　自治区建立健全统一领导、协同联动、有序高效的国家安全危机管控机制，依法及时处置涉及国家安全的重大危机和突发事件。
地方行动与政策成效分开记录
-/
def check_c64de994d8bc_35 : Rule :=
  ⟨"自治区", ["建立健全"], "统一领导、协同联动、有序高效的国家安全危机管控机制，依法及时处置涉及国家安全的重大危机和突发事件"⟩
theorem rule_c64de994d8bc_35 (e : Evidence) (f : String → Fact) :
    ((review check_c64de994d8bc_35 e).1 = .recorded ↔
      check_c64de994d8bc_35.verbs ≠ [] ∧ e.scope check_c64de994d8bc_35.context = .yes ∧
      e.sameSubject check_c64de994d8bc_35.subject = .yes ∧
      ∀ v ∈ check_c64de994d8bc_35.verbs, e.measure v check_c64de994d8bc_35.subject = .yes) ∧
    review check_c64de994d8bc_35 {e with outcome := f} = ((review check_c64de994d8bc_35 e).1, f check_c64de994d8bc_35.subject) :=
  ⟨recorded_iff check_c64de994d8bc_35 e, outcome_independent check_c64de994d8bc_35 e f⟩
example : tests check_c64de994d8bc_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第四条（节选）　自治区依法实行无偿献血制度。
地方行动与政策成效分开记录
-/
def check_942944ab0fa6_4 : Rule :=
  ⟨"自治区依法", ["实行"], "无偿献血制度"⟩
theorem rule_942944ab0fa6_4 (e : Evidence) (f : String → Fact) :
    ((review check_942944ab0fa6_4 e).1 = .recorded ↔
      check_942944ab0fa6_4.verbs ≠ [] ∧ e.scope check_942944ab0fa6_4.context = .yes ∧
      e.sameSubject check_942944ab0fa6_4.subject = .yes ∧
      ∀ v ∈ check_942944ab0fa6_4.verbs, e.measure v check_942944ab0fa6_4.subject = .yes) ∧
    review check_942944ab0fa6_4 {e with outcome := f} = ((review check_942944ab0fa6_4 e).1, f check_942944ab0fa6_4.subject) :=
  ⟨recorded_iff check_942944ab0fa6_4 e, outcome_independent check_942944ab0fa6_4 e f⟩
example : tests check_942944ab0fa6_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二十七条（节选）　自治区支持科学利用草原，统筹草原生态保护与草原畜牧业发展，坚持生态优先、生产生态有机结合，坚持稳定总量、优化结构、提升效率，发展特色优势产业，促进草原增绿、畜牧业增效、农牧民增收，筑牢生态安全屏障，提高草原可持续发展能力，推进农牧区生产生活生态协同发展。
地方行动与政策成效分开记录
-/
def check_ba9b2324490a_27 : Rule :=
  ⟨"自治区", ["支持"], "科学利用草原，统筹草原生态保护与草原畜牧业发展，坚持生态优先、生产生态有机结合，坚持稳定总量、优化结构、提升效率，发展特色优势产业，促进草原增绿、畜牧业增效、农牧民增收，筑牢生态安全屏障，提高草原可持续发展能力，推进农牧区生产生活生态协同发展"⟩
theorem rule_ba9b2324490a_27 (e : Evidence) (f : String → Fact) :
    ((review check_ba9b2324490a_27 e).1 = .recorded ↔
      check_ba9b2324490a_27.verbs ≠ [] ∧ e.scope check_ba9b2324490a_27.context = .yes ∧
      e.sameSubject check_ba9b2324490a_27.subject = .yes ∧
      ∀ v ∈ check_ba9b2324490a_27.verbs, e.measure v check_ba9b2324490a_27.subject = .yes) ∧
    review check_ba9b2324490a_27 {e with outcome := f} = ((review check_ba9b2324490a_27 e).1, f check_ba9b2324490a_27.subject) :=
  ⟨recorded_iff check_ba9b2324490a_27 e, outcome_independent check_ba9b2324490a_27 e f⟩
example : tests check_ba9b2324490a_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十二条（节选）　自治区实施人才培养专项工程，加强科学技术人才队伍建设，健全政府、社会、单位多元化人才投入机制，引进和培养战略科学家、科技领军人才、青年科学技术人才、科技创新团队，打造规模适宜、结构合理、素质优良、特色鲜明的科学技术人才队伍。
地方行动与政策成效分开记录
-/
def check_54079843570b_32 : Rule :=
  ⟨"自治区", ["实施"], "人才培养专项工程，加强科学技术人才队伍建设，健全政府、社会、单位多元化人才投入机制，引进和培养战略科学家、科技领军人才、青年科学技术人才、科技创新团队，打造规模适宜、结构合理、素质优良、特色鲜明的科学技术人才队伍"⟩
theorem rule_54079843570b_32 (e : Evidence) (f : String → Fact) :
    ((review check_54079843570b_32 e).1 = .recorded ↔
      check_54079843570b_32.verbs ≠ [] ∧ e.scope check_54079843570b_32.context = .yes ∧
      e.sameSubject check_54079843570b_32.subject = .yes ∧
      ∀ v ∈ check_54079843570b_32.verbs, e.measure v check_54079843570b_32.subject = .yes) ∧
    review check_54079843570b_32 {e with outcome := f} = ((review check_54079843570b_32 e).1, f check_54079843570b_32.subject) :=
  ⟨recorded_iff check_54079843570b_32 e, outcome_independent check_54079843570b_32 e f⟩
example : tests check_54079843570b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第十四条（节选）　县级以上人民政府防汛抗旱指挥机构统筹协调有关成员单位建立和完善旱情监测网络和旱灾信息系统，加强干旱灾害监测，建立成员单位之间信息共享机制。
地方行动与政策成效分开记录
-/
def check_cc96109000b4_14 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构", ["统筹"], "协调有关成员单位建立和完善旱情监测网络和旱灾信息系统，加强干旱灾害监测，建立成员单位之间信息共享机制"⟩
theorem rule_cc96109000b4_14 (e : Evidence) (f : String → Fact) :
    ((review check_cc96109000b4_14 e).1 = .recorded ↔
      check_cc96109000b4_14.verbs ≠ [] ∧ e.scope check_cc96109000b4_14.context = .yes ∧
      e.sameSubject check_cc96109000b4_14.subject = .yes ∧
      ∀ v ∈ check_cc96109000b4_14.verbs, e.measure v check_cc96109000b4_14.subject = .yes) ∧
    review check_cc96109000b4_14 {e with outcome := f} = ((review check_cc96109000b4_14 e).1, f check_cc96109000b4_14.subject) :=
  ⟨recorded_iff check_cc96109000b4_14 e, outcome_independent check_cc96109000b4_14 e f⟩
example : tests check_cc96109000b4_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十三条（节选）　自治区推进各民族共同走向社会主义现代化，加快融入国家发展大局，落实差别化区域支持政策，提升人口素质、团结凝聚人心、培养造就人才，因地制宜发展新质生产力，实现经济社会高质量发展，推进各民族共同富裕，努力做到高原经济高质量发展走在全国前列。
地方行动与政策成效分开记录
-/
def check_a8e2555458c8_13 : Rule :=
  ⟨"自治区", ["推进"], "各民族共同走向社会主义现代化，加快融入国家发展大局，落实差别化区域支持政策，提升人口素质、团结凝聚人心、培养造就人才，因地制宜发展新质生产力，实现经济社会高质量发展，推进各民族共同富裕，努力做到高原经济高质量发展走在全国前列"⟩
theorem rule_a8e2555458c8_13 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_13 e).1 = .recorded ↔
      check_a8e2555458c8_13.verbs ≠ [] ∧ e.scope check_a8e2555458c8_13.context = .yes ∧
      e.sameSubject check_a8e2555458c8_13.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_13.verbs, e.measure v check_a8e2555458c8_13.subject = .yes) ∧
    review check_a8e2555458c8_13 {e with outcome := f} = ((review check_a8e2555458c8_13 e).1, f check_a8e2555458c8_13.subject) :=
  ⟨recorded_iff check_a8e2555458c8_13 e, outcome_independent check_a8e2555458c8_13 e f⟩
example : tests check_a8e2555458c8_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十四条（节选）　自治区加强各民族交往交流交融促进工作，完善政策举措，健全各民族干部与群众的结对认亲机制，加强各民族青少年交流、各族群众互嵌式发展、文化旅游促进各民族交往交流交融，构建互嵌式社会结构和社区环境，推动各族群众共建美好家园、共创美好未来。
地方行动与政策成效分开记录
-/
def check_a8e2555458c8_14 : Rule :=
  ⟨"自治区", ["加强"], "各民族交往交流交融促进工作，完善政策举措，健全各民族干部与群众的结对认亲机制，加强各民族青少年交流、各族群众互嵌式发展、文化旅游促进各民族交往交流交融，构建互嵌式社会结构和社区环境，推动各族群众共建美好家园、共创美好未来"⟩
theorem rule_a8e2555458c8_14 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_14 e).1 = .recorded ↔
      check_a8e2555458c8_14.verbs ≠ [] ∧ e.scope check_a8e2555458c8_14.context = .yes ∧
      e.sameSubject check_a8e2555458c8_14.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_14.verbs, e.measure v check_a8e2555458c8_14.subject = .yes) ∧
    review check_a8e2555458c8_14 {e with outcome := f} = ((review check_a8e2555458c8_14 e).1, f check_a8e2555458c8_14.subject) :=
  ⟨recorded_iff check_a8e2555458c8_14 e, outcome_independent check_a8e2555458c8_14 e f⟩
example : tests check_a8e2555458c8_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十五条（节选）　自治区发挥援藏体制机制优势，深化人才援藏，加强产业、项目、技术合作，协同推进人文交流，扩大西藏高校招收区外生源规模，鼓励和支持西藏户籍高校毕业生到区外就业创业，加强与援藏省市、央企及周边省市的劳务对接和劳务协作。
地方行动与政策成效分开记录
-/
def check_a8e2555458c8_15 : Rule :=
  ⟨"自治区", ["发挥"], "援藏体制机制优势，深化人才援藏，加强产业、项目、技术合作，协同推进人文交流，扩大西藏高校招收区外生源规模，鼓励和支持西藏户籍高校毕业生到区外就业创业，加强与援藏省市、央企及周边省市的劳务对接和劳务协作"⟩
theorem rule_a8e2555458c8_15 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_15 e).1 = .recorded ↔
      check_a8e2555458c8_15.verbs ≠ [] ∧ e.scope check_a8e2555458c8_15.context = .yes ∧
      e.sameSubject check_a8e2555458c8_15.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_15.verbs, e.measure v check_a8e2555458c8_15.subject = .yes) ∧
    review check_a8e2555458c8_15 {e with outcome := f} = ((review check_a8e2555458c8_15 e).1, f check_a8e2555458c8_15.subject) :=
  ⟨recorded_iff check_a8e2555458c8_15 e, outcome_independent check_a8e2555458c8_15 e f⟩
example : tests check_a8e2555458c8_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十六条（节选）　自治区提升民族事务治理体系和治理能力现代化水平，坚持和完善民族区域自治制度，坚持统一与自治相结合、民族因素与区域因素相结合，健全民族政策体系，依法治理民族事务，加强法治宣传教育，保障各族群众的合法权益，推动民族事务纳入共建共治共享的社会治理格局。
地方行动与政策成效分开记录
-/
def check_a8e2555458c8_16 : Rule :=
  ⟨"自治区", ["提升"], "民族事务治理体系和治理能力现代化水平，坚持和完善民族区域自治制度，坚持统一与自治相结合、民族因素与区域因素相结合，健全民族政策体系，依法治理民族事务，加强法治宣传教育，保障各族群众的合法权益，推动民族事务纳入共建共治共享的社会治理格局"⟩
theorem rule_a8e2555458c8_16 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_16 e).1 = .recorded ↔
      check_a8e2555458c8_16.verbs ≠ [] ∧ e.scope check_a8e2555458c8_16.context = .yes ∧
      e.sameSubject check_a8e2555458c8_16.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_16.verbs, e.measure v check_a8e2555458c8_16.subject = .yes) ∧
    review check_a8e2555458c8_16 {e with outcome := f} = ((review check_a8e2555458c8_16 e).1, f check_a8e2555458c8_16.subject) :=
  ⟨recorded_iff check_a8e2555458c8_16 e, outcome_independent check_a8e2555458c8_16 e f⟩
example : tests check_a8e2555458c8_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第十七条（节选）　自治区坚持我国宗教中国化方向，坚持“五个有利于”标准，依法管理宗教事务，完善宗教团体、宗教院校、宗教活动场所、宗教教职人员、宗教活动等法治化管理机制，支持宗教界加强自我教育、自我管理、自我约束，保障信教群众的合法权益，积极引导宗教与社会主义社会相适应。
地方行动与政策成效分开记录
-/
def check_a8e2555458c8_17 : Rule :=
  ⟨"自治区", ["坚持"], "我国宗教中国化方向，坚持“五个有利于”标准，依法管理宗教事务，完善宗教团体、宗教院校、宗教活动场所、宗教教职人员、宗教活动等法治化管理机制，支持宗教界加强自我教育、自我管理、自我约束，保障信教群众的合法权益，积极引导宗教与社会主义社会相适应"⟩
theorem rule_a8e2555458c8_17 (e : Evidence) (f : String → Fact) :
    ((review check_a8e2555458c8_17 e).1 = .recorded ↔
      check_a8e2555458c8_17.verbs ≠ [] ∧ e.scope check_a8e2555458c8_17.context = .yes ∧
      e.sameSubject check_a8e2555458c8_17.subject = .yes ∧
      ∀ v ∈ check_a8e2555458c8_17.verbs, e.measure v check_a8e2555458c8_17.subject = .yes) ∧
    review check_a8e2555458c8_17 {e with outcome := f} = ((review check_a8e2555458c8_17 e).1, f check_a8e2555458c8_17.subject) :=
  ⟨recorded_iff check_a8e2555458c8_17 e, outcome_independent check_a8e2555458c8_17 e f⟩
example : tests check_a8e2555458c8_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第五条（节选）　开展法治宣传教育是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_ea614c42eb4b_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "法治宣传教育是全社会的共同责任"⟩
theorem rule_ea614c42eb4b_5 (e : Evidence) (f : String → Fact) :
    ((review check_ea614c42eb4b_5 e).1 = .recorded ↔
      check_ea614c42eb4b_5.verbs ≠ [] ∧ e.scope check_ea614c42eb4b_5.context = .yes ∧
      e.sameSubject check_ea614c42eb4b_5.subject = .yes ∧
      ∀ v ∈ check_ea614c42eb4b_5.verbs, e.measure v check_ea614c42eb4b_5.subject = .yes) ∧
    review check_ea614c42eb4b_5 {e with outcome := f} = ((review check_ea614c42eb4b_5 e).1, f check_ea614c42eb4b_5.subject) :=
  ⟨recorded_iff check_ea614c42eb4b_5 e, outcome_independent check_ea614c42eb4b_5 e f⟩
example : tests check_ea614c42eb4b_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十二条（节选）　鼓励文物保护单位、宗教活动场所改进传统用火方式，推行炊事集中确保消防安全。
地方行动与政策成效分开记录
-/
def check_a62c00e7ea04_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "文物保护单位、宗教活动场所改进传统用火方式，推行炊事集中确保消防安全"⟩
theorem rule_a62c00e7ea04_42 (e : Evidence) (f : String → Fact) :
    ((review check_a62c00e7ea04_42 e).1 = .recorded ↔
      check_a62c00e7ea04_42.verbs ≠ [] ∧ e.scope check_a62c00e7ea04_42.context = .yes ∧
      e.sameSubject check_a62c00e7ea04_42.subject = .yes ∧
      ∀ v ∈ check_a62c00e7ea04_42.verbs, e.measure v check_a62c00e7ea04_42.subject = .yes) ∧
    review check_a62c00e7ea04_42 {e with outcome := f} = ((review check_a62c00e7ea04_42 e).1, f check_a62c00e7ea04_42.subject) :=
  ⟨recorded_iff check_a62c00e7ea04_42 e, outcome_independent check_a62c00e7ea04_42 e f⟩
example : tests check_a62c00e7ea04_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第十八条（节选）　自治区坚持生态优先、绿色发展，完善湿地保护制度，健全湿地保护政策支持和科技支撑机制，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一。
地方行动与政策成效分开记录
-/
def check_78fb7a790ec8_18 : Rule :=
  ⟨"自治区", ["坚持"], "生态优先、绿色发展，完善湿地保护制度，健全湿地保护政策支持和科技支撑机制，保障湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一"⟩
theorem rule_78fb7a790ec8_18 (e : Evidence) (f : String → Fact) :
    ((review check_78fb7a790ec8_18 e).1 = .recorded ↔
      check_78fb7a790ec8_18.verbs ≠ [] ∧ e.scope check_78fb7a790ec8_18.context = .yes ∧
      e.sameSubject check_78fb7a790ec8_18.subject = .yes ∧
      ∀ v ∈ check_78fb7a790ec8_18.verbs, e.measure v check_78fb7a790ec8_18.subject = .yes) ∧
    review check_78fb7a790ec8_18 {e with outcome := f} = ((review check_78fb7a790ec8_18 e).1, f check_78fb7a790ec8_18.subject) :=
  ⟨recorded_iff check_78fb7a790ec8_18 e, outcome_independent check_78fb7a790ec8_18 e f⟩
example : tests check_78fb7a790ec8_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第四条（节选）　自治区实行网络信息安全综合治理，建立党委领导、政府管理、部门负责、企业履责、社会监督、网民自律等多主体参与的网络信息安全综合治理体系。
地方行动与政策成效分开记录
-/
def check_40f5add89353_4 : Rule :=
  ⟨"自治区", ["实行"], "网络信息安全综合治理，建立党委领导、政府管理、部门负责、企业履责、社会监督、网民自律等多主体参与的网络信息安全综合治理体系"⟩
theorem rule_40f5add89353_4 (e : Evidence) (f : String → Fact) :
    ((review check_40f5add89353_4 e).1 = .recorded ↔
      check_40f5add89353_4.verbs ≠ [] ∧ e.scope check_40f5add89353_4.context = .yes ∧
      e.sameSubject check_40f5add89353_4.subject = .yes ∧
      ∀ v ∈ check_40f5add89353_4.verbs, e.measure v check_40f5add89353_4.subject = .yes) ∧
    review check_40f5add89353_4 {e with outcome := f} = ((review check_40f5add89353_4 e).1, f check_40f5add89353_4.subject) :=
  ⟨recorded_iff check_40f5add89353_4 e, outcome_independent check_40f5add89353_4 e f⟩
example : tests check_40f5add89353_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十八条（节选）　自治区加强职业化、专业化药品检查员队伍建设，配备满足检查工作要求的检查员，依法对药品研制、生产、经营等场所、活动进行合规确认和风险研判。
地方行动与政策成效分开记录
-/
def check_bcd8c72adc58_38 : Rule :=
  ⟨"自治区", ["加强"], "职业化、专业化药品检查员队伍建设，配备满足检查工作要求的检查员，依法对药品研制、生产、经营等场所、活动进行合规确认和风险研判"⟩
theorem rule_bcd8c72adc58_38 (e : Evidence) (f : String → Fact) :
    ((review check_bcd8c72adc58_38 e).1 = .recorded ↔
      check_bcd8c72adc58_38.verbs ≠ [] ∧ e.scope check_bcd8c72adc58_38.context = .yes ∧
      e.sameSubject check_bcd8c72adc58_38.subject = .yes ∧
      ∀ v ∈ check_bcd8c72adc58_38.verbs, e.measure v check_bcd8c72adc58_38.subject = .yes) ∧
    review check_bcd8c72adc58_38 {e with outcome := f} = ((review check_bcd8c72adc58_38 e).1, f check_bcd8c72adc58_38.subject) :=
  ⟨recorded_iff check_bcd8c72adc58_38 e, outcome_independent check_bcd8c72adc58_38 e f⟩
example : tests check_bcd8c72adc58_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
