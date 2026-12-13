import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第二十七条（节选）　因下列情形之一，造成学生人身伤害事故的，学生、学生父母或者其他监护人应当依法承担相应的损害赔偿责任：（一）学生实施按照其年龄和认知能力应当知道具有危险或者可能危及他人人身安全行为的；（二）学生行为具有危险性，学校、教职工已经告诫、制止，但学生不听劝阻、拒不改正的；
按引导语核对前两项的归属
-/
def check_44043b58d5e1_27 : Rule :=
  ⟨"因下列情形之一，造成学生人身伤害事故的，学生、学生父母或者其他监护人应当依法承担相应的损害赔偿责任", .member, "学生实施按照其年龄和认知能力应当知道具有危险或者可能危及他人人身安全行为的", "学生行为具有危险性，学校、教职工已经告诫、制止，但学生不听劝阻、拒不改正的"⟩
theorem rule_44043b58d5e1_27 (e : Evidence) (i : Position) :
    review check_44043b58d5e1_27 e i = .listed ↔
    e.applies check_44043b58d5e1_27 i (words check_44043b58d5e1_27 i) = .yes ∧
    e.fact check_44043b58d5e1_27 i (words check_44043b58d5e1_27 i) = .yes :=
  positive_iff check_44043b58d5e1_27 e i
example : tests check_44043b58d5e1_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三十七条（节选）　公共收益可以用于下列物业管理支出：（一）补充建筑物及其附属设施的维修资金；（二）共用部位、共用设施设备的维修养护费用，但物业服务合同另有约定的除外；
按引导语核对前两项的归属
-/
def check_acefd529c497_37 : Rule :=
  ⟨"公共收益可以用于下列物业管理支出", .member, "补充建筑物及其附属设施的维修资金", "共用部位、共用设施设备的维修养护费用，但物业服务合同另有约定的除外"⟩
theorem rule_acefd529c497_37 (e : Evidence) (i : Position) :
    review check_acefd529c497_37 e i = .listed ↔
    e.applies check_acefd529c497_37 i (words check_acefd529c497_37 i) = .yes ∧
    e.fact check_acefd529c497_37 i (words check_acefd529c497_37 i) = .yes :=
  positive_iff check_acefd529c497_37 e i
example : tests check_acefd529c497_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第九条（节选）　市、县（市）区人民政府应当按照全域性、系统性、均衡性、功能化、景观化和特色化的要求，统筹布局全域公园体系：（一）以河湖、山体、森林等特色资源为载体的生态公园；（二）以特色村、镇为中心的乡村公园；
按引导语核对前两项的归属
-/
def check_d615cb1ded8d_9 : Rule :=
  ⟨"市、县（市）区人民政府应当按照全域性、系统性、均衡性、功能化、景观化和特色化的要求，统筹布局全域公园体系", .member, "以河湖、山体、森林等特色资源为载体的生态公园", "以特色村、镇为中心的乡村公园"⟩
theorem rule_d615cb1ded8d_9 (e : Evidence) (i : Position) :
    review check_d615cb1ded8d_9 e i = .listed ↔
    e.applies check_d615cb1ded8d_9 i (words check_d615cb1ded8d_9 i) = .yes ∧
    e.fact check_d615cb1ded8d_9 i (words check_d615cb1ded8d_9 i) = .yes :=
  positive_iff check_d615cb1ded8d_9 e i
example : tests check_d615cb1ded8d_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第二十五条（节选）　公园管理机构应当做好下列工作：（一）设立明确、规范的标识标牌；（二）向公众开放餐饮、展示、娱乐等服务性设备设施；
按引导语核对前两项义务
-/
def check_d615cb1ded8d_25 : Rule :=
  ⟨"公园管理机构应当做好下列工作", .must, "设立明确、规范的标识标牌", "向公众开放餐饮、展示、娱乐等服务性设备设施"⟩
theorem rule_d615cb1ded8d_25 (e : Evidence) (i : Position) :
    review check_d615cb1ded8d_25 e i = .fulfilled ↔
    e.applies check_d615cb1ded8d_25 i (words check_d615cb1ded8d_25 i) = .yes ∧
    e.fact check_d615cb1ded8d_25 i (words check_d615cb1ded8d_25 i) = .yes :=
  positive_iff check_d615cb1ded8d_25 e i
