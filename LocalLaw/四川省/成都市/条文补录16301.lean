import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第四十二条（节选）　各级人民政府工作人员和其他国家机关工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）包庇、放纵产品生产、销售中违反本条例规定行为的；（二）向从事违反本条例规定的生产、销售活动的当事人通风报信，帮助其逃避查处的；
按引导语核对前两项的归属
-/
def check_6c9af649edd1_42 : Rule :=
  ⟨"各级人民政府工作人员和其他国家机关工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "包庇、放纵产品生产、销售中违反本条例规定行为的", "向从事违反本条例规定的生产、销售活动的当事人通风报信，帮助其逃避查处的"⟩
theorem rule_6c9af649edd1_42 (e : Evidence) (i : Position) :
    review check_6c9af649edd1_42 e i = .listed ↔
    e.applies check_6c9af649edd1_42 i (words check_6c9af649edd1_42 i) = .yes ∧
    e.fact check_6c9af649edd1_42 i (words check_6c9af649edd1_42 i) = .yes :=
  positive_iff check_6c9af649edd1_42 e i
example : tests check_6c9af649edd1_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六条（节选）　本市各级国家机关应当积极履行职责，加强与德阳市、眉山市、资阳市的协同联动，共同推进优化区域营商环境：（一）共建统一开放的区域市场环境，推进市场准入、市场主体登记管理、土地要素保障、融资便利、人力资源、创新资源、公共资源交易、公用服务、信用体系建设、公平竞争市场环境、行业协会交流等方面的同城化；（二）共建高效便捷的区域政务环境，推进政务服务、政务数据、政企沟通、公共服务、宣传推广等方面的同城化；
按引导语核对前两项的归属
-/
def check_aafa900937ca_6 : Rule :=
  ⟨"本市各级国家机关应当积极履行职责，加强与德阳市、眉山市、资阳市的协同联动，共同推进优化区域营商环境", .member, "共建统一开放的区域市场环境，推进市场准入、市场主体登记管理、土地要素保障、融资便利、人力资源、创新资源、公共资源交易、公用服务、信用体系建设、公平竞争市场环境、行业协会交流等方面的同城化", "共建高效便捷的区域政务环境，推进政务服务、政务数据、政企沟通、公共服务、宣传推广等方面的同城化"⟩
theorem rule_aafa900937ca_6 (e : Evidence) (i : Position) :
    review check_aafa900937ca_6 e i = .listed ↔
    e.applies check_aafa900937ca_6 i (words check_aafa900937ca_6 i) = .yes ∧
    e.fact check_aafa900937ca_6 i (words check_aafa900937ca_6 i) = .yes :=
  positive_iff check_aafa900937ca_6 e i
example : tests check_aafa900937ca_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十七条（节选）　住宅小区二次加压与调蓄设施运行维护单位应当依法取得卫生许可证，并遵守下列规定：（一）按照国家有关标准和规定对设施进行运行维护；（二）从业人员应当符合卫生健康管理要求；
按引导语核对前两项义务
-/
def check_2b41c3236617_27 : Rule :=
  ⟨"住宅小区二次加压与调蓄设施运行维护单位应当依法取得卫生许可证，并遵守下列规定", .must, "按照国家有关标准和规定对设施进行运行维护", "从业人员应当符合卫生健康管理要求"⟩
theorem rule_2b41c3236617_27 (e : Evidence) (i : Position) :
    review check_2b41c3236617_27 e i = .fulfilled ↔
    e.applies check_2b41c3236617_27 i (words check_2b41c3236617_27 i) = .yes ∧
    e.fact check_2b41c3236617_27 i (words check_2b41c3236617_27 i) = .yes :=
  positive_iff check_2b41c3236617_27 e i
example : tests check_2b41c3236617_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十三条（节选）　公厕的日常管理责任人一般为公厕管理部门或者其委托的社会服务企业，下列情形除外：（一）按照规定配套建设的公厕，责任人为公厕的产权单位或者管理单位；（二）村（农村新型社区）、农村集中居住区等农村地区公共场所设置的公厕，责任人为所在地镇人民政府（街道办事处）或者其委托的社会服务企业。
按引导语核对前两项的归属
-/
def check_a88d2e34a41d_23 : Rule :=
  ⟨"公厕的日常管理责任人一般为公厕管理部门或者其委托的社会服务企业，下列情形除外", .member, "按照规定配套建设的公厕，责任人为公厕的产权单位或者管理单位", "村（农村新型社区）、农村集中居住区等农村地区公共场所设置的公厕，责任人为所在地镇人民政府（街道办事处）或者其委托的社会服务企业"⟩
