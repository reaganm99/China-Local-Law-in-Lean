import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第五条（节选）　鼓励研究、推广供热新技术、新设备、新能源，加强供热系统节能改造和信息化管理，提高供热科学技术和管理水平，逐步实现低能耗供热和供热计量用热。
政策表述与事项
-/
def check_2e87e7ba3a0c_5 : Rule := ⟨"", [.encourage], .none, "研究、推广供热新技术、新设备、新能源，加强供热系统节能改造和信息化管理，提高供热科学技术和管理水平，逐步实现低能耗供热和供热计量用热"⟩
theorem rule_2e87e7ba3a0c_5 (e : Evidence) (cs : List Claim) :
    review check_2e87e7ba3a0c_5 e cs = .matchesText ↔ applies check_2e87e7ba3a0c_5 e cs :=
  matches_iff check_2e87e7ba3a0c_5 e cs
example : tests check_2e87e7ba3a0c_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十二条（节选）　鼓励综合运用互联网、大数据、云计算等信息技术，开展工业文艺作品创作、工业文化展览、科普和爱国主义教育等活动，弘扬工匠精神、劳模精神和企业家精神等工业精神，促进吉林工业文化繁荣发展。
政策表述与事项
-/
def check_a215fae0fbd1_22 : Rule := ⟨"", [.encourage], .none, "综合运用互联网、大数据、云计算等信息技术，开展工业文艺作品创作、工业文化展览、科普和爱国主义教育等活动，弘扬工匠精神、劳模精神和企业家精神等工业精神，促进吉林工业文化繁荣发展"⟩
theorem rule_a215fae0fbd1_22 (e : Evidence) (cs : List Claim) :
    review check_a215fae0fbd1_22 e cs = .matchesText ↔ applies check_a215fae0fbd1_22 e cs :=
  matches_iff check_a215fae0fbd1_22 e cs
example : tests check_a215fae0fbd1_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十三条（节选）　鼓励利用工业遗产资源，开发具有观光体验、生产流程体验、购物体验、研学实践、科普展览、创意休闲等工业旅游模式，完善基础设施和配套服务，打造突出吉林工业形象和城市记忆的工业旅游线路。
政策表述与事项
-/
def check_a215fae0fbd1_23 : Rule := ⟨"", [.encourage], .none, "利用工业遗产资源，开发具有观光体验、生产流程体验、购物体验、研学实践、科普展览、创意休闲等工业旅游模式，完善基础设施和配套服务，打造突出吉林工业形象和城市记忆的工业旅游线路"⟩
theorem rule_a215fae0fbd1_23 (e : Evidence) (cs : List Claim) :
    review check_a215fae0fbd1_23 e cs = .matchesText ↔ applies check_a215fae0fbd1_23 e cs :=
  matches_iff check_a215fae0fbd1_23 e cs
example : tests check_a215fae0fbd1_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十四条（节选）　鼓励利用工业遗产资源，建设工业文化产业园区、特色街区、创新创业基地、影视基地、城市综合体、开放空间、文化和旅游消费场所等，培育工业设计、工艺美术、工业创意等业态。
政策表述与事项
-/
def check_a215fae0fbd1_24 : Rule := ⟨"", [.encourage], .none, "利用工业遗产资源，建设工业文化产业园区、特色街区、创新创业基地、影视基地、城市综合体、开放空间、文化和旅游消费场所等，培育工业设计、工艺美术、工业创意等业态"⟩
theorem rule_a215fae0fbd1_24 (e : Evidence) (cs : List Claim) :
    review check_a215fae0fbd1_24 e cs = .matchesText ↔ applies check_a215fae0fbd1_24 e cs :=
  matches_iff check_a215fae0fbd1_24 e cs