example : tests check_d615cb1ded8d_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第二十四条（节选）　在噪声敏感建筑物集中区域不得使用高音广播喇叭、广播宣传车或者沿街使用音响设备进行宣传活动，但有下列情形之一的除外：（一）经市、县（市）区人民政府组织或者批准的庆祝、宣传活动以及大型文体活动；（二）各类学校、幼儿园举办运动会、升旗仪式、播放广播体操、眼保健操等活动；
按引导语核对前两项的归属
-/
def check_c18dfeedc321_24 : Rule :=
  ⟨"在噪声敏感建筑物集中区域不得使用高音广播喇叭、广播宣传车或者沿街使用音响设备进行宣传活动，但有下列情形之一的除外", .member, "经市、县（市）区人民政府组织或者批准的庆祝、宣传活动以及大型文体活动", "各类学校、幼儿园举办运动会、升旗仪式、播放广播体操、眼保健操等活动"⟩
theorem rule_c18dfeedc321_24 (e : Evidence) (i : Position) :
    review check_c18dfeedc321_24 e i = .listed ↔
    e.applies check_c18dfeedc321_24 i (words check_c18dfeedc321_24 i) = .yes ∧
    e.fact check_c18dfeedc321_24 i (words check_c18dfeedc321_24 i) = .yes :=
  positive_iff check_c18dfeedc321_24 e i
example : tests check_c18dfeedc321_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十二条（节选）　任何单位和个人不得实施下列影响地下管线安全运行的行为：（一）擅自压占地下管线进行建设；（二）损坏、占用、挪移地下管线及其附属设施；
按引导语核对前两项禁止事项
-/
def check_7e4dea7042cf_32 : Rule :=
  ⟨"任何单位和个人不得实施下列影响地下管线安全运行的行为", .ban, "擅自压占地下管线进行建设", "损坏、占用、挪移地下管线及其附属设施"⟩
theorem rule_7e4dea7042cf_32 (e : Evidence) (i : Position) :
    review check_7e4dea7042cf_32 e i = .prohibited ↔
    e.applies check_7e4dea7042cf_32 i (words check_7e4dea7042cf_32 i) = .yes ∧
    e.fact check_7e4dea7042cf_32 i (words check_7e4dea7042cf_32 i) = .yes :=
  positive_iff check_7e4dea7042cf_32 e i
example : tests check_7e4dea7042cf_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十五条（节选）　网格化服务管理事项包括下列主要内容：（一）宣传党的路线方针政策以及法律、法规，弘扬社会主义核心价值观；（二）依法采集、更新网格内基础信息；
按引导语核对前两项的归属
-/
def check_82f0cc302c97_15 : Rule :=
  ⟨"网格化服务管理事项包括下列主要内容", .member, "宣传党的路线方针政策以及法律、法规，弘扬社会主义核心价值观", "依法采集、更新网格内基础信息"⟩
theorem rule_82f0cc302c97_15 (e : Evidence) (i : Position) :
    review check_82f0cc302c97_15 e i = .listed ↔
    e.applies check_82f0cc302c97_15 i (words check_82f0cc302c97_15 i) = .yes ∧
    e.fact check_82f0cc302c97_15 i (words check_82f0cc302c97_15 i) = .yes :=
  positive_iff check_82f0cc302c97_15 e i
example : tests check_82f0cc302c97_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第二十四条（节选）　不得进行下列产生噪声的活动：（一）向周围环境排放超出规定标准的工业噪声或者建筑施工噪声；（二）在禁鸣的区域、路段和时间内鸣响机动车喇叭；
按引导语核对前两项禁止事项
-/
def check_c30e87c6a164_24 : Rule :=
  ⟨"不得进行下列产生噪声的活动", .ban, "向周围环境排放超出规定标准的工业噪声或者建筑施工噪声", "在禁鸣的区域、路段和时间内鸣响机动车喇叭"⟩
theorem rule_c30e87c6a164_24 (e : Evidence) (i : Position) :
    review check_c30e87c6a164_24 e i = .prohibited ↔
    e.applies check_c30e87c6a164_24 i (words check_c30e87c6a164_24 i) = .yes ∧
    e.fact check_c30e87c6a164_24 i (words check_c30e87c6a164_24 i) = .yes :=
  positive_iff check_c30e87c6a164_24 e i