theorem rule_a88d2e34a41d_23 (e : Evidence) (i : Position) :
    review check_a88d2e34a41d_23 e i = .listed ↔
    e.applies check_a88d2e34a41d_23 i (words check_a88d2e34a41d_23 i) = .yes ∧
    e.fact check_a88d2e34a41d_23 i (words check_a88d2e34a41d_23 i) = .yes :=
  positive_iff check_a88d2e34a41d_23 e i
example : tests check_a88d2e34a41d_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十四条（节选）　公厕的责任人应当遵守公厕管理相关规定，履行下列义务：（一）确定专人负责管理；（二）保持公厕设施设备齐全、完好、干净，能正常使用；
按引导语核对前两项义务
-/
def check_a88d2e34a41d_24 : Rule :=
  ⟨"公厕的责任人应当遵守公厕管理相关规定，履行下列义务", .must, "确定专人负责管理", "保持公厕设施设备齐全、完好、干净，能正常使用"⟩
theorem rule_a88d2e34a41d_24 (e : Evidence) (i : Position) :
    review check_a88d2e34a41d_24 e i = .fulfilled ↔
    e.applies check_a88d2e34a41d_24 i (words check_a88d2e34a41d_24 i) = .yes ∧
    e.fact check_a88d2e34a41d_24 i (words check_a88d2e34a41d_24 i) = .yes :=
  positive_iff check_a88d2e34a41d_24 e i
example : tests check_a88d2e34a41d_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第十一条（节选）　公共场所的管理者或经营者应遵守以下规定：（一）临时增加电器设备的，应当采取相应的安全措施；（二）限员的场所，不得超员经营；
按引导语核对前两项的归属
-/
def check_bad9d2312979_11 : Rule :=
  ⟨"公共场所的管理者或经营者应遵守以下规定", .member, "临时增加电器设备的，应当采取相应的安全措施", "限员的场所，不得超员经营"⟩
theorem rule_bad9d2312979_11 (e : Evidence) (i : Position) :
    review check_bad9d2312979_11 e i = .listed ↔
    e.applies check_bad9d2312979_11 i (words check_bad9d2312979_11 i) = .yes ∧
    e.fact check_bad9d2312979_11 i (words check_bad9d2312979_11 i) = .yes :=
  positive_iff check_bad9d2312979_11 e i
example : tests check_bad9d2312979_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第十二条（节选）　公共场所内严禁下列行为：（一）打架斗殴、寻衅滋事、侮辱妇女等；（二）卖淫、嫖娼或组织、强迫、引诱、容留、介绍他人卖淫、嫖娼以及进行其他色情活动；
按引导语核对前两项禁止事项
-/
def check_bad9d2312979_12 : Rule :=
  ⟨"公共场所内严禁下列行为", .ban, "打架斗殴、寻衅滋事、侮辱妇女等", "卖淫、嫖娼或组织、强迫、引诱、容留、介绍他人卖淫、嫖娼以及进行其他色情活动"⟩
theorem rule_bad9d2312979_12 (e : Evidence) (i : Position) :
    review check_bad9d2312979_12 e i = .prohibited ↔
    e.applies check_bad9d2312979_12 i (words check_bad9d2312979_12 i) = .yes ∧
    e.fact check_bad9d2312979_12 i (words check_bad9d2312979_12 i) = .yes :=
  positive_iff check_bad9d2312979_12 e i
example : tests check_bad9d2312979_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十一条（节选）　城市各级各类公园的规划设计按以下规定审批:(一)面积在10万平方米以上的，由市园林行政管理部门审查，按法定程序履行审批手续。(二)面积不足10万平方米的，五城区范围内由市园林行政管理部门审批;其他区(市)县由其园林行政管理部门报同级人民政府审查后，报市园林行政管理部门审批。
按引导语核对前两项的归属
-/
def check_150ddaea0c1c_11 : Rule :=
  ⟨"城市各级各类公园的规划设计按以下规定审批", .member, "面积在10万平方米以上的，由市园林行政管理部门审查，按法定程序履行审批手续", "面积不足10万平方米的，五城区范围内由市园林行政管理部门审批;其他区(市)县由其园林行政管理部门报同级人民政府审查后，报市园林行政管理部门审批"⟩
