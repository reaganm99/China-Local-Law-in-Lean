import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十二条（节选）　责任人依照下列规定确定：（一）村（社区）内的办公、生产、经营场所，单位负责人或者生产、经营者为责任人；（二）村（居）民住宅及其房前屋后，房屋所有权人、管理人或者实际使用人为责任人；（三）村（社区）范围内的道路、沟塘、公园、广场、集贸市场、公共绿地等公共区域或者公共场所，村（居）民委员会负责人或者其委托的管理人为责任人；（四）村（社区）工程施工现场，施工单位负责人为责任人。
按项核对办理规定
-/
def check_50c6c4896d6c_12 : Rule :=
  ⟨"责任人依照下列规定确定：", .standard, ["村（社区）内的办公、生产、经营场所，单位负责人或者生产、经营者为责任人", "村（居）民住宅及其房前屋后，房屋所有权人、管理人或者实际使用人为责任人", "村（社区）范围内的道路、沟塘、公园、广场、集贸市场、公共绿地等公共区域或者公共场所，村（居）民委员会负责人或者其委托的管理人为责任人", "村（社区）工程施工现场，施工单位负责人为责任人"]⟩
theorem rule_50c6c4896d6c_12 (i : Nat) (e : Evidence) :
    review check_50c6c4896d6c_12 i e = positive check_50c6c4896d6c_12.mode ↔
    e.scope check_50c6c4896d6c_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50c6c4896d6c_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_50c6c4896d6c_12 i e
example : tests check_50c6c4896d6c_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十条（节选）　在践行家庭美德方面，自觉遵守下列文明行为规范：（一）传承和弘扬良好家风，塑造家庭成员诚信品质，营造和谐家庭氛围；（二）尊敬长辈，赡养老人；（三）夫妻和睦，平等相待；（四）关爱未成年人健康成长，培养文明行为习惯；（五）家庭成员之间相互关爱，不虐待、遗弃；（六）其他践行家庭美德的文明行为规范。
按项核对办理规定
-/
def check_e609d94b809c_10 : Rule :=
  ⟨"在践行家庭美德方面，自觉遵守下列文明行为规范：", .standard, ["传承和弘扬良好家风，塑造家庭成员诚信品质，营造和谐家庭氛围", "尊敬长辈，赡养老人", "夫妻和睦，平等相待", "关爱未成年人健康成长，培养文明行为习惯", "家庭成员之间相互关爱，不虐待、遗弃", "其他践行家庭美德的文明行为规范"]⟩
theorem rule_e609d94b809c_10 (i : Nat) (e : Evidence) :
    review check_e609d94b809c_10 i e = positive check_e609d94b809c_10.mode ↔
    e.scope check_e609d94b809c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e609d94b809c_10 i e
example : tests check_e609d94b809c_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十四条（节选）　在文明旅游方面，自觉遵守下列文明行为规范：（一）尊重当地风俗习惯、宗教信仰和礼仪禁忌；（二）在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范，不亵渎英烈，不损害国家和民族尊严；（三）出境旅游应当展现中华美德，维护国家荣誉和利益，不做有损国格、人格的行为；（四）遵守边境地区管理规定；（五）服从景区引导和管理，爱护景区公共设施，保护生态环境；（六）爱护文物古迹，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违规拍照、录像；（七）旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游；（八）其他文明旅游的行为规范。
按项核对办理规定
-/
def check_e609d94b809c_14 : Rule :=
  ⟨"在文明旅游方面，自觉遵守下列文明行为规范：", .standard, ["尊重当地风俗习惯、宗教信仰和礼仪禁忌", "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范，不亵渎英烈，不损害国家和民族尊严", "出境旅游应当展现中华美德，维护国家荣誉和利益，不做有损国格、人格的行为", "遵守边境地区管理规定", "服从景区引导和管理，爱护景区公共设施，保护生态环境", "爱护文物古迹，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违规拍照、录像", "旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游", "其他文明旅游的行为规范"]⟩
theorem rule_e609d94b809c_14 (i : Nat) (e : Evidence) :
    review check_e609d94b809c_14 i e = positive check_e609d94b809c_14.mode ↔
    e.scope check_e609d94b809c_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e609d94b809c_14 i e
example : tests check_e609d94b809c_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十五条（节选）　在文明经营方面，自觉遵守下列文明行为规范：（一）经营、服务者应当依法经营、诚实守信、公平竞争、文明服务，履行法定和约定义务；（二）不违规摆摊设点、占道经营；（三）农贸市场、早市、夜市应当保持环境卫生整洁，经营结束后做到人走摊净；（四）商场、超市、农贸市场等经营者应当保证商品质量，明码实价，不掺杂使假、以假充真、以次充好、计量失准，不强制交易；（五）不违规排放油烟，不乱倒餐厨垃圾；（六）不在商业活动中使用高音喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；（七）出租车等营运车辆不拒载、甩客、故意绕道行驶以及利用对讲设备谈论与工作无关事宜；（八）其他文明经营的行为规范。
按项核对办理规定
-/
def check_e609d94b809c_15 : Rule :=
  ⟨"在文明经营方面，自觉遵守下列文明行为规范：", .standard, ["经营、服务者应当依法经营、诚实守信、公平竞争、文明服务，履行法定和约定义务", "不违规摆摊设点、占道经营", "农贸市场、早市、夜市应当保持环境卫生整洁，经营结束后做到人走摊净", "商场、超市、农贸市场等经营者应当保证商品质量，明码实价，不掺杂使假、以假充真、以次充好、计量失准，不强制交易", "不违规排放油烟，不乱倒餐厨垃圾", "不在商业活动中使用高音喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传", "出租车等营运车辆不拒载、甩客、故意绕道行驶以及利用对讲设备谈论与工作无关事宜", "其他文明经营的行为规范"]⟩
