import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第九条（节选）　支持建设陆港大数据中心，加强与西部陆海新通道沿线城市、东盟国家的跨区域综合运营和物流服务的对接，推动公路、铁路、航空和水运等物流信息互联互通。
政策表述与事项
-/
def check_c32f4876f2f3_9 : Rule := ⟨"", [.support], .none, "建设陆港大数据中心，加强与西部陆海新通道沿线城市、东盟国家的跨区域综合运营和物流服务的对接，推动公路、铁路、航空和水运等物流信息互联互通"⟩
theorem rule_c32f4876f2f3_9 (e : Evidence) (cs : List Claim) :
    review check_c32f4876f2f3_9 e cs = .matchesText ↔ applies check_c32f4876f2f3_9 e cs :=
  matches_iff check_c32f4876f2f3_9 e cs
example : tests check_c32f4876f2f3_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《怀化国际陆港建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a
原文节选
第十三条（节选）　支持陆港经开区加大对外贸易和货物代理市场主体的培育力度，激发市场主体活力，扩大对外贸易。
政策表述与事项
-/
def check_c32f4876f2f3_13 : Rule := ⟨"", [.support], .none, "陆港经开区加大对外贸易和货物代理市场主体的培育力度，激发市场主体活力，扩大对外贸易"⟩
theorem rule_c32f4876f2f3_13 (e : Evidence) (cs : List Claim) :
    review check_c32f4876f2f3_13 e cs = .matchesText ↔ applies check_c32f4876f2f3_13 e cs :=
  matches_iff check_c32f4876f2f3_13 e cs
example : tests check_c32f4876f2f3_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第二十二条（节选）　鼓励、支持传统村落与周边自然景观、历史文化资源进行整合利用，优先安排文化旅游产业发展项目，促进村民就业，增加村民收入。
政策表述与事项
-/
def check_d9d0476b263e_22 : Rule := ⟨"", [.encourage, .support], .none, "传统村落与周边自然景观、历史文化资源进行整合利用，优先安排文化旅游产业发展项目，促进村民就业，增加村民收入"⟩
theorem rule_d9d0476b263e_22 (e : Evidence) (cs : List Claim) :
    review check_d9d0476b263e_22 e cs = .matchesText ↔ applies check_d9d0476b263e_22 e cs :=
  matches_iff check_d9d0476b263e_22 e cs
example : tests check_d9d0476b263e_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第九条（节选）　支持和鼓励经营快递业务的企业共用分拣设施，开展共同配送、集中配送，降低寄递成本。
政策表述与事项
-/
def check_9aa399e23cf7_9 : Rule := ⟨"", [.support, .encourage], .none, "经营快递业务的企业共用分拣设施，开展共同配送、集中配送，降低寄递成本"⟩
theorem rule_9aa399e23cf7_9 (e : Evidence) (cs : List Claim) :
    review check_9aa399e23cf7_9 e cs = .matchesText ↔ applies check_9aa399e23cf7_9 e cs :=
  matches_iff check_9aa399e23cf7_9 e cs
example : tests check_9aa399e23cf7_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第十五条（节选）　鼓励高等院校、医疗机构、制药企业、社会团体和个人从事民族民间医药的收集、发掘、整理和研究，推进民族民间医药科技创新和成果转化。
政策表述与事项
-/
def check_64dc73caf45f_15 : Rule := ⟨"", [.encourage], .none, "高等院校、医疗机构、制药企业、社会团体和个人从事民族民间医药的收集、发掘、整理和研究，推进民族民间医药科技创新和成果转化"⟩
theorem rule_64dc73caf45f_15 (e : Evidence) (cs : List Claim) :
    review check_64dc73caf45f_15 e cs = .matchesText ↔ applies check_64dc73caf45f_15 e cs :=
  matches_iff check_64dc73caf45f_15 e cs
example : tests check_64dc73caf45f_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第三条（节选）　鼓励部门和单位到革命旧址、遗址、纪念场馆等场所，进行教育教学活动。
政策表述与事项
-/
def check_632cbe3493c1_3 : Rule := ⟨"", [.encourage], .none, "部门和单位到革命旧址、遗址、纪念场馆等场所，进行教育教学活动"⟩
theorem rule_632cbe3493c1_3 (e : Evidence) (cs : List Claim) :
    review check_632cbe3493c1_3 e cs = .matchesText ↔ applies check_632cbe3493c1_3 e cs :=
  matches_iff check_632cbe3493c1_3 e cs
example : tests check_632cbe3493c1_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《怀化市革命文物保护利用若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445
原文节选
第八条（节选）　支持围绕革命人物、革命历史事件、纪念场馆等，打造旅游经典景区；
政策表述与事项
-/
def check_632cbe3493c1_8 : Rule := ⟨"", [.support], .none, "围绕革命人物、革命历史事件、纪念场馆等，打造旅游经典景区"⟩
theorem rule_632cbe3493c1_8 (e : Evidence) (cs : List Claim) :
    review check_632cbe3493c1_8 e cs = .matchesText ↔ applies check_632cbe3493c1_8 e cs :=
  matches_iff check_632cbe3493c1_8 e cs
example : tests check_632cbe3493c1_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
