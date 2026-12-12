import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第二十一条（节选）　鼓励商业设施、写字楼、体育场馆等的停车设施在空闲时段向社会开放。
鼓励事项
-/
def check_c0ab153d938a_21 : Rule := ⟨.encourage, "", none, "商业设施、写字楼、体育场馆等的停车设施在空闲时段向社会开放"⟩
theorem rule_c0ab153d938a_21 (e : Evidence) (c : Claim) :
    review check_c0ab153d938a_21 e c = .matchesText ↔ applies check_c0ab153d938a_21 e c :=
  matches_iff check_c0ab153d938a_21 e c
example : tests check_c0ab153d938a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第八条（节选）　鼓励单位和个人以认养、捐资等形式参与古树名木保护。
鼓励事项
-/
def check_b1187f136563_8 : Rule := ⟨.encourage, "", none, "单位和个人以认养、捐资等形式参与古树名木保护"⟩
theorem rule_b1187f136563_8 (e : Evidence) (c : Claim) :
    review check_b1187f136563_8 e c = .matchesText ↔ applies check_b1187f136563_8 e c :=
  matches_iff check_b1187f136563_8 e c
example : tests check_b1187f136563_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十一条（节选）　鼓励工业固体废物利用单位申请环境标志、绿色产品标识。
鼓励事项
-/
def check_f4bb120028fc_11 : Rule := ⟨.encourage, "", none, "工业固体废物利用单位申请环境标志、绿色产品标识"⟩
theorem rule_f4bb120028fc_11 (e : Evidence) (c : Claim) :
    review check_f4bb120028fc_11 e c = .matchesText ↔ applies check_f4bb120028fc_11 e c :=
  matches_iff check_f4bb120028fc_11 e c
example : tests check_f4bb120028fc_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第十四条（节选）　鼓励单位和个人为志愿服务组织开展志愿服务活动提供场地、设施设备和其他便利条件。
鼓励事项
-/
def check_7909668449e0_14 : Rule := ⟨.encourage, "", none, "单位和个人为志愿服务组织开展志愿服务活动提供场地、设施设备和其他便利条件"⟩
theorem rule_7909668449e0_14 (e : Evidence) (c : Claim) :
    review check_7909668449e0_14 e c = .matchesText ↔ applies check_7909668449e0_14 e c :=
  matches_iff check_7909668449e0_14 e c
example : tests check_7909668449e0_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第七条（节选）　鼓励单位和个人通过投入资金、技术、劳动力、智力成果等方式参与文明行为促进工作。
鼓励事项
-/
def check_bc072e6bf9dd_7 : Rule := ⟨.encourage, "", none, "单位和个人通过投入资金、技术、劳动力、智力成果等方式参与文明行为促进工作"⟩
theorem rule_bc072e6bf9dd_7 (e : Evidence) (c : Claim) :
    review check_bc072e6bf9dd_7 e c = .matchesText ↔ applies check_bc072e6bf9dd_7 e c :=
  matches_iff check_bc072e6bf9dd_7 e c
example : tests check_bc072e6bf9dd_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十一条（节选）　鼓励沿街单位向社会免费开放停车场、厕所。
鼓励事项
-/
def check_bc072e6bf9dd_31 : Rule := ⟨.encourage, "", none, "沿街单位向社会免费开放停车场、厕所"⟩
theorem rule_bc072e6bf9dd_31 (e : Evidence) (c : Claim) :
    review check_bc072e6bf9dd_31 e c = .matchesText ↔ applies check_bc072e6bf9dd_31 e c :=
  matches_iff check_bc072e6bf9dd_31 e c
example : tests check_bc072e6bf9dd_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第四十二条（节选）　鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供便利条件。
鼓励事项
-/
def check_bc072e6bf9dd_42 : Rule := ⟨.encourage, "", none, "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供便利条件"⟩
theorem rule_bc072e6bf9dd_42 (e : Evidence) (c : Claim) :
    review check_bc072e6bf9dd_42 e c = .matchesText ↔ applies check_bc072e6bf9dd_42 e c :=
  matches_iff check_bc072e6bf9dd_42 e c
example : tests check_bc072e6bf9dd_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第九条（节选）　鼓励、支持水污染防治的科学技术研究和先进适用技术的推广应用；
鼓励与支持事项
-/
def check_f9920f949fbf_9 : Rule := ⟨.both, "", none, "水污染防治的科学技术研究和先进适用技术的推广应用"⟩
theorem rule_f9920f949fbf_9 (e : Evidence) (c : Claim) :
    review check_f9920f949fbf_9 e c = .matchesText ↔ applies check_f9920f949fbf_9 e c :=
  matches_iff check_f9920f949fbf_9 e c
example : tests check_f9920f949fbf_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第八条（节选）　鼓励电动自行车所有人投保相关责任保险。
鼓励事项
-/
def check_a5576143d476_8 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保相关责任保险"⟩
theorem rule_a5576143d476_8 (e : Evidence) (c : Claim) :
    review check_a5576143d476_8 e c = .matchesText ↔ applies check_a5576143d476_8 e c :=
  matches_iff check_a5576143d476_8 e c
example : tests check_a5576143d476_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第十四条（节选）　鼓励电动自行车生产者、销售者提供废旧电池更换、回收服务。
鼓励事项
-/
def check_a5576143d476_14 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者提供废旧电池更换、回收服务"⟩
theorem rule_a5576143d476_14 (e : Evidence) (c : Claim) :
    review check_a5576143d476_14 e c = .matchesText ↔ applies check_a5576143d476_14 e c :=
  matches_iff check_a5576143d476_14 e c
example : tests check_a5576143d476_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第八条（节选）　鼓励电梯生产、使用、维护保养等单位投保电梯安全责任保险。
鼓励事项
-/
def check_b33ce7ed29b7_8 : Rule := ⟨.encourage, "", none, "电梯生产、使用、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_b33ce7ed29b7_8 (e : Evidence) (c : Claim) :
    review check_b33ce7ed29b7_8 e c = .matchesText ↔ applies check_b33ce7ed29b7_8 e c :=
  matches_iff check_b33ce7ed29b7_8 e c
example : tests check_b33ce7ed29b7_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第七条（节选）　鼓励热源单位、供热单位投保特种设备安全责任保险。
鼓励事项
-/
def check_a3c4bd92e616_7 : Rule := ⟨.encourage, "", none, "热源单位、供热单位投保特种设备安全责任保险"⟩
theorem rule_a3c4bd92e616_7 (e : Evidence) (c : Claim) :
    review check_a3c4bd92e616_7 e c = .matchesText ↔ applies check_a3c4bd92e616_7 e c :=
  matches_iff check_a3c4bd92e616_7 e c
example : tests check_a3c4bd92e616_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
