import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第七条（节选）　本市东北抗联革命文物包括：（一）重要机构、重要会议旧址；（二）重要人物故居、旧居、活动地及其遗物；
按引导语核对前两项的归属
-/
def check_99afa30fb275_7 : Rule :=
  ⟨"本市东北抗联革命文物包括", .member, "重要机构、重要会议旧址", "重要人物故居、旧居、活动地及其遗物"⟩
theorem rule_99afa30fb275_7 (e : Evidence) (i : Position) :
    review check_99afa30fb275_7 e i = .listed ↔
    e.applies check_99afa30fb275_7 i (words check_99afa30fb275_7 i) = .yes ∧
    e.fact check_99afa30fb275_7 i (words check_99afa30fb275_7 i) = .yes :=
  positive_iff check_99afa30fb275_7 e i
example : tests check_99afa30fb275_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第二十七条（节选）　对违反本条例规定，有下列行为之一的，由各级体育行政部门责令其限期改正；违反城乡规划、城乡建设、国土资源、住房保障、公安、消防、教育、卫生等法律法规的，由有关主管部门按照各自职责依法进行处罚：（一）应建而未建公共体育设施，已建但未按规定标准或者时限要求建设公共体育设施的；（二）擅自改变公共体育设施性质和用途的；
按引导语核对前两项的归属
-/
def check_9caed8fef630_27 : Rule :=
  ⟨"对违反本条例规定，有下列行为之一的，由各级体育行政部门责令其限期改正；违反城乡规划、城乡建设、国土资源、住房保障、公安、消防、教育、卫生等法律法规的，由有关主管部门按照各自职责依法进行处罚", .member, "应建而未建公共体育设施，已建但未按规定标准或者时限要求建设公共体育设施的", "擅自改变公共体育设施性质和用途的"⟩
theorem rule_9caed8fef630_27 (e : Evidence) (i : Position) :
    review check_9caed8fef630_27 e i = .listed ↔
    e.applies check_9caed8fef630_27 i (words check_9caed8fef630_27 i) = .yes ∧
    e.fact check_9caed8fef630_27 i (words check_9caed8fef630_27 i) = .yes :=
  positive_iff check_9caed8fef630_27 e i
example : tests check_9caed8fef630_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第二十七条（节选）　公安机关应当建立养犬登记电子档案，登载下列内容：（一）养犬人的姓名或者单位名称、住所以及联系方式；（二）犬只照片；
按引导语核对前两项的归属
-/
def check_fe3a14d16910_27 : Rule :=
  ⟨"公安机关应当建立养犬登记电子档案，登载下列内容", .member, "养犬人的姓名或者单位名称、住所以及联系方式", "犬只照片"⟩
theorem rule_fe3a14d16910_27 (e : Evidence) (i : Position) :
    review check_fe3a14d16910_27 e i = .listed ↔
    e.applies check_fe3a14d16910_27 i (words check_fe3a14d16910_27 i) = .yes ∧
    e.fact check_fe3a14d16910_27 i (words check_fe3a14d16910_27 i) = .yes :=
  positive_iff check_fe3a14d16910_27 e i
example : tests check_fe3a14d16910_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第三十四条（节选）　在城市、镇规划区内进行新建、改建、扩建、重建建筑物、构筑物、道路、管线和其他工程的，建设单位或者个人应当持下列材料向城乡规划主管部门申请办理建设工程规划许可证：（一）申请书；（二）使用土地的有关证明文件（在已建成城市道路上进行结构改造、维修的项目及地下管线建设项目除外）；
按引导语核对前两项的归属
-/
def check_74a9f6ad62ef_34 : Rule :=
  ⟨"在城市、镇规划区内进行新建、改建、扩建、重建建筑物、构筑物、道路、管线和其他工程的，建设单位或者个人应当持下列材料向城乡规划主管部门申请办理建设工程规划许可证", .member, "申请书", "使用土地的有关证明文件（在已建成城市道路上进行结构改造、维修的项目及地下管线建设项目除外）"⟩
theorem rule_74a9f6ad62ef_34 (e : Evidence) (i : Position) :
    review check_74a9f6ad62ef_34 e i = .listed ↔
    e.applies check_74a9f6ad62ef_34 i (words check_74a9f6ad62ef_34 i) = .yes ∧
    e.fact check_74a9f6ad62ef_34 i (words check_74a9f6ad62ef_34 i) = .yes :=
  positive_iff check_74a9f6ad62ef_34 e i
