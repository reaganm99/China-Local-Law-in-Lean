import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第十五条（节选）　垃圾处置设施、场所选址不得在下列区域：（一）饮用水水源保护区；（二）洪泛区和泄洪道；（三）永久基本农田集中区域；（四）风景名胜区；（五）自然保护区；（六）其他法律、法规规定的区域。
按项核对明列禁止
-/
def check_224267fe70b0_15 : Rule :=
  ⟨"垃圾处置设施、场所选址不得在下列区域：", .ban, ["饮用水水源保护区", "洪泛区和泄洪道", "永久基本农田集中区域", "风景名胜区", "自然保护区", "其他法律、法规规定的区域"]⟩
theorem rule_224267fe70b0_15 (i : Nat) (e : Evidence) :
    review check_224267fe70b0_15 i e = positive check_224267fe70b0_15.mode ↔
    e.scope check_224267fe70b0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_224267fe70b0_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_224267fe70b0_15 i e
example : tests check_224267fe70b0_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二十条（节选）　实行农村垃圾清扫、投放责任人制度，责任人按照下列规定确定：（一）村（居）民的宅基地、承包地和住处，该村（居）民为责任人；（二）村（社区）范围内的道路、沟塘等公共区域，村（居）民委员会为责任人；（三）集镇、农贸市场，管理者为责任人；（四）旅游、餐饮、娱乐等经营场所，经营者为责任人；（五）公园、广场、公共绿地等公共场所，管理者为责任人；（六）机关、企事业单位、社会团体以及其他组织的办公和生产场所，该单位为责任人；（七）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_224267fe70b0_20 : Rule :=
  ⟨"实行农村垃圾清扫、投放责任人制度，责任人按照下列规定确定：", .standard, ["村（居）民的宅基地、承包地和住处，该村（居）民为责任人", "村（社区）范围内的道路、沟塘等公共区域，村（居）民委员会为责任人", "集镇、农贸市场，管理者为责任人", "旅游、餐饮、娱乐等经营场所，经营者为责任人", "公园、广场、公共绿地等公共场所，管理者为责任人", "机关、企事业单位、社会团体以及其他组织的办公和生产场所，该单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_224267fe70b0_20 (i : Nat) (e : Evidence) :
    review check_224267fe70b0_20 i e = positive check_224267fe70b0_20.mode ↔
    e.scope check_224267fe70b0_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_224267fe70b0_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_224267fe70b0_20 i e
example : tests check_224267fe70b0_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十一条（节选）　倡导下列文明行为：（一）婚事新办，控制宴席规模和档次，仪式从简，贺礼从轻，抵制借婚姻索取高额彩礼；（二）丧事简办，节地安葬，以敬花、植树、清扫墓碑等方式文明祭扫；（三）子女升学、新居乔迁、老人寿诞等喜庆事宜不安排或者节俭安排宴席；（四）抵制愚昧迷信和其他低俗活动。
按项核对政策支持
-/
def check_144c768c5c3d_11 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["婚事新办，控制宴席规模和档次，仪式从简，贺礼从轻，抵制借婚姻索取高额彩礼", "丧事简办，节地安葬，以敬花、植树、清扫墓碑等方式文明祭扫", "子女升学、新居乔迁、老人寿诞等喜庆事宜不安排或者节俭安排宴席", "抵制愚昧迷信和其他低俗活动"]⟩
theorem rule_144c768c5c3d_11 (i : Nat) (e : Evidence) :
    review check_144c768c5c3d_11 i e = positive check_144c768c5c3d_11.mode ↔
    e.scope check_144c768c5c3d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_144c768c5c3d_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_144c768c5c3d_11 i e
example : tests check_144c768c5c3d_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十二条（节选）　农村居民应当遵守村规民约，并在农村自觉遵守下列规定：（一）维护村容村貌；（二）保持住宅室内和房前屋后卫生、整洁，不随意堆放垃圾、土石、柴草等杂物；（三）遵守道路交通安全规定，不利用公路打场晒粮；（四）妥善处理秸秆，不在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、垃圾和其他杂物；（五）法律、法规的其他规定。
按项核对办理要求
-/
def check_144c768c5c3d_22 : Rule :=
  ⟨"农村居民应当遵守村规民约，并在农村自觉遵守下列规定：", .duty, ["维护村容村貌", "保持住宅室内和房前屋后卫生、整洁，不随意堆放垃圾、土石、柴草等杂物", "遵守道路交通安全规定，不利用公路打场晒粮", "妥善处理秸秆，不在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、垃圾和其他杂物", "法律、法规的其他规定"]⟩
theorem rule_144c768c5c3d_22 (i : Nat) (e : Evidence) :
    review check_144c768c5c3d_22 i e = positive check_144c768c5c3d_22.mode ↔
    e.scope check_144c768c5c3d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_144c768c5c3d_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_144c768c5c3d_22 i e
example : tests check_144c768c5c3d_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第十九条（节选）　砀山县人民政府文化和旅游等有关部门应当采取下列措施，促进砀山酥梨产业文旅融合发展：（一）挖掘整理砀山酥梨产业文化、共生文化、民俗文化，支持砀山酥梨文艺作品创作，发展砀山酥梨文化创意产业；（二）举办砀山梨花节、采梨节，丰富梨园景观，创新场景消费；（三）依托黄河故道、梨树王景区等，打造乡村旅游精品线路；（四）围绕砀山酥梨开展科教研学、宣传推介等活动。
按项核对办理要求
-/
def check_e0b3d5aa808d_19 : Rule :=
  ⟨"砀山县人民政府文化和旅游等有关部门应当采取下列措施，促进砀山酥梨产业文旅融合发展：", .duty, ["挖掘整理砀山酥梨产业文化、共生文化、民俗文化，支持砀山酥梨文艺作品创作，发展砀山酥梨文化创意产业", "举办砀山梨花节、采梨节，丰富梨园景观，创新场景消费", "依托黄河故道、梨树王景区等，打造乡村旅游精品线路", "围绕砀山酥梨开展科教研学、宣传推介等活动"]⟩
theorem rule_e0b3d5aa808d_19 (i : Nat) (e : Evidence) :
    review check_e0b3d5aa808d_19 i e = positive check_e0b3d5aa808d_19.mode ↔
    e.scope check_e0b3d5aa808d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0b3d5aa808d_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0b3d5aa808d_19 i e
example : tests check_e0b3d5aa808d_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第八条（节选）　市、县（区）人民政府及其文化和旅游部门应当按照下列规定对代表性项目实行分级保护：（一）对国家级、省级代表性项目，落实保护规划、设立展示场所，安排、督促保护单位为代表性传承人设立工作室；（二）对市级、县级代表性项目，组织保护单位编制保护计划，并监督实施。
按项核对办理要求
-/
def check_84a1fb93c52a_8 : Rule :=
  ⟨"市、县（区）人民政府及其文化和旅游部门应当按照下列规定对代表性项目实行分级保护：", .duty, ["对国家级、省级代表性项目，落实保护规划、设立展示场所，安排、督促保护单位为代表性传承人设立工作室", "对市级、县级代表性项目，组织保护单位编制保护计划，并监督实施"]⟩
theorem rule_84a1fb93c52a_8 (i : Nat) (e : Evidence) :
    review check_84a1fb93c52a_8 i e = positive check_84a1fb93c52a_8.mode ↔
    e.scope check_84a1fb93c52a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84a1fb93c52a_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84a1fb93c52a_8 i e
example : tests check_84a1fb93c52a_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第六条（节选）　在适宜进行高标准农田建设的区域和高标准农田建设项目区，可以采取下列措施推进适度规模经营：（一）在尊重农民意愿的基础上，由村民委员会或者其他发包方依法组织土地承包经营权互换，推进“一户一块田”；（二）引导、支持新型农业经营主体开展“小田变大田”改造；（三）鼓励新型农业经营主体、农村集体经济组织依法参与土地承包经营权流转；（四）鼓励新型农业经营主体、其他专业化公司为农民提供托管服务；（五）符合法律、法规规定的其他方式。
按项核对可选方式
-/
def check_0245da39adc3_6 : Rule :=
  ⟨"在适宜进行高标准农田建设的区域和高标准农田建设项目区，可以采取下列措施推进适度规模经营：", .option, ["在尊重农民意愿的基础上，由村民委员会或者其他发包方依法组织土地承包经营权互换，推进“一户一块田”", "引导、支持新型农业经营主体开展“小田变大田”改造", "鼓励新型农业经营主体、农村集体经济组织依法参与土地承包经营权流转", "鼓励新型农业经营主体、其他专业化公司为农民提供托管服务", "符合法律、法规规定的其他方式"]⟩
theorem rule_0245da39adc3_6 (i : Nat) (e : Evidence) :
    review check_0245da39adc3_6 i e = positive check_0245da39adc3_6.mode ↔
    e.scope check_0245da39adc3_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0245da39adc3_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0245da39adc3_6 i e
example : tests check_0245da39adc3_6 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
