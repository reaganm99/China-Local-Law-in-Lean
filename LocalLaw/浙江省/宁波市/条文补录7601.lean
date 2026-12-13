import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第七条（节选）　企业事业单位在研究开发、技术改造等工作中，应当进行专利信息跟踪，
正向行为及其限定核对
-/
def check_459260f1d5f9_7 : Rule :=
  ⟨"企业事业单位在研究开发、技术改造等工作中，", .duty, none, "进行", "专利信息跟踪"⟩
theorem rule_459260f1d5f9_7 (e : Evidence) :
    review check_459260f1d5f9_7 e = .fulfilled ∨ review check_459260f1d5f9_7 e = .exercised ∨
      review check_459260f1d5f9_7 e = .prohibited ↔ occurred check_459260f1d5f9_7 e :=
  event_iff check_459260f1d5f9_7 e
example : tests check_459260f1d5f9_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第十四条（节选）　人民调解委员会及其人民调解工作室应当使用规范的名称、标识和印章，
正向行为及其限定核对
-/
def check_059b6c9e0ed7_14 : Rule :=
  ⟨"人民调解委员会及其人民调解工作室", .duty, none, "使用", "规范的名称、标识和印章"⟩
theorem rule_059b6c9e0ed7_14 (e : Evidence) :
    review check_059b6c9e0ed7_14 e = .fulfilled ∨ review check_059b6c9e0ed7_14 e = .exercised ∨
      review check_059b6c9e0ed7_14 e = .prohibited ↔ occurred check_059b6c9e0ed7_14 e :=
  event_iff check_059b6c9e0ed7_14 e
example : tests check_059b6c9e0ed7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第十二条（节选）　协商代表在工资集体协商中，应当维护企业正常生产经营秩序，
正向行为及其限定核对
-/
def check_724d51797d69_12 : Rule :=
  ⟨"协商代表在工资集体协商中，", .duty, none, "维护", "企业正常生产经营秩序"⟩
theorem rule_724d51797d69_12 (e : Evidence) :
    review check_724d51797d69_12 e = .fulfilled ∨ review check_724d51797d69_12 e = .exercised ∨
      review check_724d51797d69_12 e = .prohibited ↔ occurred check_724d51797d69_12 e :=
  event_iff check_724d51797d69_12 e
example : tests check_724d51797d69_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十九条（节选）　洗车、游泳馆等高耗水服务业的经营者，应当采用低耗水、循环用水等节水技术、设备或者设施。
正向行为及其限定核对
-/
def check_6a34b440c0dd_39 : Rule :=
  ⟨"洗车、游泳馆等高耗水服务业的经营者，", .duty, none, "采用", "低耗水、循环用水等节水技术、设备或者设施"⟩
theorem rule_6a34b440c0dd_39 (e : Evidence) :
    review check_6a34b440c0dd_39 e = .fulfilled ∨ review check_6a34b440c0dd_39 e = .exercised ∨
      review check_6a34b440c0dd_39 e = .prohibited ↔ occurred check_6a34b440c0dd_39 e :=
  event_iff check_6a34b440c0dd_39 e
example : tests check_6a34b440c0dd_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第二十九条（节选）　招标或者拍卖收入应当纳入公共停车场建设专项资金，
正向行为及其限定核对
-/
def check_26dac7a75827_29 : Rule :=
  ⟨"招标或者拍卖收入", .duty, none, "纳入", "公共停车场建设专项资金"⟩
theorem rule_26dac7a75827_29 (e : Evidence) :
    review check_26dac7a75827_29 e = .fulfilled ∨ review check_26dac7a75827_29 e = .exercised ∨
      review check_26dac7a75827_29 e = .prohibited ↔ occurred check_26dac7a75827_29 e :=
  event_iff check_26dac7a75827_29 e
example : tests check_26dac7a75827_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第七条（节选）　公共图书馆等基本公共阅读服务设施建设应当纳入本级国土空间规划。
正向行为及其限定核对
-/
def check_5d7c07634606_7 : Rule :=
  ⟨"公共图书馆等基本公共阅读服务设施建设", .duty, none, "纳入", "本级国土空间规划"⟩
