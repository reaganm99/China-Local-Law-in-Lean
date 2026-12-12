import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第五条（节选）　上级水行政主管部门管理的堤坝，可以委托下级水行政主管部门实施管理。
可选委托、授权及邀请
-/
def check_84b1cc281337_5 : Rule := ⟨"上级水行政主管部门管理的堤坝，", none, none, .entrust, "委托", "下级水行政主管部门实施管理"⟩
theorem rule_84b1cc281337_5 (e : Evidence) (c : Claim) :
    review check_84b1cc281337_5 e c = .supported ↔ supported check_84b1cc281337_5 e c :=
  supported_iff check_84b1cc281337_5 e c
example : tests check_84b1cc281337_5 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第六条（节选）　堤坝的日常维护可以实行划段承包、责任到人。
可选办理方式
-/
def check_84b1cc281337_6 : Rule := ⟨"堤坝的日常维护", none, none, .method, "实行", "划段承包、责任到人"⟩
theorem rule_84b1cc281337_6 (e : Evidence) (c : Claim) :
    review check_84b1cc281337_6 e c = .supported ↔ supported check_84b1cc281337_6 e c :=
  supported_iff check_84b1cc281337_6 e c
example : tests check_84b1cc281337_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第二十一条（节选）　对有条件开放类公共数据，个人、组织可以通过公共数据平台提出数据开放请求，
可选办理方式
-/
def check_bbd1aecc70a7_21 : Rule := ⟨"对有条件开放类公共数据，个人、组织", none, none, .method, "通过", "公共数据平台提出数据开放请求"⟩
theorem rule_bbd1aecc70a7_21 (e : Evidence) (c : Claim) :
    review check_bbd1aecc70a7_21 e c = .supported ↔ supported check_bbd1aecc70a7_21 e c :=
  supported_iff check_bbd1aecc70a7_21 e c
example : tests check_bbd1aecc70a7_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第三十六条（节选）　承担文明行为促进工作职责的有关行政主管部门和单位，可以聘请文明行为义务劝导员、监督员，
可选委托、授权及邀请
-/
def check_ff3fe3fcde9a_36 : Rule := ⟨"承担文明行为促进工作职责的有关行政主管部门和单位，", none, none, .entrust, "聘请", "文明行为义务劝导员、监督员"⟩
theorem rule_ff3fe3fcde9a_36 (e : Evidence) (c : Claim) :
    review check_ff3fe3fcde9a_36 e c = .supported ↔ supported check_ff3fe3fcde9a_36 e c :=
  supported_iff check_ff3fe3fcde9a_36 e c
example : tests check_ff3fe3fcde9a_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十二条（节选）　本市组织的升学考试，符合规定的残疾学生可以申请体育科目免考，
可选申请及提议
-/
def check_77dfcd2e29d2_12 : Rule := ⟨"本市组织的升学考试，符合规定的残疾学生", none, none, .request, "申请", "体育科目免考"⟩
theorem rule_77dfcd2e29d2_12 (e : Evidence) (c : Claim) :
    review check_77dfcd2e29d2_12 e c = .supported ↔ supported check_77dfcd2e29d2_12 e c :=
  supported_iff check_77dfcd2e29d2_12 e c
example : tests check_77dfcd2e29d2_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十二条（节选）　河湖的堤防、滩地在确保防洪安全、输水安全的前提下，可以进行绿化，
可选办理方式
-/
def check_1e49854159e3_22 : Rule := ⟨"河湖的堤防、滩地在确保防洪安全、输水安全的前提下，", none, none, .method, "进行", "绿化"⟩
theorem rule_1e49854159e3_22 (e : Evidence) (c : Claim) :
    review check_1e49854159e3_22 e c = .supported ↔ supported check_1e49854159e3_22 e c :=
  supported_iff check_1e49854159e3_22 e c
example : tests check_1e49854159e3_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十六条（节选）　城市防洪堤、重点险工险段的护堤地宽度可以根据具体情况调整确定。
可选决策程序
-/
def check_1e49854159e3_26 : Rule := ⟨"城市防洪堤、重点险工险段的护堤地宽度", none, some "根据具体情况", .decision, "调整", "确定"⟩
theorem rule_1e49854159e3_26 (e : Evidence) (c : Claim) :
    review check_1e49854159e3_26 e c = .supported ↔ supported check_1e49854159e3_26 e c :=
  supported_iff check_1e49854159e3_26 e c
example : tests check_1e49854159e3_26 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十五条（节选）　市和相关县（市、区）人民政府对非国有的淮海战役红色资源，可以依法采取财政资助、接受捐赠、产权置换、购买、租赁等方式予以保护。
可选办理方式
-/
def check_735915ceab09_25 : Rule := ⟨"市和相关县（市、区）人民政府对非国有的淮海战役红色资源，", none, some "依法", .method, "采取", "财政资助、接受捐赠、产权置换、购买、租赁等方式予以保护"⟩
theorem rule_735915ceab09_25 (e : Evidence) (c : Claim) :
    review check_735915ceab09_25 e c = .supported ↔ supported check_735915ceab09_25 e c :=
  supported_iff check_735915ceab09_25 e c