example : tests check_74a9f6ad62ef_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十二条（节选）　城乡规划主管部门有下列情形之一的，责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予处分：（一）未依法制定相关管理制度或者规定，致使城乡规划实施及管理工作无明确依据，管理混乱的；（二）未依法组织编制相关城乡规划，组织编制的相关城乡规划违反上一层级规划或者相关国家标准的强制性内容的；
按引导语核对前两项的归属
-/
def check_74a9f6ad62ef_62 : Rule :=
  ⟨"城乡规划主管部门有下列情形之一的，责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予处分", .member, "未依法制定相关管理制度或者规定，致使城乡规划实施及管理工作无明确依据，管理混乱的", "未依法组织编制相关城乡规划，组织编制的相关城乡规划违反上一层级规划或者相关国家标准的强制性内容的"⟩
theorem rule_74a9f6ad62ef_62 (e : Evidence) (i : Position) :
    review check_74a9f6ad62ef_62 e i = .listed ↔
    e.applies check_74a9f6ad62ef_62 i (words check_74a9f6ad62ef_62 i) = .yes ∧
    e.fact check_74a9f6ad62ef_62 i (words check_74a9f6ad62ef_62 i) = .yes :=
  positive_iff check_74a9f6ad62ef_62 e i
example : tests check_74a9f6ad62ef_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六十三条（节选）　与实施城乡规划相关的行政部门、单位有下列情形之一的，责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予处分：（一）未按照规定提交相关材料，影响城乡规划编制工作的；（二）组织编制涉及城乡规划的行业规划时，未按照规定征求城乡规划主管部门意见，影响城乡规划实施的；
按引导语核对前两项的归属
-/
def check_74a9f6ad62ef_63 : Rule :=
  ⟨"与实施城乡规划相关的行政部门、单位有下列情形之一的，责令改正，通报批评；对直接负责的主管人员和其他直接责任人依法给予处分", .member, "未按照规定提交相关材料，影响城乡规划编制工作的", "组织编制涉及城乡规划的行业规划时，未按照规定征求城乡规划主管部门意见，影响城乡规划实施的"⟩
theorem rule_74a9f6ad62ef_63 (e : Evidence) (i : Position) :
    review check_74a9f6ad62ef_63 e i = .listed ↔
    e.applies check_74a9f6ad62ef_63 i (words check_74a9f6ad62ef_63 i) = .yes ∧
    e.fact check_74a9f6ad62ef_63 i (words check_74a9f6ad62ef_63 i) = .yes :=
  positive_iff check_74a9f6ad62ef_63 e i
example : tests check_74a9f6ad62ef_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第三十八条（节选）　从事营运的公共汽车、电车和轮渡船应当符合下列规定：（一）国家、地方和行业技术标准；（二）门窗、座椅、扶手、暖风、空调等设施完好；
按引导语核对前两项义务
-/
def check_b5fb1aad4ce3_38 : Rule :=
  ⟨"从事营运的公共汽车、电车和轮渡船应当符合下列规定", .must, "国家、地方和行业技术标准", "门窗、座椅、扶手、暖风、空调等设施完好"⟩
theorem rule_b5fb1aad4ce3_38 (e : Evidence) (i : Position) :
    review check_b5fb1aad4ce3_38 e i = .fulfilled ↔
    e.applies check_b5fb1aad4ce3_38 i (words check_b5fb1aad4ce3_38 i) = .yes ∧
    e.fact check_b5fb1aad4ce3_38 i (words check_b5fb1aad4ce3_38 i) = .yes :=
  positive_iff check_b5fb1aad4ce3_38 e i
example : tests check_b5fb1aad4ce3_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第二十一条（节选）　任何单位和个人不得有下列损害城市排水设施安全的行为：（一）圈占、覆盖、堵塞检查井、雨水井、排水管道进出口；（二）掩埋、穿凿、损毁、盗窃城市排水设施及排水泵站配套电缆；
按引导语核对前两项禁止事项
-/
def check_36aa82c3d685_21 : Rule :=
  ⟨"任何单位和个人不得有下列损害城市排水设施安全的行为", .ban, "圈占、覆盖、堵塞检查井、雨水井、排水管道进出口", "掩埋、穿凿、损毁、盗窃城市排水设施及排水泵站配套电缆"⟩
theorem rule_36aa82c3d685_21 (e : Evidence) (i : Position) :
    review check_36aa82c3d685_21 e i = .prohibited ↔
    e.applies check_36aa82c3d685_21 i (words check_36aa82c3d685_21 i) = .yes ∧
    e.fact check_36aa82c3d685_21 i (words check_36aa82c3d685_21 i) = .yes :=
  positive_iff check_36aa82c3d685_21 e i