theorem rule_150ddaea0c1c_11 (e : Evidence) (i : Position) :
    review check_150ddaea0c1c_11 e i = .listed ↔
    e.applies check_150ddaea0c1c_11 i (words check_150ddaea0c1c_11 i) = .yes ∧
    e.fact check_150ddaea0c1c_11 i (words check_150ddaea0c1c_11 i) = .yes :=
  positive_iff check_150ddaea0c1c_11 e i
example : tests check_150ddaea0c1c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十六条（节选）　禁止下列影响历史建筑安全和景观的行为：（一）变动建筑主体承重结构、开挖地下空间、危害建筑安全；（二）违法搭建建（构）筑物；
按引导语核对前两项禁止事项
-/
def check_25e98c4a04dc_26 : Rule :=
  ⟨"禁止下列影响历史建筑安全和景观的行为", .ban, "变动建筑主体承重结构、开挖地下空间、危害建筑安全", "违法搭建建（构）筑物"⟩
theorem rule_25e98c4a04dc_26 (e : Evidence) (i : Position) :
    review check_25e98c4a04dc_26 e i = .prohibited ↔
    e.applies check_25e98c4a04dc_26 i (words check_25e98c4a04dc_26 i) = .yes ∧
    e.fact check_25e98c4a04dc_26 i (words check_25e98c4a04dc_26 i) = .yes :=
  positive_iff check_25e98c4a04dc_26 e i
example : tests check_25e98c4a04dc_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十八条（节选）　下列树木，按照本条例第二十七条的规定报批后可以砍伐：（一）已经死亡的；（二）存在危及公共安全隐患的；
按引导语核对前两项的归属
-/
def check_09c8087cfe6e_28 : Rule :=
  ⟨"下列树木，按照本条例第二十七条的规定报批后可以砍伐", .member, "已经死亡的", "存在危及公共安全隐患的"⟩
theorem rule_09c8087cfe6e_28 (e : Evidence) (i : Position) :
    review check_09c8087cfe6e_28 e i = .listed ↔
    e.applies check_09c8087cfe6e_28 i (words check_09c8087cfe6e_28 i) = .yes ∧
    e.fact check_09c8087cfe6e_28 i (words check_09c8087cfe6e_28 i) = .yes :=
  positive_iff check_09c8087cfe6e_28 e i
example : tests check_09c8087cfe6e_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十六条（节选）　城市更新活动应当加强对历史文化遗产的特殊保护，并遵守下列要求：（一）禁止以危险房屋治理等名义，违法违规拆除或者改造历史文化街区、传统村落、不可移动文物、历史建筑，法律、法规、规章对危险房屋治理另有规定的，从其规定；（二）禁止随意拆除具有保护价值的老建筑，不得拆真建假；
按引导语核对前两项的归属
-/
def check_8b551e7085db_26 : Rule :=
  ⟨"城市更新活动应当加强对历史文化遗产的特殊保护，并遵守下列要求", .member, "禁止以危险房屋治理等名义，违法违规拆除或者改造历史文化街区、传统村落、不可移动文物、历史建筑，法律、法规、规章对危险房屋治理另有规定的，从其规定", "禁止随意拆除具有保护价值的老建筑，不得拆真建假"⟩
theorem rule_8b551e7085db_26 (e : Evidence) (i : Position) :
    review check_8b551e7085db_26 e i = .listed ↔
    e.applies check_8b551e7085db_26 i (words check_8b551e7085db_26 i) = .yes ∧
    e.fact check_8b551e7085db_26 i (words check_8b551e7085db_26 i) = .yes :=
  positive_iff check_8b551e7085db_26 e i
