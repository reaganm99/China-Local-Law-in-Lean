import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第十六条（节选）　鼓励对严重精神障碍患者负有监护职责的个人或者组织购买监护责任补偿保险。
鼓励事项
-/
def check_4941c8b91a10_16 : Rule := ⟨.encourage, "", none, "对严重精神障碍患者负有监护职责的个人或者组织购买监护责任补偿保险"⟩
theorem rule_4941c8b91a10_16 (e : Evidence) (c : Claim) :
    review check_4941c8b91a10_16 e c = .matchesText ↔ applies check_4941c8b91a10_16 e c :=
  matches_iff check_4941c8b91a10_16 e c
example : tests check_4941c8b91a10_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第五条（节选）　鼓励、支持社会主体参与乡村清洁基础设施建设、运营管理和废弃物资源化利用。
鼓励与支持事项
-/
def check_7eb5eaa6fd6e_5 : Rule := ⟨.both, "", none, "社会主体参与乡村清洁基础设施建设、运营管理和废弃物资源化利用"⟩
theorem rule_7eb5eaa6fd6e_5 (e : Evidence) (c : Claim) :
    review check_7eb5eaa6fd6e_5 e c = .matchesText ↔ applies check_7eb5eaa6fd6e_5 e c :=
  matches_iff check_7eb5eaa6fd6e_5 e c
example : tests check_7eb5eaa6fd6e_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第七条（节选）　支持家庭承担养老功能。
支持事项
-/
def check_05e5cb713eb2_7 : Rule := ⟨.support, "", none, "家庭承担养老功能"⟩
theorem rule_05e5cb713eb2_7 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_7 e c = .matchesText ↔ applies check_05e5cb713eb2_7 e c :=
  matches_iff check_05e5cb713eb2_7 e c
example : tests check_05e5cb713eb2_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十一条（节选）　支持为老年人提供家庭适老化及无障碍改造、适老性产品安装、康复辅助器具配备和使用指导等服务。
支持事项
-/
def check_05e5cb713eb2_11 : Rule := ⟨.support, "", none, "为老年人提供家庭适老化及无障碍改造、适老性产品安装、康复辅助器具配备和使用指导等服务"⟩
theorem rule_05e5cb713eb2_11 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_11 e c = .matchesText ↔ applies check_05e5cb713eb2_11 e c :=
  matches_iff check_05e5cb713eb2_11 e c
example : tests check_05e5cb713eb2_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第十四条（节选）　支持养老服务机构上门为居家老年人提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务。
支持事项
-/
def check_05e5cb713eb2_14 : Rule := ⟨.support, "", none, "养老服务机构上门为居家老年人提供生活起居、卫生护理、康复辅助、环境清洁、助餐、助浴、助行等生活照料服务"⟩
theorem rule_05e5cb713eb2_14 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_14 e c = .matchesText ↔ applies check_05e5cb713eb2_14 e c :=
  matches_iff check_05e5cb713eb2_14 e c
example : tests check_05e5cb713eb2_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第二十三条（节选）　支持民办养老服务机构接收城乡特困老年人以及政府承担照料责任的其他老年人。
支持事项
-/
def check_05e5cb713eb2_23 : Rule := ⟨.support, "", none, "民办养老服务机构接收城乡特困老年人以及政府承担照料责任的其他老年人"⟩
theorem rule_05e5cb713eb2_23 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_23 e c = .matchesText ↔ applies check_05e5cb713eb2_23 e c :=
  matches_iff check_05e5cb713eb2_23 e c
example : tests check_05e5cb713eb2_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第三十六条（节选）　鼓励老年人投保意外伤害保险。
鼓励事项
-/
def check_05e5cb713eb2_36 : Rule := ⟨.encourage, "", none, "老年人投保意外伤害保险"⟩
theorem rule_05e5cb713eb2_36 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_36 e c = .matchesText ↔ applies check_05e5cb713eb2_36 e c :=
  matches_iff check_05e5cb713eb2_36 e c
example : tests check_05e5cb713eb2_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十条（节选）　鼓励老年人在自愿和量力的情况下从事传播文化和科技知识、参与科技开发和应用、兴办社会公益事业等社会活动。
鼓励事项
-/
def check_05e5cb713eb2_40 : Rule := ⟨.encourage, "", none, "老年人在自愿和量力的情况下从事传播文化和科技知识、参与科技开发和应用、兴办社会公益事业等社会活动"⟩
theorem rule_05e5cb713eb2_40 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_40 e c = .matchesText ↔ applies check_05e5cb713eb2_40 e c :=
  matches_iff check_05e5cb713eb2_40 e c
