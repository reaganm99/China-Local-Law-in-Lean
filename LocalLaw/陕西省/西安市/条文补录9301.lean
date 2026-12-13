import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十五条（节选）　企业与职工一方可以就下列事项进行平等协商：（一）劳动报酬、工作时间、休息休假、保险福利；（二）劳动安全卫生；（三）女职工权益保护；（四）工资调整机制；（五）需要平等协商的其他事项。
按项核对可选方式
-/
def check_fbb1087d55a0_35 : Rule :=
  ⟨"企业与职工一方可以就下列事项进行平等协商：", .option, ["劳动报酬、工作时间、休息休假、保险福利", "劳动安全卫生", "女职工权益保护", "工资调整机制", "需要平等协商的其他事项"]⟩
theorem rule_fbb1087d55a0_35 (i : Nat) (e : Evidence) :
    review check_fbb1087d55a0_35 i e = positive check_fbb1087d55a0_35.mode ↔
    e.scope check_fbb1087d55a0_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbb1087d55a0_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fbb1087d55a0_35 i e
example : tests check_fbb1087d55a0_35 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十八条（节选）　供水、供电、供热、供气、邮政、电信、交通运输等公用企业、事业单位和其他依法具有独占地位的经营者，应当按照国家有关规定采取措施，规范交易、服务行为，保证商品和服务质量，并遵守下列规定：（一）不得作出对消费者不公平、不合理的规定；（二）不得违反国家有关规定增加收费项目或者提高收费标准；（三）不得要求消费者承担户外管线或者其他设施被他人盗用、盗窃、损坏造成的损失；（四）不得对不接受其不合理条件的消费者拒绝、中断、削减供应相关商品或者提供服务。
按项核对办理要求
-/
def check_7193f0a2cdcc_18 : Rule :=
  ⟨"供水、供电、供热、供气、邮政、电信、交通运输等公用企业、事业单位和其他依法具有独占地位的经营者，应当按照国家有关规定采取措施，规范交易、服务行为，保证商品和服务质量，并遵守下列规定：", .duty, ["不得作出对消费者不公平、不合理的规定", "不得违反国家有关规定增加收费项目或者提高收费标准", "不得要求消费者承担户外管线或者其他设施被他人盗用、盗窃、损坏造成的损失", "不得对不接受其不合理条件的消费者拒绝、中断、削减供应相关商品或者提供服务"]⟩
theorem rule_7193f0a2cdcc_18 (i : Nat) (e : Evidence) :
    review check_7193f0a2cdcc_18 i e = positive check_7193f0a2cdcc_18.mode ↔
    e.scope check_7193f0a2cdcc_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7193f0a2cdcc_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7193f0a2cdcc_18 i e
example : tests check_7193f0a2cdcc_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第十七条（节选）　鼓励餐饮服务经营者采取下列反餐饮浪费措施：（一）在菜单上标注食品主辅配料、口味、分量、规格、建议消费人数等信息，为消费者提供点餐提示；（二）科学设计、推行适应不同群体的套餐；（三）提供分餐服务；（四）通过打折、积分、停车优惠等多种方式奖励节约用餐的消费者；（五）明示厨余垃圾处理收费标准，并向造成明显浪费的消费者收取处理厨余垃圾的相应费用；（六）运用信息化手段分析峰谷人数、用餐习惯等用餐需求，及时调整餐饮品种和供应数量；（七）建设中央厨房、配送中心等，完善统一采购、统一加工、统一配送体系；（八）运用新技术、新工艺、新装备，提升餐饮管理科学化、数字化、智能化水平；（九）其他反餐饮浪费措施。
按项核对政策支持
-/
def check_c8d13dc5f9ba_17 : Rule :=
  ⟨"鼓励餐饮服务经营者采取下列反餐饮浪费措施：", .support, ["在菜单上标注食品主辅配料、口味、分量、规格、建议消费人数等信息，为消费者提供点餐提示", "科学设计、推行适应不同群体的套餐", "提供分餐服务", "通过打折、积分、停车优惠等多种方式奖励节约用餐的消费者", "明示厨余垃圾处理收费标准，并向造成明显浪费的消费者收取处理厨余垃圾的相应费用", "运用信息化手段分析峰谷人数、用餐习惯等用餐需求，及时调整餐饮品种和供应数量", "建设中央厨房、配送中心等，完善统一采购、统一加工、统一配送体系", "运用新技术、新工艺、新装备，提升餐饮管理科学化、数字化、智能化水平", "其他反餐饮浪费措施"]⟩
theorem rule_c8d13dc5f9ba_17 (i : Nat) (e : Evidence) :
    review check_c8d13dc5f9ba_17 i e = positive check_c8d13dc5f9ba_17.mode ↔
    e.scope check_c8d13dc5f9ba_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8d13dc5f9ba_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8d13dc5f9ba_17 i e