theorem rule_e609d94b809c_15 (i : Nat) (e : Evidence) :
    review check_e609d94b809c_15 i e = positive check_e609d94b809c_15.mode ↔
    e.scope check_e609d94b809c_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e609d94b809c_15 i e
example : tests check_e609d94b809c_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十条（节选）　倡导健康文明生活，自觉遵守下列文明行为规范：（一）节约水、电、油、气等资源；（二）适量点餐、厉行节约，杜绝浪费；（三）用餐实行分餐制、使用公筷公勺；（四）避免过度包装，减少塑料制品和一次性餐具使用；（五）文明节俭操办婚丧祭贺等事宜；（六）优先选择步行、骑车或者乘坐公共交通工具出行；（七）其他健康文明生活的行为规范。
按项核对政策支持
-/
def check_e609d94b809c_20 : Rule :=
  ⟨"倡导健康文明生活，自觉遵守下列文明行为规范：", .support, ["节约水、电、油、气等资源", "适量点餐、厉行节约，杜绝浪费", "用餐实行分餐制、使用公筷公勺", "避免过度包装，减少塑料制品和一次性餐具使用", "文明节俭操办婚丧祭贺等事宜", "优先选择步行、骑车或者乘坐公共交通工具出行", "其他健康文明生活的行为规范"]⟩
theorem rule_e609d94b809c_20 (i : Nat) (e : Evidence) :
    review check_e609d94b809c_20 i e = positive check_e609d94b809c_20.mode ↔
    e.scope check_e609d94b809c_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e609d94b809c_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e609d94b809c_20 i e
example : tests check_e609d94b809c_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十三条（节选）　建设单位选聘物业服务企业从事前期物业管理的，应当在发布招标公告或者发出投标邀请书的十日前，向物业所在地的县（市、区）物业管理行政主管部门办理招标备案，并提供下列资料：（一）建设单位工商营业执照和资质证书；（二）物业管理区域划分意见书；（三）招标文件；（四）临时管理规约；（五）法律、法规规定的其他资料。
按项核对办理要求
-/
def check_834934156f6d_13 : Rule :=
  ⟨"建设单位选聘物业服务企业从事前期物业管理的，应当在发布招标公告或者发出投标邀请书的十日前，向物业所在地的县（市、区）物业管理行政主管部门办理招标备案，并提供下列资料：", .duty, ["建设单位工商营业执照和资质证书", "物业管理区域划分意见书", "招标文件", "临时管理规约", "法律、法规规定的其他资料"]⟩
theorem rule_834934156f6d_13 (i : Nat) (e : Evidence) :
    review check_834934156f6d_13 i e = positive check_834934156f6d_13.mode ↔
    e.scope check_834934156f6d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_834934156f6d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_834934156f6d_13 i e
example : tests check_834934156f6d_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十九条（节选）　建设单位组织项目工程验收和分户验收时，应当通知物业服务企业参加，并与物业服务企业做好物业承接查验工作，于现场查验二十日前，向物业服务企业移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工验收资料；（二）设施设备安装、使用和维护保养等技术资料（含随机资料）；（三）供水、供电、供气、供热、通信、有线电视等准许使用文件；（四）物业质量保修文件和物业使用说明文件；（五）建设单位与专业经营单位办理的设施设备产权移交资料；（六）业主名册；（七）物业管理区域内各类建筑物、构筑物、设施设备的清单；（八）承接查验所必需的其他资料。
按项核对办理要求
-/
def check_834934156f6d_19 : Rule :=
  ⟨"建设单位组织项目工程验收和分户验收时，应当通知物业服务企业参加，并与物业服务企业做好物业承接查验工作，于现场查验二十日前，向物业服务企业移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工验收资料", "设施设备安装、使用和维护保养等技术资料（含随机资料）", "供水、供电、供气、供热、通信、有线电视等准许使用文件", "物业质量保修文件和物业使用说明文件", "建设单位与专业经营单位办理的设施设备产权移交资料", "业主名册", "物业管理区域内各类建筑物、构筑物、设施设备的清单", "承接查验所必需的其他资料"]⟩
theorem rule_834934156f6d_19 (i : Nat) (e : Evidence) :
    review check_834934156f6d_19 i e = positive check_834934156f6d_19.mode ↔
    e.scope check_834934156f6d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_834934156f6d_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_834934156f6d_19 i e
example : tests check_834934156f6d_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
