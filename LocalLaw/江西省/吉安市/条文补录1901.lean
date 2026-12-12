import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第八条（节选）　鼓励、支持行业协会协调相关农业经营主体共同制定体现吉安市特色的农产品团体标准，并通过全国团体标准信息平台进行自我声明公开。
政策表述与事项
-/
def check_f1694e5fcd24_8 : Rule := ⟨"", [.encourage, .support], .none, "行业协会协调相关农业经营主体共同制定体现吉安市特色的农产品团体标准，并通过全国团体标准信息平台进行自我声明公开"⟩
theorem rule_f1694e5fcd24_8 (e : Evidence) (cs : List Claim) :
    review check_f1694e5fcd24_8 e cs = .matchesText ↔ applies check_f1694e5fcd24_8 e cs :=
  matches_iff check_f1694e5fcd24_8 e cs
example : tests check_f1694e5fcd24_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十三条（节选）　鼓励保险服务机构开展环境污染责任保险业务，做好承保理赔和防灾减损等工作。
政策表述与事项
-/
def check_eae65785ef36_13 : Rule := ⟨"", [.encourage], .none, "保险服务机构开展环境污染责任保险业务，做好承保理赔和防灾减损等工作"⟩
theorem rule_eae65785ef36_13 (e : Evidence) (cs : List Claim) :
    review check_eae65785ef36_13 e cs = .matchesText ↔ applies check_eae65785ef36_13 e cs :=
  matches_iff check_eae65785ef36_13 e cs
example : tests check_eae65785ef36_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十四条（节选）　鼓励开发区（园区）间、企业间进行工业固体废物承接利用，共享基础设施；
政策表述与事项
-/
def check_eae65785ef36_14 : Rule := ⟨"", [.encourage], .none, "开发区（园区）间、企业间进行工业固体废物承接利用，共享基础设施"⟩
theorem rule_eae65785ef36_14 (e : Evidence) (cs : List Claim) :
    review check_eae65785ef36_14 e cs = .matchesText ↔ applies check_eae65785ef36_14 e cs :=
  matches_iff check_eae65785ef36_14 e cs
example : tests check_eae65785ef36_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十九条（节选）　鼓励工业危险废物产生单位按照国家和省有关规定将环境风险可控的工业危险废物，作为另一家单位环境治理或者工业生产的替代原料进行定向利用。
政策表述与事项
-/
def check_eae65785ef36_19 : Rule := ⟨"", [.encourage], .none, "工业危险废物产生单位按照国家和省有关规定将环境风险可控的工业危险废物，作为另一家单位环境治理或者工业生产的替代原料进行定向利用"⟩
theorem rule_eae65785ef36_19 (e : Evidence) (cs : List Claim) :
    review check_eae65785ef36_19 e cs = .matchesText ↔ applies check_eae65785ef36_19 e cs :=
  matches_iff check_eae65785ef36_19 e cs
example : tests check_eae65785ef36_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第二十五条（节选）　鼓励和支持具备危险废物经营资质条件的单位建设区域性危险废物收集网点和贮存设施，依法收集小微企业产生的工业危险废物。
政策表述与事项
-/
def check_eae65785ef36_25 : Rule := ⟨"", [.encourage, .support], .none, "具备危险废物经营资质条件的单位建设区域性危险废物收集网点和贮存设施，依法收集小微企业产生的工业危险废物"⟩
theorem rule_eae65785ef36_25 (e : Evidence) (cs : List Claim) :
    review check_eae65785ef36_25 e cs = .matchesText ↔ applies check_eae65785ef36_25 e cs :=
  matches_iff check_eae65785ef36_25 e cs
example : tests check_eae65785ef36_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二十七条（节选）　鼓励在吉安武功山景区内经依法批准从事游览服务的交通营运工具使用清洁能源，[并保持车体清洁。
政策表述与事项
-/
def check_1c5f80e3536d_27 : Rule := ⟨"", [.encourage], .none, "在吉安武功山景区内经依法批准从事游览服务的交通营运工具使用清洁能源，[并保持车体清洁"⟩
theorem rule_1c5f80e3536d_27 (e : Evidence) (cs : List Claim) :
    review check_1c5f80e3536d_27 e cs = .matchesText ↔ applies check_1c5f80e3536d_27 e cs :=
  matches_iff check_1c5f80e3536d_27 e cs
example : tests check_1c5f80e3536d_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
