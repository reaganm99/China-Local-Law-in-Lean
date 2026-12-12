import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第十七条（节选）　支持地方商业银行和农村中小金融机构为其所在地的小型微型企业提供金融服务，促进小型微型企业的创办和发展。
单项政策用词核对
-/
def check_b953d58365b5_17 : Rule :=
  ⟨"", "地方商业银行和农村中小金融机构为其所在地的小型微型企业提供金融服务，促进小型微型企业的创办和发展", .support, none⟩
theorem rule_b953d58365b5_17 (e : Evidence) (t : Term) :
    review check_b953d58365b5_17 e t = .stated ↔
    e.applies check_b953d58365b5_17 = .yes ∧ e.matchesTopic check_b953d58365b5_17 = .yes ∧
    (t = check_b953d58365b5_17.main ∨ check_b953d58365b5_17.paired = some t) :=
  stated_iff check_b953d58365b5_17 e t
example : tests check_b953d58365b5_17 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十九条（节选）　鼓励和支持企业拓宽直接融资渠道，推动符合条件的企业赴境内外资本市场融资，通过多种形式实施债券融资。
两项政策用词核对
-/
def check_abfeea60a4d5_29 : Rule :=
  ⟨"", "企业拓宽直接融资渠道，推动符合条件的企业赴境内外资本市场融资，通过多种形式实施债券融资", .encourage, (some .support)⟩
theorem rule_abfeea60a4d5_29 (e : Evidence) (t : Term) :
    review check_abfeea60a4d5_29 e t = .stated ↔
    e.applies check_abfeea60a4d5_29 = .yes ∧ e.matchesTopic check_abfeea60a4d5_29 = .yes ∧
    (t = check_abfeea60a4d5_29.main ∨ check_abfeea60a4d5_29.paired = some t) :=
  stated_iff check_abfeea60a4d5_29 e t
example : tests check_abfeea60a4d5_29 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第五十九条（节选）　鼓励通过依法签订长期养护合同等方式，引导养护企业加大投入，提高养护水平。
单项政策用词核对
-/
def check_831da815302e_59 : Rule :=
  ⟨"", "通过依法签订长期养护合同等方式，引导养护企业加大投入，提高养护水平", .encourage, none⟩
theorem rule_831da815302e_59 (e : Evidence) (t : Term) :
    review check_831da815302e_59 e t = .stated ↔
    e.applies check_831da815302e_59 = .yes ∧ e.matchesTopic check_831da815302e_59 = .yes ∧
    (t = check_831da815302e_59.main ∨ check_831da815302e_59.paired = some t) :=
  stated_iff check_831da815302e_59 e t
example : tests check_831da815302e_59 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第六条（节选）　鼓励公民、法人和其他组织参与控制性详细规划的制定。
单项政策用词核对
-/
def check_466bca7dd46a_6 : Rule :=
  ⟨"", "公民、法人和其他组织参与控制性详细规划的制定", .encourage, none⟩
theorem rule_466bca7dd46a_6 (e : Evidence) (t : Term) :
    review check_466bca7dd46a_6 e t = .stated ↔
    e.applies check_466bca7dd46a_6 = .yes ∧ e.matchesTopic check_466bca7dd46a_6 = .yes ∧
    (t = check_466bca7dd46a_6.main ∨ check_466bca7dd46a_6.paired = some t) :=
  stated_iff check_466bca7dd46a_6 e t
example : tests check_466bca7dd46a_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十四条（节选）　鼓励企业增加就业岗位，安置失业人员和残疾人就业。
单项政策用词核对
-/
def check_57e3d3b5b0ff_14 : Rule :=
  ⟨"", "企业增加就业岗位，安置失业人员和残疾人就业", .encourage, none⟩
theorem rule_57e3d3b5b0ff_14 (e : Evidence) (t : Term) :
    review check_57e3d3b5b0ff_14 e t = .stated ↔
    e.applies check_57e3d3b5b0ff_14 = .yes ∧ e.matchesTopic check_57e3d3b5b0ff_14 = .yes ∧
    (t = check_57e3d3b5b0ff_14.main ∨ check_57e3d3b5b0ff_14.paired = some t) :=
  stated_iff check_57e3d3b5b0ff_14 e t
example : tests check_57e3d3b5b0ff_14 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第三十四条（节选）　鼓励其他就业服务机构为残疾人就业提供免费服务。
单项政策用词核对
-/
def check_2d81521eaaf1_34 : Rule :=
  ⟨"", "其他就业服务机构为残疾人就业提供免费服务", .encourage, none⟩