example : tests check_05e5cb713eb2_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第四十一条（节选）　支持机关、企事业单位和社会组织将所属的度假村、培训中心、招待所、疗养院等培训疗养机构转型为养老服务机构。
支持事项
-/
def check_05e5cb713eb2_41 : Rule := ⟨.support, "", none, "机关、企事业单位和社会组织将所属的度假村、培训中心、招待所、疗养院等培训疗养机构转型为养老服务机构"⟩
theorem rule_05e5cb713eb2_41 (e : Evidence) (c : Claim) :
    review check_05e5cb713eb2_41 e c = .matchesText ↔ applies check_05e5cb713eb2_41 e c :=
  matches_iff check_05e5cb713eb2_41 e c
example : tests check_05e5cb713eb2_41 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
原文节选
第七条（节选）　鼓励人民团体、企业事业单位、社会组织参与网格化服务管理工作。
鼓励事项
-/
def check_618d67787c0f_7 : Rule := ⟨.encourage, "", none, "人民团体、企业事业单位、社会组织参与网格化服务管理工作"⟩
theorem rule_618d67787c0f_7 (e : Evidence) (c : Claim) :
    review check_618d67787c0f_7 e c = .matchesText ↔ applies check_618d67787c0f_7 e c :=
  matches_iff check_618d67787c0f_7 e c
example : tests check_618d67787c0f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十条（节选）　鼓励和支持人民调解员、法律专家和法律服务工作者等人员依托调解组织依法设立个人调解工作室。
鼓励与支持事项
-/
def check_4a84919ae7a7_10 : Rule := ⟨.both, "", none, "人民调解员、法律专家和法律服务工作者等人员依托调解组织依法设立个人调解工作室"⟩
theorem rule_4a84919ae7a7_10 (e : Evidence) (c : Claim) :
    review check_4a84919ae7a7_10 e c = .matchesText ↔ applies check_4a84919ae7a7_10 e c :=
  matches_iff check_4a84919ae7a7_10 e c
example : tests check_4a84919ae7a7_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第十六条（节选）　支持律师依法引导当事人通过调解的方式化解纠纷。
支持事项
-/
def check_4a84919ae7a7_16 : Rule := ⟨.support, "", none, "律师依法引导当事人通过调解的方式化解纠纷"⟩
theorem rule_4a84919ae7a7_16 (e : Evidence) (c : Claim) :
    review check_4a84919ae7a7_16 e c = .matchesText ↔ applies check_4a84919ae7a7_16 e c :=
  matches_iff check_4a84919ae7a7_16 e c
example : tests check_4a84919ae7a7_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十一条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士、专业人员或者有法律工作经历的退休人员等担任调解员。
鼓励与支持事项
-/
def check_4a84919ae7a7_21 : Rule := ⟨.both, "", none, "公道正派、热心调解、群众认可的社会人士、专业人员或者有法律工作经历的退休人员等担任调解员"⟩
theorem rule_4a84919ae7a7_21 (e : Evidence) (c : Claim) :
    review check_4a84919ae7a7_21 e c = .matchesText ↔ applies check_4a84919ae7a7_21 e c :=
  matches_iff check_4a84919ae7a7_21 e c
example : tests check_4a84919ae7a7_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第十二条（节选）　鼓励和支持开展文明城市、文明单位、文明村镇、文明校园、文明家庭等群众性精神文明创建活动。
鼓励与支持事项
-/
def check_d9f392250866_12 : Rule := ⟨.both, "", none, "开展文明城市、文明单位、文明村镇、文明校园、文明家庭等群众性精神文明创建活动"⟩
theorem rule_d9f392250866_12 (e : Evidence) (c : Claim) :
    review check_d9f392250866_12 e c = .matchesText ↔ applies check_d9f392250866_12 e c :=
  matches_iff check_d9f392250866_12 e c
example : tests check_d9f392250866_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第十六条（节选）　鼓励用人单位在同等条件下优先招录道德模范、曲靖好人、优秀志愿者、见义勇为人员等先进人物。
鼓励事项
-/
def check_d9f392250866_16 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先招录道德模范、曲靖好人、优秀志愿者、见义勇为人员等先进人物"⟩
theorem rule_d9f392250866_16 (e : Evidence) (c : Claim) :
    review check_d9f392250866_16 e c = .matchesText ↔ applies check_d9f392250866_16 e c :=
  matches_iff check_d9f392250866_16 e c
example : tests check_d9f392250866_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十四条（节选）　鼓励和支持红色文艺作品的展演、展播、出版和宣传推广。
鼓励与支持事项
-/
def check_aa0101900a5b_24 : Rule := ⟨.both, "", none, "红色文艺作品的展演、展播、出版和宣传推广"⟩
theorem rule_aa0101900a5b_24 (e : Evidence) (c : Claim) :
    review check_aa0101900a5b_24 e c = .matchesText ↔ applies check_aa0101900a5b_24 e c :=
  matches_iff check_aa0101900a5b_24 e c
example : tests check_aa0101900a5b_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