example : tests check_c30e87c6a164_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第三十一条（节选）　城市内的树木花草所有权受国家保护，其权属规定如下：（一）政府投资种植的树木花草，归国家所有；（二）各单位在其用地范围内种植的树木花草，归本单位所有；
按引导语核对前两项的归属
-/
def check_b01603cd0151_31 : Rule :=
  ⟨"城市内的树木花草所有权受国家保护，其权属规定如下", .member, "政府投资种植的树木花草，归国家所有", "各单位在其用地范围内种植的树木花草，归本单位所有"⟩
theorem rule_b01603cd0151_31 (e : Evidence) (i : Position) :
    review check_b01603cd0151_31 e i = .listed ↔
    e.applies check_b01603cd0151_31 i (words check_b01603cd0151_31 i) = .yes ∧
    e.fact check_b01603cd0151_31 i (words check_b01603cd0151_31 i) = .yes :=
  positive_iff check_b01603cd0151_31 e i
example : tests check_b01603cd0151_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第六条（节选）　城市轨道交通建设运营单位负责城市轨道交通建设、运营以及相关综合开发，承担建设和运营安全主体责任，并应当做好下列工作：（一）按照建设规划、国家规定的基本建设程序和运营管理规定开展城市轨道交通工程建设、验收、不载客试运行、初期运营、正式运营；（二）建立城市轨道交通智能管理系统、运营信息统计分析制度、运营安全重大故障和事故报送制度、风险分级管控和隐患排查治理双重预防制度、投诉受理制度；
按引导语核对前两项义务
-/
def check_e1d4b77b5a38_6 : Rule :=
  ⟨"城市轨道交通建设运营单位负责城市轨道交通建设、运营以及相关综合开发，承担建设和运营安全主体责任，并应当做好下列工作", .must, "按照建设规划、国家规定的基本建设程序和运营管理规定开展城市轨道交通工程建设、验收、不载客试运行、初期运营、正式运营", "建立城市轨道交通智能管理系统、运营信息统计分析制度、运营安全重大故障和事故报送制度、风险分级管控和隐患排查治理双重预防制度、投诉受理制度"⟩
theorem rule_e1d4b77b5a38_6 (e : Evidence) (i : Position) :
    review check_e1d4b77b5a38_6 e i = .fulfilled ↔
    e.applies check_e1d4b77b5a38_6 i (words check_e1d4b77b5a38_6 i) = .yes ∧
    e.fact check_e1d4b77b5a38_6 i (words check_e1d4b77b5a38_6 i) = .yes :=
  positive_iff check_e1d4b77b5a38_6 e i
example : tests check_e1d4b77b5a38_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十条（节选）　市、县（市）区卫生健康部门应当建立基层医疗卫生服务网络，为居住在家的老年人提供下列服务：（一）建立健康档案和电子病历，提供疾病预防、伤害预防、心理咨询、自救以及自我保健等健康指导；（二）开展家庭医生签约服务，为老年人开展常见病、慢性病医疗、护理、康复指导；
按引导语核对前两项义务
-/
def check_de787ca0874e_10 : Rule :=
  ⟨"市、县（市）区卫生健康部门应当建立基层医疗卫生服务网络，为居住在家的老年人提供下列服务", .must, "建立健康档案和电子病历，提供疾病预防、伤害预防、心理咨询、自救以及自我保健等健康指导", "开展家庭医生签约服务，为老年人开展常见病、慢性病医疗、护理、康复指导"⟩
theorem rule_de787ca0874e_10 (e : Evidence) (i : Position) :
    review check_de787ca0874e_10 e i = .fulfilled ↔
    e.applies check_de787ca0874e_10 i (words check_de787ca0874e_10 i) = .yes ∧
    e.fact check_de787ca0874e_10 i (words check_de787ca0874e_10 i) = .yes :=
  positive_iff check_de787ca0874e_10 e i