theorem rule_5d7c07634606_7 (e : Evidence) :
    review check_5d7c07634606_7 e = .fulfilled ∨ review check_5d7c07634606_7 e = .exercised ∨
      review check_5d7c07634606_7 e = .prohibited ↔ occurred check_5d7c07634606_7 e :=
  event_iff check_5d7c07634606_7 e
example : tests check_5d7c07634606_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第二十八条（节选）　市再生资源回收、利用主管部门应当建设再生资源管理数字化信息系统，
正向行为及其限定核对
-/
def check_d560f8826a40_28 : Rule :=
  ⟨"市再生资源回收、利用主管部门", .duty, none, "建设", "再生资源管理数字化信息系统"⟩
theorem rule_d560f8826a40_28 (e : Evidence) :
    review check_d560f8826a40_28 e = .fulfilled ∨ review check_d560f8826a40_28 e = .exercised ∨
      review check_d560f8826a40_28 e = .prohibited ↔ occurred check_d560f8826a40_28 e :=
  event_iff check_d560f8826a40_28 e
example : tests check_d560f8826a40_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十六条（节选）　地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_ff1c158752a9_56 : Rule :=
  ⟨"地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_ff1c158752a9_56 (e : Evidence) :
    review check_ff1c158752a9_56 e = .fulfilled ∨ review check_ff1c158752a9_56 e = .exercised ∨
      review check_ff1c158752a9_56 e = .prohibited ↔ occurred check_ff1c158752a9_56 e :=
  event_iff check_ff1c158752a9_56 e
example : tests check_ff1c158752a9_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十六条（节选）　余姚历史文化名城应当保护一水双城格局和山、水、城相依的城市格局。
正向行为及其限定核对
-/
def check_584f3ba643b1_26 : Rule :=
  ⟨"余姚历史文化名城", .duty, none, "保护", "一水双城格局和山、水、城相依的城市格局"⟩
theorem rule_584f3ba643b1_26 (e : Evidence) :
    review check_584f3ba643b1_26 e = .fulfilled ∨ review check_584f3ba643b1_26 e = .exercised ∨
      review check_584f3ba643b1_26 e = .prohibited ↔ occurred check_584f3ba643b1_26 e :=
  event_iff check_584f3ba643b1_26 e
example : tests check_584f3ba643b1_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十八条（节选）　必要时可以采用现代科技与工艺，
可选行为及其限定核对
-/
def check_584f3ba643b1_48 : Rule :=
  ⟨"必要时", .option, none, "采用", "现代科技与工艺"⟩
theorem rule_584f3ba643b1_48 (e : Evidence) :
    review check_584f3ba643b1_48 e = .fulfilled ∨ review check_584f3ba643b1_48 e = .exercised ∨
      review check_584f3ba643b1_48 e = .prohibited ↔ occurred check_584f3ba643b1_48 e :=
  event_iff check_584f3ba643b1_48 e
example : tests check_584f3ba643b1_48 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第四条（节选）　地名管理应当尊重历史文化，
正向行为及其限定核对
-/
def check_f0863ea7d5ca_4 : Rule :=
  ⟨"地名管理", .duty, none, "尊重", "历史文化"⟩
theorem rule_f0863ea7d5ca_4 (e : Evidence) :
    review check_f0863ea7d5ca_4 e = .fulfilled ∨ review check_f0863ea7d5ca_4 e = .exercised ∨
      review check_f0863ea7d5ca_4 e = .prohibited ↔ occurred check_f0863ea7d5ca_4 e :=
  event_iff check_f0863ea7d5ca_4 e
example : tests check_f0863ea7d5ca_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第二十四条（节选）　学前教育机构的从业人员应当具备国家规定的任职条件或者取得相应的职业证书。
正向行为及其限定核对
-/
def check_7fec29b3729d_24 : Rule :=
  ⟨"学前教育机构的从业人员", .duty, none, "具备", "国家规定的任职条件或者取得相应的职业证书"⟩
theorem rule_7fec29b3729d_24 (e : Evidence) :
    review check_7fec29b3729d_24 e = .fulfilled ∨ review check_7fec29b3729d_24 e = .exercised ∨
      review check_7fec29b3729d_24 e = .prohibited ↔ occurred check_7fec29b3729d_24 e :=
  event_iff check_7fec29b3729d_24 e
