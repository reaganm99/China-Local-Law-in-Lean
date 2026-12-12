import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第三十一条（节选）　鼓励化橘红中药文化等非物质文化遗产代表传承人开展授徒、研学、传艺、交流等传承传播活动。
鼓励事项
-/
def check_b07f33457eb2_31 : Rule := ⟨.encourage, "", none, "化橘红中药文化等非物质文化遗产代表传承人开展授徒、研学、传艺、交流等传承传播活动"⟩
theorem rule_b07f33457eb2_31 (e : Evidence) (c : Claim) :
    review check_b07f33457eb2_31 e c = .matchesText ↔ applies check_b07f33457eb2_31 e c :=
  matches_iff check_b07f33457eb2_31 e c
example : tests check_b07f33457eb2_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第三十五条（节选）　鼓励具备信息化条件的种植者、生产经营者采用现代信息技术手段建立台账。
鼓励事项
-/
def check_b07f33457eb2_35 : Rule := ⟨.encourage, "", none, "具备信息化条件的种植者、生产经营者采用现代信息技术手段建立台账"⟩
theorem rule_b07f33457eb2_35 (e : Evidence) (c : Claim) :
    review check_b07f33457eb2_35 e c = .matchesText ↔ applies check_b07f33457eb2_35 e c :=
  matches_iff check_b07f33457eb2_35 e c
example : tests check_b07f33457eb2_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第九条（节选）　鼓励单位和个人以公益宣传、科普教育、志愿服务、认养、捐资等形式参与古荔枝树保护工作。
鼓励事项
-/
def check_d84363101a41_9 : Rule := ⟨.encourage, "", none, "单位和个人以公益宣传、科普教育、志愿服务、认养、捐资等形式参与古荔枝树保护工作"⟩
theorem rule_d84363101a41_9 (e : Evidence) (c : Claim) :
    review check_d84363101a41_9 e c = .matchesText ↔ applies check_d84363101a41_9 e c :=
  matches_iff check_d84363101a41_9 e c
example : tests check_d84363101a41_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第十条（节选）　鼓励新闻媒体积极开展古荔枝树保护的公益宣传和舆论监督。
鼓励事项
-/
def check_d84363101a41_10 : Rule := ⟨.encourage, "", none, "新闻媒体积极开展古荔枝树保护的公益宣传和舆论监督"⟩
theorem rule_d84363101a41_10 (e : Evidence) (c : Claim) :
    review check_d84363101a41_10 e c = .matchesText ↔ applies check_d84363101a41_10 e c :=
  matches_iff check_d84363101a41_10 e c
example : tests check_d84363101a41_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第三十五条（节选）　鼓励和支持社会资本参与古荔枝树的保护和利用工作。
鼓励与支持事项
-/
def check_d84363101a41_35 : Rule := ⟨.both, "", none, "社会资本参与古荔枝树的保护和利用工作"⟩
theorem rule_d84363101a41_35 (e : Evidence) (c : Claim) :
    review check_d84363101a41_35 e c = .matchesText ↔ applies check_d84363101a41_35 e c :=
  matches_iff check_d84363101a41_35 e c
example : tests check_d84363101a41_35 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十三条（节选）　鼓励企业事业单位、社会组织在招聘录用、职位晋升、待遇激励等工作中将文明行为记录作为重要参考。
鼓励事项
-/
def check_210403cce665_23 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织在招聘录用、职位晋升、待遇激励等工作中将文明行为记录作为重要参考"⟩
theorem rule_210403cce665_23 (e : Evidence) (c : Claim) :
    review check_210403cce665_23 e c = .matchesText ↔ applies check_210403cce665_23 e c :=
  matches_iff check_210403cce665_23 e c
example : tests check_210403cce665_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十四条（节选）　鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励事项
-/
def check_210403cce665_24 : Rule := ⟨.encourage, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_210403cce665_24 (e : Evidence) (c : Claim) :
    review check_210403cce665_24 e c = .matchesText ↔ applies check_210403cce665_24 e c :=
  matches_iff check_210403cce665_24 e c
example : tests check_210403cce665_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第二十七条（节选）　鼓励和支持公民依法参加扶老、济困、助学、赈灾、医疗救助等慈善公益活动。
鼓励与支持事项
-/
def check_210403cce665_27 : Rule := ⟨.both, "", none, "公民依法参加扶老、济困、助学、赈灾、医疗救助等慈善公益活动"⟩
theorem rule_210403cce665_27 (e : Evidence) (c : Claim) :
    review check_210403cce665_27 e c = .matchesText ↔ applies check_210403cce665_27 e c :=
  matches_iff check_210403cce665_27 e c
example : tests check_210403cce665_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第二十四条（节选）　鼓励有条件的村庄对建筑风貌和外立面的建筑风格实施统一改造。
鼓励事项
-/
def check_666a5303770d_24 : Rule := ⟨.encourage, "", some "有条件的", "村庄对建筑风貌和外立面的建筑风格实施统一改造"⟩
theorem rule_666a5303770d_24 (e : Evidence) (c : Claim) :
    review check_666a5303770d_24 e c = .matchesText ↔ applies check_666a5303770d_24 e c :=
  matches_iff check_666a5303770d_24 e c
example : tests check_666a5303770d_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十七条（节选）　鼓励气象服务单位积极探索符合本地产业需求的专项气象服务。
鼓励事项
-/
def check_ed55f0012df8_27 : Rule := ⟨.encourage, "", none, "气象服务单位积极探索符合本地产业需求的专项气象服务"⟩
theorem rule_ed55f0012df8_27 (e : Evidence) (c : Claim) :
    review check_ed55f0012df8_27 e c = .matchesText ↔ applies check_ed55f0012df8_27 e c :=
  matches_iff check_ed55f0012df8_27 e c
example : tests check_ed55f0012df8_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十八条（节选）　鼓励单位和个人通过保险等方式减少气象灾害造成的损失。
鼓励事项
-/
def check_ed55f0012df8_28 : Rule := ⟨.encourage, "", none, "单位和个人通过保险等方式减少气象灾害造成的损失"⟩
theorem rule_ed55f0012df8_28 (e : Evidence) (c : Claim) :
    review check_ed55f0012df8_28 e c = .matchesText ↔ applies check_ed55f0012df8_28 e c :=
  matches_iff check_ed55f0012df8_28 e c
example : tests check_ed55f0012df8_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十八条（节选）　鼓励有条件的集贸市场、标准化菜场、超市等场所安装符合标准的厨余垃圾就地处理设备设施。
鼓励事项
-/
def check_c7d9b1925f80_28 : Rule := ⟨.encourage, "", some "有条件的", "集贸市场、标准化菜场、超市等场所安装符合标准的厨余垃圾就地处理设备设施"⟩
theorem rule_c7d9b1925f80_28 (e : Evidence) (c : Claim) :
    review check_c7d9b1925f80_28 e c = .matchesText ↔ applies check_c7d9b1925f80_28 e c :=
  matches_iff check_c7d9b1925f80_28 e c
example : tests check_c7d9b1925f80_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