example : tests check_36aa82c3d685_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第五十九条（节选）　本条例所称城市绿地包括：（一）公共绿地，是指向公众开放的公园、小游园、街道广场绿地，以及植物园、动物园、特种公园等。（二）生产绿地，是指为城市园林绿化提供苗木、花草、种子的苗圃、花圃等圃地。
按引导语核对前两项的归属
-/
def check_89070957948b_59 : Rule :=
  ⟨"本条例所称城市绿地包括", .member, "公共绿地，是指向公众开放的公园、小游园、街道广场绿地，以及植物园、动物园、特种公园等", "生产绿地，是指为城市园林绿化提供苗木、花草、种子的苗圃、花圃等圃地"⟩
theorem rule_89070957948b_59 (e : Evidence) (i : Position) :
    review check_89070957948b_59 e i = .listed ↔
    e.applies check_89070957948b_59 i (words check_89070957948b_59 i) = .yes ∧
    e.fact check_89070957948b_59 i (words check_89070957948b_59 i) = .yes :=
  positive_iff check_89070957948b_59 e i
example : tests check_89070957948b_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第二十六条（节选）　城市轨道交通经营单位应当依照法律、法规和城市轨道交通运营服务规范的要求，做好运营服务工作，并遵守下列规定：（一）按照有关规定和标准设置相应设施，确保售票、检票、自动扶梯、母婴设施、公共厕所（含家庭卫生间和无障碍设施）、通风、照明等城市轨道交通服务设施完好，保证无障碍设施完好通畅；（二）按照有关规定设置标志标识，并做好日常管理和维护工作；
按引导语核对前两项的归属
-/
def check_8bb90a4ad258_26 : Rule :=
  ⟨"城市轨道交通经营单位应当依照法律、法规和城市轨道交通运营服务规范的要求，做好运营服务工作，并遵守下列规定", .member, "按照有关规定和标准设置相应设施，确保售票、检票、自动扶梯、母婴设施、公共厕所（含家庭卫生间和无障碍设施）、通风、照明等城市轨道交通服务设施完好，保证无障碍设施完好通畅", "按照有关规定设置标志标识，并做好日常管理和维护工作"⟩
theorem rule_8bb90a4ad258_26 (e : Evidence) (i : Position) :
    review check_8bb90a4ad258_26 e i = .listed ↔
    e.applies check_8bb90a4ad258_26 i (words check_8bb90a4ad258_26 i) = .yes ∧
    e.fact check_8bb90a4ad258_26 i (words check_8bb90a4ad258_26 i) = .yes :=
  positive_iff check_8bb90a4ad258_26 e i
example : tests check_8bb90a4ad258_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十三条（节选）　在城市轨道交通车站或者车厢内，禁止下列影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为：（一）乱扔果皮、纸屑、包装物等废弃物，或者随地吐痰、吐口香糖、便溺；（二）任意涂写、刻画、张贴，或者擅自悬挂物品等；
按引导语核对前两项禁止事项
-/
def check_8bb90a4ad258_33 : Rule :=
  ⟨"在城市轨道交通车站或者车厢内，禁止下列影响城市轨道交通公共秩序、公共场所容貌、公共环境卫生的行为", .ban, "乱扔果皮、纸屑、包装物等废弃物，或者随地吐痰、吐口香糖、便溺", "任意涂写、刻画、张贴，或者擅自悬挂物品等"⟩
theorem rule_8bb90a4ad258_33 (e : Evidence) (i : Position) :
    review check_8bb90a4ad258_33 e i = .prohibited ↔
    e.applies check_8bb90a4ad258_33 i (words check_8bb90a4ad258_33 i) = .yes ∧
    e.fact check_8bb90a4ad258_33 i (words check_8bb90a4ad258_33 i) = .yes :=
  positive_iff check_8bb90a4ad258_33 e i
example : tests check_8bb90a4ad258_33 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第三十八条（节选）　本条例中下列用语的含义：（一）危险房屋，是指结构严重损坏或者承重构件属于危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋。（二）建筑主体，是指建筑实体的结构构造，包括屋盖、楼盖、梁、柱、支撑、承重墙体、连接接点和基础等。
按引导语核对前两项的归属
-/
def check_5c720787244a_38 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "危险房屋，是指结构严重损坏或者承重构件属于危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋", "建筑主体，是指建筑实体的结构构造，包括屋盖、楼盖、梁、柱、支撑、承重墙体、连接接点和基础等"⟩
theorem rule_5c720787244a_38 (e : Evidence) (i : Position) :
    review check_5c720787244a_38 e i = .listed ↔
    e.applies check_5c720787244a_38 i (words check_5c720787244a_38 i) = .yes ∧
    e.fact check_5c720787244a_38 i (words check_5c720787244a_38 i) = .yes :=
  positive_iff check_5c720787244a_38 e i
