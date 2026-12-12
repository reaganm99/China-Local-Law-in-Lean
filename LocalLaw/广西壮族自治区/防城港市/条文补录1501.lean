import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与京族文化保护工作。
鼓励与支持事项
-/
def check_f631fac10cb9_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与京族文化保护工作"⟩
theorem rule_f631fac10cb9_8 (e : Evidence) (c : Claim) :
    review check_f631fac10cb9_8 e c = .matchesText ↔ applies check_f631fac10cb9_8 e c :=
  matches_iff check_f631fac10cb9_8 e c
example : tests check_f631fac10cb9_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织提供京族文化遗存线索。
鼓励与支持事项
-/
def check_f631fac10cb9_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织提供京族文化遗存线索"⟩
theorem rule_f631fac10cb9_9 (e : Evidence) (c : Claim) :
    review check_f631fac10cb9_9 e c = .matchesText ↔ applies check_f631fac10cb9_9 e c :=
  matches_iff check_f631fac10cb9_9 e c
example : tests check_f631fac10cb9_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十九条（节选）　鼓励和支持开展哈节等传统民俗活动。
鼓励与支持事项
-/
def check_f631fac10cb9_19 : Rule := ⟨.both, "", none, "开展哈节等传统民俗活动"⟩
theorem rule_f631fac10cb9_19 (e : Evidence) (c : Claim) :
    review check_f631fac10cb9_19 e c = .matchesText ↔ applies check_f631fac10cb9_19 e c :=
  matches_iff check_f631fac10cb9_19 e c
example : tests check_f631fac10cb9_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三条（节选）　鼓励公共汽车客运运营企业实行规模化、集约化、公司化经营。
鼓励事项
-/
def check_3ef4a50c3a1c_3 : Rule := ⟨.encourage, "", none, "公共汽车客运运营企业实行规模化、集约化、公司化经营"⟩
theorem rule_3ef4a50c3a1c_3 (e : Evidence) (c : Claim) :
    review check_3ef4a50c3a1c_3 e c = .matchesText ↔ applies check_3ef4a50c3a1c_3 e c :=
  matches_iff check_3ef4a50c3a1c_3 e c
example : tests check_3ef4a50c3a1c_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第七条（节选）　鼓励自然人、法人和非法人组织以多种投资形式建设和改造农贸市场。
鼓励事项
-/
def check_46ffe9ea3ee1_7 : Rule := ⟨.encourage, "", none, "自然人、法人和非法人组织以多种投资形式建设和改造农贸市场"⟩
theorem rule_46ffe9ea3ee1_7 (e : Evidence) (c : Claim) :
    review check_46ffe9ea3ee1_7 e c = .matchesText ↔ applies check_46ffe9ea3ee1_7 e c :=
  matches_iff check_46ffe9ea3ee1_7 e c
example : tests check_46ffe9ea3ee1_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第二十二条（节选）　鼓励和支持社会资本参与建筑垃圾消纳场建设和经营。
鼓励与支持事项
-/
def check_896600d8b3fc_22 : Rule := ⟨.both, "", none, "社会资本参与建筑垃圾消纳场建设和经营"⟩
theorem rule_896600d8b3fc_22 (e : Evidence) (c : Claim) :
    review check_896600d8b3fc_22 e c = .matchesText ↔ applies check_896600d8b3fc_22 e c :=
  matches_iff check_896600d8b3fc_22 e c
example : tests check_896600d8b3fc_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第二十九条（节选）　鼓励高等院校、科研机构、建筑垃圾综合利用企业等单位开展相关科学研究和技术合作。
鼓励事项
-/
def check_896600d8b3fc_29 : Rule := ⟨.encourage, "", none, "高等院校、科研机构、建筑垃圾综合利用企业等单位开展相关科学研究和技术合作"⟩
theorem rule_896600d8b3fc_29 (e : Evidence) (c : Claim) :
    review check_896600d8b3fc_29 e c = .matchesText ↔ applies check_896600d8b3fc_29 e c :=
  matches_iff check_896600d8b3fc_29 e c
example : tests check_896600d8b3fc_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第十二条（节选）　鼓励和支持采用政府购买服务的方式清理违法发布的小广告。
鼓励与支持事项
-/
def check_f2f61df2a5ee_12 : Rule := ⟨.both, "", none, "采用政府购买服务的方式清理违法发布的小广告"⟩
theorem rule_f2f61df2a5ee_12 (e : Evidence) (c : Claim) :
    review check_f2f61df2a5ee_12 e c = .matchesText ↔ applies check_f2f61df2a5ee_12 e c :=
  matches_iff check_f2f61df2a5ee_12 e c
example : tests check_f2f61df2a5ee_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第六条（节选）　鼓励公民、法人和其他组织以志愿服务、捐赠、投资等形式参与海岸带保护工作。
鼓励事项
-/
def check_dde4cba85065_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以志愿服务、捐赠、投资等形式参与海岸带保护工作"⟩
theorem rule_dde4cba85065_6 (e : Evidence) (c : Claim) :
    review check_dde4cba85065_6 e c = .matchesText ↔ applies check_dde4cba85065_6 e c :=
  matches_iff check_dde4cba85065_6 e c
example : tests check_dde4cba85065_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第十四条（节选）　鼓励开展退堤还海、清淤疏浚、生态廊道建设等提升海岸带资源价值和恢复海岸带生态功能的修复治理活动。
鼓励事项
-/
def check_dde4cba85065_14 : Rule := ⟨.encourage, "", none, "开展退堤还海、清淤疏浚、生态廊道建设等提升海岸带资源价值和恢复海岸带生态功能的修复治理活动"⟩
theorem rule_dde4cba85065_14 (e : Evidence) (c : Claim) :
    review check_dde4cba85065_14 e c = .matchesText ↔ applies check_dde4cba85065_14 e c :=
  matches_iff check_dde4cba85065_14 e c
example : tests check_dde4cba85065_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二十八条（节选）　鼓励单位和个人使用无磷洗涤用品。
鼓励事项
-/
def check_dd01acd33b9b_28 : Rule := ⟨.encourage, "", none, "单位和个人使用无磷洗涤用品"⟩
theorem rule_dd01acd33b9b_28 (e : Evidence) (c : Claim) :
    review check_dd01acd33b9b_28 e c = .matchesText ↔ applies check_dd01acd33b9b_28 e c :=
  matches_iff check_dd01acd33b9b_28 e c
example : tests check_dd01acd33b9b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
