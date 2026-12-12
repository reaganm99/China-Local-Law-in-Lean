import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第十七条（节选）　国家机关、事业单位应当模范遵守控制吸烟有关规定,积极开展控制吸烟工作。机关事务管理机构应当对其所管理的办公以及公共服务场所加强控制吸烟宣传、教育和管理工作。
两项义务分句核对
-/
def check_7fbaf7880c02_17 : Rule :=
  ⟨⟨"国家机关、事业单位", .must, "模范遵守控制吸烟有关规定,积极开展控制吸烟工作"⟩, ⟨"机关事务管理机构", .must, "对其所管理的办公以及公共服务场所加强控制吸烟宣传、教育和管理工作"⟩⟩
theorem rule_7fbaf7880c02_17 (e : Evidence) :
    review check_7fbaf7880c02_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7fbaf7880c02_17.first = .yes ∧ e.happened true check_7fbaf7880c02_17.first = desired .must) ∧
      (e.applies false check_7fbaf7880c02_17.second = .yes ∧ e.happened false check_7fbaf7880c02_17.second = desired .must) :=
  both_iff check_7fbaf7880c02_17 e
example : tests check_7fbaf7880c02_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第十九条（节选）　建设单位和勘察、设计、施工、监理等单位应当明确责任人，依法承担工程质量和安全生产相关责任。农村公路建设单位应当在施工现场设置安全警示标志和质量责任公示牌，公示有关责任单位、责任人、主要质量控制指标和质量举报电话。
两项义务分句核对
-/
def check_70255d153d62_19 : Rule :=
  ⟨⟨"建设单位和勘察、设计、施工、监理等单位", .must, "明确责任人，依法承担工程质量和安全生产相关责任"⟩, ⟨"农村公路建设单位", .must, "在施工现场设置安全警示标志和质量责任公示牌，公示有关责任单位、责任人、主要质量控制指标和质量举报电话"⟩⟩
theorem rule_70255d153d62_19 (e : Evidence) :
    review check_70255d153d62_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_70255d153d62_19.first = .yes ∧ e.happened true check_70255d153d62_19.first = desired .must) ∧
      (e.applies false check_70255d153d62_19.second = .yes ∧ e.happened false check_70255d153d62_19.second = desired .must) :=
  both_iff check_70255d153d62_19 e
example : tests check_70255d153d62_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第二十二条（节选）　新闻媒体应当经常开展有关志愿服务的公益性宣传。学校应当鼓励和组织学生参加志愿服务活动。
两项义务分句核对
-/
def check_1798c800d825_22 : Rule :=
  ⟨⟨"新闻媒体", .must, "经常开展有关志愿服务的公益性宣传"⟩, ⟨"学校", .must, "鼓励和组织学生参加志愿服务活动"⟩⟩
theorem rule_1798c800d825_22 (e : Evidence) :
    review check_1798c800d825_22 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1798c800d825_22.first = .yes ∧ e.happened true check_1798c800d825_22.first = desired .must) ∧
      (e.applies false check_1798c800d825_22.second = .yes ∧ e.happened false check_1798c800d825_22.second = desired .must) :=
  both_iff check_1798c800d825_22 e
example : tests check_1798c800d825_22 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十五条（节选）　市和区、县（市）人民政府及其有关部门应当完善环境卫生、交通出行、文化体育等公共服务设施和无障碍设施，为文明行为促进提供条件。市和区、县（市）财政部门应当在公共财政支出中统筹安排资金保障各类文明建设。
两项义务分句核对
-/
def check_6f77528500ac_35 : Rule :=
  ⟨⟨"市和区、县（市）人民政府及其有关部门", .must, "完善环境卫生、交通出行、文化体育等公共服务设施和无障碍设施，为文明行为促进提供条件"⟩, ⟨"市和区、县（市）财政部门", .must, "在公共财政支出中统筹安排资金保障各类文明建设"⟩⟩
theorem rule_6f77528500ac_35 (e : Evidence) :
    review check_6f77528500ac_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6f77528500ac_35.first = .yes ∧ e.happened true check_6f77528500ac_35.first = desired .must) ∧
      (e.applies false check_6f77528500ac_35.second = .yes ∧ e.happened false check_6f77528500ac_35.second = desired .must) :=
  both_iff check_6f77528500ac_35 e
example : tests check_6f77528500ac_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
