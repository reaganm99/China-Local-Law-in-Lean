import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十五条（节选）　在公路、公路用地范围内进行下列作业，应当按照《中华人民共和国公路法》的规定办理批准手续：（一）因建设工程需要占用、挖掘公路或者使公路改线的；（二）设置非公路交通设施和标牌、广告牌的；（三）增设平面交叉道口的；（四）更新砍伐公路用地上树木的；（五）行驶履带车、铁轮车以及可能损坏公路路面的其他运输机具的；（六）车辆超过公路或者公路桥梁限载标准运输的；（七）修建横跨公路的管、线、标牌及建筑物的。
按项核对办理要求
-/
def check_6a80de6dc6a8_15 : Rule :=
  ⟨"在公路、公路用地范围内进行下列作业，应当按照《中华人民共和国公路法》的规定办理批准手续：", .duty, ["因建设工程需要占用、挖掘公路或者使公路改线的", "设置非公路交通设施和标牌、广告牌的", "增设平面交叉道口的", "更新砍伐公路用地上树木的", "行驶履带车、铁轮车以及可能损坏公路路面的其他运输机具的", "车辆超过公路或者公路桥梁限载标准运输的", "修建横跨公路的管、线、标牌及建筑物的"]⟩
theorem rule_6a80de6dc6a8_15 (i : Nat) (e : Evidence) :
    review check_6a80de6dc6a8_15 i e = positive check_6a80de6dc6a8_15.mode ↔
    e.scope check_6a80de6dc6a8_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a80de6dc6a8_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6a80de6dc6a8_15 i e
example : tests check_6a80de6dc6a8_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第十条（节选）　禁止在下列区域建设住宅：（一）永久基本农田区域；（二）饮用水水源一级保护区；（三）河道湖泊管理范围；（四）国道、省道、县道、乡道两侧建筑控制区；（五）法律、法规禁止建设村民住宅的其他区域。
按项核对明列禁止
-/
def check_3b7e8ad42dc8_10 : Rule :=
  ⟨"禁止在下列区域建设住宅：", .ban, ["永久基本农田区域", "饮用水水源一级保护区", "河道湖泊管理范围", "国道、省道、县道、乡道两侧建筑控制区", "法律、法规禁止建设村民住宅的其他区域"]⟩
theorem rule_3b7e8ad42dc8_10 (i : Nat) (e : Evidence) :
    review check_3b7e8ad42dc8_10 i e = positive check_3b7e8ad42dc8_10.mode ↔
    e.scope check_3b7e8ad42dc8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b7e8ad42dc8_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b7e8ad42dc8_10 i e
example : tests check_3b7e8ad42dc8_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第七条（节选）　市、县(市)人民政府及其部门组织勘测形成的下列勘测档案,勘测单位按相关法律、法规汇交行业主管部门的同时,应当在勘测成果形成后三个月内移交城市建设档案馆:(一)工程地质、水文地质普查及详细成果;(二)控制测量、地形测量、摄影测量、工程测量成果;(三)地形图。
按项核对办理要求
-/
def check_f9d79e449f34_7 : Rule :=
  ⟨"市、县(市)人民政府及其部门组织勘测形成的下列勘测档案,勘测单位按相关法律、法规汇交行业主管部门的同时,应当在勘测成果形成后三个月内移交城市建设档案馆:", .duty, ["工程地质、水文地质普查及详细成果", "控制测量、地形测量、摄影测量、工程测量成果", "地形图"]⟩
theorem rule_f9d79e449f34_7 (i : Nat) (e : Evidence) :
    review check_f9d79e449f34_7 i e = positive check_f9d79e449f34_7.mode ↔
    e.scope check_f9d79e449f34_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9d79e449f34_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9d79e449f34_7 i e