example : tests check_8b551e7085db_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第三十三条（节选）　本条例下列用语含义：（一）功能照明，是指通过人工光，以保障公众出行、户外活动安全、信息获取方便为目的的照明。（二）景观照明，是指在户外通过人工光，以装饰和造景塑造城市夜景景观、丰富公众夜间生活为目的的照明。
按引导语核对前两项的归属
-/
def check_3c7f56a488ab_33 : Rule :=
  ⟨"本条例下列用语含义", .member, "功能照明，是指通过人工光，以保障公众出行、户外活动安全、信息获取方便为目的的照明", "景观照明，是指在户外通过人工光，以装饰和造景塑造城市夜景景观、丰富公众夜间生活为目的的照明"⟩
theorem rule_3c7f56a488ab_33 (e : Evidence) (i : Position) :
    review check_3c7f56a488ab_33 e i = .listed ↔
    e.applies check_3c7f56a488ab_33 i (words check_3c7f56a488ab_33 i) = .yes ∧
    e.fact check_3c7f56a488ab_33 i (words check_3c7f56a488ab_33 i) = .yes :=
  positive_iff check_3c7f56a488ab_33 e i
example : tests check_3c7f56a488ab_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二十条（节选）　未经依法批准，任何单位和个人不得在城市道路范围内从事下列行为：（一）占用、挖掘城市道路；（二）修建建（构）筑物或者设置广告、标牌、管线等设施；
按引导语核对前两项的归属
-/
def check_9d62371b0773_20 : Rule :=
  ⟨"未经依法批准，任何单位和个人不得在城市道路范围内从事下列行为", .member, "占用、挖掘城市道路", "修建建（构）筑物或者设置广告、标牌、管线等设施"⟩
theorem rule_9d62371b0773_20 (e : Evidence) (i : Position) :
    review check_9d62371b0773_20 e i = .listed ↔
    e.applies check_9d62371b0773_20 i (words check_9d62371b0773_20 i) = .yes ∧
    e.fact check_9d62371b0773_20 i (words check_9d62371b0773_20 i) = .yes :=
  positive_iff check_9d62371b0773_20 e i
example : tests check_9d62371b0773_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第十六条（节选）　志愿者的义务:（一）履行志愿服务承诺;（二）遵守志愿者组织的章程和其他制度，维护志愿者组织的声誉和形象;
按引导语核对前两项的归属
-/
def check_f8cb3d6c8e7b_16 : Rule :=
  ⟨"志愿者的义务", .member, "履行志愿服务承诺", "遵守志愿者组织的章程和其他制度，维护志愿者组织的声誉和形象"⟩
theorem rule_f8cb3d6c8e7b_16 (e : Evidence) (i : Position) :
    review check_f8cb3d6c8e7b_16 e i = .listed ↔
    e.applies check_f8cb3d6c8e7b_16 i (words check_f8cb3d6c8e7b_16 i) = .yes ∧
    e.fact check_f8cb3d6c8e7b_16 i (words check_f8cb3d6c8e7b_16 i) = .yes :=
  positive_iff check_f8cb3d6c8e7b_16 e i
example : tests check_f8cb3d6c8e7b_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十一条（节选）　房屋有下列情形之一且危及公共安全的，房屋使用安全管理部门应当责令其停止使用、限期治理；拒不停止使用或者逾期未治理的，由房屋使用安全管理部门申请人民法院强制执行：（一）出现局部垮塌；（二）随时有垮塌危险；
按引导语核对前两项的归属
-/
def check_fdf4e9e1e583_41 : Rule :=
  ⟨"房屋有下列情形之一且危及公共安全的，房屋使用安全管理部门应当责令其停止使用、限期治理；拒不停止使用或者逾期未治理的，由房屋使用安全管理部门申请人民法院强制执行", .member, "出现局部垮塌", "随时有垮塌危险"⟩
theorem rule_fdf4e9e1e583_41 (e : Evidence) (i : Position) :
    review check_fdf4e9e1e583_41 e i = .listed ↔
    e.applies check_fdf4e9e1e583_41 i (words check_fdf4e9e1e583_41 i) = .yes ∧
    e.fact check_fdf4e9e1e583_41 i (words check_fdf4e9e1e583_41 i) = .yes :=
  positive_iff check_fdf4e9e1e583_41 e i