example : tests check_a215fae0fbd1_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十五条（节选）　鼓励利用工业遗产资源，开展工业文化教育实践，培育工业文化研学实践基地（营地）、高校思想政治理论课实践教学基地。
政策表述与事项
-/
def check_a215fae0fbd1_25 : Rule := ⟨"", [.encourage], .none, "利用工业遗产资源，开展工业文化教育实践，培育工业文化研学实践基地（营地）、高校思想政治理论课实践教学基地"⟩
theorem rule_a215fae0fbd1_25 (e : Evidence) (cs : List Claim) :
    review check_a215fae0fbd1_25 e cs = .matchesText ↔ applies check_a215fae0fbd1_25 e cs :=
  matches_iff check_a215fae0fbd1_25 e cs
example : tests check_a215fae0fbd1_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六条（节选）　鼓励借助高科技手段提高管理水平，努力实现市政设施数字化管理。
政策表述与事项
-/
def check_0ecadfda04d0_6 : Rule := ⟨"", [.encourage], .none, "借助高科技手段提高管理水平，努力实现市政设施数字化管理"⟩
theorem rule_0ecadfda04d0_6 (e : Evidence) (cs : List Claim) :
    review check_0ecadfda04d0_6 e cs = .matchesText ↔ applies check_0ecadfda04d0_6 e cs :=
  matches_iff check_0ecadfda04d0_6 e cs
example : tests check_0ecadfda04d0_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十五条（节选）　鼓励和支持旅游服务企业通过资本、管理、技术合作等形式组建联合体，提高竞争能力和管理水平。
政策表述与事项
-/
def check_ef06595ad1cd_15 : Rule := ⟨"", [.encourage, .support], .none, "旅游服务企业通过资本、管理、技术合作等形式组建联合体，提高竞争能力和管理水平"⟩
theorem rule_ef06595ad1cd_15 (e : Evidence) (cs : List Claim) :
    review check_ef06595ad1cd_15 e cs = .matchesText ↔ applies check_ef06595ad1cd_15 e cs :=
  matches_iff check_ef06595ad1cd_15 e cs
example : tests check_ef06595ad1cd_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十六条（节选）　鼓励国内外投资者采用参股、兼并、承租、收购或者其他方式来本行政区域投资旅游业，开展旅游经营活动。
政策表述与事项
-/
def check_ef06595ad1cd_16 : Rule := ⟨"", [.encourage], .none, "国内外投资者采用参股、兼并、承租、收购或者其他方式来本行政区域投资旅游业，开展旅游经营活动"⟩
theorem rule_ef06595ad1cd_16 (e : Evidence) (cs : List Claim) :
    review check_ef06595ad1cd_16 e cs = .matchesText ↔ applies check_ef06595ad1cd_16 e cs :=
  matches_iff check_ef06595ad1cd_16 e cs
example : tests check_ef06595ad1cd_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第七条（节选）　鼓励公民树立爱国卫生理念，养成个人良好卫生习惯，注重文明健康生活方式，承担维护公共卫生义务。
政策表述与事项
-/
def check_331f7a43daa4_7 : Rule := ⟨"", [.encourage], .none, "公民树立爱国卫生理念，养成个人良好卫生习惯，注重文明健康生活方式，承担维护公共卫生义务"⟩
theorem rule_331f7a43daa4_7 (e : Evidence) (cs : List Claim) :
    review check_331f7a43daa4_7 e cs = .matchesText ↔ applies check_331f7a43daa4_7 e cs :=
  matches_iff check_331f7a43daa4_7 e cs
example : tests check_331f7a43daa4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十七条（节选）　倡导文明健康、绿色环保的生活方式，增强居民节约意识、环保意识、生态意识，反对和防止奢侈浪费。
政策表述与事项
-/
def check_331f7a43daa4_17 : Rule := ⟨"", [.advocate], .none, "文明健康、绿色环保的生活方式，增强居民节约意识、环保意识、生态意识，反对和防止奢侈浪费"⟩
theorem rule_331f7a43daa4_17 (e : Evidence) (cs : List Claim) :
    review check_331f7a43daa4_17 e cs = .matchesText ↔ applies check_331f7a43daa4_17 e cs :=
  matches_iff check_331f7a43daa4_17 e cs
example : tests check_331f7a43daa4_17 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