example : tests check_c8d13dc5f9ba_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十条（节选）　鼓励单位食堂采取下列反餐饮浪费措施：（一）建立用餐人数和就餐情况统计分析制度，科学确定提供食品数量和品种；（二）提供半份餐、小份餐、小量组合等不同规格选择；（三）标注食品热量、营养数值；（四）预约用餐、自助点餐、计量收费；（五）建立厨余垃圾产生量等餐饮浪费信息定期发布机制；（六）运用新技术、新工艺、新装备，提升餐饮管理科学化、数字化、智能化水平；（七）其他反餐饮浪费措施。
按项核对政策支持
-/
def check_c8d13dc5f9ba_20 : Rule :=
  ⟨"鼓励单位食堂采取下列反餐饮浪费措施：", .support, ["建立用餐人数和就餐情况统计分析制度，科学确定提供食品数量和品种", "提供半份餐、小份餐、小量组合等不同规格选择", "标注食品热量、营养数值", "预约用餐、自助点餐、计量收费", "建立厨余垃圾产生量等餐饮浪费信息定期发布机制", "运用新技术、新工艺、新装备，提升餐饮管理科学化、数字化、智能化水平", "其他反餐饮浪费措施"]⟩
theorem rule_c8d13dc5f9ba_20 (i : Nat) (e : Evidence) :
    review check_c8d13dc5f9ba_20 i e = positive check_c8d13dc5f9ba_20.mode ↔
    e.scope check_c8d13dc5f9ba_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8d13dc5f9ba_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8d13dc5f9ba_20 i e
example : tests check_c8d13dc5f9ba_20 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第五条（节选）　下列范围的国有土地应当进行储备：（一）列入土地储备计划已征用的土地；（二）实施城市规划进行调整的土地；（三）因单位撤销、迁移等原因，收回的原划拨土地；（四）土地使用期限届满依法收回土地使用权的土地；（五）无使用权人的土地；（六）人民政府行使优先购买权取得土地使用权的土地；（七）依法收回的闲置、荒芜土地；（八）改变原批准用途被依法收回的土地；（九）以出让方式取得土地使用权后无力开发且不具备转让条件被收回的土地；（十）其他需要进行储备的土地。
按项核对办理要求
-/
def check_24c136789d16_5 : Rule :=
  ⟨"下列范围的国有土地应当进行储备：", .duty, ["列入土地储备计划已征用的土地", "实施城市规划进行调整的土地", "因单位撤销、迁移等原因，收回的原划拨土地", "土地使用期限届满依法收回土地使用权的土地", "无使用权人的土地", "人民政府行使优先购买权取得土地使用权的土地", "依法收回的闲置、荒芜土地", "改变原批准用途被依法收回的土地", "以出让方式取得土地使用权后无力开发且不具备转让条件被收回的土地", "其他需要进行储备的土地"]⟩
theorem rule_24c136789d16_5 (i : Nat) (e : Evidence) :
    review check_24c136789d16_5 i e = positive check_24c136789d16_5.mode ↔
    e.scope check_24c136789d16_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24c136789d16_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24c136789d16_5 i e
example : tests check_24c136789d16_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第八条（节选）　收购国有土地使用权进行储备的，由资源规划主管部门按下列程序进行：（一）对拟收购储备的地块进行调查摸底，查清地块的权属和土地利用现状；（二）依据城市总体规划和调查情况，确定地块红线范围和土地用途；（三）拟定地块收购储备方案，报经市、县人民政府批准；（四）按照经批准的地块收购储备方案，委托同级土地储备机构具体实施地块的收购储备工作；（五）依法办理国有土地使用权的注销登记手续，将收购地块存入政府土地储备库。
按项核对办理规定
-/
def check_24c136789d16_8 : Rule :=
  ⟨"收购国有土地使用权进行储备的，由资源规划主管部门按下列程序进行：", .standard, ["对拟收购储备的地块进行调查摸底，查清地块的权属和土地利用现状", "依据城市总体规划和调查情况，确定地块红线范围和土地用途", "拟定地块收购储备方案，报经市、县人民政府批准", "按照经批准的地块收购储备方案，委托同级土地储备机构具体实施地块的收购储备工作", "依法办理国有土地使用权的注销登记手续，将收购地块存入政府土地储备库"]⟩
theorem rule_24c136789d16_8 (i : Nat) (e : Evidence) :
    review check_24c136789d16_8 i e = positive check_24c136789d16_8.mode ↔
    e.scope check_24c136789d16_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24c136789d16_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24c136789d16_8 i e
example : tests check_24c136789d16_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第十四条（节选）　储备土地的供应，按下列程序办理：（一）资源规划主管部门编制拟供应地块的控制性规划；（二）资源规划主管部门按照地块的控制性规划，拟定储备土地供应方案；（三）储备土地的供应方案，报经市、县人民政府批准；（四）资源规划主管部门按照经批准的储备土地供应方案依法办理出让或者划拨土地手续。
按项核对办理规定
-/
def check_24c136789d16_14 : Rule :=
  ⟨"储备土地的供应，按下列程序办理：", .standard, ["资源规划主管部门编制拟供应地块的控制性规划", "资源规划主管部门按照地块的控制性规划，拟定储备土地供应方案", "储备土地的供应方案，报经市、县人民政府批准", "资源规划主管部门按照经批准的储备土地供应方案依法办理出让或者划拨土地手续"]⟩
theorem rule_24c136789d16_14 (i : Nat) (e : Evidence) :
    review check_24c136789d16_14 i e = positive check_24c136789d16_14.mode ↔
    e.scope check_24c136789d16_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24c136789d16_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24c136789d16_14 i e