example : tests check_f9d79e449f34_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第八条（节选）　下列规划档案,规划行政主管部门应当自批准之日起三个月内移交城市建设档案馆:(一)城市总体规划和城市详细规划;(二)镇总体规划和镇详细规划;(三)乡规划;(四)村庄规划。
按项核对办理要求
-/
def check_f9d79e449f34_8 : Rule :=
  ⟨"下列规划档案,规划行政主管部门应当自批准之日起三个月内移交城市建设档案馆:", .duty, ["城市总体规划和城市详细规划", "镇总体规划和镇详细规划", "乡规划", "村庄规划"]⟩
theorem rule_f9d79e449f34_8 (i : Nat) (e : Evidence) :
    review check_f9d79e449f34_8 i e = positive check_f9d79e449f34_8.mode ↔
    e.scope check_f9d79e449f34_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9d79e449f34_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9d79e449f34_8 i e
example : tests check_f9d79e449f34_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十二条（节选）　下列建设基础资料,城市建设档案馆应当负责收集,相关单位和个人应当予以配合:(一)城乡建设历史资料,包括城市历史沿革、历史文化遗迹、地名、各项建设和设施发展史等文件材料;(二)与城乡建设相关的自然资料,包括气象、水文、地质、地震等资料;(三)有关城乡建设的法规、政策、计划文件资料、统计资料及设计、科研、施工等技术规程规范、专业论著等资料。
按项核对办理要求
-/
def check_f9d79e449f34_12 : Rule :=
  ⟨"下列建设基础资料,城市建设档案馆应当负责收集,相关单位和个人应当予以配合:", .duty, ["城乡建设历史资料,包括城市历史沿革、历史文化遗迹、地名、各项建设和设施发展史等文件材料", "与城乡建设相关的自然资料,包括气象、水文、地质、地震等资料", "有关城乡建设的法规、政策、计划文件资料、统计资料及设计、科研、施工等技术规程规范、专业论著等资料"]⟩
theorem rule_f9d79e449f34_12 (i : Nat) (e : Evidence) :
    review check_f9d79e449f34_12 i e = positive check_f9d79e449f34_12.mode ↔
    e.scope check_f9d79e449f34_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9d79e449f34_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9d79e449f34_12 i e
example : tests check_f9d79e449f34_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十六条（节选）　向城市建设档案馆移交的城乡建设档案,应当符合下列要求:(一)采用耐久性强的书写材料,字迹清楚,图样清晰,图表整洁,签字盖章手续完备;(二)档案为原件;(三)档案按照国家相关规范整理立卷。
按项核对办理要求
-/
def check_f9d79e449f34_16 : Rule :=
  ⟨"向城市建设档案馆移交的城乡建设档案,应当符合下列要求:", .duty, ["采用耐久性强的书写材料,字迹清楚,图样清晰,图表整洁,签字盖章手续完备", "档案为原件", "档案按照国家相关规范整理立卷"]⟩
theorem rule_f9d79e449f34_16 (i : Nat) (e : Evidence) :
    review check_f9d79e449f34_16 i e = positive check_f9d79e449f34_16.mode ↔
    e.scope check_f9d79e449f34_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9d79e449f34_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9d79e449f34_16 i e
example : tests check_f9d79e449f34_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第三十条（节选）　盗水时间不能确定的，居民用水按六十天计算，其他用水类别按一百八十天计算，每日盗水时间按照下列标准计算：（一）用于基建用水的按照十二小时计算；（二）用于特种行业用水的按照八小时计算；（三）用于工业、经营行业用水的按照六小时计算；（四）用于行政用水的按照四小时计算；（五）居民生活用水的按照两小时计算。
按项核对办理规定
-/
def check_d905177eea96_30 : Rule :=
  ⟨"盗水时间不能确定的，居民用水按六十天计算，其他用水类别按一百八十天计算，每日盗水时间按照下列标准计算：", .standard, ["用于基建用水的按照十二小时计算", "用于特种行业用水的按照八小时计算", "用于工业、经营行业用水的按照六小时计算", "用于行政用水的按照四小时计算", "居民生活用水的按照两小时计算"]⟩