theorem rule_2d81521eaaf1_34 (e : Evidence) (t : Term) :
    review check_2d81521eaaf1_34 e t = .stated ↔
    e.applies check_2d81521eaaf1_34 = .yes ∧ e.matchesTopic check_2d81521eaaf1_34 = .yes ∧
    (t = check_2d81521eaaf1_34.main ∨ check_2d81521eaaf1_34.paired = some t) :=
  stated_iff check_2d81521eaaf1_34 e t
example : tests check_2d81521eaaf1_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第十九条（节选）　鼓励从事水产养殖的个人建立水产品生产记录。
单项政策用词核对
-/
def check_1aa3b7c3a431_19 : Rule :=
  ⟨"", "从事水产养殖的个人建立水产品生产记录", .encourage, none⟩
theorem rule_1aa3b7c3a431_19 (e : Evidence) (t : Term) :
    review check_1aa3b7c3a431_19 e t = .stated ↔
    e.applies check_1aa3b7c3a431_19 = .yes ∧ e.matchesTopic check_1aa3b7c3a431_19 = .yes ∧
    (t = check_1aa3b7c3a431_19.main ∨ check_1aa3b7c3a431_19.paired = some t) :=
  stated_iff check_1aa3b7c3a431_19 e t
example : tests check_1aa3b7c3a431_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十五条（节选）　鼓励环境卫生、餐饮、文化和旅游、再生资源回收利用、物业服务等相关行业协会制定行业生活垃圾管理自律规范，开展本行业内的生活垃圾减量、分类的评价和培训，引导并督促会员单位参与生活垃圾减量、分类有关工作。
单项政策用词核对
-/
def check_65e1f07e5d9b_45 : Rule :=
  ⟨"", "环境卫生、餐饮、文化和旅游、再生资源回收利用、物业服务等相关行业协会制定行业生活垃圾管理自律规范，开展本行业内的生活垃圾减量、分类的评价和培训，引导并督促会员单位参与生活垃圾减量、分类有关工作", .encourage, none⟩
theorem rule_65e1f07e5d9b_45 (e : Evidence) (t : Term) :
    review check_65e1f07e5d9b_45 e t = .stated ↔
    e.applies check_65e1f07e5d9b_45 = .yes ∧ e.matchesTopic check_65e1f07e5d9b_45 = .yes ∧
    (t = check_65e1f07e5d9b_45.main ∨ check_65e1f07e5d9b_45.paired = some t) :=
  stated_iff check_65e1f07e5d9b_45 e t
example : tests check_65e1f07e5d9b_45 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十六条（节选）　鼓励村民委员会制定村规民约，督促引导村民参与生活垃圾的源头减量和分类投放等活动。
单项政策用词核对
-/
def check_65e1f07e5d9b_56 : Rule :=
  ⟨"", "村民委员会制定村规民约，督促引导村民参与生活垃圾的源头减量和分类投放等活动", .encourage, none⟩
theorem rule_65e1f07e5d9b_56 (e : Evidence) (t : Term) :
    review check_65e1f07e5d9b_56 e t = .stated ↔
    e.applies check_65e1f07e5d9b_56 = .yes ∧ e.matchesTopic check_65e1f07e5d9b_56 = .yes ∧
    (t = check_65e1f07e5d9b_56.main ∨ check_65e1f07e5d9b_56.paired = some t) :=
  stated_iff check_65e1f07e5d9b_56 e t
example : tests check_65e1f07e5d9b_56 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第十七条（节选）　鼓励居民委员会、村民委员会在居民公约、村规民约中规定禁毒的内容，加强对本区域内居民、村民和流动人口的禁毒宣传教育。
单项政策用词核对
-/
def check_e7b1b9dea823_17 : Rule :=
  ⟨"", "居民委员会、村民委员会在居民公约、村规民约中规定禁毒的内容，加强对本区域内居民、村民和流动人口的禁毒宣传教育", .encourage, none⟩
theorem rule_e7b1b9dea823_17 (e : Evidence) (t : Term) :
    review check_e7b1b9dea823_17 e t = .stated ↔
    e.applies check_e7b1b9dea823_17 = .yes ∧ e.matchesTopic check_e7b1b9dea823_17 = .yes ∧
    (t = check_e7b1b9dea823_17.main ∨ check_e7b1b9dea823_17.paired = some t) :=
  stated_iff check_e7b1b9dea823_17 e t
example : tests check_e7b1b9dea823_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