example : tests check_24c136789d16_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第八条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的；（二）涉及市人民代表大会职权的；（三）本市行政区域特别重大事项。
按项核对地方立法事项
-/
def check_3c64ec771c33_8 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的", "涉及市人民代表大会职权的", "本市行政区域特别重大事项"]⟩
theorem rule_3c64ec771c33_8 (i : Nat) (e : Evidence) :
    review check_3c64ec771c33_8 i e = positive check_3c64ec771c33_8.mode ↔
    e.scope check_3c64ec771c33_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c64ec771c33_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3c64ec771c33_8 i e
example : tests check_3c64ec771c33_8 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第二十三条（节选）　建设单位在取得选址意见书后，应当持下列材料向规划行政管理部门申请核发建设用地规划许可证：（一）选址意见书；（二）建设项目批准、核准、备案文件；（三）测绘单位按照规划要求确定的建设用地范围成果和依成果绘制的规定比例尺地形图；（四）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_c9ea1e6622f2_23 : Rule :=
  ⟨"建设单位在取得选址意见书后，应当持下列材料向规划行政管理部门申请核发建设用地规划许可证：", .duty, ["选址意见书", "建设项目批准、核准、备案文件", "测绘单位按照规划要求确定的建设用地范围成果和依成果绘制的规定比例尺地形图", "法律、法规规定的其他材料"]⟩
theorem rule_c9ea1e6622f2_23 (i : Nat) (e : Evidence) :
    review check_c9ea1e6622f2_23 i e = positive check_c9ea1e6622f2_23.mode ↔
    e.scope check_c9ea1e6622f2_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9ea1e6622f2_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9ea1e6622f2_23 i e
example : tests check_c9ea1e6622f2_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十五条（节选）　在规划区内的国有土地上进行建筑物、构筑物、道路、管线和其他工程建设的，应当持以下材料向规划行政管理部门申请建设工程规划许可证：（一）使用土地的有关证明文件；（二）建设项目批准、核准、备案文件或者相关文件；（三）建设工程设计方案等材料，重大城乡基础设施项目应当提交经过审查的建设工程扩大初步设计方案，需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划；（四）按照有关规定应当报送的交通影响评价、环境影响评价等文件；（五）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_c9ea1e6622f2_35 : Rule :=
  ⟨"在规划区内的国有土地上进行建筑物、构筑物、道路、管线和其他工程建设的，应当持以下材料向规划行政管理部门申请建设工程规划许可证：", .duty, ["使用土地的有关证明文件", "建设项目批准、核准、备案文件或者相关文件", "建设工程设计方案等材料，重大城乡基础设施项目应当提交经过审查的建设工程扩大初步设计方案，需要建设单位编制修建性详细规划的建设项目，还应当提交修建性详细规划", "按照有关规定应当报送的交通影响评价、环境影响评价等文件", "法律、法规规定的其他材料"]⟩
theorem rule_c9ea1e6622f2_35 (i : Nat) (e : Evidence) :
    review check_c9ea1e6622f2_35 i e = positive check_c9ea1e6622f2_35.mode ↔
    e.scope check_c9ea1e6622f2_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9ea1e6622f2_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9ea1e6622f2_35 i e
example : tests check_c9ea1e6622f2_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第三十六条（节选）　对采取上跨等方式利用公共开敞空间的建设项目，规划行政管理部门按下列规定核发建设工程规划许可证：（一）符合规划条件的；（二）规划未予明确，确需建设且经规划行政管理部门论证可行的。
按项核对办理规定
-/
def check_c9ea1e6622f2_36 : Rule :=
  ⟨"对采取上跨等方式利用公共开敞空间的建设项目，规划行政管理部门按下列规定核发建设工程规划许可证：", .standard, ["符合规划条件的", "规划未予明确，确需建设且经规划行政管理部门论证可行的"]⟩
theorem rule_c9ea1e6622f2_36 (i : Nat) (e : Evidence) :
    review check_c9ea1e6622f2_36 i e = positive check_c9ea1e6622f2_36.mode ↔
    e.scope check_c9ea1e6622f2_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9ea1e6622f2_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9ea1e6622f2_36 i e
example : tests check_c9ea1e6622f2_36 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第四十条（节选）　在城市、镇规划区内新建、改建、扩建城镇居民私房的，应当向规划行政管理部门提交下列材料，书面申请办理建设工程规划许可证：（一）新建、扩建房屋的土地使用权属证件；（二）扩建、改建、翻建房屋的原房产权属证件；（三）建筑方案。
按项核对办理要求
-/
def check_c9ea1e6622f2_40 : Rule :=
  ⟨"在城市、镇规划区内新建、改建、扩建城镇居民私房的，应当向规划行政管理部门提交下列材料，书面申请办理建设工程规划许可证：", .duty, ["新建、扩建房屋的土地使用权属证件", "扩建、改建、翻建房屋的原房产权属证件", "建筑方案"]⟩
theorem rule_c9ea1e6622f2_40 (i : Nat) (e : Evidence) :
    review check_c9ea1e6622f2_40 i e = positive check_c9ea1e6622f2_40.mode ↔
    e.scope check_c9ea1e6622f2_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9ea1e6622f2_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9ea1e6622f2_40 i e
