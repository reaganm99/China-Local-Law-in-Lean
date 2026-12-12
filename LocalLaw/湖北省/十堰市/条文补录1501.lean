import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第二十条（节选）　鼓励业主中的共产党员参选业主代表。
鼓励事项
-/
def check_2c1429b4073b_20 : Rule := ⟨.encourage, "", none, "业主中的共产党员参选业主代表"⟩
theorem rule_2c1429b4073b_20 (e : Evidence) (c : Claim) :
    review check_2c1429b4073b_20 e c = .matchesText ↔ applies check_2c1429b4073b_20 e c :=
  matches_iff check_2c1429b4073b_20 e c
example : tests check_2c1429b4073b_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十二条（节选）　鼓励和支持社会资本、国有企业参与老旧小区物业管理。
鼓励与支持事项
-/
def check_2c1429b4073b_42 : Rule := ⟨.both, "", none, "社会资本、国有企业参与老旧小区物业管理"⟩
theorem rule_2c1429b4073b_42 (e : Evidence) (c : Claim) :
    review check_2c1429b4073b_42 e c = .matchesText ↔ applies check_2c1429b4073b_42 e c :=
  matches_iff check_2c1429b4073b_42 e c
example : tests check_2c1429b4073b_42 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第七条（节选）　鼓励企业事业单位、社会团体和个人通过设立社会基金、捐赠、开展志愿活动等形式参与恐龙地质遗迹的保护工作。
鼓励事项
-/
def check_3641c42cccde_7 : Rule := ⟨.encourage, "", none, "企业事业单位、社会团体和个人通过设立社会基金、捐赠、开展志愿活动等形式参与恐龙地质遗迹的保护工作"⟩
theorem rule_3641c42cccde_7 (e : Evidence) (c : Claim) :
    review check_3641c42cccde_7 e c = .matchesText ↔ applies check_3641c42cccde_7 e c :=
  matches_iff check_3641c42cccde_7 e c
example : tests check_3641c42cccde_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十七条（节选）　鼓励恐龙文化企业、文创公司等市场主体参与恐龙地质遗迹科学研究、科学普及、文化交流活动。
鼓励事项
-/
def check_3641c42cccde_17 : Rule := ⟨.encourage, "", none, "恐龙文化企业、文创公司等市场主体参与恐龙地质遗迹科学研究、科学普及、文化交流活动"⟩
theorem rule_3641c42cccde_17 (e : Evidence) (c : Claim) :
    review check_3641c42cccde_17 e c = .matchesText ↔ applies check_3641c42cccde_17 e c :=
  matches_iff check_3641c42cccde_17 e c
example : tests check_3641c42cccde_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第二十八条（节选）　鼓励和支持开展扶贫帮困、扶老助残、慈善捐助、支教助学、义演义诊等公益活动。
鼓励与支持事项
-/
def check_5a029a726531_28 : Rule := ⟨.both, "", none, "开展扶贫帮困、扶老助残、慈善捐助、支教助学、义演义诊等公益活动"⟩
theorem rule_5a029a726531_28 (e : Evidence) (c : Claim) :
    review check_5a029a726531_28 e c = .matchesText ↔ applies check_5a029a726531_28 e c :=
  matches_iff check_5a029a726531_28 e c
example : tests check_5a029a726531_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十一条（节选）　鼓励和支持临街宾馆、饭店等经营性场所的厕所向社会公众免费开放。
鼓励与支持事项
-/
def check_5a029a726531_31 : Rule := ⟨.both, "", none, "临街宾馆、饭店等经营性场所的厕所向社会公众免费开放"⟩
theorem rule_5a029a726531_31 (e : Evidence) (c : Claim) :
    review check_5a029a726531_31 e c = .matchesText ↔ applies check_5a029a726531_31 e c :=
  matches_iff check_5a029a726531_31 e c
