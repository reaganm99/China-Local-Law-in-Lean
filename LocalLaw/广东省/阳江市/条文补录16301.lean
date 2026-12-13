import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第十七条（节选）　建设工程施工、预拌混凝土和砂浆生产应当符合下列扬尘污染防治规定：（一）在施工工地配备扬尘污染防治管理人员，按日记录包括覆盖面积、出场洗车次数、洒水次数等内容的扬尘污染防治措施实施情况；（二）施工工地边界按照相关技术标准规定设置硬质、连续的密闭围挡（墙）并进行维护，采取覆盖、洒水、喷雾、冲洗地面、分段作业、择时施工等防尘措施；对于特殊地点无法设置围挡（墙）的，设置警示牌，并采取有效的扬尘污染防治措施；
按引导语核对前两项义务
-/
def check_d72094e7abe1_17 : Rule :=
  ⟨"建设工程施工、预拌混凝土和砂浆生产应当符合下列扬尘污染防治规定", .must, "在施工工地配备扬尘污染防治管理人员，按日记录包括覆盖面积、出场洗车次数、洒水次数等内容的扬尘污染防治措施实施情况", "施工工地边界按照相关技术标准规定设置硬质、连续的密闭围挡（墙）并进行维护，采取覆盖、洒水、喷雾、冲洗地面、分段作业、择时施工等防尘措施；对于特殊地点无法设置围挡（墙）的，设置警示牌，并采取有效的扬尘污染防治措施"⟩
theorem rule_d72094e7abe1_17 (e : Evidence) (i : Position) :
    review check_d72094e7abe1_17 e i = .fulfilled ↔
    e.applies check_d72094e7abe1_17 i (words check_d72094e7abe1_17 i) = .yes ∧
    e.fact check_d72094e7abe1_17 i (words check_d72094e7abe1_17 i) = .yes :=
  positive_iff check_d72094e7abe1_17 e i
example : tests check_d72094e7abe1_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第十七条（节选）　在维护学校秩序方面，自觉遵守下列行为规范：（一）学校、幼儿园等教育机构应当坚持立德树人，制定校园文明行为规范，培养学生文明行为意识，形成优良校风、教风和学风，防止校园欺凌现象发生，保障学生生命安全和身心健康；（二）教育工作者应当遵守教师职业道德规范，秉承良好师德师风，不侮辱、谩骂、体罚学生；
按引导语核对前两项的归属
-/
def check_f9df0532b0de_17 : Rule :=
  ⟨"在维护学校秩序方面，自觉遵守下列行为规范", .member, "学校、幼儿园等教育机构应当坚持立德树人，制定校园文明行为规范，培养学生文明行为意识，形成优良校风、教风和学风，防止校园欺凌现象发生，保障学生生命安全和身心健康", "教育工作者应当遵守教师职业道德规范，秉承良好师德师风，不侮辱、谩骂、体罚学生"⟩
theorem rule_f9df0532b0de_17 (e : Evidence) (i : Position) :
    review check_f9df0532b0de_17 e i = .listed ↔
    e.applies check_f9df0532b0de_17 i (words check_f9df0532b0de_17 i) = .yes ∧
    e.fact check_f9df0532b0de_17 i (words check_f9df0532b0de_17 i) = .yes :=
  positive_iff check_f9df0532b0de_17 e i
example : tests check_f9df0532b0de_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十条（节选）　在保护生态环境方面，自觉遵守下列行为规范：（一）积极参与生活垃圾减量分类，减少垃圾生成，按规定分类投放生活垃圾；（二）保护水体环境，不向海洋、河流、湖泊、库塘等水体和沿岸丢弃废弃物及违法排放污染物；
按引导语核对前两项的归属
-/
def check_f9df0532b0de_20 : Rule :=
  ⟨"在保护生态环境方面，自觉遵守下列行为规范", .member, "积极参与生活垃圾减量分类，减少垃圾生成，按规定分类投放生活垃圾", "保护水体环境，不向海洋、河流、湖泊、库塘等水体和沿岸丢弃废弃物及违法排放污染物"⟩
theorem rule_f9df0532b0de_20 (e : Evidence) (i : Position) :
    review check_f9df0532b0de_20 e i = .listed ↔
    e.applies check_f9df0532b0de_20 i (words check_f9df0532b0de_20 i) = .yes ∧
    e.fact check_f9df0532b0de_20 i (words check_f9df0532b0de_20 i) = .yes :=
  positive_iff check_f9df0532b0de_20 e i
example : tests check_f9df0532b0de_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
