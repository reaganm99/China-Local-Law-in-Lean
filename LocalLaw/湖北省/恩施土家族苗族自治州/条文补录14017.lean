import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第八条（节选）　州、县（市）人民政府应当建立传统村落、民族村寨保护和利用专家咨询制度，传统村落、民族村寨申报、认定、建设等重大事项应当组织专家开展咨询、论证。
同句分段核对义务与义务
-/
def check_d877b82cdf5d_8 : Rule :=
  ⟨⟨"州、县（市）人民政府", .duty, "建立传统村落、民族村寨保护和利用专家咨询制度"⟩, ⟨"传统村落、民族村寨申报、认定、建设等重大事项", .duty, "组织专家开展咨询、论证"⟩⟩
theorem rule_d877b82cdf5d_8 (a b : Evidence) :
    review check_d877b82cdf5d_8 a b =
      (interpret check_d877b82cdf5d_8.first.mode .yes, interpret check_d877b82cdf5d_8.second.mode .yes) ↔
      (a.applies check_d877b82cdf5d_8.first = .yes ∧ a.occurrence check_d877b82cdf5d_8.first = .yes) ∧
      (b.applies check_d877b82cdf5d_8.second = .yes ∧ b.occurrence check_d877b82cdf5d_8.second = .yes) :=
  review_iff check_d877b82cdf5d_8 a b
example : tests check_d877b82cdf5d_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十四条（节选）　乡（镇）人民政府应当自传统村落、民族村寨名录公布之日起一年内组织编制完成保护和利用方案，县（市）人民政府应当予以支持。
同句分段核对义务与义务
-/
def check_d877b82cdf5d_14 : Rule :=
  ⟨⟨"乡（镇）人民政府", .duty, "自传统村落、民族村寨名录公布之日起一年内组织编制完成保护和利用方案"⟩, ⟨"县（市）人民政府", .duty, "予以支持"⟩⟩
theorem rule_d877b82cdf5d_14 (a b : Evidence) :
    review check_d877b82cdf5d_14 a b =
      (interpret check_d877b82cdf5d_14.first.mode .yes, interpret check_d877b82cdf5d_14.second.mode .yes) ↔
      (a.applies check_d877b82cdf5d_14.first = .yes ∧ a.occurrence check_d877b82cdf5d_14.first = .yes) ∧
      (b.applies check_d877b82cdf5d_14.second = .yes ∧ b.occurrence check_d877b82cdf5d_14.second = .yes) :=
  review_iff check_d877b82cdf5d_14 a b
example : tests check_d877b82cdf5d_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十一条（节选）　传统村落、民族村寨风貌协调区应当保护好现有的自然景观环境，不得影响建设控制地带、核心保护区轮廓线和主要视线通廊。
同句分段核对义务与禁止
-/
def check_d877b82cdf5d_21 : Rule :=
  ⟨⟨"传统村落、民族村寨风貌协调区", .duty, "保护好现有的自然景观环境"⟩, ⟨"", .ban, "影响建设控制地带、核心保护区轮廓线和主要视线通廊"⟩⟩
theorem rule_d877b82cdf5d_21 (a b : Evidence) :
    review check_d877b82cdf5d_21 a b =
      (interpret check_d877b82cdf5d_21.first.mode .yes, interpret check_d877b82cdf5d_21.second.mode .yes) ↔
      (a.applies check_d877b82cdf5d_21.first = .yes ∧ a.occurrence check_d877b82cdf5d_21.first = .yes) ∧
      (b.applies check_d877b82cdf5d_21.second = .yes ∧ b.occurrence check_d877b82cdf5d_21.second = .yes) :=
  review_iff check_d877b82cdf5d_21 a b
example : tests check_d877b82cdf5d_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十三条（节选）　传统村落、民族村寨保护范围内所有建设项目应当经自然资源、住房城乡建设等主管部门批准后实施，批准前应当征求有关专业机构或者专家的意见。
同句分段核对义务与义务
-/
def check_d877b82cdf5d_23 : Rule :=
  ⟨⟨"传统村落、民族村寨保护范围内所有建设项目", .duty, "经自然资源、住房城乡建设等主管部门批准后实施"⟩, ⟨"批准前", .duty, "征求有关专业机构或者专家的意见"⟩⟩
