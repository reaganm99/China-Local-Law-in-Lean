import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第三条（节选）　市人大常委会代表工作机构负责全市人大代表联络站的指导和监督工作。
直接负责事项
-/
def check_599152f2ac93_3 : Rule := ⟨.direct, "市人大常委会代表工作机构", "全市人大代表联络站的指导和监督工作"⟩
theorem rule_599152f2ac93_3 (x : Record) :
    assess check_599152f2ac93_3 x = .missing ↔
      x.inScope check_599152f2ac93_3.office check_599152f2ac93_3.matter = .yes ∧
      allocation check_599152f2ac93_3 x = .yes ∧ x.performed check_599152f2ac93_3.office check_599152f2ac93_3.matter = .no :=
  missing_iff _ _
example : tests check_599152f2ac93_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第五条（节选）　优化营商环境工作的主管部门负责本行政区域内优化涉企服务工作的统筹协调、服务指导和督促考核。
直接负责事项
-/
def check_99ca78556179_5 : Rule := ⟨.direct, "优化营商环境工作的主管部门", "本行政区域内优化涉企服务工作的统筹协调、服务指导和督促考核"⟩
theorem rule_99ca78556179_5 (x : Record) :
    assess check_99ca78556179_5 x = .missing ↔
      x.inScope check_99ca78556179_5.office check_99ca78556179_5.matter = .yes ∧
      allocation check_99ca78556179_5 x = .yes ∧ x.performed check_99ca78556179_5.office check_99ca78556179_5.matter = .no :=
  missing_iff _ _
example : tests check_99ca78556179_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第四条（节选）　乡（镇）人民政府负责本行政区域内宅基地用地审批,以及农村住房建设管理和监督工作。
直接负责事项
-/
def check_b7005fb61a04_4 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内宅基地用地审批,以及农村住房建设管理和监督工作"⟩
theorem rule_b7005fb61a04_4 (x : Record) :
    assess check_b7005fb61a04_4 x = .missing ↔
      x.inScope check_b7005fb61a04_4.office check_b7005fb61a04_4.matter = .yes ∧
      allocation check_b7005fb61a04_4 x = .yes ∧ x.performed check_b7005fb61a04_4.office check_b7005fb61a04_4.matter = .no :=
  missing_iff _ _
example : tests check_b7005fb61a04_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第五条（节选）　自然资源和规划主管部门负责农村住房规划管理、不动产登记等有关工作。
直接负责事项
-/
def check_b7005fb61a04_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "农村住房规划管理、不动产登记等有关工作"⟩
theorem rule_b7005fb61a04_5 (x : Record) :
    assess check_b7005fb61a04_5 x = .missing ↔
      x.inScope check_b7005fb61a04_5.office check_b7005fb61a04_5.matter = .yes ∧
      allocation check_b7005fb61a04_5 x = .yes ∧ x.performed check_b7005fb61a04_5.office check_b7005fb61a04_5.matter = .no :=
  missing_iff _ _
example : tests check_b7005fb61a04_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第六条（节选）　文化旅游主管部门负责南孔文化传承发展以及南孔文化旅游资源的整合、开发、利用等工作。
直接负责事项
-/
def check_a7216d840af1_6 : Rule := ⟨.direct, "文化旅游主管部门", "南孔文化传承发展以及南孔文化旅游资源的整合、开发、利用等工作"⟩
theorem rule_a7216d840af1_6 (x : Record) :
    assess check_a7216d840af1_6 x = .missing ↔
      x.inScope check_a7216d840af1_6.office check_a7216d840af1_6.matter = .yes ∧
      allocation check_a7216d840af1_6 x = .yes ∧ x.performed check_a7216d840af1_6.office check_a7216d840af1_6.matter = .no :=
  missing_iff _ _