example : tests check_de787ca0874e_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十条（节选）　责任区的责任要求是：（一）市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱停放等情形；（二）环境卫生整洁，无裸露垃圾、粪便、污水，无污迹，无渣土，通道无积雪；
按引导语核对前两项的归属
-/
def check_de04d8fbddfd_10 : Rule :=
  ⟨"责任区的责任要求是", .member, "市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱停放等情形", "环境卫生整洁，无裸露垃圾、粪便、污水，无污迹，无渣土，通道无积雪"⟩
theorem rule_de04d8fbddfd_10 (e : Evidence) (i : Position) :
    review check_de04d8fbddfd_10 e i = .listed ↔
    e.applies check_de04d8fbddfd_10 i (words check_de04d8fbddfd_10 i) = .yes ∧
    e.fact check_de04d8fbddfd_10 i (words check_de04d8fbddfd_10 i) = .yes :=
  positive_iff check_de04d8fbddfd_10 e i
example : tests check_de04d8fbddfd_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四十五条（节选）　有下列行为之一的，由市市政管理部门责令改正或限期恢复设施原状，视其情节轻重，处以罚款；造成市政设施损坏的，应当依法承担赔偿责任：（一）接用市政公共照明电源的；（二）擅自在城市道路、桥涵、排水设施范围内修建建（构）筑物的；
按引导语核对前两项的归属
-/
def check_bf2c6b460b4e_45 : Rule :=
  ⟨"有下列行为之一的，由市市政管理部门责令改正或限期恢复设施原状，视其情节轻重，处以罚款；造成市政设施损坏的，应当依法承担赔偿责任", .member, "接用市政公共照明电源的", "擅自在城市道路、桥涵、排水设施范围内修建建（构）筑物的"⟩
theorem rule_bf2c6b460b4e_45 (e : Evidence) (i : Position) :
    review check_bf2c6b460b4e_45 e i = .listed ↔
    e.applies check_bf2c6b460b4e_45 i (words check_bf2c6b460b4e_45 i) = .yes ∧
    e.fact check_bf2c6b460b4e_45 i (words check_bf2c6b460b4e_45 i) = .yes :=
  positive_iff check_bf2c6b460b4e_45 e i
example : tests check_bf2c6b460b4e_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四十六条（节选）　有下列行为之一的，由市市政管理部门责令改正，视其情节轻重，处以罚款；造成市政设施损坏的，应当依法承担赔偿责任：（一）未经批准或未按规定在城市道路、桥梁上通行履带车、铁轮车、超过道路负荷量的机动车辆的；（二）擅自在城市道路和桥涵范围内设立商品交易市场、停车场的；
按引导语核对前两项的归属
-/
def check_bf2c6b460b4e_46 : Rule :=
  ⟨"有下列行为之一的，由市市政管理部门责令改正，视其情节轻重，处以罚款；造成市政设施损坏的，应当依法承担赔偿责任", .member, "未经批准或未按规定在城市道路、桥梁上通行履带车、铁轮车、超过道路负荷量的机动车辆的", "擅自在城市道路和桥涵范围内设立商品交易市场、停车场的"⟩
theorem rule_bf2c6b460b4e_46 (e : Evidence) (i : Position) :
    review check_bf2c6b460b4e_46 e i = .listed ↔
    e.applies check_bf2c6b460b4e_46 i (words check_bf2c6b460b4e_46 i) = .yes ∧
    e.fact check_bf2c6b460b4e_46 i (words check_bf2c6b460b4e_46 i) = .yes :=
  positive_iff check_bf2c6b460b4e_46 e i
example : tests check_bf2c6b460b4e_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十七条（节选）　志愿服务的范围包括：（一）扶贫济困、扶弱助残、帮老助幼；（二）支教助学、医疗保健、科技推广、文体服务、环境保护；
按引导语核对前两项的归属
-/
def check_badc40058ed6_17 : Rule :=
  ⟨"志愿服务的范围包括", .member, "扶贫济困、扶弱助残、帮老助幼", "支教助学、医疗保健、科技推广、文体服务、环境保护"⟩
theorem rule_badc40058ed6_17 (e : Evidence) (i : Position) :
    review check_badc40058ed6_17 e i = .listed ↔
    e.applies check_badc40058ed6_17 i (words check_badc40058ed6_17 i) = .yes ∧
    e.fact check_badc40058ed6_17 i (words check_badc40058ed6_17 i) = .yes :=
  positive_iff check_badc40058ed6_17 e i