example : tests check_fdf4e9e1e583_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第四十八条（节选）　自建房屋有下列危及公共安全情形之一的，由街道办事处、镇人民政府责令停止使用、限期治理；拒不停止使用或者逾期未治理的，由街道办事处、镇人民政府申请人民法院强制执行：（一）出现局部垮塌；（二）随时有垮塌危险；
按引导语核对前两项的归属
-/
def check_fdf4e9e1e583_48 : Rule :=
  ⟨"自建房屋有下列危及公共安全情形之一的，由街道办事处、镇人民政府责令停止使用、限期治理；拒不停止使用或者逾期未治理的，由街道办事处、镇人民政府申请人民法院强制执行", .member, "出现局部垮塌", "随时有垮塌危险"⟩
theorem rule_fdf4e9e1e583_48 (e : Evidence) (i : Position) :
    review check_fdf4e9e1e583_48 e i = .listed ↔
    e.applies check_fdf4e9e1e583_48 i (words check_fdf4e9e1e583_48 i) = .yes ∧
    e.fact check_fdf4e9e1e583_48 i (words check_fdf4e9e1e583_48 i) = .yes :=
  positive_iff check_fdf4e9e1e583_48 e i
example : tests check_fdf4e9e1e583_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第五十八条（节选）　本条例中下列用语的含义：（一）房屋结构，是指地基基础、上部承重体系的墙、梁、板、柱、屋盖等主体结构。（二）房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定。
按引导语核对前两项的归属
-/
def check_fdf4e9e1e583_58 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "房屋结构，是指地基基础、上部承重体系的墙、梁、板、柱、屋盖等主体结构", "房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定"⟩
theorem rule_fdf4e9e1e583_58 (e : Evidence) (i : Position) :
    review check_fdf4e9e1e583_58 e i = .listed ↔
    e.applies check_fdf4e9e1e583_58 i (words check_fdf4e9e1e583_58 i) = .yes ∧
    e.fact check_fdf4e9e1e583_58 i (words check_fdf4e9e1e583_58 i) = .yes :=
  positive_iff check_fdf4e9e1e583_58 e i
example : tests check_fdf4e9e1e583_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第三条（节选）　本条例下列用语的含义：（一）数据，是指任何以电子或者其他方式对信息的记录。（二）公共数据，是指国家机关和法律、法规授权的具有管理公共事务职能的组织（以下称政务部门）为履行法定职责收集、产生的数据，以及医疗、教育、供水、供电、供气、通信、文化旅游、体育、交通运输、环境保护等企业事业单位（以下称公共服务组织）在提供公共服务过程中收集、产生的涉及公共利益的数据。
按引导语核对前两项的归属
-/
def check_d102e837a934_3 : Rule :=
  ⟨"本条例下列用语的含义", .member, "数据，是指任何以电子或者其他方式对信息的记录", "公共数据，是指国家机关和法律、法规授权的具有管理公共事务职能的组织（以下称政务部门）为履行法定职责收集、产生的数据，以及医疗、教育、供水、供电、供气、通信、文化旅游、体育、交通运输、环境保护等企业事业单位（以下称公共服务组织）在提供公共服务过程中收集、产生的涉及公共利益的数据"⟩
theorem rule_d102e837a934_3 (e : Evidence) (i : Position) :
    review check_d102e837a934_3 e i = .listed ↔
    e.applies check_d102e837a934_3 i (words check_d102e837a934_3 i) = .yes ∧
    e.fact check_d102e837a934_3 i (words check_d102e837a934_3 i) = .yes :=
  positive_iff check_d102e837a934_3 e i
example : tests check_d102e837a934_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十六条（节选）　市和区（市）县人民政府应当采取下列激励与帮扶措施：（一）对在文明行为促进工作中和群众性精神文明创建活动中做出突出贡献的集体和个人，按照规定给予表彰、奖励；（二）依照有关规定为精神文明建设先进典型提供户籍迁入、文化、医疗、住房、救助和保护基金等方面的优惠、帮助和服务；
按引导语核对前两项义务
-/
def check_fb6b8ec3676f_36 : Rule :=
  ⟨"市和区（市）县人民政府应当采取下列激励与帮扶措施", .must, "对在文明行为促进工作中和群众性精神文明创建活动中做出突出贡献的集体和个人，按照规定给予表彰、奖励", "依照有关规定为精神文明建设先进典型提供户籍迁入、文化、医疗、住房、救助和保护基金等方面的优惠、帮助和服务"⟩