example : tests check_c9ea1e6622f2_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十三条（节选）　下列区域应当优先建设综合管廊：（一）交通流量较大和管线密集的城市主干道、轨道交通、地下综合体等地段；（二）城市高强度开发区域、重要公共空间、主要道路交叉口、道路与铁路或者河流的交叉处；（三）道路宽度不适宜单独敷设多种管线的路段。
按项核对办理要求
-/
def check_917b78c19c03_13 : Rule :=
  ⟨"下列区域应当优先建设综合管廊：", .duty, ["交通流量较大和管线密集的城市主干道、轨道交通、地下综合体等地段", "城市高强度开发区域、重要公共空间、主要道路交叉口、道路与铁路或者河流的交叉处", "道路宽度不适宜单独敷设多种管线的路段"]⟩
theorem rule_917b78c19c03_13 (i : Nat) (e : Evidence) :
    review check_917b78c19c03_13 i e = positive check_917b78c19c03_13.mode ↔
    e.scope check_917b78c19c03_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_917b78c19c03_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_917b78c19c03_13 i e
example : tests check_917b78c19c03_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十六条（节选）　城市环境卫生的清扫保洁，实行专业单位清扫保洁和民办的群众性清扫保洁相结合，按照下列规定执行：（一）城市主要道路、广场、立交桥、过街天桥和地下通道，由市容环境卫生专业单位或有关部门负责；（二）居民小区、街巷，由社区居委会、家委会、物业管理单位负责；（三）公共场所、公共绿地、集贸市场、公路沿线、铁路沿线、河道、明渠和河湖水面，由各管理单位负责；（四）风景名胜区、文物旅游区，由各管理单位负责；（五）各类摊点由从业者负责；（六）垃圾收集站、公共厕所，由其管理单位或产权单位负责；（七）建筑工地的施工现场由施工单位负责，尚未施工的由建设单位负责。
按项核对办理规定
-/
def check_1ea097c8c981_26 : Rule :=
  ⟨"城市环境卫生的清扫保洁，实行专业单位清扫保洁和民办的群众性清扫保洁相结合，按照下列规定执行：", .standard, ["城市主要道路、广场、立交桥、过街天桥和地下通道，由市容环境卫生专业单位或有关部门负责", "居民小区、街巷，由社区居委会、家委会、物业管理单位负责", "公共场所、公共绿地、集贸市场、公路沿线、铁路沿线、河道、明渠和河湖水面，由各管理单位负责", "风景名胜区、文物旅游区，由各管理单位负责", "各类摊点由从业者负责", "垃圾收集站、公共厕所，由其管理单位或产权单位负责", "建筑工地的施工现场由施工单位负责，尚未施工的由建设单位负责"]⟩
theorem rule_1ea097c8c981_26 (i : Nat) (e : Evidence) :
    review check_1ea097c8c981_26 i e = positive check_1ea097c8c981_26.mode ↔
    e.scope check_1ea097c8c981_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ea097c8c981_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1ea097c8c981_26 i e
example : tests check_1ea097c8c981_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十六条（节选）　阎良区、临潼区、长安区、高陵区、鄠邑区、蓝田县、周至县新建、改建、扩建下列建设项目，建设单位应当配套建设再生水利用设施：（一）建筑面积在2万平方米以上的宾馆、饭店、商店、公寓、综合性服务楼等；（二）建筑面积在3万平方米以上的机关、科研单位、大专院校和大型综合性文化、体育场馆等；（三）建筑面积在5万平方米以上，或者每日可回收水量大于150立方米的居住区和集中建筑区等；（四）优质杂排水的日排放量超过200立方米的企业或者工业小区。
按项核对办理要求
-/
def check_c71cad8116bb_16 : Rule :=
  ⟨"阎良区、临潼区、长安区、高陵区、鄠邑区、蓝田县、周至县新建、改建、扩建下列建设项目，建设单位应当配套建设再生水利用设施：", .duty, ["建筑面积在2万平方米以上的宾馆、饭店、商店、公寓、综合性服务楼等", "建筑面积在3万平方米以上的机关、科研单位、大专院校和大型综合性文化、体育场馆等", "建筑面积在5万平方米以上，或者每日可回收水量大于150立方米的居住区和集中建筑区等", "优质杂排水的日排放量超过200立方米的企业或者工业小区"]⟩
theorem rule_c71cad8116bb_16 (i : Nat) (e : Evidence) :
    review check_c71cad8116bb_16 i e = positive check_c71cad8116bb_16.mode ↔
    e.scope check_c71cad8116bb_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c71cad8116bb_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c71cad8116bb_16 i e
example : tests check_c71cad8116bb_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第二十二条（节选）　城市轨道交通工程完工后，建设单位应当按下列步骤组织竣工验收：（一）对建设工程进行初步验收；（二）初验合格，可以进行试运行；（三）试运行合格，具备基本运营条件的，报市人民政府批准后可以进行试运营；（四）试运营验收合格后，交付正式运营，并报有关部门备案。
按项核对办理要求
-/
def check_8b2372de0ece_22 : Rule :=
  ⟨"城市轨道交通工程完工后，建设单位应当按下列步骤组织竣工验收：", .duty, ["对建设工程进行初步验收", "初验合格，可以进行试运行", "试运行合格，具备基本运营条件的，报市人民政府批准后可以进行试运营", "试运营验收合格后，交付正式运营，并报有关部门备案"]⟩
