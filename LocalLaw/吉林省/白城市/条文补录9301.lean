import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十九条（节选）　农村厕所粪污应当按照以下模式分类处置：（一）化粪池的尾水接入农村生活污水处理系统或者乡（镇）污水处理设施进行处理；（二）未纳入生活污水处理系统，但已经无害化处理后达到排放标准的，应按照排放等级对应的标准进行排放；（三）不能及时无害化处理或者资源化利用的，应当建设密闭贮粪池集中贮存。
按项核对办理要求
-/
def check_b649b4c03e2e_29 : Rule :=
  ⟨"农村厕所粪污应当按照以下模式分类处置：", .duty, ["化粪池的尾水接入农村生活污水处理系统或者乡（镇）污水处理设施进行处理", "未纳入生活污水处理系统，但已经无害化处理后达到排放标准的，应按照排放等级对应的标准进行排放", "不能及时无害化处理或者资源化利用的，应当建设密闭贮粪池集中贮存"]⟩
theorem rule_b649b4c03e2e_29 (i : Nat) (e : Evidence) :
    review check_b649b4c03e2e_29 i e = positive check_b649b4c03e2e_29.mode ↔
    e.scope check_b649b4c03e2e_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b649b4c03e2e_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b649b4c03e2e_29 i e
example : tests check_b649b4c03e2e_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第三十二条（节选）　责任人按照下列规定确定：（一）村（居）民的宅基地、承包地、居住地和畜禽养殖圈舍，村（居）民或者使用人为责任人；（二）村范围内的道路、沟塘等公共区域，村民委员会为责任人；（三）集市、农贸市场，管理者为责任人；（四）旅游、餐饮、娱乐、商店等经营场所，经营者或者管理者为责任人；（五）公园、广场、公共绿地等公共场所，管理者为责任人；（六）机关、企事业单位、社会团体以及其他组织的办公和生产经营场所，该单位为责任人；（七）公路、铁路、机场、车站，管理单位为责任人；（八）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_b649b4c03e2e_32 : Rule :=
  ⟨"责任人按照下列规定确定：", .standard, ["村（居）民的宅基地、承包地、居住地和畜禽养殖圈舍，村（居）民或者使用人为责任人", "村范围内的道路、沟塘等公共区域，村民委员会为责任人", "集市、农贸市场，管理者为责任人", "旅游、餐饮、娱乐、商店等经营场所，经营者或者管理者为责任人", "公园、广场、公共绿地等公共场所，管理者为责任人", "机关、企事业单位、社会团体以及其他组织的办公和生产经营场所，该单位为责任人", "公路、铁路、机场、车站，管理单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_b649b4c03e2e_32 (i : Nat) (e : Evidence) :
    review check_b649b4c03e2e_32 i e = positive check_b649b4c03e2e_32.mode ↔
    e.scope check_b649b4c03e2e_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b649b4c03e2e_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b649b4c03e2e_32 i e
example : tests check_b649b4c03e2e_32 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第十三条（节选）　农贸市场开办者应当履行下列市场经营秩序管理责任：（一）按照食用农产品类别，规范设置分类经营区域和市场摊位，实行生熟分开、干湿分离。（二）督促场内经营者明码标价、诚信经营，对违反经营秩序的行为，及时报告相关部门。（三）引导消费者有序排队、文明消费，及时劝阻争吵谩骂行为。（四）法律、法规和规章规定的其他市场经营秩序管理责任。
按项核对办理要求
-/
def check_52ca4ea54e95_13 : Rule :=
  ⟨"农贸市场开办者应当履行下列市场经营秩序管理责任：", .duty, ["按照食用农产品类别，规范设置分类经营区域和市场摊位，实行生熟分开、干湿分离", "督促场内经营者明码标价、诚信经营，对违反经营秩序的行为，及时报告相关部门", "引导消费者有序排队、文明消费，及时劝阻争吵谩骂行为", "法律、法规和规章规定的其他市场经营秩序管理责任"]⟩
theorem rule_52ca4ea54e95_13 (i : Nat) (e : Evidence) :
    review check_52ca4ea54e95_13 i e = positive check_52ca4ea54e95_13.mode ↔
    e.scope check_52ca4ea54e95_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52ca4ea54e95_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52ca4ea54e95_13 i e
example : tests check_52ca4ea54e95_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第十四条（节选）　农贸市场开办者应当履行下列市容和环境卫生管理责任：（一）落实市容环卫有关规定，设置符合标准的垃圾分类收集容器，督促场内经营者实行垃圾分类，制止违规倾倒垃圾等行为，保持场内环境整洁卫生。（二）科学合理设置摊位，及时制止占用通道、乱摆乱放、摊位外溢、张贴广告等行为。（三）法律、法规和规章规定的其他市容和环境卫生管理责任。
按项核对办理要求
-/
def check_52ca4ea54e95_14 : Rule :=
  ⟨"农贸市场开办者应当履行下列市容和环境卫生管理责任：", .duty, ["落实市容环卫有关规定，设置符合标准的垃圾分类收集容器，督促场内经营者实行垃圾分类，制止违规倾倒垃圾等行为，保持场内环境整洁卫生", "科学合理设置摊位，及时制止占用通道、乱摆乱放、摊位外溢、张贴广告等行为", "法律、法规和规章规定的其他市容和环境卫生管理责任"]⟩
theorem rule_52ca4ea54e95_14 (i : Nat) (e : Evidence) :
    review check_52ca4ea54e95_14 i e = positive check_52ca4ea54e95_14.mode ↔
    e.scope check_52ca4ea54e95_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52ca4ea54e95_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_52ca4ea54e95_14 i e
example : tests check_52ca4ea54e95_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十四条（节选）　草原征占用按照以下规定办理：（一）征占用草原，应当按照法律、法规及有关规定予以补偿；（二）征占用草原上与群众生产、生活有关的水源、渠道、道路、桥梁和草原建设设施，征占用草原的单位或个人应当予以保护，不得阻断或毁坏；（三）征占用草原的其他情况按照相关规定执行。
按项核对办理规定
-/
def check_d2b66277f2e8_24 : Rule :=
  ⟨"草原征占用按照以下规定办理：", .standard, ["征占用草原，应当按照法律、法规及有关规定予以补偿", "征占用草原上与群众生产、生活有关的水源、渠道、道路、桥梁和草原建设设施，征占用草原的单位或个人应当予以保护，不得阻断或毁坏", "征占用草原的其他情况按照相关规定执行"]⟩
theorem rule_d2b66277f2e8_24 (i : Nat) (e : Evidence) :
    review check_d2b66277f2e8_24 i e = positive check_d2b66277f2e8_24.mode ↔
    e.scope check_d2b66277f2e8_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d2b66277f2e8_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d2b66277f2e8_24 i e
example : tests check_d2b66277f2e8_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白城市门前责任区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd4105c3bce
原文节选
第七条（节选）　责任人按照下列规定确定：（一）机关、团体、企事业单位的门前责任区，由本单位负责。（二）经营门店的门前责任区，由经营者负责。（三）建筑工地和拆迁工地的门前责任区，由施工单位和拆迁单位负责。（四）住宅小区的门前责任区，由物业服务企业或权属单位负责。（五）车站、影剧院、博物馆、图书馆、体育场（馆）和公园等公共场所的门前责任区，由管理单位负责。（六）责任人不明确的，由城市管理主管部门会同街道办事处、乡（镇）人民政府确定。
按项核对办理规定
-/
def check_6a85c3729ed7_7 : Rule :=
  ⟨"责任人按照下列规定确定：", .standard, ["机关、团体、企事业单位的门前责任区，由本单位负责", "经营门店的门前责任区，由经营者负责", "建筑工地和拆迁工地的门前责任区，由施工单位和拆迁单位负责", "住宅小区的门前责任区，由物业服务企业或权属单位负责", "车站、影剧院、博物馆、图书馆、体育场（馆）和公园等公共场所的门前责任区，由管理单位负责", "责任人不明确的，由城市管理主管部门会同街道办事处、乡（镇）人民政府确定"]⟩
theorem rule_6a85c3729ed7_7 (i : Nat) (e : Evidence) :
    review check_6a85c3729ed7_7 i e = positive check_6a85c3729ed7_7.mode ↔
    e.scope check_6a85c3729ed7_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a85c3729ed7_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a85c3729ed7_7 i e
example : tests check_6a85c3729ed7_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