theorem rule_fb6b8ec3676f_36 (e : Evidence) (i : Position) :
    review check_fb6b8ec3676f_36 e i = .fulfilled ↔
    e.applies check_fb6b8ec3676f_36 i (words check_fb6b8ec3676f_36 i) = .yes ∧
    e.fact check_fb6b8ec3676f_36 i (words check_fb6b8ec3676f_36 i) = .yes :=
  positive_iff check_fb6b8ec3676f_36 e i
example : tests check_fb6b8ec3676f_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第十六条（节选）　下列区域不得规划设置道路临时停车泊位：（一）快速路主路、主干路；（二）人行横道；
按引导语核对前两项禁止事项
-/
def check_7ec8d810156a_16 : Rule :=
  ⟨"下列区域不得规划设置道路临时停车泊位", .ban, "快速路主路、主干路", "人行横道"⟩
theorem rule_7ec8d810156a_16 (e : Evidence) (i : Position) :
    review check_7ec8d810156a_16 e i = .prohibited ↔
    e.applies check_7ec8d810156a_16 i (words check_7ec8d810156a_16 i) = .yes ∧
    e.fact check_7ec8d810156a_16 i (words check_7ec8d810156a_16 i) = .yes :=
  positive_iff check_7ec8d810156a_16 e i
example : tests check_7ec8d810156a_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十九条（节选）　业主、物业使用人应当合理正当地使用物业专有部分，禁止从事下列危及建筑物安全或者损害他人合法权益的行为：（一）擅自改变房屋承重结构、主体结构；（二）违法搭建建筑物、构筑物或者降低底层室内标高；
按引导语核对前两项的归属
-/
def check_82d30cd49249_69 : Rule :=
  ⟨"业主、物业使用人应当合理正当地使用物业专有部分，禁止从事下列危及建筑物安全或者损害他人合法权益的行为", .member, "擅自改变房屋承重结构、主体结构", "违法搭建建筑物、构筑物或者降低底层室内标高"⟩
theorem rule_82d30cd49249_69 (e : Evidence) (i : Position) :
    review check_82d30cd49249_69 e i = .listed ↔
    e.applies check_82d30cd49249_69 i (words check_82d30cd49249_69 i) = .yes ∧
    e.fact check_82d30cd49249_69 i (words check_82d30cd49249_69 i) = .yes :=
  positive_iff check_82d30cd49249_69 e i
example : tests check_82d30cd49249_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十七条（节选）　市和区（市）县人民政府应当定期召开物业管理联席会议，安排部署物业管理工作，协调有关部门根据职能职责加强物业管理区域内的监督管理、处理物业管理活动中出现的重大矛盾纠纷，及时依法查处违法行为：（一）住建主管部门负责对物业服务行业的监督检查；（二）社区发展治理部门负责组织微网实格治理力量对物业管理加强监督检查；
按引导语核对前两项的归属
-/
def check_82d30cd49249_87 : Rule :=
  ⟨"市和区（市）县人民政府应当定期召开物业管理联席会议，安排部署物业管理工作，协调有关部门根据职能职责加强物业管理区域内的监督管理、处理物业管理活动中出现的重大矛盾纠纷，及时依法查处违法行为", .member, "住建主管部门负责对物业服务行业的监督检查", "社区发展治理部门负责组织微网实格治理力量对物业管理加强监督检查"⟩
theorem rule_82d30cd49249_87 (e : Evidence) (i : Position) :
    review check_82d30cd49249_87 e i = .listed ↔
    e.applies check_82d30cd49249_87 i (words check_82d30cd49249_87 i) = .yes ∧
    e.fact check_82d30cd49249_87 i (words check_82d30cd49249_87 i) = .yes :=
  positive_iff check_82d30cd49249_87 e i