theorem rule_8b2372de0ece_22 (i : Nat) (e : Evidence) :
    review check_8b2372de0ece_22 i e = positive check_8b2372de0ece_22.mode ↔
    e.scope check_8b2372de0ece_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b2372de0ece_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8b2372de0ece_22 i e
example : tests check_8b2372de0ece_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四十五条（节选）　禁止下列影响城市轨道交通公共场所设施容貌、环境卫生和妨碍他人乘车的行为：（一）在城市轨道交通设施上刻画、涂写，擅自张贴、悬挂物品；（二）躺卧、踩踏车站及车厢内的座椅；（三）在车站、车厢及其他城市轨道交通设施内吸烟，随地吐痰、便溺，吐口香糖、乱扔果皮纸屑等废弃物；（四）在车厢内饮食；（五）其他影响城市轨道交通公共场所设施容貌、环境卫生的行为。
按项核对明列禁止
-/
def check_8b2372de0ece_45 : Rule :=
  ⟨"禁止下列影响城市轨道交通公共场所设施容貌、环境卫生和妨碍他人乘车的行为：", .ban, ["在城市轨道交通设施上刻画、涂写，擅自张贴、悬挂物品", "躺卧、踩踏车站及车厢内的座椅", "在车站、车厢及其他城市轨道交通设施内吸烟，随地吐痰、便溺，吐口香糖、乱扔果皮纸屑等废弃物", "在车厢内饮食", "其他影响城市轨道交通公共场所设施容貌、环境卫生的行为"]⟩
theorem rule_8b2372de0ece_45 (i : Nat) (e : Evidence) :
    review check_8b2372de0ece_45 i e = positive check_8b2372de0ece_45.mode ↔
    e.scope check_8b2372de0ece_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b2372de0ece_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8b2372de0ece_45 i e
example : tests check_8b2372de0ece_45 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十七条（节选）　建筑垃圾消纳人应当向所在区县城市管理部门申请办理《西安市建筑垃圾处置（消纳）证》，并提交以下材料：（一）资源规划、住建等部门核发的批准文件；（二）经批准的环境影响报告书；（三）核算建筑垃圾消纳量的相关资料和建筑垃圾现场分类消纳方案；（四）消纳场地平面图、进场路线图、消纳场运营管理方案；（五）符合相关标准的出口道路硬化以及洗车槽、车辆冲洗设备、沉淀池的设置方案；（六）封场绿化、复垦或者平整设计方案。
按项核对办理要求
-/
def check_d115a318d2bd_27 : Rule :=
  ⟨"建筑垃圾消纳人应当向所在区县城市管理部门申请办理《西安市建筑垃圾处置（消纳）证》，并提交以下材料：", .duty, ["资源规划、住建等部门核发的批准文件", "经批准的环境影响报告书", "核算建筑垃圾消纳量的相关资料和建筑垃圾现场分类消纳方案", "消纳场地平面图、进场路线图、消纳场运营管理方案", "符合相关标准的出口道路硬化以及洗车槽、车辆冲洗设备、沉淀池的设置方案", "封场绿化、复垦或者平整设计方案"]⟩
theorem rule_d115a318d2bd_27 (i : Nat) (e : Evidence) :
    review check_d115a318d2bd_27 i e = positive check_d115a318d2bd_27.mode ↔
    e.scope check_d115a318d2bd_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d115a318d2bd_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d115a318d2bd_27 i e
example : tests check_d115a318d2bd_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十一条（节选）　因举办大型文化、旅游、体育、公益活动或者商品交易会、展销会、开业庆典等需要设置临时户外广告的，申请人应当于活动举行前二十个工作日向户外广告设置行政主管部门提出申请，并提交下列资料：（一）临时户外广告设置申请表；（二）营业执照或者其他证明主体资格合法有效的文件；（三）举办活动或者交易会、展销会的批准文件；（四）临时户外广告设置形式、范围和期限的书面说明；（五）法律法规规定的其他资料。
按项核对办理要求
-/
def check_99a294d7202d_21 : Rule :=
  ⟨"因举办大型文化、旅游、体育、公益活动或者商品交易会、展销会、开业庆典等需要设置临时户外广告的，申请人应当于活动举行前二十个工作日向户外广告设置行政主管部门提出申请，并提交下列资料：", .duty, ["临时户外广告设置申请表", "营业执照或者其他证明主体资格合法有效的文件", "举办活动或者交易会、展销会的批准文件", "临时户外广告设置形式、范围和期限的书面说明", "法律法规规定的其他资料"]⟩
theorem rule_99a294d7202d_21 (i : Nat) (e : Evidence) :
    review check_99a294d7202d_21 i e = positive check_99a294d7202d_21.mode ↔
    e.scope check_99a294d7202d_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99a294d7202d_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99a294d7202d_21 i e
