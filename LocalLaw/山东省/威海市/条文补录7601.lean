import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第十三条（节选）　传统村落保护方案应当确定保护对象和分类分级保护措施；
正向行为及其限定核对
-/
def check_820066c043cf_13 : Rule :=
  ⟨"传统村落保护方案", .duty, none, "确定", "保护对象和分类分级保护措施"⟩
theorem rule_820066c043cf_13 (e : Evidence) :
    review check_820066c043cf_13 e = .fulfilled ∨ review check_820066c043cf_13 e = .exercised ∨
      review check_820066c043cf_13 e = .prohibited ↔ occurred check_820066c043cf_13 e :=
  event_iff check_820066c043cf_13 e
example : tests check_820066c043cf_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三十八条（节选）　区（县级市）住房城乡建设部门应当加强对传统村落保护传承利用工作的监督检查，
正向行为及其限定核对
-/
def check_820066c043cf_38 : Rule :=
  ⟨"区（县级市）住房城乡建设部门", .duty, none, "加强", "对传统村落保护传承利用工作的监督检查"⟩
theorem rule_820066c043cf_38 (e : Evidence) :
    review check_820066c043cf_38 e = .fulfilled ∨ review check_820066c043cf_38 e = .exercised ∨
      review check_820066c043cf_38 e = .prohibited ↔ occurred check_820066c043cf_38 e :=
  event_iff check_820066c043cf_38 e
example : tests check_820066c043cf_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_8dabf71afec6_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_8dabf71afec6_6 (e : Evidence) :
    review check_8dabf71afec6_6 e = .fulfilled ∨ review check_8dabf71afec6_6 e = .exercised ∨
      review check_8dabf71afec6_6 e = .prohibited ↔ occurred check_8dabf71afec6_6 e :=
  event_iff check_8dabf71afec6_6 e
example : tests check_8dabf71afec6_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第九条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_8dabf71afec6_9 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_8dabf71afec6_9 (e : Evidence) :
    review check_8dabf71afec6_9 e = .fulfilled ∨ review check_8dabf71afec6_9 e = .exercised ∨
      review check_8dabf71afec6_9 e = .prohibited ↔ occurred check_8dabf71afec6_9 e :=
  event_iff check_8dabf71afec6_9 e
example : tests check_8dabf71afec6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十三条（节选）　起草地方性法规草案应当进行深入的调查研究，
正向行为及其限定核对
-/
def check_8dabf71afec6_53 : Rule :=
  ⟨"起草地方性法规草案", .duty, none, "进行", "深入的调查研究"⟩
theorem rule_8dabf71afec6_53 (e : Evidence) :
    review check_8dabf71afec6_53 e = .fulfilled ∨ review check_8dabf71afec6_53 e = .exercised ∨
      review check_8dabf71afec6_53 e = .prohibited ↔ occurred check_8dabf71afec6_53 e :=
  event_iff check_8dabf71afec6_53 e
example : tests check_8dabf71afec6_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十条（节选）　地方性法规案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_8dabf71afec6_60 : Rule :=
  ⟨"地方性法规案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_8dabf71afec6_60 (e : Evidence) :
    review check_8dabf71afec6_60 e = .fulfilled ∨ review check_8dabf71afec6_60 e = .exercised ∨
      review check_8dabf71afec6_60 e = .prohibited ↔ occurred check_8dabf71afec6_60 e :=
  event_iff check_8dabf71afec6_60 e
example : tests check_8dabf71afec6_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第三十六条（节选）　城乡供水单位、二次供水设施管理单位应当保证供水压力符合国家规定的标准。
正向行为及其限定核对
-/
def check_0aad0ee87cbc_36 : Rule :=
  ⟨"城乡供水单位、二次供水设施管理单位", .duty, none, "保证", "供水压力符合国家规定的标准"⟩
