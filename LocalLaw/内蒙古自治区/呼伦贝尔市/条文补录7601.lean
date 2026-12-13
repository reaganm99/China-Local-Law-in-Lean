import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第八条（节选）　任何组织和个人都应当维护乡村人居环境，
正向行为及其限定核对
-/
def check_23f7c63f326b_8 : Rule :=
  ⟨"任何组织和个人都", .duty, none, "维护", "乡村人居环境"⟩
theorem rule_23f7c63f326b_8 (e : Evidence) :
    review check_23f7c63f326b_8 e = .fulfilled ∨ review check_23f7c63f326b_8 e = .exercised ∨
      review check_23f7c63f326b_8 e = .prohibited ↔ occurred check_23f7c63f326b_8 e :=
  event_iff check_23f7c63f326b_8 e
example : tests check_23f7c63f326b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十八条（节选）　村容村貌建设应当保护传统村落、特色村寨、古建筑、历史文化名村名镇和文物。
正向行为及其限定核对
-/
def check_23f7c63f326b_18 : Rule :=
  ⟨"村容村貌建设", .duty, none, "保护", "传统村落、特色村寨、古建筑、历史文化名村名镇和文物"⟩
theorem rule_23f7c63f326b_18 (e : Evidence) :
    review check_23f7c63f326b_18 e = .fulfilled ∨ review check_23f7c63f326b_18 e = .exercised ∨
      review check_23f7c63f326b_18 e = .prohibited ↔ occurred check_23f7c63f326b_18 e :=
  event_iff check_23f7c63f326b_18 e
example : tests check_23f7c63f326b_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第二十四条（节选）　畜禽养殖设施应当保证整洁、卫生，
正向行为及其限定核对
-/
def check_23f7c63f326b_24 : Rule :=
  ⟨"畜禽养殖设施", .duty, none, "保证", "整洁、卫生"⟩
theorem rule_23f7c63f326b_24 (e : Evidence) :
    review check_23f7c63f326b_24 e = .fulfilled ∨ review check_23f7c63f326b_24 e = .exercised ∨
      review check_23f7c63f326b_24 e = .prohibited ↔ occurred check_23f7c63f326b_24 e :=
  event_iff check_23f7c63f326b_24 e
example : tests check_23f7c63f326b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第三十二条（节选）　旗（市、区）人民政府有关部门应当科学确定乡村生活垃圾收集、分类、转运、处置以及监督管理模式，
正向行为及其限定核对
-/
def check_23f7c63f326b_32 : Rule :=
  ⟨"旗（市、区）人民政府有关部门", .duty, (some "科学"), "确定", "乡村生活垃圾收集、分类、转运、处置以及监督管理模式"⟩
theorem rule_23f7c63f326b_32 (e : Evidence) :
    review check_23f7c63f326b_32 e = .fulfilled ∨ review check_23f7c63f326b_32 e = .exercised ∨
      review check_23f7c63f326b_32 e = .prohibited ↔ occurred check_23f7c63f326b_32 e :=
  event_iff check_23f7c63f326b_32 e
example : tests check_23f7c63f326b_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十六条（节选）　苏木乡镇、嘎查村应当建设防灾设施和避灾场所，
正向行为及其限定核对
-/
def check_23f7c63f326b_56 : Rule :=
  ⟨"苏木乡镇、嘎查村", .duty, none, "建设", "防灾设施和避灾场所"⟩
theorem rule_23f7c63f326b_56 (e : Evidence) :
    review check_23f7c63f326b_56 e = .fulfilled ∨ review check_23f7c63f326b_56 e = .exercised ∨
      review check_23f7c63f326b_56 e = .prohibited ↔ occurred check_23f7c63f326b_56 e :=
  event_iff check_23f7c63f326b_56 e
example : tests check_23f7c63f326b_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第十四条（节选）　起草部门应当进行调查研究，
正向行为及其限定核对
-/
def check_84393de6381b_14 : Rule :=
  ⟨"起草部门", .duty, none, "进行", "调查研究"⟩
theorem rule_84393de6381b_14 (e : Evidence) :
    review check_84393de6381b_14 e = .fulfilled ∨ review check_84393de6381b_14 e = .exercised ∨
      review check_84393de6381b_14 e = .prohibited ↔ occurred check_84393de6381b_14 e :=
  event_iff check_84393de6381b_14 e
example : tests check_84393de6381b_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十二条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_84393de6381b_62 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_84393de6381b_62 (e : Evidence) :
    review check_84393de6381b_62 e = .fulfilled ∨ review check_84393de6381b_62 e = .exercised ∨
      review check_84393de6381b_62 e = .prohibited ↔ occurred check_84393de6381b_62 e :=
  event_iff check_84393de6381b_62 e
