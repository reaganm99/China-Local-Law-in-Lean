import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第七条（节选）　鼓励共产主义青年团、妇女联合会等人民团体和其他社会组织协助做好中小学生集中就餐饮食健康管理相关工作。
鼓励事项
-/
def check_04e56690c44c_7 : Rule := ⟨.encourage, "", none, "共产主义青年团、妇女联合会等人民团体和其他社会组织协助做好中小学生集中就餐饮食健康管理相关工作"⟩
theorem rule_04e56690c44c_7 (e : Evidence) (c : Claim) :
    review check_04e56690c44c_7 e c = .matchesText ↔ applies check_04e56690c44c_7 e c :=
  matches_iff check_04e56690c44c_7 e c
example : tests check_04e56690c44c_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第九条（节选）　鼓励和支持冬枣生产经营者建立出境水果果园、有机果园生产基地。
鼓励与支持事项
-/
def check_e613b7ffa3e3_9 : Rule := ⟨.both, "", none, "冬枣生产经营者建立出境水果果园、有机果园生产基地"⟩
theorem rule_e613b7ffa3e3_9 (e : Evidence) (c : Claim) :
    review check_e613b7ffa3e3_9 e c = .matchesText ↔ applies check_e613b7ffa3e3_9 e c :=
  matches_iff check_e613b7ffa3e3_9 e c
example : tests check_e613b7ffa3e3_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第十二条（节选）　鼓励和支持冬枣个体种植户加入农民专业合作社、农业社会化服务组织或者成立家庭农场。
鼓励与支持事项
-/
def check_e613b7ffa3e3_12 : Rule := ⟨.both, "", none, "冬枣个体种植户加入农民专业合作社、农业社会化服务组织或者成立家庭农场"⟩
theorem rule_e613b7ffa3e3_12 (e : Evidence) (c : Claim) :
    review check_e613b7ffa3e3_12 e c = .matchesText ↔ applies check_e613b7ffa3e3_12 e c :=
  matches_iff check_e613b7ffa3e3_12 e c
example : tests check_e613b7ffa3e3_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十一条（节选）　鼓励冬枣生产经营者在冬枣及其制品包装上使用防伪查询技术。
鼓励事项
-/
def check_e613b7ffa3e3_31 : Rule := ⟨.encourage, "", none, "冬枣生产经营者在冬枣及其制品包装上使用防伪查询技术"⟩
theorem rule_e613b7ffa3e3_31 (e : Evidence) (c : Claim) :
    review check_e613b7ffa3e3_31 e c = .matchesText ↔ applies check_e613b7ffa3e3_31 e c :=
  matches_iff check_e613b7ffa3e3_31 e c
example : tests check_e613b7ffa3e3_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十七条（节选）　鼓励单位和个人以投资融资、土地流转、企业联合等方式参与冬枣产业发展。
鼓励事项
-/
def check_e613b7ffa3e3_37 : Rule := ⟨.encourage, "", none, "单位和个人以投资融资、土地流转、企业联合等方式参与冬枣产业发展"⟩
theorem rule_e613b7ffa3e3_37 (e : Evidence) (c : Claim) :
    review check_e613b7ffa3e3_37 e c = .matchesText ↔ applies check_e613b7ffa3e3_37 e c :=
  matches_iff check_e613b7ffa3e3_37 e c
example : tests check_e613b7ffa3e3_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十八条（节选）　鼓励和支持保险机构开发适合冬枣产业发展的灾害保险、收入保险等保险产品。
鼓励与支持事项
-/
def check_e613b7ffa3e3_38 : Rule := ⟨.both, "", none, "保险机构开发适合冬枣产业发展的灾害保险、收入保险等保险产品"⟩
theorem rule_e613b7ffa3e3_38 (e : Evidence) (c : Claim) :
    review check_e613b7ffa3e3_38 e c = .matchesText ↔ applies check_e613b7ffa3e3_38 e c :=
  matches_iff check_e613b7ffa3e3_38 e c
