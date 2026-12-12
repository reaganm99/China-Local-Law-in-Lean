import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十条（节选）　知识城管委会应当按照生态城市和智慧城市的要求，组织开展下列工作：（一）建设集中式的污水处理和中水利用设施；（二）投资建设新能源和智能电网等系统工程；（三）建立废弃物分类收集和回收利用系统，实现废弃物的减量化、资源化、无害化；（四）采用国际先进技术，建立与区域自然地理环境相协调的、高水平的园林绿化体系；（五）采用绿色建筑技术，建设高于国家、行业以及地方节能标准的低能耗建筑；（六）推广清洁能源和节能减排技术，鼓励使用符合低碳发展要求的技术、工艺、材料和设备；（七）高标准建设交通基础设施，推进交通管理的智能化、信息化，建立快速、高效的道路交通管理协调机制，建立和完善道路交通实况监控和交通信息即时发布平台；（八）高标准建设信息基础设施，推进信息化和智能化的全面应用；（九）其他与生态城市和智慧城市建设有关的事项。
逐项履行核对
-/
def check_49c462488d24_20 : Rule := ⟨.duty, "知识城管委会应当按照生态城市和智慧城市的要求，组织开展下列工作：", ["建设集中式的污水处理和中水利用设施", "投资建设新能源和智能电网等系统工程", "建立废弃物分类收集和回收利用系统，实现废弃物的减量化、资源化、无害化", "采用国际先进技术，建立与区域自然地理环境相协调的、高水平的园林绿化体系", "采用绿色建筑技术，建设高于国家、行业以及地方节能标准的低能耗建筑", "推广清洁能源和节能减排技术，鼓励使用符合低碳发展要求的技术、工艺、材料和设备", "高标准建设交通基础设施，推进交通管理的智能化、信息化，建立快速、高效的道路交通管理协调机制，建立和完善道路交通实况监控和交通信息即时发布平台", "高标准建设信息基础设施，推进信息化和智能化的全面应用", "其他与生态城市和智慧城市建设有关的事项"]⟩
theorem rule_49c462488d24_20 (e : Evidence) (k : Nat) (s : String) (h : check_49c462488d24_20.items[k]? = some s) :
    (review check_49c462488d24_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_49c462488d24_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_49c462488d24_20 e k s h, applicable check_49c462488d24_20 e k s h⟩
example : probes check_49c462488d24_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第三十九条（节选）　用户享有下列权利：（一）安全、连续用水；（二）使用符合国家生活饮用水卫生标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）对供水服务有异议的，可以向供水行政主管部门或者供水单位投诉；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_4e2181b9fd90_39 : Rule := ⟨.right, "用户享有下列权利：", ["安全、连续用水", "使用符合国家生活饮用水卫生标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "对供水服务有异议的，可以向供水行政主管部门或者供水单位投诉", "法律、法规规定的其他权利"]⟩
theorem rule_4e2181b9fd90_39 (e : Evidence) (k : Nat) (s : String) (h : check_4e2181b9fd90_39.items[k]? = some s) :
    (review check_4e2181b9fd90_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4e2181b9fd90_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4e2181b9fd90_39 e k s h, applicable check_4e2181b9fd90_39 e k s h⟩
example : probes check_4e2181b9fd90_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十五条（节选）　公共图书馆应当为公众提供下列基本服务：（一）文献信息资源的阅览、外借、查询、参考咨询等服务；（二）政府公开信息的查询服务；（三）开展全民阅读推广活动和信息素养教育，举办公益讲座、展览、培训等社会教育活动，为公众终身学习提供条件和支持；（四）提供学习、交流和相关公共文化活动的空间、平台；（五）其他基本服务。
逐项履行核对
-/
def check_c0555304d246_35 : Rule := ⟨.duty, "公共图书馆应当为公众提供下列基本服务：", ["文献信息资源的阅览、外借、查询、参考咨询等服务", "政府公开信息的查询服务", "开展全民阅读推广活动和信息素养教育，举办公益讲座、展览、培训等社会教育活动，为公众终身学习提供条件和支持", "提供学习、交流和相关公共文化活动的空间、平台", "其他基本服务"]⟩
theorem rule_c0555304d246_35 (e : Evidence) (k : Nat) (s : String) (h : check_c0555304d246_35.items[k]? = some s) :
    (review check_c0555304d246_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c0555304d246_35 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c0555304d246_35 e k s h, applicable check_c0555304d246_35 e k s h⟩
example : probes check_c0555304d246_35 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三十三条（节选）　博物馆应当为参观人员提供下列基本服务：（一）展览服务；（二）讲解服务；（三）咨询服务；（四）提供博物馆的宣传介绍资料；（五）依照国家、省和市有关规定应当提供的其他服务。
逐项履行核对
-/
def check_a7d4bffbd845_33 : Rule := ⟨.duty, "博物馆应当为参观人员提供下列基本服务：", ["展览服务", "讲解服务", "咨询服务", "提供博物馆的宣传介绍资料", "依照国家、省和市有关规定应当提供的其他服务"]⟩
theorem rule_a7d4bffbd845_33 (e : Evidence) (k : Nat) (s : String) (h : check_a7d4bffbd845_33.items[k]? = some s) :
    (review check_a7d4bffbd845_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a7d4bffbd845_33 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a7d4bffbd845_33 e k s h, applicable check_a7d4bffbd845_33 e k s h⟩
example : probes check_a7d4bffbd845_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十三条（节选）　历史建筑保护责任人对历史建筑履行下列保护责任：（一）保护传统格局、历史风貌、特色装饰和历史环境要素的完整性；（二）保障结构安全，发现险情时及时采取排险措施，并向属地镇人民政府、街道办事处或者有关行政管理部门报告；（三）按照本条例的规定和保护规划的要求进行维护、修缮、使用；（四）防渗防潮防蛀；（五）确保消防、防灾等设施、设备的正常使用；（六）保持整洁美观；（七）法律、法规规定的其他要求。
逐项分工核对
-/
def check_f9130055c8cc_23 : Rule := ⟨.responsibility, "历史建筑保护责任人对历史建筑履行下列保护责任：", ["保护传统格局、历史风貌、特色装饰和历史环境要素的完整性", "保障结构安全，发现险情时及时采取排险措施，并向属地镇人民政府、街道办事处或者有关行政管理部门报告", "按照本条例的规定和保护规划的要求进行维护、修缮、使用", "防渗防潮防蛀", "确保消防、防灾等设施、设备的正常使用", "保持整洁美观", "法律、法规规定的其他要求"]⟩
theorem rule_f9130055c8cc_23 (e : Evidence) (k : Nat) (s : String) (h : check_f9130055c8cc_23.items[k]? = some s) :
    (review check_f9130055c8cc_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f9130055c8cc_23 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f9130055c8cc_23 e k s h, applicable check_f9130055c8cc_23 e k s h⟩
example : probes check_f9130055c8cc_23 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第十八条（节选）　任何单位和个人不得擅自实施下列行为：（一）移动、刻画、涂改、玷污、遮挡或者损坏地名标志；（二）在地名标志上张贴或者悬挂物品；（三）设置应当由人民政府及其部门设置的地名标志。
逐项禁令核对
-/
def check_0bddd17f4d7f_18 : Rule := ⟨.prohibition, "任何单位和个人不得擅自实施下列行为：", ["移动、刻画、涂改、玷污、遮挡或者损坏地名标志", "在地名标志上张贴或者悬挂物品", "设置应当由人民政府及其部门设置的地名标志"]⟩
theorem rule_0bddd17f4d7f_18 (e : Evidence) (k : Nat) (s : String) (h : check_0bddd17f4d7f_18.items[k]? = some s) :
    (review check_0bddd17f4d7f_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0bddd17f4d7f_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_0bddd17f4d7f_18 e k s h, applicable check_0bddd17f4d7f_18 e k s h⟩
example : probes check_0bddd17f4d7f_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十条（节选）　对列入地名保护名录的地名，应当采取下列措施加以保护利用：（一）严格限制更名；（二）运用挂牌、立碑等形式宣传相关历史文化；（三）周边地理实体命名、更名时，合理派生使用；（四）已经销名或者消失不用的，在地理实体原址重建或者迁移时视情形恢复使用；（五）其他保护利用措施。
逐项履行核对
-/
def check_0bddd17f4d7f_20 : Rule := ⟨.duty, "对列入地名保护名录的地名，应当采取下列措施加以保护利用：", ["严格限制更名", "运用挂牌、立碑等形式宣传相关历史文化", "周边地理实体命名、更名时，合理派生使用", "已经销名或者消失不用的，在地理实体原址重建或者迁移时视情形恢复使用", "其他保护利用措施"]⟩
theorem rule_0bddd17f4d7f_20 (e : Evidence) (k : Nat) (s : String) (h : check_0bddd17f4d7f_20.items[k]? = some s) :
    (review check_0bddd17f4d7f_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0bddd17f4d7f_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0bddd17f4d7f_20 e k s h, applicable check_0bddd17f4d7f_20 e k s h⟩
example : probes check_0bddd17f4d7f_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第十四条（节选）　房地产中介服务机构向服务对象提供房地产中介服务时，应当书面说明下列事项：（一）房地产中介服务机构的备案、年度检查的资质情况；（二）中介服务涉及的房地产的权属、面积、使用年限、用途、抵押、租赁、使用限制等基本情况。
逐项履行核对
-/
def check_b8ecd6139c28_14 : Rule := ⟨.duty, "房地产中介服务机构向服务对象提供房地产中介服务时，应当书面说明下列事项：", ["房地产中介服务机构的备案、年度检查的资质情况", "中介服务涉及的房地产的权属、面积、使用年限、用途、抵押、租赁、使用限制等基本情况"]⟩
theorem rule_b8ecd6139c28_14 (e : Evidence) (k : Nat) (s : String) (h : check_b8ecd6139c28_14.items[k]? = some s) :
    (review check_b8ecd6139c28_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b8ecd6139c28_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b8ecd6139c28_14 e k s h, applicable check_b8ecd6139c28_14 e k s h⟩
example : probes check_b8ecd6139c28_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第四十九条（节选）　水务行政主管部门实施监督检查时，有权采取下列措施：（一）进入现场开展检查、监测；（二）要求出示污水排入排水管网许可证等有效证件；（三）查阅、复制有关文件和材料；（四）要求被监督检查的单位和个人就有关问题作出说明。
逐项权利核对
-/
def check_a15888d3b283_49 : Rule := ⟨.right, "水务行政主管部门实施监督检查时，有权采取下列措施：", ["进入现场开展检查、监测", "要求出示污水排入排水管网许可证等有效证件", "查阅、复制有关文件和材料", "要求被监督检查的单位和个人就有关问题作出说明"]⟩
theorem rule_a15888d3b283_49 (e : Evidence) (k : Nat) (s : String) (h : check_a15888d3b283_49.items[k]? = some s) :
    (review check_a15888d3b283_49 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a15888d3b283_49 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a15888d3b283_49 e k s h, applicable check_a15888d3b283_49 e k s h⟩
example : probes check_a15888d3b283_49 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第八条（节选）　市未成年人保护委员会应当建立未成年人保护综合服务平台，设置并公开全市统一的专用电话和网址，提供下列服务：（一）接受对侵害未成年人合法权益行为的投诉、举报；（二）接受对相关管理部门不履行保护未成年人职责的投诉、举报；（三）收集、反馈有关未成年人保护方面的意见、建议；（四）接受未成年人及其父母或者其他监护人有关未成年人保护的求助；（五）接受未成年人及其父母或者其他监护人、教育工作者等有关未成年人保护的咨询；（六）其他有关未成年人保护的工作。
逐项履行核对
-/
def check_d166b0c88325_8 : Rule := ⟨.duty, "市未成年人保护委员会应当建立未成年人保护综合服务平台，设置并公开全市统一的专用电话和网址，提供下列服务：", ["接受对侵害未成年人合法权益行为的投诉、举报", "接受对相关管理部门不履行保护未成年人职责的投诉、举报", "收集、反馈有关未成年人保护方面的意见、建议", "接受未成年人及其父母或者其他监护人有关未成年人保护的求助", "接受未成年人及其父母或者其他监护人、教育工作者等有关未成年人保护的咨询", "其他有关未成年人保护的工作"]⟩
theorem rule_d166b0c88325_8 (e : Evidence) (k : Nat) (s : String) (h : check_d166b0c88325_8.items[k]? = some s) :
    (review check_d166b0c88325_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d166b0c88325_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d166b0c88325_8 e k s h, applicable check_d166b0c88325_8 e k s h⟩
example : probes check_d166b0c88325_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十七条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）向他人转让该科技成果；（三）许可他人使用该科技成果；（四）以该科技成果作为合作条件，与他人共同实施转化；（五）以该科技成果作价投资，折算股份或者出资比例；（六）开展技术开发、技术咨询、技术服务；（七）其他协商确定的方式。
逐项权限核对
-/
def check_ff3556877d73_47 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "开展技术开发、技术咨询、技术服务", "其他协商确定的方式"]⟩
theorem rule_ff3556877d73_47 (e : Evidence) (k : Nat) (s : String) (h : check_ff3556877d73_47.items[k]? = some s) :
    (review check_ff3556877d73_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff3556877d73_47 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_ff3556877d73_47 e k s h, applicable check_ff3556877d73_47 e k s h⟩
example : probes check_ff3556877d73_47 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第十九条（节选）　禁止任何单位和个人从事下列影响通行安全的行为：（一）拼装非机动车和摩托车；（二）在非机动车和摩托车上加装动力装置、车篷、座位等设备或者装置；（三）改变非机动车和摩托车的结构、构造、特征以及发动机、电动机功率等技术数据；（四）其他影响通行安全的加装、改装行为。
逐项禁令核对
-/
def check_670724c0a563_19 : Rule := ⟨.prohibition, "禁止任何单位和个人从事下列影响通行安全的行为：", ["拼装非机动车和摩托车", "在非机动车和摩托车上加装动力装置、车篷、座位等设备或者装置", "改变非机动车和摩托车的结构、构造、特征以及发动机、电动机功率等技术数据", "其他影响通行安全的加装、改装行为"]⟩
theorem rule_670724c0a563_19 (e : Evidence) (k : Nat) (s : String) (h : check_670724c0a563_19.items[k]? = some s) :
    (review check_670724c0a563_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_670724c0a563_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_670724c0a563_19 e k s h, applicable check_670724c0a563_19 e k s h⟩
example : probes check_670724c0a563_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