example : tests check_badc40058ed6_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十一条（节选）　公民不得有下列损害公共环境的行为：（一）在设有禁烟标识的场所吸烟；（二）高空抛物，随地吐痰、便溺，乱扔口香糖、果皮、纸屑、塑料袋等废弃物；
按引导语核对前两项禁止事项
-/
def check_78a127bf9176_11 : Rule :=
  ⟨"公民不得有下列损害公共环境的行为", .ban, "在设有禁烟标识的场所吸烟", "高空抛物，随地吐痰、便溺，乱扔口香糖、果皮、纸屑、塑料袋等废弃物"⟩
theorem rule_78a127bf9176_11 (e : Evidence) (i : Position) :
    review check_78a127bf9176_11 e i = .prohibited ↔
    e.applies check_78a127bf9176_11 i (words check_78a127bf9176_11 i) = .yes ∧
    e.fact check_78a127bf9176_11 i (words check_78a127bf9176_11 i) = .yes :=
  positive_iff check_78a127bf9176_11 e i
example : tests check_78a127bf9176_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十四条（节选）　公民应当遵守下列公共交通行为规范：（一）车辆停放规范、有序；（二）规范使用灯光、鸣笛，行经人行横道时减速行驶，通过积水路段时减速慢行；
按引导语核对前两项义务
-/
def check_78a127bf9176_14 : Rule :=
  ⟨"公民应当遵守下列公共交通行为规范", .must, "车辆停放规范、有序", "规范使用灯光、鸣笛，行经人行横道时减速行驶，通过积水路段时减速慢行"⟩
theorem rule_78a127bf9176_14 (e : Evidence) (i : Position) :
    review check_78a127bf9176_14 e i = .fulfilled ↔
    e.applies check_78a127bf9176_14 i (words check_78a127bf9176_14 i) = .yes ∧
    e.fact check_78a127bf9176_14 i (words check_78a127bf9176_14 i) = .yes :=
  positive_iff check_78a127bf9176_14 e i
example : tests check_78a127bf9176_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十七条（节选）　禁止在湿地保护区范围内从事下列活动：（一）开垦、占用湿地或者改变湿地用途；（二）非法取水、取土、采砂、采石、采矿；
按引导语核对前两项的归属
-/
def check_9dc5c5065217_47 : Rule :=
  ⟨"禁止在湿地保护区范围内从事下列活动", .member, "开垦、占用湿地或者改变湿地用途", "非法取水、取土、采砂、采石、采矿"⟩
theorem rule_9dc5c5065217_47 (e : Evidence) (i : Position) :
    review check_9dc5c5065217_47 e i = .listed ↔
    e.applies check_9dc5c5065217_47 i (words check_9dc5c5065217_47 i) = .yes ∧
    e.fact check_9dc5c5065217_47 i (words check_9dc5c5065217_47 i) = .yes :=
  positive_iff check_9dc5c5065217_47 e i
example : tests check_9dc5c5065217_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第二十一条（节选）　下列情形不需要申请领取取水许可证：（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；（二）农村家庭生活和零星散养、圈养畜禽饮用等少量取水的；
按引导语核对前两项的归属
-/
def check_c6737056e579_21 : Rule :=
  ⟨"下列情形不需要申请领取取水许可证", .member, "农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的", "农村家庭生活和零星散养、圈养畜禽饮用等少量取水的"⟩
theorem rule_c6737056e579_21 (e : Evidence) (i : Position) :
    review check_c6737056e579_21 e i = .listed ↔
    e.applies check_c6737056e579_21 i (words check_c6737056e579_21 i) = .yes ∧
    e.fact check_c6737056e579_21 i (words check_c6737056e579_21 i) = .yes :=
  positive_iff check_c6737056e579_21 e i
example : tests check_c6737056e579_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十三条（节选）　在河道管理范围内修建下列工程，建设单位应当将工程建设方案报送水行政主管部门审查；未经审查同意的，不得开工建设：（一）开发水利、防治水害、整治河道的各类工程；（二）跨河、跨堤、穿河、穿堤、临河的桥梁、码头、栈桥、道路、渡口、管道、缆线、取水口、排水口等建筑物及设施。
按引导语核对前两项的归属
-/
def check_537a7c9d3a5a_13 : Rule :=
  ⟨"在河道管理范围内修建下列工程，建设单位应当将工程建设方案报送水行政主管部门审查；未经审查同意的，不得开工建设", .member, "开发水利、防治水害、整治河道的各类工程", "跨河、跨堤、穿河、穿堤、临河的桥梁、码头、栈桥、道路、渡口、管道、缆线、取水口、排水口等建筑物及设施"⟩