example : tests check_82d30cd49249_87 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第七十六条（节选）　本条例中下列用语的含义：（一）低附加值可回收物，是指本身具有一定循环利用价值，在垃圾投放过程中容易混入其他类别生活垃圾，单纯依靠市场调节难以有效回收，需要经过规模化回收处理才能够重新获得循环使用价值的废玻璃类、废木质类、废软包装类、废塑料类等固体废物。（二）处理，是指为了减少生活垃圾的总量，使生活垃圾的成分、特性和数量更符合资源化、减量化、无害化的要求，进行的生活垃圾源头减量、清扫、分类投放、分类收集、分类储存、分类运输、分类处置或者资源化利用等相关活动。
按引导语核对前两项的归属
-/
def check_2a90d6335968_76 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "低附加值可回收物，是指本身具有一定循环利用价值，在垃圾投放过程中容易混入其他类别生活垃圾，单纯依靠市场调节难以有效回收，需要经过规模化回收处理才能够重新获得循环使用价值的废玻璃类、废木质类、废软包装类、废塑料类等固体废物", "处理，是指为了减少生活垃圾的总量，使生活垃圾的成分、特性和数量更符合资源化、减量化、无害化的要求，进行的生活垃圾源头减量、清扫、分类投放、分类收集、分类储存、分类运输、分类处置或者资源化利用等相关活动"⟩
theorem rule_2a90d6335968_76 (e : Evidence) (i : Position) :
    review check_2a90d6335968_76 e i = .listed ↔
    e.applies check_2a90d6335968_76 i (words check_2a90d6335968_76 i) = .yes ∧
    e.fact check_2a90d6335968_76 i (words check_2a90d6335968_76 i) = .yes :=
  positive_iff check_2a90d6335968_76 e i
example : tests check_2a90d6335968_76 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十三条（节选）　涉及下列事项之一的，市和区（市）县人民政府及其相关部门、街道办事处和镇人民政府、居（村）民委员会应当依法及时向居民公开并接受监督：（一）居民权益事项；（二）社区公共建设事项；
按引导语核对前两项的归属
-/
def check_67152250d4cb_43 : Rule :=
  ⟨"涉及下列事项之一的，市和区（市）县人民政府及其相关部门、街道办事处和镇人民政府、居（村）民委员会应当依法及时向居民公开并接受监督", .member, "居民权益事项", "社区公共建设事项"⟩
theorem rule_67152250d4cb_43 (e : Evidence) (i : Position) :
    review check_67152250d4cb_43 e i = .listed ↔
    e.applies check_67152250d4cb_43 i (words check_67152250d4cb_43 i) = .yes ∧
    e.fact check_67152250d4cb_43 i (words check_67152250d4cb_43 i) = .yes :=
  positive_iff check_67152250d4cb_43 e i
example : tests check_67152250d4cb_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第三十六条（节选）　教育主管部门及其他部门的工作人员在社区教育工作中，有下列行为的，由有关部门依法依规给予行政处分：（一）侵占、截留或者挪用社区教育经费的；（二）购买服务违反法定采购程序的；
按引导语核对前两项的归属
-/
def check_946588ca726c_36 : Rule :=
  ⟨"教育主管部门及其他部门的工作人员在社区教育工作中，有下列行为的，由有关部门依法依规给予行政处分", .member, "侵占、截留或者挪用社区教育经费的", "购买服务违反法定采购程序的"⟩
theorem rule_946588ca726c_36 (e : Evidence) (i : Position) :
    review check_946588ca726c_36 e i = .listed ↔
    e.applies check_946588ca726c_36 i (words check_946588ca726c_36 i) = .yes ∧
    e.fact check_946588ca726c_36 i (words check_946588ca726c_36 i) = .yes :=
  positive_iff check_946588ca726c_36 e i
example : tests check_946588ca726c_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十七条（节选）　本条例中下列用语的含义：（一）临时建筑物、构筑物，是指施工现场使用的暂设性办公用房、临时性售楼部、生活用房等因生产、生活需要临时建造使用，结构简易并在规定期限内必须拆除的建筑物、构筑物。（二）构筑物，是指水塔、蓄水池、化粪池、地下管廊、通道等为某种使用目的而建造，一般不直接在其内部进行生产和生活活动的工程实体或者附属建筑设施。
按引导语核对前两项的归属
-/
def check_f71d83d87f9e_37 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "临时建筑物、构筑物，是指施工现场使用的暂设性办公用房、临时性售楼部、生活用房等因生产、生活需要临时建造使用，结构简易并在规定期限内必须拆除的建筑物、构筑物", "构筑物，是指水塔、蓄水池、化粪池、地下管廊、通道等为某种使用目的而建造，一般不直接在其内部进行生产和生活活动的工程实体或者附属建筑设施"⟩
theorem rule_f71d83d87f9e_37 (e : Evidence) (i : Position) :
    review check_f71d83d87f9e_37 e i = .listed ↔
    e.applies check_f71d83d87f9e_37 i (words check_f71d83d87f9e_37 i) = .yes ∧
    e.fact check_f71d83d87f9e_37 i (words check_f71d83d87f9e_37 i) = .yes :=
  positive_iff check_f71d83d87f9e_37 e i
