import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《许昌市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232
原文节选
第十六条（节选）　鼓励单位、个人投保火灾公众责任保险、人身意外险、家庭财产险。
鼓励事项
-/
def check_61699d00a318_16 : Rule := ⟨.encourage, "", none, "单位、个人投保火灾公众责任保险、人身意外险、家庭财产险"⟩
theorem rule_61699d00a318_16 (e : Evidence) (c : Claim) :
    review check_61699d00a318_16 e c = .matchesText ↔ applies check_61699d00a318_16 e c :=
  matches_iff check_61699d00a318_16 e c
example : tests check_61699d00a318_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十一条（节选）　鼓励和支持集成式自助终端向便民服务中心（站）以及园区、商场、楼宇、银行、邮政、电信网点等场所延伸。
鼓励与支持事项
-/
def check_c8ebe208d210_21 : Rule := ⟨.both, "", none, "集成式自助终端向便民服务中心（站）以及园区、商场、楼宇、银行、邮政、电信网点等场所延伸"⟩
theorem rule_c8ebe208d210_21 (e : Evidence) (c : Claim) :
    review check_c8ebe208d210_21 e c = .matchesText ↔ applies check_c8ebe208d210_21 e c :=
  matches_iff check_c8ebe208d210_21 e c
example : tests check_c8ebe208d210_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第二十条（节选）　鼓励和支持公民参加志愿服务活动和依法设立各类志愿服务组织。
鼓励与支持事项
-/
def check_f5baf8e9b95c_20 : Rule := ⟨.both, "", none, "公民参加志愿服务活动和依法设立各类志愿服务组织"⟩
theorem rule_f5baf8e9b95c_20 (e : Evidence) (c : Claim) :
    review check_f5baf8e9b95c_20 e c = .matchesText ↔ applies check_f5baf8e9b95c_20 e c :=
  matches_iff check_f5baf8e9b95c_20 e c
example : tests check_f5baf8e9b95c_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位、社会团体和其他组织向社会开放停车场、厕所、文化体育和科教等内部设施。
鼓励事项
-/
def check_f5baf8e9b95c_30 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位、社会团体和其他组织向社会开放停车场、厕所、文化体育和科教等内部设施"⟩
theorem rule_f5baf8e9b95c_30 (e : Evidence) (c : Claim) :
    review check_f5baf8e9b95c_30 e c = .matchesText ↔ applies check_f5baf8e9b95c_30 e c :=
  matches_iff check_f5baf8e9b95c_30 e c
example : tests check_f5baf8e9b95c_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十四条（节选）　鼓励和支持机动车、非道路移动机械排气污染防治先进技术的科学研究和开发应用；
鼓励与支持事项
-/
def check_52e7d72d2274_14 : Rule := ⟨.both, "", none, "机动车、非道路移动机械排气污染防治先进技术的科学研究和开发应用"⟩
theorem rule_52e7d72d2274_14 (e : Evidence) (c : Claim) :
    review check_52e7d72d2274_14 e c = .matchesText ↔ applies check_52e7d72d2274_14 e c :=
  matches_iff check_52e7d72d2274_14 e c
example : tests check_52e7d72d2274_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十五条（节选）　鼓励和支持企业、高等院校、科研机构、产业园区等建立院士工作站、中原学者工作站、博士后科研工作站等高端人才平台。
鼓励与支持事项
-/
def check_feeca2d03bf8_15 : Rule := ⟨.both, "", none, "企业、高等院校、科研机构、产业园区等建立院士工作站、中原学者工作站、博士后科研工作站等高端人才平台"⟩
theorem rule_feeca2d03bf8_15 (e : Evidence) (c : Claim) :
    review check_feeca2d03bf8_15 e c = .matchesText ↔ applies check_feeca2d03bf8_15 e c :=
  matches_iff check_feeca2d03bf8_15 e c
