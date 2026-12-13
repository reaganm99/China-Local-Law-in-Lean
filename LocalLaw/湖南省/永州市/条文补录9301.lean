import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第三十条（节选）　市、县(区)人民政府可以采取以下措施促进保护对象的合理利用：（一）通过资金扶助、依法减免费用、开发权益奖励等措施支持合理利用；（二）设立管理运营企业或者组织，对历史文化资源进行整合、挖掘和宣传；（三）鼓励国家机关、企业事业单位、基层自治组织和社会组织以及个人将符合条件的历史建筑作为公共开放场所；（四）支持非物质文化遗产代表性项目传承人在历史文化街区、不可移动文物、历史建筑中开展非物质文化遗产的传承活动。
按项核对可选方式
-/
def check_a45f5beba1f6_30 : Rule :=
  ⟨"市、县(区)人民政府可以采取以下措施促进保护对象的合理利用：", .option, ["通过资金扶助、依法减免费用、开发权益奖励等措施支持合理利用", "设立管理运营企业或者组织，对历史文化资源进行整合、挖掘和宣传", "鼓励国家机关、企业事业单位、基层自治组织和社会组织以及个人将符合条件的历史建筑作为公共开放场所", "支持非物质文化遗产代表性项目传承人在历史文化街区、不可移动文物、历史建筑中开展非物质文化遗产的传承活动"]⟩
theorem rule_a45f5beba1f6_30 (i : Nat) (e : Evidence) :
    review check_a45f5beba1f6_30 i e = positive check_a45f5beba1f6_30.mode ↔
    e.scope check_a45f5beba1f6_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a45f5beba1f6_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a45f5beba1f6_30 i e
example : tests check_a45f5beba1f6_30 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十条（节选）　倡导下列文明出行行为：（一）公共交通工具的驾驶人员用语文明、服务规范，保持车船干净整洁；（二）乘坐公共交通工具时，主动为老弱病残孕等需要帮助的乘客让座；（三）行人通过路口、横过道路时，不使用耳机听音乐、广播，不浏览手机等电子设备；（四）规范使用互联网共享交通工具。
按项核对政策支持
-/
def check_3ac8cd2d41a5_10 : Rule :=
  ⟨"倡导下列文明出行行为：", .support, ["公共交通工具的驾驶人员用语文明、服务规范，保持车船干净整洁", "乘坐公共交通工具时，主动为老弱病残孕等需要帮助的乘客让座", "行人通过路口、横过道路时，不使用耳机听音乐、广播，不浏览手机等电子设备", "规范使用互联网共享交通工具"]⟩
theorem rule_3ac8cd2d41a5_10 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_10 i e = positive check_3ac8cd2d41a5_10.mode ↔
    e.scope check_3ac8cd2d41a5_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_10 i e
example : tests check_3ac8cd2d41a5_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十一条（节选）　倡导下列公共秩序文明行为：（一）着装得体，举止文明，不大声喧哗，不说粗话脏话；（二）乘坐电梯先出后进，上下楼梯靠右通行；（三）等候服务，依次排队；（四）在公共场所内控制手机、电脑等电子设备音量。
按项核对政策支持
-/
def check_3ac8cd2d41a5_11 : Rule :=
  ⟨"倡导下列公共秩序文明行为：", .support, ["着装得体，举止文明，不大声喧哗，不说粗话脏话", "乘坐电梯先出后进，上下楼梯靠右通行", "等候服务，依次排队", "在公共场所内控制手机、电脑等电子设备音量"]⟩
theorem rule_3ac8cd2d41a5_11 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_11 i e = positive check_3ac8cd2d41a5_11.mode ↔
    e.scope check_3ac8cd2d41a5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_11 i e
example : tests check_3ac8cd2d41a5_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十二条（节选）　倡导下列文明健康、绿色环保生活方式：（一）优先选择步行、骑行非机动车或者乘坐公共交通工具出行；（二）优先使用节能和可循环利用的产品，减少使用塑料制品和一次性用品，节约使用水、电、油、气、纸等资源；（三）自觉参与垃圾减量，减少垃圾生成，支持垃圾资源化利用；（四）参加保护森林资源、植树造林、养绿护绿等活动；（五）参与全民阅读、全民普法、全民健身、全民科普等活动。
按项核对政策支持
-/
def check_3ac8cd2d41a5_12 : Rule :=
  ⟨"倡导下列文明健康、绿色环保生活方式：", .support, ["优先选择步行、骑行非机动车或者乘坐公共交通工具出行", "优先使用节能和可循环利用的产品，减少使用塑料制品和一次性用品，节约使用水、电、油、气、纸等资源", "自觉参与垃圾减量，减少垃圾生成，支持垃圾资源化利用", "参加保护森林资源、植树造林、养绿护绿等活动", "参与全民阅读、全民普法、全民健身、全民科普等活动"]⟩
