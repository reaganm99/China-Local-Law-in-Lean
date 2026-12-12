import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第六条（节选）　支持企业建立科学技术研发机构、加大研发投入、组织科技创新。
支持事项
-/
def check_c1dca7bc2f89_6 : Rule := ⟨.support, "", none, "企业建立科学技术研发机构、加大研发投入、组织科技创新"⟩
theorem rule_c1dca7bc2f89_6 (e : Evidence) (c : Claim) :
    review check_c1dca7bc2f89_6 e c = .matchesText ↔ applies check_c1dca7bc2f89_6 e c :=
  matches_iff check_c1dca7bc2f89_6 e c
example : tests check_c1dca7bc2f89_6 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十六条（节选）　鼓励传统建筑工匠开展技艺传承活动。
鼓励事项
-/
def check_caf39de3900f_26 : Rule := ⟨.encourage, "", none, "传统建筑工匠开展技艺传承活动"⟩
theorem rule_caf39de3900f_26 (e : Evidence) (c : Claim) :
    review check_caf39de3900f_26 e c = .matchesText ↔ applies check_caf39de3900f_26 e c :=
  matches_iff check_caf39de3900f_26 e c
example : tests check_caf39de3900f_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第十条（节选）　鼓励单位和个人参与市容和环境卫生志愿服务、捐赠扶持等公益活动。
鼓励事项
-/
def check_51bfe6fd98bd_10 : Rule := ⟨.encourage, "", none, "单位和个人参与市容和环境卫生志愿服务、捐赠扶持等公益活动"⟩
theorem rule_51bfe6fd98bd_10 (e : Evidence) (c : Claim) :
    review check_51bfe6fd98bd_10 e c = .matchesText ↔ applies check_51bfe6fd98bd_10 e c :=
  matches_iff check_51bfe6fd98bd_10 e c
example : tests check_51bfe6fd98bd_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第十三条（节选）　支持在公园、广场、街区等公共场所开展婺剧宣传、展示、展演等活动。
支持事项
-/
def check_cf9ac6fcf076_13 : Rule := ⟨.support, "", none, "在公园、广场、街区等公共场所开展婺剧宣传、展示、展演等活动"⟩
theorem rule_cf9ac6fcf076_13 (e : Evidence) (c : Claim) :
    review check_cf9ac6fcf076_13 e c = .matchesText ↔ applies check_cf9ac6fcf076_13 e c :=
  matches_iff check_cf9ac6fcf076_13 e c
example : tests check_cf9ac6fcf076_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十三条（节选）　支持乡镇人民政府、街道办事处创建婺剧特色乡镇、村（社区）。
支持事项
-/
def check_cf9ac6fcf076_23 : Rule := ⟨.support, "", none, "乡镇人民政府、街道办事处创建婺剧特色乡镇、村（社区）"⟩
theorem rule_cf9ac6fcf076_23 (e : Evidence) (c : Claim) :
    review check_cf9ac6fcf076_23 e c = .matchesText ↔ applies check_cf9ac6fcf076_23 e c :=
  matches_iff check_cf9ac6fcf076_23 e c
example : tests check_cf9ac6fcf076_23 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十二条（节选）　鼓励低龄、健康老年人帮扶高龄、失能、失智老年人。
鼓励事项
-/
def check_1c4d12b4644d_22 : Rule := ⟨.encourage, "", none, "低龄、健康老年人帮扶高龄、失能、失智老年人"⟩
theorem rule_1c4d12b4644d_22 (e : Evidence) (c : Claim) :
    review check_1c4d12b4644d_22 e c = .matchesText ↔ applies check_1c4d12b4644d_22 e c :=
  matches_iff check_1c4d12b4644d_22 e c
example : tests check_1c4d12b4644d_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十四条（节选）　支持居家养老服务机构依法设立老年康复中心、护理中心（站）、安宁疗护中心等医疗机构。
支持事项
-/
def check_1c4d12b4644d_24 : Rule := ⟨.support, "", none, "居家养老服务机构依法设立老年康复中心、护理中心（站）、安宁疗护中心等医疗机构"⟩
theorem rule_1c4d12b4644d_24 (e : Evidence) (c : Claim) :
    review check_1c4d12b4644d_24 e c = .matchesText ↔ applies check_1c4d12b4644d_24 e c :=
  matches_iff check_1c4d12b4644d_24 e c
example : tests check_1c4d12b4644d_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第二十七条（节选）　鼓励和支持商业保险机构开发与长期护理相衔接的保险产品。
鼓励与支持事项
-/
def check_1c4d12b4644d_27 : Rule := ⟨.both, "", none, "商业保险机构开发与长期护理相衔接的保险产品"⟩
theorem rule_1c4d12b4644d_27 (e : Evidence) (c : Claim) :
    review check_1c4d12b4644d_27 e c = .matchesText ↔ applies check_1c4d12b4644d_27 e c :=
  matches_iff check_1c4d12b4644d_27 e c
example : tests check_1c4d12b4644d_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十一条（节选）　鼓励开展文明单位、文明校园、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动。
鼓励事项
-/
def check_801df106f9dd_21 : Rule := ⟨.encourage, "", none, "开展文明单位、文明校园、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动"⟩
theorem rule_801df106f9dd_21 (e : Evidence) (c : Claim) :
    review check_801df106f9dd_21 e c = .matchesText ↔ applies check_801df106f9dd_21 e c :=
  matches_iff check_801df106f9dd_21 e c
example : tests check_801df106f9dd_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第二十六条（节选）　鼓励和支持国家机关、企业事业单位在夜间、休息日、节假日开放停车场。
鼓励与支持事项
-/
def check_801df106f9dd_26 : Rule := ⟨.both, "", none, "国家机关、企业事业单位在夜间、休息日、节假日开放停车场"⟩
theorem rule_801df106f9dd_26 (e : Evidence) (c : Claim) :
    review check_801df106f9dd_26 e c = .matchesText ↔ applies check_801df106f9dd_26 e c :=
  matches_iff check_801df106f9dd_26 e c
example : tests check_801df106f9dd_26 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第十九条（节选）　鼓励工业废水明管输送。
鼓励事项
-/
def check_9e23f9250b2d_19 : Rule := ⟨.encourage, "", none, "工业废水明管输送"⟩
theorem rule_9e23f9250b2d_19 (e : Evidence) (c : Claim) :
    review check_9e23f9250b2d_19 e c = .matchesText ↔ applies check_9e23f9250b2d_19 e c :=
  matches_iff check_9e23f9250b2d_19 e c
example : tests check_9e23f9250b2d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第七条（节选）　鼓励公民、法人和非法人组织投资轨道交通运营。
鼓励事项
-/
def check_f0df844969d1_7 : Rule := ⟨.encourage, "", none, "公民、法人和非法人组织投资轨道交通运营"⟩
theorem rule_f0df844969d1_7 (e : Evidence) (c : Claim) :
    review check_f0df844969d1_7 e c = .matchesText ↔ applies check_f0df844969d1_7 e c :=
  matches_iff check_f0df844969d1_7 e c
example : tests check_f0df844969d1_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