example : tests check_735915ceab09_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十条（节选）　淮海战役不可移动红色物质资源保护责任人在依法保护的前提下，可以设立志愿服务站点，
可选组织及规划
-/
def check_735915ceab09_50 : Rule := ⟨"淮海战役不可移动红色物质资源保护责任人在依法保护的前提下，", none, none, .organization, "设立", "志愿服务站点"⟩
theorem rule_735915ceab09_50 (e : Evidence) (c : Claim) :
    review check_735915ceab09_50 e c = .supported ↔ supported check_735915ceab09_50 e c :=
  supported_iff check_735915ceab09_50 e c
example : tests check_735915ceab09_50 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第五十三条（节选）　对侵害淮海战役红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关可以依法提出检察建议或者提起公益诉讼。
可选申请及提议
-/
def check_735915ceab09_53 : Rule := ⟨"对侵害淮海战役红色资源、保护不力、利用不当等损害国家利益、社会公共利益的行为，检察机关", none, some "依法", .request, "提出", "检察建议或者提起公益诉讼"⟩
theorem rule_735915ceab09_53 (e : Evidence) (c : Claim) :
    review check_735915ceab09_53 e c = .supported ↔ supported check_735915ceab09_53 e c :=
  supported_iff check_735915ceab09_53 e c
example : tests check_735915ceab09_53 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第十六条（节选）　累进加价收费的加价部分可以委托供水企业在收取水费时代收，
可选委托、授权及邀请
-/
def check_0ff0dd7d5023_16 : Rule := ⟨"累进加价收费的加价部分", none, none, .entrust, "委托", "供水企业在收取水费时代收"⟩
theorem rule_0ff0dd7d5023_16 (e : Evidence) (c : Claim) :
    review check_0ff0dd7d5023_16 e c = .supported ↔ supported check_0ff0dd7d5023_16 e c :=
  supported_iff check_0ff0dd7d5023_16 e c
example : tests check_0ff0dd7d5023_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第三十条（节选）　在水资源严重紧缺或者发生突发事件无法满足正常供水时，市、县（市）、铜山区、贾汪区人民政府可以采取限制用水措施，
可选办理方式
-/
def check_0ff0dd7d5023_30 : Rule := ⟨"在水资源严重紧缺或者发生突发事件无法满足正常供水时，市、县（市）、铜山区、贾汪区人民政府", none, none, .method, "采取", "限制用水措施"⟩
theorem rule_0ff0dd7d5023_30 (e : Evidence) (c : Claim) :
    review check_0ff0dd7d5023_30 e c = .supported ↔ supported check_0ff0dd7d5023_30 e c :=
  supported_iff check_0ff0dd7d5023_30 e c
example : tests check_0ff0dd7d5023_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第十五条（节选）　对举报、投诉和控告比较集中的行政执法事项，政府法制工作机构可以组织专项检查。
可选组织及规划
-/
def check_e3947e19bafc_15 : Rule := ⟨"对举报、投诉和控告比较集中的行政执法事项，政府法制工作机构", none, none, .organization, "组织", "专项检查"⟩
theorem rule_e3947e19bafc_15 (e : Evidence) (c : Claim) :
    review check_e3947e19bafc_15 e c = .supported ↔ supported check_e3947e19bafc_15 e c :=
  supported_iff check_e3947e19bafc_15 e c
example : tests check_e3947e19bafc_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第十七条（节选）　对拒不执行或者无正当理由拖延执行的单位，政府法制工作机构可以提请本级人民政府作出处理决定。
可选议事与提交程序
-/
def check_e3947e19bafc_17 : Rule := ⟨"对拒不执行或者无正当理由拖延执行的单位，政府法制工作机构", none, none, .convene, "提请", "本级人民政府作出处理决定"⟩
theorem rule_e3947e19bafc_17 (e : Evidence) (c : Claim) :
    review check_e3947e19bafc_17 e c = .supported ↔ supported check_e3947e19bafc_17 e c :=
  supported_iff check_e3947e19bafc_17 e c
example : tests check_e3947e19bafc_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第二十五条（节选）　经市人民政府批准，在轨道交通用地控制规划确定的轨道交通用地范围内，轨道交通经营单位可以依法进行资源综合开发和经营，
可选办理方式
-/
def check_9394495c249c_25 : Rule := ⟨"经市人民政府批准，在轨道交通用地控制规划确定的轨道交通用地范围内，轨道交通经营单位", some "经市人民政府批准", some "依法", .method, "进行", "资源综合开发和经营"⟩
theorem rule_9394495c249c_25 (e : Evidence) (c : Claim) :
    review check_9394495c249c_25 e c = .supported ↔ supported check_9394495c249c_25 e c :=
  supported_iff check_9394495c249c_25 e c
example : tests check_9394495c249c_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