theorem rule_0aad0ee87cbc_36 (e : Evidence) :
    review check_0aad0ee87cbc_36 e = .fulfilled ∨ review check_0aad0ee87cbc_36 e = .exercised ∨
      review check_0aad0ee87cbc_36 e = .prohibited ↔ occurred check_0aad0ee87cbc_36 e :=
  event_iff check_0aad0ee87cbc_36 e
example : tests check_0aad0ee87cbc_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第二十条（节选）　编制城市风貌保护规划，应当进行科学论证、广泛征求意见，
正向行为及其限定核对
-/
def check_aa6d0d64f364_20 : Rule :=
  ⟨"编制城市风貌保护规划，", .duty, none, "进行", "科学论证、广泛征求意见"⟩
theorem rule_aa6d0d64f364_20 (e : Evidence) :
    review check_aa6d0d64f364_20 e = .fulfilled ∨ review check_aa6d0d64f364_20 e = .exercised ∨
      review check_aa6d0d64f364_20 e = .prohibited ↔ occurred check_aa6d0d64f364_20 e :=
  event_iff check_aa6d0d64f364_20 e
example : tests check_aa6d0d64f364_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第三十六条（节选）　城市绿线范围内的土地不得改变其用地性质，
禁止行为与对象同案核对
-/
def check_aa6d0d64f364_36 : Rule :=
  ⟨"城市绿线范围内的土地", .ban, none, "改变", "其用地性质"⟩
theorem rule_aa6d0d64f364_36 (e : Evidence) :
    review check_aa6d0d64f364_36 e = .fulfilled ∨ review check_aa6d0d64f364_36 e = .exercised ∨
      review check_aa6d0d64f364_36 e = .prohibited ↔ occurred check_aa6d0d64f364_36 e :=
  event_iff check_aa6d0d64f364_36 e
example : tests check_aa6d0d64f364_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和公民应当参与文明行为促进工作。
正向行为及其限定核对
-/
def check_7605d4e0e6dc_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和公民", .duty, none, "参与", "文明行为促进工作"⟩
theorem rule_7605d4e0e6dc_7 (e : Evidence) :
    review check_7605d4e0e6dc_7 e = .fulfilled ∨ review check_7605d4e0e6dc_7 e = .exercised ∨
      review check_7605d4e0e6dc_7 e = .prohibited ↔ occurred check_7605d4e0e6dc_7 e :=
  event_iff check_7605d4e0e6dc_7 e
example : tests check_7605d4e0e6dc_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十九条（节选）　国家机关、企业事业单位、村民委员会、居民委员会、行业协会和其他组织应当制定文明守则、村规民约、社区居民文明公约、行业守则或者其他文明行为规范，
正向行为及其限定核对
-/
def check_7605d4e0e6dc_39 : Rule :=
  ⟨"国家机关、企业事业单位、村民委员会、居民委员会、行业协会和其他组织", .duty, none, "制定", "文明守则、村规民约、社区居民文明公约、行业守则或者其他文明行为规范"⟩
theorem rule_7605d4e0e6dc_39 (e : Evidence) :
    review check_7605d4e0e6dc_39 e = .fulfilled ∨ review check_7605d4e0e6dc_39 e = .exercised ∨
      review check_7605d4e0e6dc_39 e = .prohibited ↔ occurred check_7605d4e0e6dc_39 e :=
  event_iff check_7605d4e0e6dc_39 e
example : tests check_7605d4e0e6dc_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第二十二条（节选）　瓶装气体运输应当使用符合规定的专用车辆。
正向行为及其限定核对
-/
def check_1dd54055c470_22 : Rule :=
  ⟨"瓶装气体运输", .duty, none, "使用", "符合规定的专用车辆"⟩
theorem rule_1dd54055c470_22 (e : Evidence) :
    review check_1dd54055c470_22 e = .fulfilled ∨ review check_1dd54055c470_22 e = .exercised ∨
      review check_1dd54055c470_22 e = .prohibited ↔ occurred check_1dd54055c470_22 e :=
  event_iff check_1dd54055c470_22 e