theorem rule_d905177eea96_30 (i : Nat) (e : Evidence) :
    review check_d905177eea96_30 i e = positive check_d905177eea96_30.mode ↔
    e.scope check_d905177eea96_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d905177eea96_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d905177eea96_30 i e
example : tests check_d905177eea96_30 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二十三条（节选）　禁止在城市河道管理范围内从事以下活动：（一）餐饮、食品加工等污染水体的经营活动；（二）擅自搭建建（构）筑物或者堆放物品、物料；（三）种植蔬菜、饲养家禽家畜；（四）摆摊设点等经营活动；（五）法律、法规禁止的其他活动。
按项核对明列禁止
-/
def check_936d43f730bf_23 : Rule :=
  ⟨"禁止在城市河道管理范围内从事以下活动：", .ban, ["餐饮、食品加工等污染水体的经营活动", "擅自搭建建（构）筑物或者堆放物品、物料", "种植蔬菜、饲养家禽家畜", "摆摊设点等经营活动", "法律、法规禁止的其他活动"]⟩
theorem rule_936d43f730bf_23 (i : Nat) (e : Evidence) :
    review check_936d43f730bf_23 i e = positive check_936d43f730bf_23.mode ↔
    e.scope check_936d43f730bf_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_936d43f730bf_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_936d43f730bf_23 i e
example : tests check_936d43f730bf_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第八条（节选）　倡导下列家风建设文明行为：（一）尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里和谐，培育传承优良家教家风家训；（二）孝敬父母长辈，弘扬中华民族敬老养老的美德；（三）以身作则，教育、引导未成年家庭成员遵守文明行为规范；（四）节俭办理婚丧、节庆等事宜。
按项核对政策支持
-/
def check_e183ce488332_8 : Rule :=
  ⟨"倡导下列家风建设文明行为：", .support, ["尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里和谐，培育传承优良家教家风家训", "孝敬父母长辈，弘扬中华民族敬老养老的美德", "以身作则，教育、引导未成年家庭成员遵守文明行为规范", "节俭办理婚丧、节庆等事宜"]⟩
theorem rule_e183ce488332_8 (i : Nat) (e : Evidence) :
    review check_e183ce488332_8 i e = positive check_e183ce488332_8.mode ↔
    e.scope check_e183ce488332_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e183ce488332_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e183ce488332_8 i e
example : tests check_e183ce488332_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十条（节选）　倡导下列文明用餐行为：（一）按需点餐、适量取餐，将剩余菜品打包；（二）共餐时使用公筷公勺；（三）按照实际需求采购家庭食材食品，防止食材食品浪费；（四）婚丧嫁娶从简用餐，不讲排场、不搞攀比。
按项核对政策支持
-/
def check_e183ce488332_10 : Rule :=
  ⟨"倡导下列文明用餐行为：", .support, ["按需点餐、适量取餐，将剩余菜品打包", "共餐时使用公筷公勺", "按照实际需求采购家庭食材食品，防止食材食品浪费", "婚丧嫁娶从简用餐，不讲排场、不搞攀比"]⟩
theorem rule_e183ce488332_10 (i : Nat) (e : Evidence) :
    review check_e183ce488332_10 i e = positive check_e183ce488332_10.mode ↔
    e.scope check_e183ce488332_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e183ce488332_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e183ce488332_10 i e
example : tests check_e183ce488332_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十四条（节选）　遵守下列文明行为规范：（一）遵守市民公约、村规民约、业主公约等集体行为规范，做文明市民、文明村民、文明业主；（二）遵守公民生态环境行为规范，自觉将生活垃圾按规定分类投放，坚持简约适度、绿色低碳的生活与工作方式；（三）遵守职业行为规范和行业自律规范，爱岗敬业，尊重服务对象；（四）践行诚信要求，自觉守信履约。
按项核对办理规定
-/
def check_e183ce488332_14 : Rule :=
  ⟨"遵守下列文明行为规范：", .standard, ["遵守市民公约、村规民约、业主公约等集体行为规范，做文明市民、文明村民、文明业主", "遵守公民生态环境行为规范，自觉将生活垃圾按规定分类投放，坚持简约适度、绿色低碳的生活与工作方式", "遵守职业行为规范和行业自律规范，爱岗敬业，尊重服务对象", "践行诚信要求，自觉守信履约"]⟩
