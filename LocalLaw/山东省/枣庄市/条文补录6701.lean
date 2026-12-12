import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第十条（节选）　广播、电视、报刊、互联网等媒体应当开展学校周边环境管理方面的宣传，
同一记录办理事项核对
-/
def check_97450335b7fc_10 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体应当", false, .actCarryOut, "学校周边环境管理方面的宣传"⟩
theorem rule_97450335b7fc_10 (e : Evidence) :
    review check_97450335b7fc_10 e = .matched ↔ backed check_97450335b7fc_10 e :=
  matched_iff check_97450335b7fc_10 e
example : tests check_97450335b7fc_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十四条（节选）　行政审批服务、教育、文化和旅游、科学技术、体育等部门应当建立信息共享机制，
同一记录办理事项核对
-/
def check_97450335b7fc_34 : Rule :=
  ⟨"行政审批服务、教育、文化和旅游、科学技术、体育等部门应当", false, .actBuild, "信息共享机制"⟩
theorem rule_97450335b7fc_34 (e : Evidence) :
    review check_97450335b7fc_34 e = .matched ↔ backed check_97450335b7fc_34 e :=
  matched_iff check_97450335b7fc_34 e
example : tests check_97450335b7fc_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十四条（节选）　市、区（市）人民政府应当落实政府性融资担保机构的属地管理责任和出资人职责，
同一记录办理事项核对
-/
def check_41a42e14d482_14 : Rule :=
  ⟨"市、区（市）人民政府应当", false, .actImplement, "政府性融资担保机构的属地管理责任和出资人职责"⟩
theorem rule_41a42e14d482_14 (e : Evidence) :
    review check_41a42e14d482_14 e = .matched ↔ backed check_41a42e14d482_14 e :=
  matched_iff check_41a42e14d482_14 e
example : tests check_41a42e14d482_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第三十三条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_1a1ff0c24bb8_33 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_1a1ff0c24bb8_33 (e : Evidence) :
    review check_1a1ff0c24bb8_33 e = .matched ↔ backed check_1a1ff0c24bb8_33 e :=
  matched_iff check_1a1ff0c24bb8_33 e
example : tests check_1a1ff0c24bb8_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第六十一条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_1a1ff0c24bb8_61 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_1a1ff0c24bb8_61 (e : Evidence) :
    review check_1a1ff0c24bb8_61 e = .matched ↔ backed check_1a1ff0c24bb8_61 e :=
  matched_iff check_1a1ff0c24bb8_61 e
example : tests check_1a1ff0c24bb8_61 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十条（节选）　一级、二级保护范围内，禁止审批新的采矿权，对已有的采矿企业应当制定关停计划。
同一记录办理事项核对
-/
def check_0970d1bafc92_20 : Rule :=
  ⟨"一级、二级保护范围内，禁止审批新的采矿权，对已有的采矿企业应当", false, .actMake, "关停计划"⟩
theorem rule_0970d1bafc92_20 (e : Evidence) :
    review check_0970d1bafc92_20 e = .matched ↔ backed check_0970d1bafc92_20 e :=
  matched_iff check_0970d1bafc92_20 e
example : tests check_0970d1bafc92_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第三十五条（节选）　特种设备安全监督管理部门应当制定年度监督检查计划，
同一记录办理事项核对
-/
def check_89b9dfa76827_35 : Rule :=
  ⟨"特种设备安全监督管理部门应当", false, .actMake, "年度监督检查计划"⟩
theorem rule_89b9dfa76827_35 (e : Evidence) :
    review check_89b9dfa76827_35 e = .matched ↔ backed check_89b9dfa76827_35 e :=
  matched_iff check_89b9dfa76827_35 e
example : tests check_89b9dfa76827_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三条（节选）　石榴产业发展应当遵循新发展理念，
同一记录办理事项核对
-/
def check_48e95e2d42da_3 : Rule :=
  ⟨"石榴产业发展应当", false, .actFollow, "新发展理念"⟩
theorem rule_48e95e2d42da_3 (e : Evidence) :
    review check_48e95e2d42da_3 e = .matched ↔ backed check_48e95e2d42da_3 e :=
  matched_iff check_48e95e2d42da_3 e
example : tests check_48e95e2d42da_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第十条（节选）　网格应当配备网格长、网格指导员、网格员。
同一记录办理事项核对
-/
def check_6cfade724379_10 : Rule :=
  ⟨"网格应当", false, .actEquip, "网格长、网格指导员、网格员"⟩
theorem rule_6cfade724379_10 (e : Evidence) :
    review check_6cfade724379_10 e = .matched ↔ backed check_6cfade724379_10 e :=
  matched_iff check_6cfade724379_10 e
example : tests check_6cfade724379_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
