import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十一条（节选）　支持制造业企业推广应用低成本、模块化智能制造设备和系统。
支持事项
-/
def check_c32f4876f2f3_11 : Rule := ⟨.support, "", none, "制造业企业推广应用低成本、模块化智能制造设备和系统"⟩
theorem rule_c32f4876f2f3_11 (e : Evidence) (c : Claim) :
    review check_c32f4876f2f3_11 e c = .matchesText ↔ applies check_c32f4876f2f3_11 e c :=
  matches_iff check_c32f4876f2f3_11 e c
example : tests check_c32f4876f2f3_11 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十二条（节选）　支持企业对物流设施设备的标准化改造。
支持事项
-/
def check_c32f4876f2f3_12 : Rule := ⟨.support, "", none, "企业对物流设施设备的标准化改造"⟩
theorem rule_c32f4876f2f3_12 (e : Evidence) (c : Claim) :
    review check_c32f4876f2f3_12 e c = .matchesText ↔ applies check_c32f4876f2f3_12 e c :=
  matches_iff check_c32f4876f2f3_12 e c
example : tests check_c32f4876f2f3_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十六条（节选）　支持金融机构在怀化国际陆港设立专营、分支机构。
支持事项
-/
def check_c32f4876f2f3_16 : Rule := ⟨.support, "", none, "金融机构在怀化国际陆港设立专营、分支机构"⟩
theorem rule_c32f4876f2f3_16 (e : Evidence) (c : Claim) :
    review check_c32f4876f2f3_16 e c = .matchesText ↔ applies check_c32f4876f2f3_16 e c :=
  matches_iff check_c32f4876f2f3_16 e c
example : tests check_c32f4876f2f3_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第二十一条（节选）　鼓励利用传统建筑开设博物馆、陈列馆、纪念馆、非物质文化遗产展示传习场所和传统作坊、传统商铺、特色民宿等发展乡村旅游。
鼓励事项
-/
def check_d9d0476b263e_21 : Rule := ⟨.encourage, "", none, "利用传统建筑开设博物馆、陈列馆、纪念馆、非物质文化遗产展示传习场所和传统作坊、传统商铺、特色民宿等发展乡村旅游"⟩
theorem rule_d9d0476b263e_21 (e : Evidence) (c : Claim) :
    review check_d9d0476b263e_21 e c = .matchesText ↔ applies check_d9d0476b263e_21 e c :=
  matches_iff check_d9d0476b263e_21 e c
example : tests check_d9d0476b263e_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第五条（节选）　鼓励通过政府购买服务方式开展公园养护等服务工作。
鼓励事项
-/
def check_946653ca0774_5 : Rule := ⟨.encourage, "", none, "通过政府购买服务方式开展公园养护等服务工作"⟩
theorem rule_946653ca0774_5 (e : Evidence) (c : Claim) :
    review check_946653ca0774_5 e c = .matchesText ↔ applies check_946653ca0774_5 e c :=
  matches_iff check_946653ca0774_5 e c
example : tests check_946653ca0774_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第八条（节选）　鼓励自然人、法人和其他组织以捐赠、资助、志愿服务等方式参与城市公园的建设、管理和服务等活动。
鼓励事项
-/
def check_946653ca0774_8 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织以捐赠、资助、志愿服务等方式参与城市公园的建设、管理和服务等活动"⟩
theorem rule_946653ca0774_8 (e : Evidence) (c : Claim) :
    review check_946653ca0774_8 e c = .matchesText ↔ applies check_946653ca0774_8 e c :=
  matches_iff check_946653ca0774_8 e c
example : tests check_946653ca0774_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第三十一条（节选）　鼓励单位的厕所免费对外开放使用。
鼓励事项
-/
def check_4aadcdb051c4_31 : Rule := ⟨.encourage, "", none, "单位的厕所免费对外开放使用"⟩
theorem rule_4aadcdb051c4_31 (e : Evidence) (c : Claim) :
    review check_4aadcdb051c4_31 e c = .matchesText ↔ applies check_4aadcdb051c4_31 e c :=
  matches_iff check_4aadcdb051c4_31 e c
example : tests check_4aadcdb051c4_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市柑橘产业高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9
原文节选
第十二条（节选）　鼓励和支持依托高等院校、职业院校培养柑橘产业所需的技术技能人才。
鼓励与支持事项
-/
def check_a863abc8dabb_12 : Rule := ⟨.both, "", none, "依托高等院校、职业院校培养柑橘产业所需的技术技能人才"⟩
theorem rule_a863abc8dabb_12 (e : Evidence) (c : Claim) :
    review check_a863abc8dabb_12 e c = .matchesText ↔ applies check_a863abc8dabb_12 e c :=
  matches_iff check_a863abc8dabb_12 e c
example : tests check_a863abc8dabb_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十条（节选）　支持医院设立民族民间医药从业人员临床实践基地。
支持事项
-/
def check_64dc73caf45f_10 : Rule := ⟨.support, "", none, "医院设立民族民间医药从业人员临床实践基地"⟩
theorem rule_64dc73caf45f_10 (e : Evidence) (c : Claim) :
    review check_64dc73caf45f_10 e c = .matchesText ↔ applies check_64dc73caf45f_10 e c :=
  matches_iff check_64dc73caf45f_10 e c
example : tests check_64dc73caf45f_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十六条（节选）　鼓励设立政府引导、社会资本参与、市场化运作的民族民间医药发展基金。
鼓励事项
-/
def check_64dc73caf45f_16 : Rule := ⟨.encourage, "", none, "设立政府引导、社会资本参与、市场化运作的民族民间医药发展基金"⟩
theorem rule_64dc73caf45f_16 (e : Evidence) (c : Claim) :
    review check_64dc73caf45f_16 e c = .matchesText ↔ applies check_64dc73caf45f_16 e c :=
  matches_iff check_64dc73caf45f_16 e c
example : tests check_64dc73caf45f_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第十条（节选）　支持社会力量依法以入股、租赁、合作、捐赠等方式参与革命文物的活化利用。
支持事项
-/
def check_632cbe3493c1_10 : Rule := ⟨.support, "", none, "社会力量依法以入股、租赁、合作、捐赠等方式参与革命文物的活化利用"⟩
theorem rule_632cbe3493c1_10 (e : Evidence) (c : Claim) :
    review check_632cbe3493c1_10 e c = .matchesText ↔ applies check_632cbe3493c1_10 e c :=
  matches_iff check_632cbe3493c1_10 e c
example : tests check_632cbe3493c1_10 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
