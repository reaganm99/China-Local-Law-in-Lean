import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第六条（节选）　鼓励有条件的医疗机构提供养老服务。
鼓励事项
-/
def check_33cafc872240_6 : Rule := ⟨.encourage, "", some "有条件的", "医疗机构提供养老服务"⟩
theorem rule_33cafc872240_6 (e : Evidence) (c : Claim) :
    review check_33cafc872240_6 e c = .matchesText ↔ applies check_33cafc872240_6 e c :=
  matches_iff check_33cafc872240_6 e c
example : tests check_33cafc872240_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十条（节选）　鼓励在新建、改建农村公路时同步建设通信、供水、燃气、电力、照明、污水管网等市政公用设施。
鼓励事项
-/
def check_3fee6be7c462_10 : Rule := ⟨.encourage, "", none, "在新建、改建农村公路时同步建设通信、供水、燃气、电力、照明、污水管网等市政公用设施"⟩
theorem rule_3fee6be7c462_10 (e : Evidence) (c : Claim) :
    review check_3fee6be7c462_10 e c = .matchesText ↔ applies check_3fee6be7c462_10 e c :=
  matches_iff check_3fee6be7c462_10 e c
example : tests check_3fee6be7c462_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十四条（节选）　鼓励有条件的县（市、区）将农村公路与产业园区、乡村旅游、特色小镇等进行一体化建设和开发。
鼓励事项
-/
def check_3fee6be7c462_14 : Rule := ⟨.encourage, "", some "有条件的", "县（市、区）将农村公路与产业园区、乡村旅游、特色小镇等进行一体化建设和开发"⟩
theorem rule_3fee6be7c462_14 (e : Evidence) (c : Claim) :
    review check_3fee6be7c462_14 e c = .matchesText ↔ applies check_3fee6be7c462_14 e c :=
  matches_iff check_3fee6be7c462_14 e c
example : tests check_3fee6be7c462_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十五条（节选）　鼓励推广农村公路路长制信息化技术应用。
鼓励事项
-/
def check_3fee6be7c462_15 : Rule := ⟨.encourage, "", none, "推广农村公路路长制信息化技术应用"⟩
theorem rule_3fee6be7c462_15 (e : Evidence) (c : Claim) :
    review check_3fee6be7c462_15 e c = .matchesText ↔ applies check_3fee6be7c462_15 e c :=
  matches_iff check_3fee6be7c462_15 e c
example : tests check_3fee6be7c462_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十四条（节选）　鼓励农村客运经营者在确保安全的情况下使用新能源车辆开展农村客运服务。
鼓励事项
-/
def check_3fee6be7c462_34 : Rule := ⟨.encourage, "", none, "农村客运经营者在确保安全的情况下使用新能源车辆开展农村客运服务"⟩
theorem rule_3fee6be7c462_34 (e : Evidence) (c : Claim) :
    review check_3fee6be7c462_34 e c = .matchesText ↔ applies check_3fee6be7c462_34 e c :=
  matches_iff check_3fee6be7c462_34 e c
example : tests check_3fee6be7c462_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十五条（节选）　鼓励建设集农村客运、物流、电商、旅游、餐饮购物、养护等多功能为一体的综合服务站。
鼓励事项
-/
def check_3fee6be7c462_35 : Rule := ⟨.encourage, "", none, "建设集农村客运、物流、电商、旅游、餐饮购物、养护等多功能为一体的综合服务站"⟩
theorem rule_3fee6be7c462_35 (e : Evidence) (c : Claim) :
    review check_3fee6be7c462_35 e c = .matchesText ↔ applies check_3fee6be7c462_35 e c :=
  matches_iff check_3fee6be7c462_35 e c
example : tests check_3fee6be7c462_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十三条（节选）　鼓励企业、社会团体和个人捐款捐物用于农村公路建设和养护。
鼓励事项
-/
def check_3fee6be7c462_43 : Rule := ⟨.encourage, "", none, "企业、社会团体和个人捐款捐物用于农村公路建设和养护"⟩
theorem rule_3fee6be7c462_43 (e : Evidence) (c : Claim) :
    review check_3fee6be7c462_43 e c = .matchesText ↔ applies check_3fee6be7c462_43 e c :=
  matches_iff check_3fee6be7c462_43 e c
