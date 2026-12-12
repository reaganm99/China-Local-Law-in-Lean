import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十八条（节选）　鼓励回收单位和商场、超市、便利店等经营者在居住小区、商场、超市、便利店等设置便民回收网点，开展定点回收和预约上门回收等服务，采取以旧换新、有价回收等积极措施回收包装物。
政策表述与事项
-/
def check_8aaffd0a314c_18 : Rule := ⟨"", [.encourage], .none, "回收单位和商场、超市、便利店等经营者在居住小区、商场、超市、便利店等设置便民回收网点，开展定点回收和预约上门回收等服务，采取以旧换新、有价回收等积极措施回收包装物"⟩
theorem rule_8aaffd0a314c_18 (e : Evidence) (cs : List Claim) :
    review check_8aaffd0a314c_18 e cs = .matchesText ↔ applies check_8aaffd0a314c_18 e cs :=
  matches_iff check_8aaffd0a314c_18 e cs
example : tests check_8aaffd0a314c_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第十九条（节选）　引导鼓励净菜上市、洁净农副产品进城。
政策表述与事项
-/
def check_8aaffd0a314c_19 : Rule := ⟨"", [.guide, .encourage], .none, "净菜上市、洁净农副产品进城"⟩
theorem rule_8aaffd0a314c_19 (e : Evidence) (cs : List Claim) :
    review check_8aaffd0a314c_19 e cs = .matchesText ↔ applies check_8aaffd0a314c_19 e cs :=
  matches_iff check_8aaffd0a314c_19 e cs
example : tests check_8aaffd0a314c_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十三条（节选）　鼓励国家机关、企业事业单位以及其他社会组织将文明行为规范纳入职业规范要求，将文明行为培训纳入任职培训、岗位培训内容。
政策表述与事项
-/
def check_7e89b130f6b0_13 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位以及其他社会组织将文明行为规范纳入职业规范要求，将文明行为培训纳入任职培训、岗位培训内容"⟩
theorem rule_7e89b130f6b0_13 (e : Evidence) (cs : List Claim) :
    review check_7e89b130f6b0_13 e cs = .matchesText ↔ applies check_7e89b130f6b0_13 e cs :=
  matches_iff check_7e89b130f6b0_13 e cs
example : tests check_7e89b130f6b0_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十六条（节选）　鼓励和支持单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善公益活动，依法保障慈善活动当事人的合法权益。
政策表述与事项
-/
def check_7e89b130f6b0_16 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善公益活动，依法保障慈善活动当事人的合法权益"⟩
theorem rule_7e89b130f6b0_16 (e : Evidence) (cs : List Claim) :
    review check_7e89b130f6b0_16 e cs = .matchesText ↔ applies check_7e89b130f6b0_16 e cs :=
  matches_iff check_7e89b130f6b0_16 e cs
example : tests check_7e89b130f6b0_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十七条（节选）　鼓励和支持单位、个人依法参加志愿服务活动，为开展志愿服务提供场所和其他便利条件。
政策表述与事项
-/
def check_7e89b130f6b0_17 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人依法参加志愿服务活动，为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_7e89b130f6b0_17 (e : Evidence) (cs : List Claim) :
    review check_7e89b130f6b0_17 e cs = .matchesText ↔ applies check_7e89b130f6b0_17 e cs :=
  matches_iff check_7e89b130f6b0_17 e cs
example : tests check_7e89b130f6b0_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十八条（节选）　鼓励国家机关、企业事业单位以及其他社会组织对外开放厕所、停车场，利用本单位场所、设施设立爱心服务点，为环卫、园林和其他户外工作人员提供饮用茶水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_7e89b130f6b0_18 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位以及其他社会组织对外开放厕所、停车场，利用本单位场所、设施设立爱心服务点，为环卫、园林和其他户外工作人员提供饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_7e89b130f6b0_18 (e : Evidence) (cs : List Claim) :
    review check_7e89b130f6b0_18 e cs = .matchesText ↔ applies check_7e89b130f6b0_18 e cs :=
  matches_iff check_7e89b130f6b0_18 e cs
example : tests check_7e89b130f6b0_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十六条（节选）　鼓励和引导社会资本按照国家标准建设自驾车、旅居车营地，为旅游者提供营地住宿、餐饮、休闲、紧急救援等配套服务和安全保障。
政策表述与事项
-/
def check_d62a4ddcdbe3_16 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本按照国家标准建设自驾车、旅居车营地，为旅游者提供营地住宿、餐饮、休闲、紧急救援等配套服务和安全保障"⟩
theorem rule_d62a4ddcdbe3_16 (e : Evidence) (cs : List Claim) :
    review check_d62a4ddcdbe3_16 e cs = .matchesText ↔ applies check_d62a4ddcdbe3_16 e cs :=
  matches_iff check_d62a4ddcdbe3_16 e cs
example : tests check_d62a4ddcdbe3_16 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十七条（节选）　鼓励高等院校、职业学校、培训机构、旅游行业组织等培养旅游经营管理人才，加强旅游从业人员的教育培训，提高旅游从业人员管理和服务水平。
政策表述与事项
-/
def check_d62a4ddcdbe3_17 : Rule := ⟨"", [.encourage], .none, "高等院校、职业学校、培训机构、旅游行业组织等培养旅游经营管理人才，加强旅游从业人员的教育培训，提高旅游从业人员管理和服务水平"⟩
theorem rule_d62a4ddcdbe3_17 (e : Evidence) (cs : List Claim) :
    review check_d62a4ddcdbe3_17 e cs = .matchesText ↔ applies check_d62a4ddcdbe3_17 e cs :=
  matches_iff check_d62a4ddcdbe3_17 e cs
example : tests check_d62a4ddcdbe3_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第五条（节选）　鼓励、支持公民、法人和非法人组织参与漾弓江流域水生态环境保护，开展漾弓江流域水生态环境保护法律法规、科学知识等的宣传活动。
政策表述与事项
-/
def check_05e1837b6982_5 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和非法人组织参与漾弓江流域水生态环境保护，开展漾弓江流域水生态环境保护法律法规、科学知识等的宣传活动"⟩
theorem rule_05e1837b6982_5 (e : Evidence) (cs : List Claim) :
    review check_05e1837b6982_5 e cs = .matchesText ↔ applies check_05e1837b6982_5 e cs :=
  matches_iff check_05e1837b6982_5 e cs
example : tests check_05e1837b6982_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