example : tests check_99a294d7202d_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十四条（节选）　公民应当维护社区公共文明，自觉遵守下列规定：（一）不占用或者损坏共用部位、共用设施设备；（二）不在公共区域堆放杂物、私搭乱建；（三）不在室外悬挂摆放有碍观瞻或者危害公共安全的物品；（四）不高空抛物；（五）生活垃圾分类投放；（六）在室内进行装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动的，应当遵守有关规定，采取有效措施，避免干扰周边居民正常生活；（七）文明饲养宠物。
按项核对办理要求
-/
def check_b941546247ee_14 : Rule :=
  ⟨"公民应当维护社区公共文明，自觉遵守下列规定：", .duty, ["不占用或者损坏共用部位、共用设施设备", "不在公共区域堆放杂物、私搭乱建", "不在室外悬挂摆放有碍观瞻或者危害公共安全的物品", "不高空抛物", "生活垃圾分类投放", "在室内进行装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动的，应当遵守有关规定，采取有效措施，避免干扰周边居民正常生活", "文明饲养宠物"]⟩
theorem rule_b941546247ee_14 (i : Nat) (e : Evidence) :
    review check_b941546247ee_14 i e = positive check_b941546247ee_14.mode ↔
    e.scope check_b941546247ee_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b941546247ee_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b941546247ee_14 i e
example : tests check_b941546247ee_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三十五条（节选）　非道路移动机械编码登记时，登记人应当提供下列信息，并保证准确、真实：（一）生产厂家名称、出厂日期等基本信息；（二）所有人或者使用人名称、联系方式等登记人信息；（三）排放阶段、机械类型、燃料类型、污染控制装置等技术信息；（四）机械铭牌、发动机铭牌、非道路移动机械环保信息公开标签等。
按项核对办理要求
-/
def check_ae33cec9d551_35 : Rule :=
  ⟨"非道路移动机械编码登记时，登记人应当提供下列信息，并保证准确、真实：", .duty, ["生产厂家名称、出厂日期等基本信息", "所有人或者使用人名称、联系方式等登记人信息", "排放阶段、机械类型、燃料类型、污染控制装置等技术信息", "机械铭牌、发动机铭牌、非道路移动机械环保信息公开标签等"]⟩
theorem rule_ae33cec9d551_35 (i : Nat) (e : Evidence) :
    review check_ae33cec9d551_35 i e = positive check_ae33cec9d551_35.mode ↔
    e.scope check_ae33cec9d551_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae33cec9d551_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ae33cec9d551_35 i e
example : tests check_ae33cec9d551_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十九条（节选）　住房建设行政主管部门应当按照下列规定，加强对村民住宅设计、施工的技术指导和服务：（一）制定符合本地实际的村民住宅技术规范；（二）无偿向村民推荐设施完善、功能齐全、布局合理、造型多样、体现地域和民俗特色、符合不同经济水平村民需要的住宅设计图；（三）定期对村镇建筑队伍和个体工匠进行技术培训；（四）向村民普及住宅建设技术与质量安全知识。
按项核对办理要求
-/
def check_d93acc19c5bc_29 : Rule :=
  ⟨"住房建设行政主管部门应当按照下列规定，加强对村民住宅设计、施工的技术指导和服务：", .duty, ["制定符合本地实际的村民住宅技术规范", "无偿向村民推荐设施完善、功能齐全、布局合理、造型多样、体现地域和民俗特色、符合不同经济水平村民需要的住宅设计图", "定期对村镇建筑队伍和个体工匠进行技术培训", "向村民普及住宅建设技术与质量安全知识"]⟩
theorem rule_d93acc19c5bc_29 (i : Nat) (e : Evidence) :
    review check_d93acc19c5bc_29 i e = positive check_d93acc19c5bc_29.mode ↔
    e.scope check_d93acc19c5bc_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d93acc19c5bc_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d93acc19c5bc_29 i e
example : tests check_d93acc19c5bc_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十四条（节选）　各单位应当按照下列规定对各类文件材料进行归档：（一）各项管理活动形成的文件材料，于次年第一季度内整理归档；（二）建设活动中形成的文件材料，在工程竣工验收后三个月内归档；（三）会计文件材料在本单位财务部门保管二年后，于次年第一季度内归档；（四）电子文件在形成后三个月内归档；（五）音像、实物材料在活动结束后及时归档。
按项核对办理要求
-/
def check_99e3e5a0c876_14 : Rule :=
  ⟨"各单位应当按照下列规定对各类文件材料进行归档：", .duty, ["各项管理活动形成的文件材料，于次年第一季度内整理归档", "建设活动中形成的文件材料，在工程竣工验收后三个月内归档", "会计文件材料在本单位财务部门保管二年后，于次年第一季度内归档", "电子文件在形成后三个月内归档", "音像、实物材料在活动结束后及时归档"]⟩
theorem rule_99e3e5a0c876_14 (i : Nat) (e : Evidence) :
    review check_99e3e5a0c876_14 i e = positive check_99e3e5a0c876_14.mode ↔
    e.scope check_99e3e5a0c876_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e3e5a0c876_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99e3e5a0c876_14 i e