example : tests check_a7216d840af1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第七条（节选）　南孔文化发展工作机构负责南孔文化资源普查、整理、名录管理以及南孔文化研究、传播、交流等工作。
直接负责事项
-/
def check_a7216d840af1_7 : Rule := ⟨.direct, "南孔文化发展工作机构", "南孔文化资源普查、整理、名录管理以及南孔文化研究、传播、交流等工作"⟩
theorem rule_a7216d840af1_7 (x : Record) :
    assess check_a7216d840af1_7 x = .missing ↔
      x.inScope check_a7216d840af1_7.office check_a7216d840af1_7.matter = .yes ∧
      allocation check_a7216d840af1_7 x = .yes ∧ x.performed check_a7216d840af1_7.office check_a7216d840af1_7.matter = .no :=
  missing_iff _ _
example : tests check_a7216d840af1_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第六条（节选）　住房和城乡建设部门负责本行政区域内历史文化街区的申报、保护规划的编制与实施、监督检查等具体工作。
直接负责事项
-/
def check_4b0f51f78fb4_6 : Rule := ⟨.direct, "住房和城乡建设部门", "本行政区域内历史文化街区的申报、保护规划的编制与实施、监督检查等具体工作"⟩
theorem rule_4b0f51f78fb4_6 (x : Record) :
    assess check_4b0f51f78fb4_6 x = .missing ↔
      x.inScope check_4b0f51f78fb4_6.office check_4b0f51f78fb4_6.matter = .yes ∧
      allocation check_4b0f51f78fb4_6 x = .yes ∧ x.performed check_4b0f51f78fb4_6.office check_4b0f51f78fb4_6.matter = .no :=
  missing_iff _ _
example : tests check_4b0f51f78fb4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第五条（节选）　市、县（市、区）体育主管部门负责本行政区域内围棋发展振兴以及相关活动的监督管理等工作。
直接负责事项
-/
def check_1c458dddcc82_5 : Rule := ⟨.direct, "市、县（市、区）体育主管部门", "本行政区域内围棋发展振兴以及相关活动的监督管理等工作"⟩
theorem rule_1c458dddcc82_5 (x : Record) :
    assess check_1c458dddcc82_5 x = .missing ↔
      x.inScope check_1c458dddcc82_5.office check_1c458dddcc82_5.matter = .yes ∧
      allocation check_1c458dddcc82_5 x = .yes ∧ x.performed check_1c458dddcc82_5.office check_1c458dddcc82_5.matter = .no :=
  missing_iff _ _
example : tests check_1c458dddcc82_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第四条（节选）　市、县（市、区）城乡网格化服务管理工作主管部门负责统筹组织、协调、指导、监督城乡网格化服务管理工作。
直接负责事项
-/
def check_5846782de0c8_4 : Rule := ⟨.direct, "市、县（市、区）城乡网格化服务管理工作主管部门", "统筹组织、协调、指导、监督城乡网格化服务管理工作"⟩
theorem rule_5846782de0c8_4 (x : Record) :
    assess check_5846782de0c8_4 x = .missing ↔
      x.inScope check_5846782de0c8_4.office check_5846782de0c8_4.matter = .yes ∧
      allocation check_5846782de0c8_4 x = .yes ∧ x.performed check_5846782de0c8_4.office check_5846782de0c8_4.matter = .no :=
  missing_iff _ _
example : tests check_5846782de0c8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第四条（节选）　发展和改革、住房和城乡建设、公安、财政、自然资源和规划、市场监督管理、交通运输、卫生健康、生态环境、民政等部门按照各自职责，共同做好市容和环境卫生管理的相关工作。
职责分工事项
-/
def check_982e4f2c8726_4 : Rule := ⟨.allocated, "发展和改革、住房和城乡建设、公安、财政、自然资源和规划、市场监督管理、交通运输、卫生健康、生态环境、民政等部门", "共同做好市容和环境卫生管理的相关工作"⟩
theorem rule_982e4f2c8726_4 (x : Record) :
    assess check_982e4f2c8726_4 x = .missing ↔
      x.inScope check_982e4f2c8726_4.office check_982e4f2c8726_4.matter = .yes ∧
      allocation check_982e4f2c8726_4 x = .yes ∧ x.performed check_982e4f2c8726_4.office check_982e4f2c8726_4.matter = .no :=
  missing_iff _ _