example : tests check_1dd54055c470_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十二条（节选）　锚泊期间船舶所有人或者实际控制人应当采取必要措施确保船舶安全。
正向行为及其限定核对
-/
def check_8fc48d1f0467_12 : Rule :=
  ⟨"锚泊期间船舶所有人或者实际控制人", .duty, none, "采取", "必要措施确保船舶安全"⟩
theorem rule_8fc48d1f0467_12 (e : Evidence) :
    review check_8fc48d1f0467_12 e = .fulfilled ∨ review check_8fc48d1f0467_12 e = .exercised ∨
      review check_8fc48d1f0467_12 e = .prohibited ↔ occurred check_8fc48d1f0467_12 e :=
  event_iff check_8fc48d1f0467_12 e
example : tests check_8fc48d1f0467_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三十一条（节选）　休闲船舶应当取得船舶检验机构核发的检验证书，
正向行为及其限定核对
-/
def check_8fc48d1f0467_31 : Rule :=
  ⟨"休闲船舶", .duty, none, "取得", "船舶检验机构核发的检验证书"⟩
theorem rule_8fc48d1f0467_31 (e : Evidence) :
    review check_8fc48d1f0467_31 e = .fulfilled ∨ review check_8fc48d1f0467_31 e = .exercised ∨
      review check_8fc48d1f0467_31 e = .prohibited ↔ occurred check_8fc48d1f0467_31 e :=
  event_iff check_8fc48d1f0467_31 e
example : tests check_8fc48d1f0467_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第十六条（节选）　编制海岸带保护专项规划，应当进行科学论证，
正向行为及其限定核对
-/
def check_329ec2c4b1d8_16 : Rule :=
  ⟨"编制海岸带保护专项规划，", .duty, none, "进行", "科学论证"⟩
theorem rule_329ec2c4b1d8_16 (e : Evidence) :
    review check_329ec2c4b1d8_16 e = .fulfilled ∨ review check_329ec2c4b1d8_16 e = .exercised ∨
      review check_329ec2c4b1d8_16 e = .prohibited ↔ occurred check_329ec2c4b1d8_16 e :=
  event_iff check_329ec2c4b1d8_16 e
example : tests check_329ec2c4b1d8_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第九条（节选）　开发建设海洋牧场项目应当依法取得海域使用权和海洋环境影响评价等文件。
正向行为及其限定核对
-/
def check_d5cae19aab85_9 : Rule :=
  ⟨"开发建设海洋牧场项目", .duty, (some "依法"), "取得", "海域使用权和海洋环境影响评价等文件"⟩
theorem rule_d5cae19aab85_9 (e : Evidence) :
    review check_d5cae19aab85_9 e = .fulfilled ∨ review check_d5cae19aab85_9 e = .exercised ∨
      review check_d5cae19aab85_9 e = .prohibited ↔ occurred check_d5cae19aab85_9 e :=
  event_iff check_d5cae19aab85_9 e
example : tests check_d5cae19aab85_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十条（节选）　海洋牧场建设应当符合相关技术规范要求，
正向行为及其限定核对
-/
def check_d5cae19aab85_10 : Rule :=
  ⟨"海洋牧场建设", .duty, none, "符合", "相关技术规范要求"⟩
theorem rule_d5cae19aab85_10 (e : Evidence) :
    review check_d5cae19aab85_10 e = .fulfilled ∨ review check_d5cae19aab85_10 e = .exercised ∨
      review check_d5cae19aab85_10 e = .prohibited ↔ occurred check_d5cae19aab85_10 e :=
  event_iff check_d5cae19aab85_10 e
example : tests check_d5cae19aab85_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十六条（节选）　在本市行政区域内进行温泉资源勘查活动，应当依法取得探矿权和勘查许可证。
正向行为及其限定核对
-/
def check_5aebaae81f5b_16 : Rule :=
  ⟨"在本市行政区域内进行温泉资源勘查活动，", .duty, (some "依法"), "取得", "探矿权和勘查许可证"⟩