example : tests check_99e3e5a0c876_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十六条（节选）　市、区县综合档案馆应当对下列具有一定影响的本市籍或者在本市工作过人员的人物档案进行收集：（一）国际组织授予荣誉称号的；（二）获得国家级荣誉称号的；（三）在专业领域做出突出贡献的；（四）其他社会各界著名人士。
按项核对办理要求
-/
def check_99e3e5a0c876_16 : Rule :=
  ⟨"市、区县综合档案馆应当对下列具有一定影响的本市籍或者在本市工作过人员的人物档案进行收集：", .duty, ["国际组织授予荣誉称号的", "获得国家级荣誉称号的", "在专业领域做出突出贡献的", "其他社会各界著名人士"]⟩
theorem rule_99e3e5a0c876_16 (i : Nat) (e : Evidence) :
    review check_99e3e5a0c876_16 i e = positive check_99e3e5a0c876_16.mode ↔
    e.scope check_99e3e5a0c876_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99e3e5a0c876_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99e3e5a0c876_16 i e
example : tests check_99e3e5a0c876_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第三十六条（节选）　下列建筑应当全面应用绿色建筑技术，按照绿色建筑的标准进行规划、设计和建设：（一）政府财政性资金投资的新建、改建、扩建建筑；（二）两万平方米以上的新建公共建筑；（三）十万平方米以上的新建居住小区和学生公寓；（四）确定为国家、省、市绿色生态示范区范围内的新建、改建、扩建的民用建筑；（五）秦岭生态环境保护区内新建、改建、扩建的民用建筑；（六）法律法规规定的其他建筑。
按项核对办理要求
-/
def check_954c46650cc6_36 : Rule :=
  ⟨"下列建筑应当全面应用绿色建筑技术，按照绿色建筑的标准进行规划、设计和建设：", .duty, ["政府财政性资金投资的新建、改建、扩建建筑", "两万平方米以上的新建公共建筑", "十万平方米以上的新建居住小区和学生公寓", "确定为国家、省、市绿色生态示范区范围内的新建、改建、扩建的民用建筑", "秦岭生态环境保护区内新建、改建、扩建的民用建筑", "法律法规规定的其他建筑"]⟩
theorem rule_954c46650cc6_36 (i : Nat) (e : Evidence) :
    review check_954c46650cc6_36 i e = positive check_954c46650cc6_36.mode ↔
    e.scope check_954c46650cc6_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_954c46650cc6_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_954c46650cc6_36 i e
example : tests check_954c46650cc6_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第十一条（节选）　建设单位应当报送筹备首次业主大会会议所需的下列资料：（一）业主名册；（二）物业管理区域划分证明；（三）房屋及建筑面积清册；（四）建筑规划总平面图；（五）共用设施设备的交接资料；（六）物业服务用房配置资料；（七）成立业主大会必需的其他资料。
按项核对办理要求
-/
def check_299bd6a0a564_11 : Rule :=
  ⟨"建设单位应当报送筹备首次业主大会会议所需的下列资料：", .duty, ["业主名册", "物业管理区域划分证明", "房屋及建筑面积清册", "建筑规划总平面图", "共用设施设备的交接资料", "物业服务用房配置资料", "成立业主大会必需的其他资料"]⟩
theorem rule_299bd6a0a564_11 (i : Nat) (e : Evidence) :
    review check_299bd6a0a564_11 i e = positive check_299bd6a0a564_11.mode ↔
    e.scope check_299bd6a0a564_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_299bd6a0a564_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_299bd6a0a564_11 i e
example : tests check_299bd6a0a564_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第三十条（节选）　业主委员会应当向业主公开下列资料，随时接受业主查询：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）住宅专项维修资金的筹集、使用明细；（五）共用部位、共用设施设备的使用和经营收支情况；（六）占用业主共有道路、场地设置车位、车库的使用和经营收支情况；（七）业主大会和业主委员会工作经费的收支明细；（八）其他应当向业主公开的资料。
按项核对办理要求
-/
def check_299bd6a0a564_30 : Rule :=
  ⟨"业主委员会应当向业主公开下列资料，随时接受业主查询：", .duty, ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "住宅专项维修资金的筹集、使用明细", "共用部位、共用设施设备的使用和经营收支情况", "占用业主共有道路、场地设置车位、车库的使用和经营收支情况", "业主大会和业主委员会工作经费的收支明细", "其他应当向业主公开的资料"]⟩
theorem rule_299bd6a0a564_30 (i : Nat) (e : Evidence) :
    review check_299bd6a0a564_30 i e = positive check_299bd6a0a564_30.mode ↔
    e.scope check_299bd6a0a564_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_299bd6a0a564_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_299bd6a0a564_30 i e
example : tests check_299bd6a0a564_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第四十七条（节选）　物业管理区域划分后，建设单位在销售物业时，应当将下列材料向物业买受人明示，并作为买卖合同的附件：（一）物业管理区域的范围；（二）共用部位的名称、位置和面积；（三）共用设施设备的名称、用途；（四）物业管理用房的位置和面积。
按项核对办理要求
-/
def check_299bd6a0a564_47 : Rule :=
  ⟨"物业管理区域划分后，建设单位在销售物业时，应当将下列材料向物业买受人明示，并作为买卖合同的附件：", .duty, ["物业管理区域的范围", "共用部位的名称、位置和面积", "共用设施设备的名称、用途", "物业管理用房的位置和面积"]⟩