example : tests check_3fee6be7c462_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十七条（节选）　鼓励屋顶绿化、立体绿化等多种形式的绿化。
鼓励事项
-/
def check_ed712c418b8c_17 : Rule := ⟨.encourage, "", none, "屋顶绿化、立体绿化等多种形式的绿化"⟩
theorem rule_ed712c418b8c_17 (e : Evidence) (c : Claim) :
    review check_ed712c418b8c_17 e c = .matchesText ↔ applies check_ed712c418b8c_17 e c :=
  matches_iff check_ed712c418b8c_17 e c
example : tests check_ed712c418b8c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第四条（节选）　鼓励单位和个人参与与之能力相适应的志愿服务活动。
鼓励事项
-/
def check_17ad3fe628fc_4 : Rule := ⟨.encourage, "", none, "单位和个人参与与之能力相适应的志愿服务活动"⟩
theorem rule_17ad3fe628fc_4 (e : Evidence) (c : Claim) :
    review check_17ad3fe628fc_4 e c = .matchesText ↔ applies check_17ad3fe628fc_4 e c :=
  matches_iff check_17ad3fe628fc_4 e c
example : tests check_17ad3fe628fc_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十九条（节选）　鼓励和支持具备心理、医疗、消防、法律、教育、科技、文艺、体育等专业知识技能的志愿者开展专业志愿服务。
鼓励与支持事项
-/
def check_17ad3fe628fc_19 : Rule := ⟨.both, "", none, "具备心理、医疗、消防、法律、教育、科技、文艺、体育等专业知识技能的志愿者开展专业志愿服务"⟩
theorem rule_17ad3fe628fc_19 (e : Evidence) (c : Claim) :
    review check_17ad3fe628fc_19 e c = .matchesText ↔ applies check_17ad3fe628fc_19 e c :=
  matches_iff check_17ad3fe628fc_19 e c
example : tests check_17ad3fe628fc_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第十四条（节选）　鼓励经营快递业务的企业为快递服务车辆投保第三者责任险、驾驶人员人身意外伤害险等商业保险。
鼓励事项
-/
def check_f974640b952f_14 : Rule := ⟨.encourage, "", none, "经营快递业务的企业为快递服务车辆投保第三者责任险、驾驶人员人身意外伤害险等商业保险"⟩
theorem rule_f974640b952f_14 (e : Evidence) (c : Claim) :
    review check_f974640b952f_14 e c = .matchesText ↔ applies check_f974640b952f_14 e c :=
  matches_iff check_f974640b952f_14 e c
example : tests check_f974640b952f_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十三条（节选）　鼓励医学行业协会、医学科研机构、医疗机构等具备专业能力的组织开展社会医疗急救培训活动。
鼓励事项
-/
def check_47fff0524dc5_43 : Rule := ⟨.encourage, "", none, "医学行业协会、医学科研机构、医疗机构等具备专业能力的组织开展社会医疗急救培训活动"⟩
theorem rule_47fff0524dc5_43 (e : Evidence) (c : Claim) :
    review check_47fff0524dc5_43 e c = .matchesText ↔ applies check_47fff0524dc5_43 e c :=
  matches_iff check_47fff0524dc5_43 e c
example : tests check_47fff0524dc5_43 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第四十四条（节选）　鼓励、支持社会力量参与院前医疗急救服务事业。
鼓励与支持事项
-/
def check_47fff0524dc5_44 : Rule := ⟨.both, "", none, "社会力量参与院前医疗急救服务事业"⟩
theorem rule_47fff0524dc5_44 (e : Evidence) (c : Claim) :
    review check_47fff0524dc5_44 e c = .matchesText ↔ applies check_47fff0524dc5_44 e c :=
  matches_iff check_47fff0524dc5_44 e c
example : tests check_47fff0524dc5_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