example : tests check_7fec29b3729d_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十五条（节选）　工会劳动保障法律监督可以采取调查、专项监督、与政府有关部门联合检查监督等形式。
可选行为及其限定核对
-/
def check_832f856add25_15 : Rule :=
  ⟨"工会劳动保障法律监督", .option, none, "采取", "调查、专项监督、与政府有关部门联合检查监督等形式"⟩
theorem rule_832f856add25_15 (e : Evidence) :
    review check_832f856add25_15 e = .fulfilled ∨ review check_832f856add25_15 e = .exercised ∨
      review check_832f856add25_15 e = .prohibited ↔ occurred check_832f856add25_15 e :=
  event_iff check_832f856add25_15 e
example : tests check_832f856add25_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第三十六条（节选）　户外广告设置人应当承担户外广告设施维护管理责任，
正向行为及其限定核对
-/
def check_df9634484fae_36 : Rule :=
  ⟨"户外广告设置人", .duty, none, "承担", "户外广告设施维护管理责任"⟩
theorem rule_df9634484fae_36 (e : Evidence) :
    review check_df9634484fae_36 e = .fulfilled ∨ review check_df9634484fae_36 e = .exercised ∨
      review check_df9634484fae_36 e = .prohibited ↔ occurred check_df9634484fae_36 e :=
  event_iff check_df9634484fae_36 e
example : tests check_df9634484fae_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第八条（节选）　共青团应当做好青年志愿服务工作，
正向行为及其限定核对
-/
def check_47fe2886eb36_8 : Rule :=
  ⟨"共青团", .duty, none, "做好", "青年志愿服务工作"⟩
theorem rule_47fe2886eb36_8 (e : Evidence) :
    review check_47fe2886eb36_8 e = .fulfilled ∨ review check_47fe2886eb36_8 e = .exercised ∨
      review check_47fe2886eb36_8 e = .prohibited ↔ occurred check_47fe2886eb36_8 e :=
  event_iff check_47fe2886eb36_8 e
example : tests check_47fe2886eb36_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十二条（节选）　在慈城古县城保护范围内禁止新建工业企业，
禁止行为与对象同案核对
-/
def check_8d7238f19493_12 : Rule :=
  ⟨"在慈城古县城保护范围内", .ban, none, "新建", "工业企业"⟩
theorem rule_8d7238f19493_12 (e : Evidence) :
    review check_8d7238f19493_12 e = .fulfilled ∨ review check_8d7238f19493_12 e = .exercised ∨
      review check_8d7238f19493_12 e = .prohibited ↔ occurred check_8d7238f19493_12 e :=
  event_iff check_8d7238f19493_12 e
example : tests check_8d7238f19493_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第三条（节选）　文明行为促进工作应当符合新时代文明实践和发展战略定位，
正向行为及其限定核对
-/
def check_c76c2ac3b521_3 : Rule :=
  ⟨"文明行为促进工作", .duty, none, "符合", "新时代文明实践和发展战略定位"⟩
theorem rule_c76c2ac3b521_3 (e : Evidence) :
    review check_c76c2ac3b521_3 e = .fulfilled ∨ review check_c76c2ac3b521_3 e = .exercised ∨
      review check_c76c2ac3b521_3 e = .prohibited ↔ occurred check_c76c2ac3b521_3 e :=
  event_iff check_c76c2ac3b521_3 e
example : tests check_c76c2ac3b521_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第六条（节选）　国家机关、基层自治组织、企业事业单位、社会组织和公民应当参与文明行为促进工作。
正向行为及其限定核对
-/
def check_c76c2ac3b521_6 : Rule :=
  ⟨"国家机关、基层自治组织、企业事业单位、社会组织和公民", .duty, none, "参与", "文明行为促进工作"⟩
theorem rule_c76c2ac3b521_6 (e : Evidence) :
    review check_c76c2ac3b521_6 e = .fulfilled ∨ review check_c76c2ac3b521_6 e = .exercised ∨
      review check_c76c2ac3b521_6 e = .prohibited ↔ occurred check_c76c2ac3b521_6 e :=
  event_iff check_c76c2ac3b521_6 e