theorem rule_299bd6a0a564_47 (i : Nat) (e : Evidence) :
    review check_299bd6a0a564_47 i e = positive check_299bd6a0a564_47.mode ↔
    e.scope check_299bd6a0a564_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_299bd6a0a564_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_299bd6a0a564_47 i e
example : tests check_299bd6a0a564_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第二十八条（节选）　生活垃圾的分类收集、运输应当按照下列规定执行：（一）对可回收物实行预约或者定期收集、运输，由生活垃圾投放人或者生活垃圾分类投放管理责任人与收集、运输单位协商确定收运时间；（二）对有害垃圾实行预约或者定期收集，由城市管理部门确定收集时间，也可以由生活垃圾分类投放管理责任人与收集单位预约收集时间；（三）对厨余垃圾和其他垃圾实行每日定时收集、运输，由生活垃圾分类投放管理责任人与收集、运输单位约定收运时间，做到日产日清。
按项核对办理要求
-/
def check_bd90f033091b_28 : Rule :=
  ⟨"生活垃圾的分类收集、运输应当按照下列规定执行：", .duty, ["对可回收物实行预约或者定期收集、运输，由生活垃圾投放人或者生活垃圾分类投放管理责任人与收集、运输单位协商确定收运时间", "对有害垃圾实行预约或者定期收集，由城市管理部门确定收集时间，也可以由生活垃圾分类投放管理责任人与收集单位预约收集时间", "对厨余垃圾和其他垃圾实行每日定时收集、运输，由生活垃圾分类投放管理责任人与收集、运输单位约定收运时间，做到日产日清"]⟩
theorem rule_bd90f033091b_28 (i : Nat) (e : Evidence) :
    review check_bd90f033091b_28 i e = positive check_bd90f033091b_28.mode ↔
    e.scope check_bd90f033091b_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd90f033091b_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd90f033091b_28 i e
example : tests check_bd90f033091b_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第十三条（节选）　禁止下列未列入国家机动车产品主管部门许可目录的机动车型上道路行驶：（一）超过国家电动自行车标准的电动车；（二）超过残疾人机动轮椅车国家标准的机动轮椅车；（三）动力装置驱动的三轮车、四轮车；（四）其他未列入国家机动车产品主管部门许可目录的车辆。
按项核对明列禁止
-/
def check_7a974c3dd5b4_13 : Rule :=
  ⟨"禁止下列未列入国家机动车产品主管部门许可目录的机动车型上道路行驶：", .ban, ["超过国家电动自行车标准的电动车", "超过残疾人机动轮椅车国家标准的机动轮椅车", "动力装置驱动的三轮车、四轮车", "其他未列入国家机动车产品主管部门许可目录的车辆"]⟩
theorem rule_7a974c3dd5b4_13 (i : Nat) (e : Evidence) :
    review check_7a974c3dd5b4_13 i e = positive check_7a974c3dd5b4_13.mode ↔
    e.scope check_7a974c3dd5b4_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a974c3dd5b4_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7a974c3dd5b4_13 i e
example : tests check_7a974c3dd5b4_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第八条（节选）　市政府财政部门应当在市人民代表大会会议举行的三十日前，向市人大财经委员会提交本市预算草案的初步方案，进行初步审查，并按要求提交以下材料：（一）依法编列款项的预算收支表；（二）部门预算表及其说明；（三）开发区预算表及其说明；（四）初步审查所需的其他材料。
按项核对办理要求
-/
def check_e4794d8d1fb3_8 : Rule :=
  ⟨"市政府财政部门应当在市人民代表大会会议举行的三十日前，向市人大财经委员会提交本市预算草案的初步方案，进行初步审查，并按要求提交以下材料：", .duty, ["依法编列款项的预算收支表", "部门预算表及其说明", "开发区预算表及其说明", "初步审查所需的其他材料"]⟩
theorem rule_e4794d8d1fb3_8 (i : Nat) (e : Evidence) :
    review check_e4794d8d1fb3_8 i e = positive check_e4794d8d1fb3_8.mode ↔
    e.scope check_e4794d8d1fb3_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4794d8d1fb3_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e4794d8d1fb3_8 i e
example : tests check_e4794d8d1fb3_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第十八条（节选）　市政府财政、地税等部门应当按照下列规定向市人大财经委员会报送材料：（一）按月报送预算执行情况报表、税收进度报表及其说明；（二）半年报送中央和省财政专项资金补助报表、市本级预备费使用情况。
按项核对办理要求
-/
def check_e4794d8d1fb3_18 : Rule :=
  ⟨"市政府财政、地税等部门应当按照下列规定向市人大财经委员会报送材料：", .duty, ["按月报送预算执行情况报表、税收进度报表及其说明", "半年报送中央和省财政专项资金补助报表、市本级预备费使用情况"]⟩
theorem rule_e4794d8d1fb3_18 (i : Nat) (e : Evidence) :
    review check_e4794d8d1fb3_18 i e = positive check_e4794d8d1fb3_18.mode ↔
    e.scope check_e4794d8d1fb3_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4794d8d1fb3_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e4794d8d1fb3_18 i e
example : tests check_e4794d8d1fb3_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