theorem rule_d877b82cdf5d_23 (a b : Evidence) :
    review check_d877b82cdf5d_23 a b =
      (interpret check_d877b82cdf5d_23.first.mode .yes, interpret check_d877b82cdf5d_23.second.mode .yes) ↔
      (a.applies check_d877b82cdf5d_23.first = .yes ∧ a.occurrence check_d877b82cdf5d_23.first = .yes) ∧
      (b.applies check_d877b82cdf5d_23.second = .yes ∧ b.occurrence check_d877b82cdf5d_23.second = .yes) :=
  review_iff check_d877b82cdf5d_23 a b
example : tests check_d877b82cdf5d_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十九条（节选）　爱卫会应当建立投诉举报制度，公开投诉举报方式，负责受理投诉举报的主管部门应当依法核实并处理。
同句分段核对义务与义务
-/
def check_5dcd7165284e_29 : Rule :=
  ⟨⟨"爱卫会", .duty, "建立投诉举报制度，公开投诉举报方式"⟩, ⟨"负责受理投诉举报的主管部门", .duty, "依法核实并处理"⟩⟩
theorem rule_5dcd7165284e_29 (a b : Evidence) :
    review check_5dcd7165284e_29 a b =
      (interpret check_5dcd7165284e_29.first.mode .yes, interpret check_5dcd7165284e_29.second.mode .yes) ↔
      (a.applies check_5dcd7165284e_29.first = .yes ∧ a.occurrence check_5dcd7165284e_29.first = .yes) ∧
      (b.applies check_5dcd7165284e_29.second = .yes ∧ b.occurrence check_5dcd7165284e_29.second = .yes) :=
  review_iff check_5dcd7165284e_29 a b
example : tests check_5dcd7165284e_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十条（节选）　州人民政府应当支持、培育硒产品品牌建设，应当引导和支持硒产品生产经营者创建、使用、维护自主品牌。
同句分段核对义务与义务
-/
def check_8aceb647e993_20 : Rule :=
  ⟨⟨"州人民政府", .duty, "支持、培育硒产品品牌建设"⟩, ⟨"", .duty, "引导和支持硒产品生产经营者创建、使用、维护自主品牌"⟩⟩
theorem rule_8aceb647e993_20 (a b : Evidence) :
    review check_8aceb647e993_20 a b =
      (interpret check_8aceb647e993_20.first.mode .yes, interpret check_8aceb647e993_20.second.mode .yes) ↔
      (a.applies check_8aceb647e993_20.first = .yes ∧ a.occurrence check_8aceb647e993_20.first = .yes) ∧
      (b.applies check_8aceb647e993_20.second = .yes ∧ b.occurrence check_8aceb647e993_20.second = .yes) :=
  review_iff check_8aceb647e993_20 a b
example : tests check_8aceb647e993_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十四条（节选）　一级保护区内不得新增农业种植和经济林种植，已有的应当退耕复绿。
同句分段核对禁止与义务
-/
def check_ed6b243ef825_14 : Rule :=
  ⟨⟨"一级保护区内", .ban, "新增农业种植和经济林种植"⟩, ⟨"已有的", .duty, "退耕复绿"⟩⟩
theorem rule_ed6b243ef825_14 (a b : Evidence) :
    review check_ed6b243ef825_14 a b =
      (interpret check_ed6b243ef825_14.first.mode .yes, interpret check_ed6b243ef825_14.second.mode .yes) ↔
      (a.applies check_ed6b243ef825_14.first = .yes ∧ a.occurrence check_ed6b243ef825_14.first = .yes) ∧
      (b.applies check_ed6b243ef825_14.second = .yes ∧ b.occurrence check_ed6b243ef825_14.second = .yes) :=
  review_iff check_ed6b243ef825_14 a b
example : tests check_ed6b243ef825_14 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