example : tests check_e613b7ffa3e3_38 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第八条（节选）　鼓励单位和个人积极参加城镇容貌和环境卫生志愿服务公益活动。
鼓励事项
-/
def check_2db1b8a357d7_8 : Rule := ⟨.encourage, "", none, "单位和个人积极参加城镇容貌和环境卫生志愿服务公益活动"⟩
theorem rule_2db1b8a357d7_8 (e : Evidence) (c : Claim) :
    review check_2db1b8a357d7_8 e c = .matchesText ↔ applies check_2db1b8a357d7_8 e c :=
  matches_iff check_2db1b8a357d7_8 e c
example : tests check_2db1b8a357d7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第十六条（节选）　鼓励晚辈对长辈的精神陪伴。
鼓励事项
-/
def check_381d90849260_16 : Rule := ⟨.encourage, "", none, "晚辈对长辈的精神陪伴"⟩
theorem rule_381d90849260_16 (e : Evidence) (c : Claim) :
    review check_381d90849260_16 e c = .matchesText ↔ applies check_381d90849260_16 e c :=
  matches_iff check_381d90849260_16 e c
example : tests check_381d90849260_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十四条（节选）　鼓励全社会关爱空巢老人、留守儿童、失独家庭、残疾人和外来务工人员未成年子女。
鼓励事项
-/
def check_381d90849260_24 : Rule := ⟨.encourage, "", none, "全社会关爱空巢老人、留守儿童、失独家庭、残疾人和外来务工人员未成年子女"⟩
theorem rule_381d90849260_24 (e : Evidence) (c : Claim) :
    review check_381d90849260_24 e c = .matchesText ↔ applies check_381d90849260_24 e c :=
  matches_iff check_381d90849260_24 e c
example : tests check_381d90849260_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第二十五条（节选）　鼓励和支持制定行业优质服务标准。
鼓励与支持事项
-/
def check_381d90849260_25 : Rule := ⟨.both, "", none, "制定行业优质服务标准"⟩
theorem rule_381d90849260_25 (e : Evidence) (c : Claim) :
    review check_381d90849260_25 e c = .matchesText ↔ applies check_381d90849260_25 e c :=
  matches_iff check_381d90849260_25 e c
example : tests check_381d90849260_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过捐赠等方式参与革命遗址遗迹的保护和利用。
鼓励事项
-/
def check_c429629f25af_8 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过捐赠等方式参与革命遗址遗迹的保护和利用"⟩
theorem rule_c429629f25af_8 (e : Evidence) (c : Claim) :
    review check_c429629f25af_8 e c = .matchesText ↔ applies check_c429629f25af_8 e c :=
  matches_iff check_c429629f25af_8 e c
example : tests check_c429629f25af_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第九条（节选）　鼓励在用乘客电梯加装停电自动平层装置、轿厢意外移动保护装置；
鼓励事项
-/
def check_292afea25931_9 : Rule := ⟨.encourage, "", none, "在用乘客电梯加装停电自动平层装置、轿厢意外移动保护装置"⟩
theorem rule_292afea25931_9 (e : Evidence) (c : Claim) :
    review check_292afea25931_9 e c = .matchesText ↔ applies check_292afea25931_9 e c :=
  matches_iff check_292afea25931_9 e c
example : tests check_292afea25931_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第七条（节选）　鼓励社会资本投入社会心理服务领域。
鼓励事项
-/
def check_c22166a9042d_7 : Rule := ⟨.encourage, "", none, "社会资本投入社会心理服务领域"⟩
theorem rule_c22166a9042d_7 (e : Evidence) (c : Claim) :
    review check_c22166a9042d_7 e c = .matchesText ↔ applies check_c22166a9042d_7 e c :=
  matches_iff check_c22166a9042d_7 e c
example : tests check_c22166a9042d_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