example : tests check_84393de6381b_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第二十六条（节选）　从事犬只经营活动的，经营者应当采取有效措施预防和制止犬只扰民或者破坏公共场所环境卫生。
正向行为及其限定核对
-/
def check_3802efd37c2e_26 : Rule :=
  ⟨"从事犬只经营活动的，经营者", .duty, none, "采取", "有效措施预防和制止犬只扰民或者破坏公共场所环境卫生"⟩
theorem rule_3802efd37c2e_26 (e : Evidence) :
    review check_3802efd37c2e_26 e = .fulfilled ∨ review check_3802efd37c2e_26 e = .exercised ∨
      review check_3802efd37c2e_26 e = .prohibited ↔ occurred check_3802efd37c2e_26 e :=
  event_iff check_3802efd37c2e_26 e
example : tests check_3802efd37c2e_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第六条（节选）　市、旗（市、区）人民政府城市市容和环境卫生主管部门与宣传、文化旅游广电、教育、卫生健康等部门以及公共场所的经营单位或者管理单位，应当加强城市市容和环境卫生法律法规、科学知识的宣传教育，
正向行为及其限定核对
-/
def check_9b3e344dd748_6 : Rule :=
  ⟨"市、旗（市、区）人民政府城市市容和环境卫生主管部门与宣传、文化旅游广电、教育、卫生健康等部门以及公共场所的经营单位或者管理单位，", .duty, none, "加强", "城市市容和环境卫生法律法规、科学知识的宣传教育"⟩
theorem rule_9b3e344dd748_6 (e : Evidence) :
    review check_9b3e344dd748_6 e = .fulfilled ∨ review check_9b3e344dd748_6 e = .exercised ∨
      review check_9b3e344dd748_6 e = .prohibited ↔ occurred check_9b3e344dd748_6 e :=
  event_iff check_9b3e344dd748_6 e
example : tests check_9b3e344dd748_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第七条（节选）　任何组织和个人都应当维护市容和环境卫生、爱护环境卫生设施，
正向行为及其限定核对
-/
def check_9b3e344dd748_7 : Rule :=
  ⟨"任何组织和个人都", .duty, none, "维护", "市容和环境卫生、爱护环境卫生设施"⟩
theorem rule_9b3e344dd748_7 (e : Evidence) :
    review check_9b3e344dd748_7 e = .fulfilled ∨ review check_9b3e344dd748_7 e = .exercised ∨
      review check_9b3e344dd748_7 e = .prohibited ↔ occurred check_9b3e344dd748_7 e :=
  event_iff check_9b3e344dd748_7 e
example : tests check_9b3e344dd748_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十条（节选）　各类城市环境卫生设施的管理和使用单位应当做好城市环境卫生设施的维护工作，
正向行为及其限定核对
-/
def check_9b3e344dd748_30 : Rule :=
  ⟨"各类城市环境卫生设施的管理和使用单位", .duty, none, "做好", "城市环境卫生设施的维护工作"⟩
theorem rule_9b3e344dd748_30 (e : Evidence) :
    review check_9b3e344dd748_30 e = .fulfilled ∨ review check_9b3e344dd748_30 e = .exercised ∨
      review check_9b3e344dd748_30 e = .prohibited ↔ occurred check_9b3e344dd748_30 e :=
  event_iff check_9b3e344dd748_30 e
example : tests check_9b3e344dd748_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十一条（节选）　公共绿地应当保持整洁、美观，
正向行为及其限定核对
-/
def check_9b3e344dd748_31 : Rule :=
  ⟨"公共绿地", .duty, none, "保持", "整洁、美观"⟩
theorem rule_9b3e344dd748_31 (e : Evidence) :
    review check_9b3e344dd748_31 e = .fulfilled ∨ review check_9b3e344dd748_31 e = .exercised ∨
      review check_9b3e344dd748_31 e = .prohibited ↔ occurred check_9b3e344dd748_31 e :=
  event_iff check_9b3e344dd748_31 e
example : tests check_9b3e344dd748_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第三十二条（节选）　在城市道路上运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭或者其他有效措施防止物料遗撒，
正向行为及其限定核对
-/
def check_9b3e344dd748_32 : Rule :=
  ⟨"在城市道路上运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，", .duty, none, "采取", "密闭或者其他有效措施防止物料遗撒"⟩
theorem rule_9b3e344dd748_32 (e : Evidence) :
    review check_9b3e344dd748_32 e = .fulfilled ∨ review check_9b3e344dd748_32 e = .exercised ∨
      review check_9b3e344dd748_32 e = .prohibited ↔ occurred check_9b3e344dd748_32 e :=
  event_iff check_9b3e344dd748_32 e