example : tests check_982e4f2c8726_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第六条（节选）　生态环境主管部门负责本行政区域内工业固体废物污染防治的统一监督管理工作。
直接负责事项
-/
def check_411f5f8d79e5_6 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内工业固体废物污染防治的统一监督管理工作"⟩
theorem rule_411f5f8d79e5_6 (x : Record) :
    assess check_411f5f8d79e5_6 x = .missing ↔
      x.inScope check_411f5f8d79e5_6.office check_411f5f8d79e5_6.matter = .yes ∧
      allocation check_411f5f8d79e5_6 x = .yes ∧ x.performed check_411f5f8d79e5_6.office check_411f5f8d79e5_6.matter = .no :=
  missing_iff _ _
example : tests check_411f5f8d79e5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、林业、生态环境、交通运输、综合行政执法、气象等有关部门按照各自职责，做好海绵城市建设管理有关工作。
职责分工事项
-/
def check_bf81089d071e_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、林业、生态环境、交通运输、综合行政执法、气象等有关部门", "做好海绵城市建设管理有关工作"⟩
theorem rule_bf81089d071e_5 (x : Record) :
    assess check_bf81089d071e_5 x = .missing ↔
      x.inScope check_bf81089d071e_5.office check_bf81089d071e_5.matter = .yes ∧
      allocation check_bf81089d071e_5 x = .yes ∧ x.performed check_bf81089d071e_5.office check_bf81089d071e_5.matter = .no :=
  missing_iff _ _
example : tests check_bf81089d071e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第三条（节选）　自然资源和规划、市场监督管理、生态环境、综合行政执法、交通运输、文化旅游、教育等部门按照各自职责，共同做好烟花爆竹管理相关工作。
职责分工事项
-/
def check_b17fc38c2c0d_3 : Rule := ⟨.allocated, "自然资源和规划、市场监督管理、生态环境、综合行政执法、交通运输、文化旅游、教育等部门", "共同做好烟花爆竹管理相关工作"⟩
theorem rule_b17fc38c2c0d_3 (x : Record) :
    assess check_b17fc38c2c0d_3 x = .missing ↔
      x.inScope check_b17fc38c2c0d_3.office check_b17fc38c2c0d_3.matter = .yes ∧
      allocation check_b17fc38c2c0d_3 x = .yes ∧ x.performed check_b17fc38c2c0d_3.office check_b17fc38c2c0d_3.matter = .no :=
  missing_iff _ _
example : tests check_b17fc38c2c0d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第四条（节选）　市、县（市、区）特种设备安全监督管理部门负责本辖区内的电梯安全监督管理工作。
直接负责事项
-/
def check_3bfcc3faa787_4 : Rule := ⟨.direct, "市、县（市、区）特种设备安全监督管理部门", "本辖区内的电梯安全监督管理工作"⟩
theorem rule_3bfcc3faa787_4 (x : Record) :
    assess check_3bfcc3faa787_4 x = .missing ↔
      x.inScope check_3bfcc3faa787_4.office check_3bfcc3faa787_4.matter = .yes ∧
      allocation check_3bfcc3faa787_4 x = .yes ∧ x.performed check_3bfcc3faa787_4.office check_3bfcc3faa787_4.matter = .no :=
  missing_iff _ _
example : tests check_3bfcc3faa787_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第五条（节选）　生态环境、统计、经济和信息化、交通运输、住房和城乡建设、农业农村、林业、市场监督管理等部门按照各自职责做好碳账户建设和应用相关工作。
职责分工事项
-/
def check_4d16a80d1738_5 : Rule := ⟨.allocated, "生态环境、统计、经济和信息化、交通运输、住房和城乡建设、农业农村、林业、市场监督管理等部门", "做好碳账户建设和应用相关工作"⟩
theorem rule_4d16a80d1738_5 (x : Record) :
    assess check_4d16a80d1738_5 x = .missing ↔
      x.inScope check_4d16a80d1738_5.office check_4d16a80d1738_5.matter = .yes ∧
      allocation check_4d16a80d1738_5 x = .yes ∧ x.performed check_4d16a80d1738_5.office check_4d16a80d1738_5.matter = .no :=
  missing_iff _ _
