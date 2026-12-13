import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《德宏傣族景颇族自治州乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b457e7d0f686d
原文节选
第十条（节选）　乡村绿化规划按照下列标准制定：（一）集镇绿化：集镇建成区适宜绿化的区域能绿则绿，集镇规划区域绿化覆盖率不低于百分之三十五；建有2000平方米以上公园绿地1处以上。（二）村庄绿化：老旧村庄内适宜绿化的区域能绿则绿，新建村庄内绿化覆盖率不低于百分之三十；村旁、路旁、水旁、宅旁宜绿尽绿；村庄周围应当规划绿化用地，营造绿色生态景观；建设1处以上公共休闲绿地。
按共同前提逐项核对前两项归属
-/
def check_86d9aa2f4eb2_10 : Rule :=
  ⟨"乡村绿化规划按照下列标准制定", .member, "集镇绿化：集镇建成区适宜绿化的区域能绿则绿，集镇规划区域绿化覆盖率不低于百分之三十五；建有2000平方米以上公园绿地1处以上", "村庄绿化：老旧村庄内适宜绿化的区域能绿则绿，新建村庄内绿化覆盖率不低于百分之三十；村旁、路旁、水旁、宅旁宜绿尽绿；村庄周围应当规划绿化用地，营造绿色生态景观；建设1处以上公共休闲绿地"⟩
theorem rule_86d9aa2f4eb2_10 (e : Evidence) (i : Position) :
    review check_86d9aa2f4eb2_10 e i = .listed ↔
    e.applies check_86d9aa2f4eb2_10 i (words check_86d9aa2f4eb2_10 i) = .yes ∧
    e.fact check_86d9aa2f4eb2_10 i (words check_86d9aa2f4eb2_10 i) = .yes :=
  positive_iff check_86d9aa2f4eb2_10 e i
example : tests check_86d9aa2f4eb2_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《德宏傣族景颇族自治州城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0720aa9a4143
原文节选
第十五条（节选）　网格员接受乡镇（街道）网格化工作机构和村（居）民委员会管理，履行网格服务管理工作职责，不得有下列行为：（一）泄露国家秘密、商业秘密、工作秘密或者个人隐私，以及其他不宜公开的信息；（二）利用工作之便为自己或者他人谋取私利；
按共同前提逐项核对前两项归属
-/
def check_689f1197be44_15 : Rule :=
  ⟨"网格员接受乡镇（街道）网格化工作机构和村（居）民委员会管理，履行网格服务管理工作职责，不得有下列行为", .member, "泄露国家秘密、商业秘密、工作秘密或者个人隐私，以及其他不宜公开的信息", "利用工作之便为自己或者他人谋取私利"⟩
theorem rule_689f1197be44_15 (e : Evidence) (i : Position) :
    review check_689f1197be44_15 e i = .listed ↔
    e.applies check_689f1197be44_15 i (words check_689f1197be44_15 i) = .yes ∧
    e.fact check_689f1197be44_15 i (words check_689f1197be44_15 i) = .yes :=
  positive_iff check_689f1197be44_15 e i
example : tests check_689f1197be44_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