example : tests check_9b3e344dd748_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第四条（节选）　城镇绿化应当纳入国民经济和社会发展规划，
正向行为及其限定核对
-/
def check_716b915a4f5e_4 : Rule :=
  ⟨"城镇绿化", .duty, none, "纳入", "国民经济和社会发展规划"⟩
theorem rule_716b915a4f5e_4 (e : Evidence) :
    review check_716b915a4f5e_4 e = .fulfilled ∨ review check_716b915a4f5e_4 e = .exercised ∨
      review check_716b915a4f5e_4 e = .prohibited ↔ occurred check_716b915a4f5e_4 e :=
  event_iff check_716b915a4f5e_4 e
example : tests check_716b915a4f5e_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第三十四条（节选）　报刊、广播、电视、互联网等媒体应当宣传文明行为典型事例，
正向行为及其限定核对
-/
def check_f609c299a580_34 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体", .duty, none, "宣传", "文明行为典型事例"⟩
theorem rule_f609c299a580_34 (e : Evidence) :
    review check_f609c299a580_34 e = .fulfilled ∨ review check_f609c299a580_34 e = .exercised ∨
      review check_f609c299a580_34 e = .prohibited ↔ occurred check_f609c299a580_34 e :=
  event_iff check_f609c299a580_34 e
example : tests check_f609c299a580_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第九条（节选）　任何组织和个人都应当保护樟子松及其保护设施，
正向行为及其限定核对
-/
def check_4df1c9f4b6f0_9 : Rule :=
  ⟨"任何组织和个人都", .duty, none, "保护", "樟子松及其保护设施"⟩
theorem rule_4df1c9f4b6f0_9 (e : Evidence) :
    review check_4df1c9f4b6f0_9 e = .fulfilled ∨ review check_4df1c9f4b6f0_9 e = .exercised ∨
      review check_4df1c9f4b6f0_9 e = .prohibited ↔ occurred check_4df1c9f4b6f0_9 e :=
  event_iff check_4df1c9f4b6f0_9 e
example : tests check_4df1c9f4b6f0_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第十二条（节选）　矿产资源开发应当达到开发利用方案中的开采回采率、采矿贫化率、选矿回收率和综合利用率等指标。
正向行为及其限定核对
-/
def check_9440267c77ff_12 : Rule :=
  ⟨"矿产资源开发", .duty, none, "达到", "开发利用方案中的开采回采率、采矿贫化率、选矿回收率和综合利用率等指标"⟩
theorem rule_9440267c77ff_12 (e : Evidence) :
    review check_9440267c77ff_12 e = .fulfilled ∨ review check_9440267c77ff_12 e = .exercised ∨
      review check_9440267c77ff_12 e = .prohibited ↔ occurred check_9440267c77ff_12 e :=
  event_iff check_9440267c77ff_12 e
example : tests check_9440267c77ff_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第二十七条（节选）　矿区环境应当保持清洁卫生，
正向行为及其限定核对
-/
def check_9440267c77ff_27 : Rule :=
  ⟨"矿区环境", .duty, none, "保持", "清洁卫生"⟩
theorem rule_9440267c77ff_27 (e : Evidence) :
    review check_9440267c77ff_27 e = .fulfilled ∨ review check_9440267c77ff_27 e = .exercised ∨
      review check_9440267c77ff_27 e = .prohibited ↔ occurred check_9440267c77ff_27 e :=
  event_iff check_9440267c77ff_27 e
example : tests check_9440267c77ff_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第六条（节选）　任何组织和个人都应当尊重非物质文化遗产代表性传承人，
正向行为及其限定核对
-/
def check_091e3df74af0_6 : Rule :=
  ⟨"任何组织和个人都", .duty, none, "尊重", "非物质文化遗产代表性传承人"⟩
theorem rule_091e3df74af0_6 (e : Evidence) :
    review check_091e3df74af0_6 e = .fulfilled ∨ review check_091e3df74af0_6 e = .exercised ∨
      review check_091e3df74af0_6 e = .prohibited ↔ occurred check_091e3df74af0_6 e :=
  event_iff check_091e3df74af0_6 e
example : tests check_091e3df74af0_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十二条（节选）　开展非物质文化遗产代表性传承人调查，应当征得调查对象的同意，
正向行为及其限定核对
-/
def check_091e3df74af0_22 : Rule :=
  ⟨"开展非物质文化遗产代表性传承人调查，", .duty, none, "征得", "调查对象的同意"⟩
theorem rule_091e3df74af0_22 (e : Evidence) :
    review check_091e3df74af0_22 e = .fulfilled ∨ review check_091e3df74af0_22 e = .exercised ∨
      review check_091e3df74af0_22 e = .prohibited ↔ occurred check_091e3df74af0_22 e :=
  event_iff check_091e3df74af0_22 e
example : tests check_091e3df74af0_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