example : tests check_5c720787244a_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第十一条（节选）　公民应当文明出行，遵守下列行为规范：（一）驾驶机动车应当按照规定使用灯光、喇叭，借道通行或者变更车道应当按照规定让行；（二）驾驶机动车行经人行横道应当减速行驶，遇行人正在通过人行横道时应当停车让行；
按引导语核对前两项义务
-/
def check_0f638236db51_11 : Rule :=
  ⟨"公民应当文明出行，遵守下列行为规范", .must, "驾驶机动车应当按照规定使用灯光、喇叭，借道通行或者变更车道应当按照规定让行", "驾驶机动车行经人行横道应当减速行驶，遇行人正在通过人行横道时应当停车让行"⟩
theorem rule_0f638236db51_11 (e : Evidence) (i : Position) :
    review check_0f638236db51_11 e i = .fulfilled ↔
    e.applies check_0f638236db51_11 i (words check_0f638236db51_11 i) = .yes ∧
    e.fact check_0f638236db51_11 i (words check_0f638236db51_11 i) = .yes :=
  positive_iff check_0f638236db51_11 e i
example : tests check_0f638236db51_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第四十七条（节选）　市公安机关交通管理部门和有关管理部门及其工作人员有下列情形之一的，由监察机关或者有权机关对其主管领导和直接责任人给予行政处分；违反行政问责规定的，由监察机关或者本部门对其主管领导和直接责任人予以行政问责：（一）违法办理停车场规划和建设审批的；（二）违法进行竣工规划核实的；
按引导语核对前两项的归属
-/
def check_5bb1250bb6e6_47 : Rule :=
  ⟨"市公安机关交通管理部门和有关管理部门及其工作人员有下列情形之一的，由监察机关或者有权机关对其主管领导和直接责任人给予行政处分；违反行政问责规定的，由监察机关或者本部门对其主管领导和直接责任人予以行政问责", .member, "违法办理停车场规划和建设审批的", "违法进行竣工规划核实的"⟩
theorem rule_5bb1250bb6e6_47 (e : Evidence) (i : Position) :
    review check_5bb1250bb6e6_47 e i = .listed ↔
    e.applies check_5bb1250bb6e6_47 i (words check_5bb1250bb6e6_47 i) = .yes ∧
    e.fact check_5bb1250bb6e6_47 i (words check_5bb1250bb6e6_47 i) = .yes :=
  positive_iff check_5bb1250bb6e6_47 e i
example : tests check_5bb1250bb6e6_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第十四条（节选）　校车服务提供者或者配备校车的学校应当履行下列校车安全管理责任：（一）建立健全校车安全管理制度，配备安全管理人员；（二）建立校车驾驶人及随车照管人员管理台账，建立校车安全档案和乘车学生信息档案；
按引导语核对前两项的归属
-/
def check_ed2472ebe6fb_14 : Rule :=
  ⟨"校车服务提供者或者配备校车的学校应当履行下列校车安全管理责任", .member, "建立健全校车安全管理制度，配备安全管理人员", "建立校车驾驶人及随车照管人员管理台账，建立校车安全档案和乘车学生信息档案"⟩
theorem rule_ed2472ebe6fb_14 (e : Evidence) (i : Position) :
    review check_ed2472ebe6fb_14 e i = .listed ↔
    e.applies check_ed2472ebe6fb_14 i (words check_ed2472ebe6fb_14 i) = .yes ∧
    e.fact check_ed2472ebe6fb_14 i (words check_ed2472ebe6fb_14 i) = .yes :=
  positive_iff check_ed2472ebe6fb_14 e i
example : tests check_ed2472ebe6fb_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第十四条（节选）　机关、团体、企业事业单位和其他组织应当按照下列规定移交档案：（一）列入市综合档案馆接收范围的档案，自形成之日起满二十年即向市综合档案馆移交；（二）列入区、县（市）综合档案馆接收范围的档案，自形成之日起满十年即向区、县（市）综合档案馆移交；
按引导语核对前两项的归属
-/
def check_0dff670eab84_14 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当按照下列规定移交档案", .member, "列入市综合档案馆接收范围的档案，自形成之日起满二十年即向市综合档案馆移交", "列入区、县（市）综合档案馆接收范围的档案，自形成之日起满十年即向区、县（市）综合档案馆移交"⟩
theorem rule_0dff670eab84_14 (e : Evidence) (i : Position) :
    review check_0dff670eab84_14 e i = .listed ↔
    e.applies check_0dff670eab84_14 i (words check_0dff670eab84_14 i) = .yes ∧
    e.fact check_0dff670eab84_14 i (words check_0dff670eab84_14 i) = .yes :=
  positive_iff check_0dff670eab84_14 e i