example : tests check_5a029a726531_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第七条（节选）　鼓励社会公众参与供气服务质量、安全管理的监督。
鼓励事项
-/
def check_0a8b83b4af27_7 : Rule := ⟨.encourage, "", none, "社会公众参与供气服务质量、安全管理的监督"⟩
theorem rule_0a8b83b4af27_7 (e : Evidence) (c : Claim) :
    review check_0a8b83b4af27_7 e c = .matchesText ↔ applies check_0a8b83b4af27_7 e c :=
  matches_iff check_0a8b83b4af27_7 e c
example : tests check_0a8b83b4af27_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十五条（节选）　鼓励幼儿园开展儿童生态文明养成教育。
鼓励事项
-/
def check_c55f873407d4_35 : Rule := ⟨.encourage, "", none, "幼儿园开展儿童生态文明养成教育"⟩
theorem rule_c55f873407d4_35 (e : Evidence) (c : Claim) :
    review check_c55f873407d4_35 e c = .matchesText ↔ applies check_c55f873407d4_35 e c :=
  matches_iff check_c55f873407d4_35 e c
example : tests check_c55f873407d4_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十七条（节选）　鼓励公众选择公共交通、自行车、步行等绿色出行方式。
鼓励事项
-/
def check_c55f873407d4_37 : Rule := ⟨.encourage, "", none, "公众选择公共交通、自行车、步行等绿色出行方式"⟩
theorem rule_c55f873407d4_37 (e : Evidence) (c : Claim) :
    review check_c55f873407d4_37 e c = .matchesText ↔ applies check_c55f873407d4_37 e c :=
  matches_iff check_c55f873407d4_37 e c
example : tests check_c55f873407d4_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十三条（节选）　鼓励和支持公民、法人和其他组织参与生态文明建设公益活动。
鼓励与支持事项
-/
def check_c55f873407d4_53 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与生态文明建设公益活动"⟩
theorem rule_c55f873407d4_53 (e : Evidence) (c : Claim) :
    review check_c55f873407d4_53 e c = .matchesText ↔ applies check_c55f873407d4_53 e c :=
  matches_iff check_c55f873407d4_53 e c
example : tests check_c55f873407d4_53 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十四条（节选）　鼓励村（社区）、住宅小区将生态文明自律内容纳入自治公约。
鼓励事项
-/
def check_c55f873407d4_54 : Rule := ⟨.encourage, "", none, "村（社区）、住宅小区将生态文明自律内容纳入自治公约"⟩
theorem rule_c55f873407d4_54 (e : Evidence) (c : Claim) :
    review check_c55f873407d4_54 e c = .matchesText ↔ applies check_c55f873407d4_54 e c :=
  matches_iff check_c55f873407d4_54 e c
example : tests check_c55f873407d4_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十一条（节选）　鼓励和支持有特色的绿松石矿山地质遗迹依法申报建设主题公园。
鼓励与支持事项
-/
def check_b0528f446874_11 : Rule := ⟨.both, "", none, "有特色的绿松石矿山地质遗迹依法申报建设主题公园"⟩
theorem rule_b0528f446874_11 (e : Evidence) (c : Claim) :
    review check_b0528f446874_11 e c = .matchesText ↔ applies check_b0528f446874_11 e c :=
  matches_iff check_b0528f446874_11 e c
example : tests check_b0528f446874_11 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十四条（节选）　支持市、县（市、区）人民检察院依法对破坏绿松石矿山生态环境等损害社会公共利益的行为提出检察建议或者提起公益诉讼。
支持事项
-/
def check_b0528f446874_14 : Rule := ⟨.support, "", none, "市、县（市、区）人民检察院依法对破坏绿松石矿山生态环境等损害社会公共利益的行为提出检察建议或者提起公益诉讼"⟩
theorem rule_b0528f446874_14 (e : Evidence) (c : Claim) :
    review check_b0528f446874_14 e c = .matchesText ↔ applies check_b0528f446874_14 e c :=
  matches_iff check_b0528f446874_14 e c
example : tests check_b0528f446874_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