example : tests check_f71d83d87f9e_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十三条（节选）　使用非机动车从事快递、物流、外卖等配送活动的相关企业应当落实安全生产主体责任，遵守下列规定：（一）建立健全内部交通安全管理制度，明确安全责任人；（二）建立健全非机动车驾驶人及非机动车管理台账，并在与驾驶人签订的网约配送协议中明示驾驶人的交通安全义务及违约责任；组织驾驶人开展交通安全、消防安全等法律、法规的培训和考核；
按引导语核对前两项义务
-/
def check_096caa27ca8f_23 : Rule :=
  ⟨"使用非机动车从事快递、物流、外卖等配送活动的相关企业应当落实安全生产主体责任，遵守下列规定", .must, "建立健全内部交通安全管理制度，明确安全责任人", "建立健全非机动车驾驶人及非机动车管理台账，并在与驾驶人签订的网约配送协议中明示驾驶人的交通安全义务及违约责任；组织驾驶人开展交通安全、消防安全等法律、法规的培训和考核"⟩
theorem rule_096caa27ca8f_23 (e : Evidence) (i : Position) :
    review check_096caa27ca8f_23 e i = .fulfilled ↔
    e.applies check_096caa27ca8f_23 i (words check_096caa27ca8f_23 i) = .yes ∧
    e.fact check_096caa27ca8f_23 i (words check_096caa27ca8f_23 i) = .yes :=
  positive_iff check_096caa27ca8f_23 e i
example : tests check_096caa27ca8f_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十七条（节选）　禁止在地表水饮用水水源准保护区内从事下列活动：（一）设置工业企业、集中式污水处理厂或者规模化养殖场的排污口；（二）新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；
按引导语核对前两项的归属
-/
def check_316db6803b46_17 : Rule :=
  ⟨"禁止在地表水饮用水水源准保护区内从事下列活动", .member, "设置工业企业、集中式污水处理厂或者规模化养殖场的排污口", "新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目"⟩
theorem rule_316db6803b46_17 (e : Evidence) (i : Position) :
    review check_316db6803b46_17 e i = .listed ↔
    e.applies check_316db6803b46_17 i (words check_316db6803b46_17 i) = .yes ∧
    e.fact check_316db6803b46_17 i (words check_316db6803b46_17 i) = .yes :=
  positive_iff check_316db6803b46_17 e i
example : tests check_316db6803b46_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第十七条（节选）　下列生态保护红线范围内的区域，市和区（市）县人民政府及其有关主管部门应当采取措施予以保护，严禁破坏，严禁进行不符合主体功能定位的各类开发活动，严禁任意改变用途：（一）龙泉驿区龙泉湖省级自然保护区核心区、缓冲区；（二）龙泉花果山省级风景名胜区核心区；
按引导语核对前两项的归属
-/
def check_e581c3678186_17 : Rule :=
  ⟨"下列生态保护红线范围内的区域，市和区（市）县人民政府及其有关主管部门应当采取措施予以保护，严禁破坏，严禁进行不符合主体功能定位的各类开发活动，严禁任意改变用途", .member, "龙泉驿区龙泉湖省级自然保护区核心区、缓冲区", "龙泉花果山省级风景名胜区核心区"⟩
theorem rule_e581c3678186_17 (e : Evidence) (i : Position) :
    review check_e581c3678186_17 e i = .listed ↔
    e.applies check_e581c3678186_17 i (words check_e581c3678186_17 i) = .yes ∧
    e.fact check_e581c3678186_17 i (words check_e581c3678186_17 i) = .yes :=
  positive_iff check_e581c3678186_17 e i
example : tests check_e581c3678186_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