example : tests check_0dff670eab84_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第八条（节选）　办理遗体火化手续，应当凭下列证件:（一）正常死亡的，凭公安部门或者卫生行政管理部门指定医疗机构的证明;（二）非正常死亡和无名尸体，凭县级以上公安部门的证明;
按引导语核对前两项的归属
-/
def check_1b7ca53c8619_8 : Rule :=
  ⟨"办理遗体火化手续，应当凭下列证件", .member, "正常死亡的，凭公安部门或者卫生行政管理部门指定医疗机构的证明", "非正常死亡和无名尸体，凭县级以上公安部门的证明"⟩
theorem rule_1b7ca53c8619_8 (e : Evidence) (i : Position) :
    review check_1b7ca53c8619_8 e i = .listed ↔
    e.applies check_1b7ca53c8619_8 i (words check_1b7ca53c8619_8 i) = .yes ∧
    e.fact check_1b7ca53c8619_8 i (words check_1b7ca53c8619_8 i) = .yes :=
  positive_iff check_1b7ca53c8619_8 e i
example : tests check_1b7ca53c8619_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第二十五条（节选）　在水生态监测环境保护范围内禁止从事下列活动：（一）修建建筑物、停靠船只；（二）堆放物料；
按引导语核对前两项禁止事项
-/
def check_06f057ae29d9_25 : Rule :=
  ⟨"在水生态监测环境保护范围内禁止从事下列活动", .ban, "修建建筑物、停靠船只", "堆放物料"⟩
theorem rule_06f057ae29d9_25 (e : Evidence) (i : Position) :
    review check_06f057ae29d9_25 e i = .prohibited ↔
    e.applies check_06f057ae29d9_25 i (words check_06f057ae29d9_25 i) = .yes ∧
    e.fact check_06f057ae29d9_25 i (words check_06f057ae29d9_25 i) = .yes :=
  positive_iff check_06f057ae29d9_25 e i
example : tests check_06f057ae29d9_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第二十九条（节选）　本条例规定的行政处罚，按照下列规定实施：（一）实行相对集中行政处罚权的，由集中行使行政处罚权的机关实施；未实行相对集中行政处罚权的，由市容环卫等相关部门按照管理职责实施。（二）乡镇人民政府辖区内的行政处罚，由乡镇人民政府实施。
按引导语核对前两项的归属
-/
def check_c24cfc0948b1_29 : Rule :=
  ⟨"本条例规定的行政处罚，按照下列规定实施", .member, "实行相对集中行政处罚权的，由集中行使行政处罚权的机关实施；未实行相对集中行政处罚权的，由市容环卫等相关部门按照管理职责实施", "乡镇人民政府辖区内的行政处罚，由乡镇人民政府实施"⟩
theorem rule_c24cfc0948b1_29 (e : Evidence) (i : Position) :
    review check_c24cfc0948b1_29 e i = .listed ↔
    e.applies check_c24cfc0948b1_29 i (words check_c24cfc0948b1_29 i) = .yes ∧
    e.fact check_c24cfc0948b1_29 i (words check_c24cfc0948b1_29 i) = .yes :=
  positive_iff check_c24cfc0948b1_29 e i
example : tests check_c24cfc0948b1_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第十一条（节选）　在准保护区内不得有下列行为：（一）新建和扩建化工、印染、酿造、化学制浆、农药、电镀以及其他严重污染水体的生产项目，或者改建建设项目增加排污量；（二）毁林开荒、破坏植被；
按引导语核对前两项禁止事项
-/
def check_11efe21df3fe_11 : Rule :=
  ⟨"在准保护区内不得有下列行为", .ban, "新建和扩建化工、印染、酿造、化学制浆、农药、电镀以及其他严重污染水体的生产项目，或者改建建设项目增加排污量", "毁林开荒、破坏植被"⟩
theorem rule_11efe21df3fe_11 (e : Evidence) (i : Position) :
    review check_11efe21df3fe_11 e i = .prohibited ↔
    e.applies check_11efe21df3fe_11 i (words check_11efe21df3fe_11 i) = .yes ∧
    e.fact check_11efe21df3fe_11 i (words check_11efe21df3fe_11 i) = .yes :=
  positive_iff check_11efe21df3fe_11 e i
example : tests check_11efe21df3fe_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