theorem rule_3ac8cd2d41a5_12 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_12 i e = positive check_3ac8cd2d41a5_12.mode ↔
    e.scope check_3ac8cd2d41a5_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_12 i e
example : tests check_3ac8cd2d41a5_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十六条（节选）　倡导下列家庭文明行为：（一）树立、传承优良家风家训，弘扬家庭美德；（二）孝亲敬老，关心照料老年人，给予老年人陪伴和精神慰藉；（三）家庭成员互敬互爱、和睦相处、平等相待，支持彼此事业，共同承担家务；（四）关爱未成年人身心健康成长，教育引导其养成良好的文明行为习惯。
按项核对政策支持
-/
def check_3ac8cd2d41a5_16 : Rule :=
  ⟨"倡导下列家庭文明行为：", .support, ["树立、传承优良家风家训，弘扬家庭美德", "孝亲敬老，关心照料老年人，给予老年人陪伴和精神慰藉", "家庭成员互敬互爱、和睦相处、平等相待，支持彼此事业，共同承担家务", "关爱未成年人身心健康成长，教育引导其养成良好的文明行为习惯"]⟩
theorem rule_3ac8cd2d41a5_16 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_16 i e = positive check_3ac8cd2d41a5_16.mode ↔
    e.scope check_3ac8cd2d41a5_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_16 i e
example : tests check_3ac8cd2d41a5_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十八条（节选）　倡导下列校园文明行为：（一）立德树人，促进文明行为习惯养成，培育健康向上的校园文化；（二）为人师表，遵守教师职业道德规范和职业行为准则，规范教育教学行为，树立良好师德师风；（三）尊师勤学，遵守学生守则，爱护校园环境和教学设施。
按项核对政策支持
-/
def check_3ac8cd2d41a5_18 : Rule :=
  ⟨"倡导下列校园文明行为：", .support, ["立德树人，促进文明行为习惯养成，培育健康向上的校园文化", "为人师表，遵守教师职业道德规范和职业行为准则，规范教育教学行为，树立良好师德师风", "尊师勤学，遵守学生守则，爱护校园环境和教学设施"]⟩
theorem rule_3ac8cd2d41a5_18 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_18 i e = positive check_3ac8cd2d41a5_18.mode ↔
    e.scope check_3ac8cd2d41a5_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_18 i e
example : tests check_3ac8cd2d41a5_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十九条（节选）　倡导下列社区文明行为：（一）遵守居民公约、社区管理规约，配合社区、物业服务企业依法依规开展服务和管理工作；（二）邻里之间和睦相处，依法、友善处理矛盾纠纷；（三）规范使用社区公共空间、设施、设备，文明晾晒；（四）文明饲养宠物，避免影响他人，不遗弃、虐待宠物。
按项核对政策支持
-/
def check_3ac8cd2d41a5_19 : Rule :=
  ⟨"倡导下列社区文明行为：", .support, ["遵守居民公约、社区管理规约，配合社区、物业服务企业依法依规开展服务和管理工作", "邻里之间和睦相处，依法、友善处理矛盾纠纷", "规范使用社区公共空间、设施、设备，文明晾晒", "文明饲养宠物，避免影响他人，不遗弃、虐待宠物"]⟩
theorem rule_3ac8cd2d41a5_19 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_19 i e = positive check_3ac8cd2d41a5_19.mode ↔
    e.scope check_3ac8cd2d41a5_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_19 i e
example : tests check_3ac8cd2d41a5_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第二十一条（节选）　倡导下列移风易俗行为：（一）婚（喜）事新办，丧事简办，文明、节俭，不攀比、不铺张、不浪费；（二）厚养薄葬，实施绿色生态殡葬，文明、环保祭祀；（三）崇尚科学，远离邪教组织和封建迷信活动。
按项核对政策支持
-/
def check_3ac8cd2d41a5_21 : Rule :=
  ⟨"倡导下列移风易俗行为：", .support, ["婚（喜）事新办，丧事简办，文明、节俭，不攀比、不铺张、不浪费", "厚养薄葬，实施绿色生态殡葬，文明、环保祭祀", "崇尚科学，远离邪教组织和封建迷信活动"]⟩
theorem rule_3ac8cd2d41a5_21 (i : Nat) (e : Evidence) :
    review check_3ac8cd2d41a5_21 i e = positive check_3ac8cd2d41a5_21.mode ↔
    e.scope check_3ac8cd2d41a5_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ac8cd2d41a5_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ac8cd2d41a5_21 i e
example : tests check_3ac8cd2d41a5_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