theorem rule_e183ce488332_14 (i : Nat) (e : Evidence) :
    review check_e183ce488332_14 i e = positive check_e183ce488332_14.mode ↔
    e.scope check_e183ce488332_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e183ce488332_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e183ce488332_14 i e
example : tests check_e183ce488332_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第二十七条（节选）　对分类投放的生活垃圾，由管理责任人按照下列规定分类清运或者转运：（一）每日将厨余垃圾、其他垃圾用专用车辆分类清运至本单位（含住宅小区）生活垃圾收集点或者公共生活垃圾收集站（点）；（二）根据可回收物、有害垃圾和大件垃圾数量等实际情况，适时预约收集、运输单位收运，也可以将其交售至回收服务点或者预约其上门收运。
按项核对办理规定
-/
def check_9a13eacbc090_27 : Rule :=
  ⟨"对分类投放的生活垃圾，由管理责任人按照下列规定分类清运或者转运：", .standard, ["每日将厨余垃圾、其他垃圾用专用车辆分类清运至本单位（含住宅小区）生活垃圾收集点或者公共生活垃圾收集站（点）", "根据可回收物、有害垃圾和大件垃圾数量等实际情况，适时预约收集、运输单位收运，也可以将其交售至回收服务点或者预约其上门收运"]⟩
theorem rule_9a13eacbc090_27 (i : Nat) (e : Evidence) :
    review check_9a13eacbc090_27 i e = positive check_9a13eacbc090_27.mode ↔
    e.scope check_9a13eacbc090_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a13eacbc090_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a13eacbc090_27 i e
example : tests check_9a13eacbc090_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十三条（节选）　生活垃圾应当按照下列方式进行分类处理：（一）可回收物采取资源化回收利用方式处理；（二）有害垃圾采取高温处理、化学分解等方式进行无害化处理；（三）厨余垃圾采取制沼、堆肥或者高压脱水后焚烧等方式进行资源化利用或者无害化处理；（四）其他垃圾采取焚烧等方式进行无害化处理。
按项核对办理要求
-/
def check_9a13eacbc090_33 : Rule :=
  ⟨"生活垃圾应当按照下列方式进行分类处理：", .duty, ["可回收物采取资源化回收利用方式处理", "有害垃圾采取高温处理、化学分解等方式进行无害化处理", "厨余垃圾采取制沼、堆肥或者高压脱水后焚烧等方式进行资源化利用或者无害化处理", "其他垃圾采取焚烧等方式进行无害化处理"]⟩
theorem rule_9a13eacbc090_33 (i : Nat) (e : Evidence) :
    review check_9a13eacbc090_33 i e = positive check_9a13eacbc090_33.mode ↔
    e.scope check_9a13eacbc090_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a13eacbc090_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a13eacbc090_33 i e
example : tests check_9a13eacbc090_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文节选
第五条（节选）　禁止在下列场所新建、改建、扩建产生油烟的餐饮服务项目：（一）居民住宅楼；（二）未配套设立专用烟道的商住综合楼；（三）商住综合楼内与居住层相邻的商业楼层。
按项核对明列禁止
-/
def check_50fd231f0d79_5 : Rule :=
  ⟨"禁止在下列场所新建、改建、扩建产生油烟的餐饮服务项目：", .ban, ["居民住宅楼", "未配套设立专用烟道的商住综合楼", "商住综合楼内与居住层相邻的商业楼层"]⟩
theorem rule_50fd231f0d79_5 (i : Nat) (e : Evidence) :
    review check_50fd231f0d79_5 i e = positive check_50fd231f0d79_5.mode ↔
    e.scope check_50fd231f0d79_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50fd231f0d79_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_50fd231f0d79_5 i e
example : tests check_50fd231f0d79_5 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