theorem rule_5aebaae81f5b_16 (e : Evidence) :
    review check_5aebaae81f5b_16 e = .fulfilled ∨ review check_5aebaae81f5b_16 e = .exercised ∨
      review check_5aebaae81f5b_16 e = .prohibited ↔ occurred check_5aebaae81f5b_16 e :=
  event_iff check_5aebaae81f5b_16 e
example : tests check_5aebaae81f5b_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第九条（节选）　编制城市公共交通发展规划，应当贯彻城市公共交通优先发展战略，
正向行为及其限定核对
-/
def check_a351da003a05_9 : Rule :=
  ⟨"编制城市公共交通发展规划，", .duty, none, "贯彻", "城市公共交通优先发展战略"⟩
theorem rule_a351da003a05_9 (e : Evidence) :
    review check_a351da003a05_9 e = .fulfilled ∨ review check_a351da003a05_9 e = .exercised ∨
      review check_a351da003a05_9 e = .prohibited ↔ occurred check_a351da003a05_9 e :=
  event_iff check_a351da003a05_9 e
example : tests check_a351da003a05_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十六条（节选）　建筑物所有人或者使用人、管理人应当保持建筑物外立面整洁美观，
正向行为及其限定核对
-/
def check_a351da003a05_36 : Rule :=
  ⟨"建筑物所有人或者使用人、管理人", .duty, none, "保持", "建筑物外立面整洁美观"⟩
theorem rule_a351da003a05_36 (e : Evidence) :
    review check_a351da003a05_36 e = .fulfilled ∨ review check_a351da003a05_36 e = .exercised ∨
      review check_a351da003a05_36 e = .prohibited ↔ occurred check_a351da003a05_36 e :=
  event_iff check_a351da003a05_36 e
example : tests check_a351da003a05_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十六条（节选）　城市建成区不得设置立柱式大型广告牌，
禁止行为与对象同案核对
-/
def check_a351da003a05_46 : Rule :=
  ⟨"城市建成区", .ban, none, "设置", "立柱式大型广告牌"⟩
theorem rule_a351da003a05_46 (e : Evidence) :
    review check_a351da003a05_46 e = .fulfilled ∨ review check_a351da003a05_46 e = .exercised ∨
      review check_a351da003a05_46 e = .prohibited ↔ occurred check_a351da003a05_46 e :=
  event_iff check_a351da003a05_46 e
example : tests check_a351da003a05_46 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十一条（节选）　新建、改建、扩建公共建筑应当使用节水器具。
正向行为及其限定核对
-/
def check_96c2df1d4fe3_31 : Rule :=
  ⟨"新建、改建、扩建公共建筑", .duty, none, "使用", "节水器具"⟩
theorem rule_96c2df1d4fe3_31 (e : Evidence) :
    review check_96c2df1d4fe3_31 e = .fulfilled ∨ review check_96c2df1d4fe3_31 e = .exercised ∨
      review check_96c2df1d4fe3_31 e = .prohibited ↔ occurred check_96c2df1d4fe3_31 e :=
  event_iff check_96c2df1d4fe3_31 e
example : tests check_96c2df1d4fe3_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十三条（节选）　新建、改建、扩建污水处理厂，应当采用先进的污水处理技术、工艺，
正向行为及其限定核对
-/
def check_96c2df1d4fe3_33 : Rule :=
  ⟨"新建、改建、扩建污水处理厂，", .duty, none, "采用", "先进的污水处理技术、工艺"⟩
theorem rule_96c2df1d4fe3_33 (e : Evidence) :
    review check_96c2df1d4fe3_33 e = .fulfilled ∨ review check_96c2df1d4fe3_33 e = .exercised ∨
      review check_96c2df1d4fe3_33 e = .prohibited ↔ occurred check_96c2df1d4fe3_33 e :=
  event_iff check_96c2df1d4fe3_33 e
example : tests check_96c2df1d4fe3_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