example : tests check_feeca2d03bf8_15 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十八条（节选）　鼓励和支持钧瓷生产者、经营者使用清洁能源和绿色环保、简洁美观的产品包装。
鼓励与支持事项
-/
def check_947351cf4aa2_18 : Rule := ⟨.both, "", none, "钧瓷生产者、经营者使用清洁能源和绿色环保、简洁美观的产品包装"⟩
theorem rule_947351cf4aa2_18 (e : Evidence) (c : Claim) :
    review check_947351cf4aa2_18 e c = .matchesText ↔ applies check_947351cf4aa2_18 e c :=
  matches_iff check_947351cf4aa2_18 e c
example : tests check_947351cf4aa2_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十三条（节选）　鼓励在公共建筑、公共设施、公共场所等的设计、装饰或者命名中融入钧瓷文化元素、符号。
鼓励事项
-/
def check_947351cf4aa2_23 : Rule := ⟨.encourage, "", none, "在公共建筑、公共设施、公共场所等的设计、装饰或者命名中融入钧瓷文化元素、符号"⟩
theorem rule_947351cf4aa2_23 (e : Evidence) (c : Claim) :
    review check_947351cf4aa2_23 e c = .matchesText ↔ applies check_947351cf4aa2_23 e c :=
  matches_iff check_947351cf4aa2_23 e c
example : tests check_947351cf4aa2_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十四条（节选）　鼓励和支持大中专院校以及有关单位和个人编撰钧瓷文化专著、刊物、论文等研究成果。
鼓励与支持事项
-/
def check_947351cf4aa2_24 : Rule := ⟨.both, "", none, "大中专院校以及有关单位和个人编撰钧瓷文化专著、刊物、论文等研究成果"⟩
theorem rule_947351cf4aa2_24 (e : Evidence) (c : Claim) :
    review check_947351cf4aa2_24 e c = .matchesText ↔ applies check_947351cf4aa2_24 e c :=
  matches_iff check_947351cf4aa2_24 e c
example : tests check_947351cf4aa2_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第二十六条（节选）　鼓励企业、个人开办钧瓷类展览馆、大师工匠博物馆、名人故居博物馆、非物质文化遗产展示和传承场所等文化场馆。
鼓励事项
-/
def check_947351cf4aa2_26 : Rule := ⟨.encourage, "", none, "企业、个人开办钧瓷类展览馆、大师工匠博物馆、名人故居博物馆、非物质文化遗产展示和传承场所等文化场馆"⟩
theorem rule_947351cf4aa2_26 (e : Evidence) (c : Claim) :
    review check_947351cf4aa2_26 e c = .matchesText ↔ applies check_947351cf4aa2_26 e c :=
  matches_iff check_947351cf4aa2_26 e c
example : tests check_947351cf4aa2_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三十一条（节选）　鼓励单位和个人通过捐赠、资助、出借、设立基金、志愿服务等方式参与钧瓷文化保护利用和传承发展。
鼓励事项
-/
def check_947351cf4aa2_31 : Rule := ⟨.encourage, "", none, "单位和个人通过捐赠、资助、出借、设立基金、志愿服务等方式参与钧瓷文化保护利用和传承发展"⟩
theorem rule_947351cf4aa2_31 (e : Evidence) (c : Claim) :
    review check_947351cf4aa2_31 e c = .matchesText ↔ applies check_947351cf4aa2_31 e c :=
  matches_iff check_947351cf4aa2_31 e c
example : tests check_947351cf4aa2_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第八条（节选）　鼓励和支持符合标准的餐厨垃圾资源化利用产品的推广应用。
鼓励与支持事项
-/
def check_00fb21695229_8 : Rule := ⟨.both, "", none, "符合标准的餐厨垃圾资源化利用产品的推广应用"⟩
theorem rule_00fb21695229_8 (e : Evidence) (c : Claim) :
    review check_00fb21695229_8 e c = .matchesText ↔ applies check_00fb21695229_8 e c :=
  matches_iff check_00fb21695229_8 e c
example : tests check_00fb21695229_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