example : tests check_c76c2ac3b521_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十九条（节选）　在依法划定的生活饮用水源保护区内，不得新建排污口和设置新的污染源，
禁止行为与对象同案核对
-/
def check_684860845023_29 : Rule :=
  ⟨"在依法划定的生活饮用水源保护区内，", .ban, none, "新建", "排污口和设置新的污染源"⟩
theorem rule_684860845023_29 (e : Evidence) :
    review check_684860845023_29 e = .fulfilled ∨ review check_684860845023_29 e = .exercised ∨
      review check_684860845023_29 e = .prohibited ↔ occurred check_684860845023_29 e :=
  event_iff check_684860845023_29 e
example : tests check_684860845023_29 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第三条（节选）　河道管理应当服从防洪排涝总体安排，
正向行为及其限定核对
-/
def check_4b613b7f200e_3 : Rule :=
  ⟨"河道管理", .duty, none, "服从", "防洪排涝总体安排"⟩
theorem rule_4b613b7f200e_3 (e : Evidence) :
    review check_4b613b7f200e_3 e = .fulfilled ∨ review check_4b613b7f200e_3 e = .exercised ∨
      review check_4b613b7f200e_3 e = .prohibited ↔ occurred check_4b613b7f200e_3 e :=
  event_iff check_4b613b7f200e_3 e
example : tests check_4b613b7f200e_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第十条（节选）　任何单位和个人都应当依法履行节能义务，
正向行为及其限定核对
-/
def check_1787aa1f89ec_10 : Rule :=
  ⟨"任何单位和个人都", .duty, (some "依法"), "履行", "节能义务"⟩
theorem rule_1787aa1f89ec_10 (e : Evidence) :
    review check_1787aa1f89ec_10 e = .fulfilled ∨ review check_1787aa1f89ec_10 e = .exercised ∨
      review check_1787aa1f89ec_10 e = .prohibited ↔ occurred check_1787aa1f89ec_10 e :=
  event_iff check_1787aa1f89ec_10 e
example : tests check_1787aa1f89ec_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第三十九条（节选）　急救中心应当建设专用无线电通讯网络，
正向行为及其限定核对
-/
def check_459dbc8a5f25_39 : Rule :=
  ⟨"急救中心", .duty, none, "建设", "专用无线电通讯网络"⟩
theorem rule_459dbc8a5f25_39 (e : Evidence) :
    review check_459dbc8a5f25_39 e = .fulfilled ∨ review check_459dbc8a5f25_39 e = .exercised ∨
      review check_459dbc8a5f25_39 e = .prohibited ↔ occurred check_459dbc8a5f25_39 e :=
  event_iff check_459dbc8a5f25_39 e
example : tests check_459dbc8a5f25_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十一条（节选）　新区应当实行行政审批事项统一办理或者联合办理、集中办理，
正向行为及其限定核对
-/
def check_434b2668630b_21 : Rule :=
  ⟨"新区", .duty, none, "实行", "行政审批事项统一办理或者联合办理、集中办理"⟩
theorem rule_434b2668630b_21 (e : Evidence) :
    review check_434b2668630b_21 e = .fulfilled ∨ review check_434b2668630b_21 e = .exercised ∨
      review check_434b2668630b_21 e = .prohibited ↔ occurred check_434b2668630b_21 e :=
  event_iff check_434b2668630b_21 e
example : tests check_434b2668630b_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十三条（节选）　新区应当建设政府信息资源共享平台，
正向行为及其限定核对
-/
def check_434b2668630b_23 : Rule :=
  ⟨"新区", .duty, none, "建设", "政府信息资源共享平台"⟩
theorem rule_434b2668630b_23 (e : Evidence) :
    review check_434b2668630b_23 e = .fulfilled ∨ review check_434b2668630b_23 e = .exercised ∨
      review check_434b2668630b_23 e = .prohibited ↔ occurred check_434b2668630b_23 e :=
  event_iff check_434b2668630b_23 e
example : tests check_434b2668630b_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