theorem rule_537a7c9d3a5a_13 (e : Evidence) (i : Position) :
    review check_537a7c9d3a5a_13 e i = .listed ↔
    e.applies check_537a7c9d3a5a_13 i (words check_537a7c9d3a5a_13 i) = .yes ∧
    e.fact check_537a7c9d3a5a_13 i (words check_537a7c9d3a5a_13 i) = .yes :=
  positive_iff check_537a7c9d3a5a_13 e i
example : tests check_537a7c9d3a5a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十九条（节选）　在河道管理范围内，未经依法批准不得开展下列活动：（一）采砂、取土、淘金；（二）弃置砂石或者淤泥；
按引导语核对前两项的归属
-/
def check_537a7c9d3a5a_19 : Rule :=
  ⟨"在河道管理范围内，未经依法批准不得开展下列活动", .member, "采砂、取土、淘金", "弃置砂石或者淤泥"⟩
theorem rule_537a7c9d3a5a_19 (e : Evidence) (i : Position) :
    review check_537a7c9d3a5a_19 e i = .listed ↔
    e.applies check_537a7c9d3a5a_19 i (words check_537a7c9d3a5a_19 i) = .yes ∧
    e.fact check_537a7c9d3a5a_19 i (words check_537a7c9d3a5a_19 i) = .yes :=
  positive_iff check_537a7c9d3a5a_19 e i
example : tests check_537a7c9d3a5a_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十条（节选）　市、县（市）区人民政府有关部门应当按照谁主管、谁负责的要求，做好下列工作：（一）依法督促本行业、本系统相关单位落实消防安全责任制、建立消防安全管理制度、确定专职或者兼职消防安全管理人员、保障消防工作经费；（二）根据本行业、本系统业务工作特点，在行业安全生产政策、规划计划和应急预案中纳入消防安全内容；
按引导语核对前两项的归属
-/
def check_d236f17a97c9_10 : Rule :=
  ⟨"市、县（市）区人民政府有关部门应当按照谁主管、谁负责的要求，做好下列工作", .member, "依法督促本行业、本系统相关单位落实消防安全责任制、建立消防安全管理制度、确定专职或者兼职消防安全管理人员、保障消防工作经费", "根据本行业、本系统业务工作特点，在行业安全生产政策、规划计划和应急预案中纳入消防安全内容"⟩
theorem rule_d236f17a97c9_10 (e : Evidence) (i : Position) :
    review check_d236f17a97c9_10 e i = .listed ↔
    e.applies check_d236f17a97c9_10 i (words check_d236f17a97c9_10 i) = .yes ∧
    e.fact check_d236f17a97c9_10 i (words check_d236f17a97c9_10 i) = .yes :=
  positive_iff check_d236f17a97c9_10 e i
example : tests check_d236f17a97c9_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十五条（节选）　公安派出所应当依法做好下列工作：（一）开展消防安全宣传教育，督促和指导居民委员会、村民委员会、物业服务企业等有关单位落实消防安全措施；（二）在消防救援机构指导下，对其日常监督检查范围的单位每年至少进行一次日常消防监督检查，及时受理、依法办理群众举报投诉的消防安全违法行为；
按引导语核对前两项义务
-/
def check_d236f17a97c9_15 : Rule :=
  ⟨"公安派出所应当依法做好下列工作", .must, "开展消防安全宣传教育，督促和指导居民委员会、村民委员会、物业服务企业等有关单位落实消防安全措施", "在消防救援机构指导下，对其日常监督检查范围的单位每年至少进行一次日常消防监督检查，及时受理、依法办理群众举报投诉的消防安全违法行为"⟩
