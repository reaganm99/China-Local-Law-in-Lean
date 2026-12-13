import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第十八条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_7ec086671e9d_18 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_7ec086671e9d_18 (i : Nat) (e : Evidence) :
    review check_7ec086671e9d_18 i e = positive check_7ec086671e9d_18.mode ↔
    e.scope check_7ec086671e9d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec086671e9d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec086671e9d_18 i e
example : tests check_7ec086671e9d_18 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二十八条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_7ec086671e9d_28 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定由设区的市制定地方性法规的"]⟩
theorem rule_7ec086671e9d_28 (i : Nat) (e : Evidence) :
    review check_7ec086671e9d_28 i e = positive check_7ec086671e9d_28.mode ↔
    e.scope check_7ec086671e9d_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ec086671e9d_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ec086671e9d_28 i e
example : tests check_7ec086671e9d_28 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第三十三条（节选）　县级以上人民政府可以采取以下措施促进历史文化街区、不可移动文物、历史建筑的合理利用：（一）通过资金扶助、简化手续、减免费用、开发权益奖励等措施支持合理利用；（二）通过公开招标等方式，选择符合保护和利用要求的企业事业单位、社会团体和个人对历史文化街区、国有文物保护单位、国有历史建筑进行合理利用；（三）依法设立管理运营企业或者组织，开展历史文化街区、国有文物保护单位、国有历史建筑的合理利用；（四）采取收购、产权置换、租赁、托管等方式取得非国有文物保护单位、非国有历史建筑的所有权或者使用权，开展合理利用；（五）鼓励国家机关、企业事业单位、基层自治组织和社会组织将符合条件的不可移动文物、历史建筑作为办公场所；（六）支持非物质文化遗产代表性项目传承人在历史文化街区、不可移动文物、历史建筑中开展非物质文化遗产的传承和展示活动。
按项核对可选方式
-/
def check_635bac02ae35_33 : Rule :=
  ⟨"县级以上人民政府可以采取以下措施促进历史文化街区、不可移动文物、历史建筑的合理利用：", .option, ["通过资金扶助、简化手续、减免费用、开发权益奖励等措施支持合理利用", "通过公开招标等方式，选择符合保护和利用要求的企业事业单位、社会团体和个人对历史文化街区、国有文物保护单位、国有历史建筑进行合理利用", "依法设立管理运营企业或者组织，开展历史文化街区、国有文物保护单位、国有历史建筑的合理利用", "采取收购、产权置换、租赁、托管等方式取得非国有文物保护单位、非国有历史建筑的所有权或者使用权，开展合理利用", "鼓励国家机关、企业事业单位、基层自治组织和社会组织将符合条件的不可移动文物、历史建筑作为办公场所", "支持非物质文化遗产代表性项目传承人在历史文化街区、不可移动文物、历史建筑中开展非物质文化遗产的传承和展示活动"]⟩
theorem rule_635bac02ae35_33 (i : Nat) (e : Evidence) :
    review check_635bac02ae35_33 i e = positive check_635bac02ae35_33.mode ↔
    e.scope check_635bac02ae35_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_635bac02ae35_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_635bac02ae35_33 i e
example : tests check_635bac02ae35_33 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第十二条（节选）　在维护旅游文明方面，自觉遵守下列行为规范：（一）文明出行、文明观景，做文明旅游的实践者、传播者、引导者；（二）尊重地方历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；（三）服从旅游景区工作人员的引导和管理，爱护景区的公共设施，不乱扔垃圾，保护生态环境；（四）爱护文物古迹、风景名胜等旅游资源，不刻划、涂画、张贴、攀爬；（五）瞻仰英雄烈士纪念设施和参观爱国主义教育场所时，保持庄严肃穆；（六）出境旅游自觉维护国家荣誉，不从事有损国格、人格的行为；（七）其他旅游文明行为规范。
按项核对办理规定
-/
def check_43dc1652ebf3_12 : Rule :=
  ⟨"在维护旅游文明方面，自觉遵守下列行为规范：", .standard, ["文明出行、文明观景，做文明旅游的实践者、传播者、引导者", "尊重地方历史文化传统、风俗习惯、宗教信仰和礼仪禁忌", "服从旅游景区工作人员的引导和管理，爱护景区的公共设施，不乱扔垃圾，保护生态环境", "爱护文物古迹、风景名胜等旅游资源，不刻划、涂画、张贴、攀爬", "瞻仰英雄烈士纪念设施和参观爱国主义教育场所时，保持庄严肃穆", "出境旅游自觉维护国家荣誉，不从事有损国格、人格的行为", "其他旅游文明行为规范"]⟩
theorem rule_43dc1652ebf3_12 (i : Nat) (e : Evidence) :
    review check_43dc1652ebf3_12 i e = positive check_43dc1652ebf3_12.mode ↔
    e.scope check_43dc1652ebf3_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43dc1652ebf3_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43dc1652ebf3_12 i e
example : tests check_43dc1652ebf3_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第十六条（节选）　在惠州西湖风景名胜区内进行下列活动，应当经风景名胜区管理机构依法报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）填湖、造地等改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_ac2da1bd71ad_16 : Rule :=
  ⟨"在惠州西湖风景名胜区内进行下列活动，应当经风景名胜区管理机构依法报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "填湖、造地等改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_ac2da1bd71ad_16 (i : Nat) (e : Evidence) :
    review check_ac2da1bd71ad_16 i e = positive check_ac2da1bd71ad_16.mode ↔
    e.scope check_ac2da1bd71ad_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac2da1bd71ad_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ac2da1bd71ad_16 i e
example : tests check_ac2da1bd71ad_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