example : tests check_4d16a80d1738_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十五条（节选）　科学技术、经济和信息化、生态环境、应急管理等主管部门应当按照各自职责完善有关工作机制。
职责分工事项
-/
def check_0cd8da420cc0_25 : Rule := ⟨.allocated, "科学技术、经济和信息化、生态环境、应急管理等主管部门", "完善有关工作机制"⟩
theorem rule_0cd8da420cc0_25 (x : Record) :
    assess check_0cd8da420cc0_25 x = .missing ↔
      x.inScope check_0cd8da420cc0_25.office check_0cd8da420cc0_25.matter = .yes ∧
      allocation check_0cd8da420cc0_25 x = .yes ∧ x.performed check_0cd8da420cc0_25.office check_0cd8da420cc0_25.matter = .no :=
  missing_iff _ _
example : tests check_0cd8da420cc0_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第三十条（节选）　教育、卫生健康、人力资源社会保障、住房和城乡建设等主管部门应当按照各自职责，落实科创平台高层次科学技术人才子女教育、医疗保健、住房支持以及创新创业等方面相关政策和待遇。
职责分工事项
-/
def check_0cd8da420cc0_30 : Rule := ⟨.allocated, "教育、卫生健康、人力资源社会保障、住房和城乡建设等主管部门", "落实科创平台高层次科学技术人才子女教育、医疗保健、住房支持以及创新创业等方面相关政策和待遇"⟩
theorem rule_0cd8da420cc0_30 (x : Record) :
    assess check_0cd8da420cc0_30 x = .missing ↔
      x.inScope check_0cd8da420cc0_30.office check_0cd8da420cc0_30.matter = .yes ∧
      allocation check_0cd8da420cc0_30 x = .yes ∧ x.performed check_0cd8da420cc0_30.office check_0cd8da420cc0_30.matter = .no :=
  missing_iff _ _
example : tests check_0cd8da420cc0_30 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第五条（节选）　市、县（市、区）教育行政部门负责本行政区域内校企合作的统筹协调、规划指导、综合管理和服务保障等工作。
直接负责事项
-/
def check_0bf9c85e0836_5 : Rule := ⟨.direct, "市、县（市、区）教育行政部门", "本行政区域内校企合作的统筹协调、规划指导、综合管理和服务保障等工作"⟩
theorem rule_0bf9c85e0836_5 (x : Record) :
    assess check_0bf9c85e0836_5 x = .missing ↔
      x.inScope check_0bf9c85e0836_5.office check_0bf9c85e0836_5.matter = .yes ∧
      allocation check_0bf9c85e0836_5 x = .yes ∧ x.performed check_0bf9c85e0836_5.office check_0bf9c85e0836_5.matter = .no :=
  missing_iff _ _
example : tests check_0bf9c85e0836_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内餐厨垃圾管理工作的领导和组织协调。
直接负责事项
-/
def check_63cf93276334_4 : Rule := ⟨.direct, "市、县（市、区）人民政府", "本行政区域内餐厨垃圾管理工作的领导和组织协调"⟩
theorem rule_63cf93276334_4 (x : Record) :
    assess check_63cf93276334_4 x = .missing ↔
      x.inScope check_63cf93276334_4.office check_63cf93276334_4.matter = .yes ∧
      allocation check_63cf93276334_4 x = .yes ∧ x.performed check_63cf93276334_4.office check_63cf93276334_4.matter = .no :=
  missing_iff _ _
example : tests check_63cf93276334_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第五条（节选）　环境卫生主管部门负责餐厨垃圾投放、收运、处置的监督管理工作。
直接负责事项
-/
def check_63cf93276334_5 : Rule := ⟨.direct, "环境卫生主管部门", "餐厨垃圾投放、收运、处置的监督管理工作"⟩
theorem rule_63cf93276334_5 (x : Record) :
    assess check_63cf93276334_5 x = .missing ↔
      x.inScope check_63cf93276334_5.office check_63cf93276334_5.matter = .yes ∧
      allocation check_63cf93276334_5 x = .yes ∧ x.performed check_63cf93276334_5.office check_63cf93276334_5.matter = .no :=
  missing_iff _ _
example : tests check_63cf93276334_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
