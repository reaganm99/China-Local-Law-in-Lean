import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第二十四条（节选）　鼓励焦化企业进行干熄焦改造，实施焦炉煤气精脱硫，采用成熟先进的污染防治技术控制焦炉炉体无组织排放。
单项政策用词核对
-/
def check_53686dbd0bf8_24 : Rule :=
  ⟨"", "焦化企业进行干熄焦改造，实施焦炉煤气精脱硫，采用成熟先进的污染防治技术控制焦炉炉体无组织排放", .encourage, none⟩
theorem rule_53686dbd0bf8_24 (e : Evidence) (t : Term) :
    review check_53686dbd0bf8_24 e t = .stated ↔
    e.applies check_53686dbd0bf8_24 = .yes ∧ e.matchesTopic check_53686dbd0bf8_24 = .yes ∧
    (t = check_53686dbd0bf8_24.main ∨ check_53686dbd0bf8_24.paired = some t) :=
  stated_iff check_53686dbd0bf8_24 e t
example : tests check_53686dbd0bf8_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第三十五条（节选）　鼓励和支持高等学校、科研院所以及其他事业单位根据工作需要设置特设岗位或者流动岗位引进急需紧缺的专业人才，引进人才不受岗位总量、最高等级、结构比例限制。
两项政策用词核对
-/
def check_1ae0a7d47f2d_35 : Rule :=
  ⟨"", "高等学校、科研院所以及其他事业单位根据工作需要设置特设岗位或者流动岗位引进急需紧缺的专业人才，引进人才不受岗位总量、最高等级、结构比例限制", .encourage, (some .support)⟩
theorem rule_1ae0a7d47f2d_35 (e : Evidence) (t : Term) :
    review check_1ae0a7d47f2d_35 e t = .stated ↔
    e.applies check_1ae0a7d47f2d_35 = .yes ∧ e.matchesTopic check_1ae0a7d47f2d_35 = .yes ∧
    (t = check_1ae0a7d47f2d_35.main ∨ check_1ae0a7d47f2d_35.paired = some t) :=
  stated_iff check_1ae0a7d47f2d_35 e t
example : tests check_1ae0a7d47f2d_35 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第四十三条（节选）　鼓励通过政府购买服务、政府与社会资本合作等方式，引导各类市场主体参与生活垃圾源头减量和收集、运输、处理等活动。
单项政策用词核对
-/
def check_e14b1fca1121_43 : Rule :=
  ⟨"", "通过政府购买服务、政府与社会资本合作等方式，引导各类市场主体参与生活垃圾源头减量和收集、运输、处理等活动", .encourage, none⟩
theorem rule_e14b1fca1121_43 (e : Evidence) (t : Term) :
    review check_e14b1fca1121_43 e t = .stated ↔
    e.applies check_e14b1fca1121_43 = .yes ∧ e.matchesTopic check_e14b1fca1121_43 = .yes ∧
    (t = check_e14b1fca1121_43.main ∨ check_e14b1fca1121_43.paired = some t) :=
  stated_iff check_e14b1fca1121_43 e t
example : tests check_e14b1fca1121_43 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第十五条（节选）　鼓励基层群众性自治组织协助旗县级人民政府及其有关部门，依法采集老旧小区无障碍设施改造需求信息及相关数据。
单项政策用词核对
-/
def check_98fb0441b9e6_15 : Rule :=
  ⟨"", "基层群众性自治组织协助旗县级人民政府及其有关部门，依法采集老旧小区无障碍设施改造需求信息及相关数据", .encourage, none⟩
theorem rule_98fb0441b9e6_15 (e : Evidence) (t : Term) :
    review check_98fb0441b9e6_15 e t = .stated ↔
    e.applies check_98fb0441b9e6_15 = .yes ∧ e.matchesTopic check_98fb0441b9e6_15 = .yes ∧
    (t = check_98fb0441b9e6_15.main ∨ check_98fb0441b9e6_15.paired = some t) :=
  stated_iff check_98fb0441b9e6_15 e t
example : tests check_98fb0441b9e6_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第四十条（节选）　鼓励其他房地产开发项目执行绿色建筑标准，建设绿色生态居住小区。
单项政策用词核对
-/
def check_10b765ff0dd5_40 : Rule :=
  ⟨"", "其他房地产开发项目执行绿色建筑标准，建设绿色生态居住小区", .encourage, none⟩
theorem rule_10b765ff0dd5_40 (e : Evidence) (t : Term) :
    review check_10b765ff0dd5_40 e t = .stated ↔
    e.applies check_10b765ff0dd5_40 = .yes ∧ e.matchesTopic check_10b765ff0dd5_40 = .yes ∧
    (t = check_10b765ff0dd5_40.main ∨ check_10b765ff0dd5_40.paired = some t) :=
  stated_iff check_10b765ff0dd5_40 e t
example : tests check_10b765ff0dd5_40 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第三十六条（节选）　鼓励单位和个人在自愿的前提下，捐资或者以其他形式开展公益性的治沙活动。
单项政策用词核对
-/
def check_25760ed43daa_36 : Rule :=
  ⟨"", "单位和个人在自愿的前提下，捐资或者以其他形式开展公益性的治沙活动", .encourage, none⟩
theorem rule_25760ed43daa_36 (e : Evidence) (t : Term) :
    review check_25760ed43daa_36 e t = .stated ↔
    e.applies check_25760ed43daa_36 = .yes ∧ e.matchesTopic check_25760ed43daa_36 = .yes ∧
    (t = check_25760ed43daa_36.main ∨ check_25760ed43daa_36.paired = some t) :=
  stated_iff check_25760ed43daa_36 e t
example : tests check_25760ed43daa_36 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
