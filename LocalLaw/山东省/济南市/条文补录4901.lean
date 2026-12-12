import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十一条（节选）　国家机关、事业单位不得违约或者变相延长期限拖欠市场主体的货物、工程、服务等款项。大型企业不得利用市场优势地位拖欠中小企业账款。
两项禁止分句核对
-/
def check_3f81740941e3_21 : Rule :=
  ⟨⟨"国家机关、事业单位", .mustNot, "违约或者变相延长期限拖欠市场主体的货物、工程、服务等款项"⟩, ⟨"大型企业", .mustNot, "利用市场优势地位拖欠中小企业账款"⟩⟩
theorem rule_3f81740941e3_21 (e : Evidence) :
    review check_3f81740941e3_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_3f81740941e3_21.first = .yes ∧ e.happened true check_3f81740941e3_21.first = desired .mustNot) ∧
      (e.applies false check_3f81740941e3_21.second = .yes ∧ e.happened false check_3f81740941e3_21.second = desired .mustNot) :=
  both_iff check_3f81740941e3_21 e
example : tests check_3f81740941e3_21 =
    [.forbidden, .forbidden, .satisfied, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第四十五条（节选）　供水主管部门应当依法负责城市饮用水水源保护的监督管理；卫生健康主管部门应当依法负责对供水企业和涉及饮用水卫生安全的产品进行卫生监督管理；
两项义务分句核对
-/
def check_9af1d8333214_45 : Rule :=
  ⟨⟨"供水主管部门", .must, "依法负责城市饮用水水源保护的监督管理"⟩, ⟨"卫生健康主管部门", .must, "依法负责对供水企业和涉及饮用水卫生安全的产品进行卫生监督管理"⟩⟩
theorem rule_9af1d8333214_45 (e : Evidence) :
    review check_9af1d8333214_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9af1d8333214_45.first = .yes ∧ e.happened true check_9af1d8333214_45.first = desired .must) ∧
      (e.applies false check_9af1d8333214_45.second = .yes ∧ e.happened false check_9af1d8333214_45.second = desired .must) :=
  both_iff check_9af1d8333214_45 e
example : tests check_9af1d8333214_45 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第二十一条（节选）　村民委员会应当按照国家规定提取固定资产折旧费，列入会计专户管理，用于固定资产的购建、更新、改造，不得挪作他用。
先义务后禁止分句核对
-/
def check_d3bbc6e4d1fc_21 : Rule :=
  ⟨⟨"村民委员会", .must, "按照国家规定提取固定资产折旧费，列入会计专户管理，用于固定资产的购建、更新、改造"⟩, ⟨"村民委员会", .mustNot, "挪作他用"⟩⟩
theorem rule_d3bbc6e4d1fc_21 (e : Evidence) :
    review check_d3bbc6e4d1fc_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d3bbc6e4d1fc_21.first = .yes ∧ e.happened true check_d3bbc6e4d1fc_21.first = desired .must) ∧
      (e.applies false check_d3bbc6e4d1fc_21.second = .yes ∧ e.happened false check_d3bbc6e4d1fc_21.second = desired .mustNot) :=
  both_iff check_d3bbc6e4d1fc_21 e
example : tests check_d3bbc6e4d1fc_21 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