theorem rule_d236f17a97c9_15 (e : Evidence) (i : Position) :
    review check_d236f17a97c9_15 e i = .fulfilled ↔
    e.applies check_d236f17a97c9_15 i (words check_d236f17a97c9_15 i) = .yes ∧
    e.fact check_d236f17a97c9_15 i (words check_d236f17a97c9_15 i) = .yes :=
  positive_iff check_d236f17a97c9_15 e i
example : tests check_d236f17a97c9_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第三十条（节选）　统计行政主管部门、统计人员有下列行为之一的，对负有直接责任的主管人员和直接责任人员，由有关部门或者其所在单位给予批评教育；情节严重的，给予行政处分；构成犯罪的，依法追究刑事责任：（一）瞒案不报，压案不查，包庇、纵容统计违法行为的；（二）超越法定权限或者不遵守法定程序，造成危害结果的；
按引导语核对前两项的归属
-/
def check_5a98621ecafb_30 : Rule :=
  ⟨"统计行政主管部门、统计人员有下列行为之一的，对负有直接责任的主管人员和直接责任人员，由有关部门或者其所在单位给予批评教育；情节严重的，给予行政处分；构成犯罪的，依法追究刑事责任", .member, "瞒案不报，压案不查，包庇、纵容统计违法行为的", "超越法定权限或者不遵守法定程序，造成危害结果的"⟩
theorem rule_5a98621ecafb_30 (e : Evidence) (i : Position) :
    review check_5a98621ecafb_30 e i = .listed ↔
    e.applies check_5a98621ecafb_30 i (words check_5a98621ecafb_30 i) = .yes ∧
    e.fact check_5a98621ecafb_30 i (words check_5a98621ecafb_30 i) = .yes :=
  positive_iff check_5a98621ecafb_30 e i
example : tests check_5a98621ecafb_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十四条（节选）　发生交通事故后，车辆驾驶人有下列行为之一的，应当承担全部责任，法律、法规另有规定的除外：（一）报案后无正当理由离开现场的；（二）送伤者到医院后逃匿的；
按引导语核对前两项的归属
-/
def check_c8b59d605363_44 : Rule :=
  ⟨"发生交通事故后，车辆驾驶人有下列行为之一的，应当承担全部责任，法律、法规另有规定的除外", .member, "报案后无正当理由离开现场的", "送伤者到医院后逃匿的"⟩
theorem rule_c8b59d605363_44 (e : Evidence) (i : Position) :
    review check_c8b59d605363_44 e i = .listed ↔
    e.applies check_c8b59d605363_44 i (words check_c8b59d605363_44 i) = .yes ∧
    e.fact check_c8b59d605363_44 i (words check_c8b59d605363_44 i) = .yes :=
  positive_iff check_c8b59d605363_44 e i
example : tests check_c8b59d605363_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第五十二条（节选）　违反本条例第十二条规定，上道路行驶的机动车和非标准车悬挂的号牌、临时通行标志或者安装、使用的装置，有下列情形之一的，对驾驶人处以二百元罚款；公安机关交通管理部门应当强制拆除、收缴非法装置，并可以扣留车辆至违法状态消除：（一）未悬挂在规定的位置或者故意遮挡、污损的；（二）未保持端正、清晰、完整或者有涂描、倒置、折叠、重叠以及有其他妨碍号牌识别行为的；
按引导语核对前两项的归属
-/
def check_c8b59d605363_52 : Rule :=
  ⟨"违反本条例第十二条规定，上道路行驶的机动车和非标准车悬挂的号牌、临时通行标志或者安装、使用的装置，有下列情形之一的，对驾驶人处以二百元罚款；公安机关交通管理部门应当强制拆除、收缴非法装置，并可以扣留车辆至违法状态消除", .member, "未悬挂在规定的位置或者故意遮挡、污损的", "未保持端正、清晰、完整或者有涂描、倒置、折叠、重叠以及有其他妨碍号牌识别行为的"⟩
theorem rule_c8b59d605363_52 (e : Evidence) (i : Position) :
    review check_c8b59d605363_52 e i = .listed ↔
    e.applies check_c8b59d605363_52 i (words check_c8b59d605363_52 i) = .yes ∧
    e.fact check_c8b59d605363_52 i (words check_c8b59d605363_52 i) = .yes :=
  positive_iff check_c8b59d605363_52 e i
example : tests check_c8b59d605363_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
