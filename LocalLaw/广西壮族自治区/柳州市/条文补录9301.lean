import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四十六条（节选）　市、区人民政府可以采取以下措施促进保护对象的合理利用：（一）对历史文化街区、历史地段进行业态策划，鼓励开展当地传统手工业、特色产业、非物质文化遗产传承和利用等具有地方特色的生产经营活动；（二）通过政策引导、资金扶助、费用减免、奖励等方式鼓励社会资本和个人投入保护利用；（三）设立管理运营企业或组织，对历史文化资源进行整合、挖掘和宣传；（四）采取政府收购、产权置换等方式对非国有历史建筑进行保护利用；（五）通过授权或者委托符合条件的企事业单位、研究机构、行业协会和其他社会组织开展与历史文化名城保护相关的基础研究、专业培训等工作；（六）鼓励国家机关、企业事业单位、基层自治组织、社会组织和个人将符合条件的历史文化场所定期或者部分对公众开放；（七）通过出租、托管等方式对国有历史建筑进行合理利用。
按项核对可选方式
-/
def check_9134ee6f3886_46 : Rule :=
  ⟨"市、区人民政府可以采取以下措施促进保护对象的合理利用：", .option, ["对历史文化街区、历史地段进行业态策划，鼓励开展当地传统手工业、特色产业、非物质文化遗产传承和利用等具有地方特色的生产经营活动", "通过政策引导、资金扶助、费用减免、奖励等方式鼓励社会资本和个人投入保护利用", "设立管理运营企业或组织，对历史文化资源进行整合、挖掘和宣传", "采取政府收购、产权置换等方式对非国有历史建筑进行保护利用", "通过授权或者委托符合条件的企事业单位、研究机构、行业协会和其他社会组织开展与历史文化名城保护相关的基础研究、专业培训等工作", "鼓励国家机关、企业事业单位、基层自治组织、社会组织和个人将符合条件的历史文化场所定期或者部分对公众开放", "通过出租、托管等方式对国有历史建筑进行合理利用"]⟩
theorem rule_9134ee6f3886_46 (i : Nat) (e : Evidence) :
    review check_9134ee6f3886_46 i e = positive check_9134ee6f3886_46.mode ↔
    e.scope check_9134ee6f3886_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9134ee6f3886_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9134ee6f3886_46 i e
example : tests check_9134ee6f3886_46 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第六条（节选）　规定下列事项的地方性法规，应当由市人民代表大会通过：（一）法律规定应当由市人民代表大会通过的事项；（二）本行政区域特别重大的事项；（三）市人民代表大会认为应当由其制定地方性法规的事项。
按项核对办理要求
-/
def check_625dff11d637_6 : Rule :=
  ⟨"规定下列事项的地方性法规，应当由市人民代表大会通过：", .duty, ["法律规定应当由市人民代表大会通过的事项", "本行政区域特别重大的事项", "市人民代表大会认为应当由其制定地方性法规的事项"]⟩
theorem rule_625dff11d637_6 (i : Nat) (e : Evidence) :
    review check_625dff11d637_6 i e = positive check_625dff11d637_6.mode ↔
    e.scope check_625dff11d637_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_625dff11d637_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_625dff11d637_6 i e
example : tests check_625dff11d637_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第二十条（节选）　莲花山保护管理机构应当会同有关主管部门对莲花山保护范围内的自然、人文资源按照下列要求进行保护：（一）建立古墓葬、碑碣石刻等文物古迹档案，划定保护范围，设立保护标志，落实保护措施；（二）组织对古树名木进行调查、鉴定、定级、编号，登记造册，设置保护标识，落实养护责任单位、责任人；（三）划定湿地保护范围，制定保护方案。
按项核对办理要求
-/
def check_eea38aadb2d2_20 : Rule :=
  ⟨"莲花山保护管理机构应当会同有关主管部门对莲花山保护范围内的自然、人文资源按照下列要求进行保护：", .duty, ["建立古墓葬、碑碣石刻等文物古迹档案，划定保护范围，设立保护标志，落实保护措施", "组织对古树名木进行调查、鉴定、定级、编号，登记造册，设置保护标识，落实养护责任单位、责任人", "划定湿地保护范围，制定保护方案"]⟩
theorem rule_eea38aadb2d2_20 (i : Nat) (e : Evidence) :
    review check_eea38aadb2d2_20 i e = positive check_eea38aadb2d2_20.mode ↔
    e.scope check_eea38aadb2d2_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eea38aadb2d2_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eea38aadb2d2_20 i e
example : tests check_eea38aadb2d2_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第二十四条（节选）　莲花山保护范围内进行下列活动，应当依法办理审批手续，有关主管部门作出批准决定的，应当通报莲花山保护管理机构:（一）新增摩崖石刻、碑碣、雕塑等;（二）设置大型户外广告；（三）举办大型或者营业性的体育赛事、会展、演出、游乐等活动；（四）其他可能影响生态环境的活动。
按项核对办理要求
-/
def check_eea38aadb2d2_24 : Rule :=
  ⟨"莲花山保护范围内进行下列活动，应当依法办理审批手续，有关主管部门作出批准决定的，应当通报莲花山保护管理机构:", .duty, ["新增摩崖石刻、碑碣、雕塑等", "设置大型户外广告", "举办大型或者营业性的体育赛事、会展、演出、游乐等活动", "其他可能影响生态环境的活动"]⟩
theorem rule_eea38aadb2d2_24 (i : Nat) (e : Evidence) :
    review check_eea38aadb2d2_24 i e = positive check_eea38aadb2d2_24.mode ↔
    e.scope check_eea38aadb2d2_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eea38aadb2d2_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eea38aadb2d2_24 i e
example : tests check_eea38aadb2d2_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
