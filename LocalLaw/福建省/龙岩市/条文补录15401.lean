import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十五条（节选）　地方各级人民政府应当加强下列与农村人居环境治理有关的基础设施建设：（一）生活饮用水、电力、通信、排水设施；（二）公共厕所和生活垃圾、建筑垃圾、污水处理设施；（三）道路、桥涵、绿地、园林绿化设施；（四）农膜、秸秆、畜禽粪污、农药包装废弃物、病死畜禽处理设施；（五）其他与农村人居环境治理有关的基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_3599a8bb4526_15 : Rule :=
  ⟨"地方各级人民政府应当加强下列与农村人居环境治理有关的基础设施建设：", .candidate, ["生活饮用水、电力、通信、排水设施", "公共厕所和生活垃圾、建筑垃圾、污水处理设施", "道路、桥涵、绿地、园林绿化设施", "农膜、秸秆、畜禽粪污、农药包装废弃物、病死畜禽处理设施", "其他与农村人居环境治理有关的基础设施"]⟩
theorem rule_3599a8bb4526_15 (e : Evidence) :
    confirmed check_3599a8bb4526_15 e = true ↔ e.sameCase = true ∧ e.common check_3599a8bb4526_15.head = .yes ∧
      (∃ s ∈ check_3599a8bb4526_15.items, matched check_3599a8bb4526_15 e s = true) ∧
      (requiresAll check_3599a8bb4526_15.mode = true → ∀ s ∈ check_3599a8bb4526_15.items, accounted check_3599a8bb4526_15 e s = true) :=
  confirmed_iff check_3599a8bb4526_15 e
set_option maxRecDepth 4096 in
example : tests check_3599a8bb4526_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十四条（节选）　任何单位和个人不得实施影响垃圾治理的下列行为：（一）在非指定地点堆放、弃置、倾倒垃圾；（二）将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋；（三）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处置设施、场所或者改变其用途；（四）其他影响垃圾治理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_3599a8bb4526_34 : Rule :=
  ⟨"任何单位和个人不得实施影响垃圾治理的下列行为：", .prohibited, ["在非指定地点堆放、弃置、倾倒垃圾", "将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋", "擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处置设施、场所或者改变其用途", "其他影响垃圾治理的行为"]⟩
theorem rule_3599a8bb4526_34 (e : Evidence) :
    confirmed check_3599a8bb4526_34 e = true ↔ e.sameCase = true ∧ e.common check_3599a8bb4526_34.head = .yes ∧
      (∃ s ∈ check_3599a8bb4526_34.items, matched check_3599a8bb4526_34 e s = true) ∧
      (requiresAll check_3599a8bb4526_34.mode = true → ∀ s ∈ check_3599a8bb4526_34.items, accounted check_3599a8bb4526_34 e s = true) :=
  confirmed_iff check_3599a8bb4526_34 e
set_option maxRecDepth 4096 in
example : tests check_3599a8bb4526_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十五条（节选）　城市绿化养护管理按照下列规定分工负责：（一）公共绿地由城市绿化主管部门负责，尚未移交的，由建设单位负责；（二）学校、医院、企业等单位附属绿地由该单位负责；（三）住宅小区、商业、办公等区域内绿地由业主或者其委托的物业服务企业、养护管理单位负责；（四）生产绿地由经营单位负责；（五）收储、征收土地，建设项目用地范围内保留的绿地和树木，由收储、征收业主单位、建设单位负责；（六）铁路、公路、河道、水库等用地范围内的绿地和树木，以及城市规划区内的林地，由产权人或者有关主管部门负责；（七）其他绿地、零星树木，以及管护责任人不清或者有争议的绿地、树木，由绿地或树木所在地的人民政府确定的管理养护单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_27b322dc3cb1_25 : Rule :=
  ⟨"城市绿化养护管理按照下列规定分工负责：", .candidate, ["公共绿地由城市绿化主管部门负责，尚未移交的，由建设单位负责", "学校、医院、企业等单位附属绿地由该单位负责", "住宅小区、商业、办公等区域内绿地由业主或者其委托的物业服务企业、养护管理单位负责", "生产绿地由经营单位负责", "收储、征收土地，建设项目用地范围内保留的绿地和树木，由收储、征收业主单位、建设单位负责", "铁路、公路、河道、水库等用地范围内的绿地和树木，以及城市规划区内的林地，由产权人或者有关主管部门负责", "其他绿地、零星树木，以及管护责任人不清或者有争议的绿地、树木，由绿地或树木所在地的人民政府确定的管理养护单位负责"]⟩
theorem rule_27b322dc3cb1_25 (e : Evidence) :
    confirmed check_27b322dc3cb1_25 e = true ↔ e.sameCase = true ∧ e.common check_27b322dc3cb1_25.head = .yes ∧
      (∃ s ∈ check_27b322dc3cb1_25.items, matched check_27b322dc3cb1_25 e s = true) ∧
      (requiresAll check_27b322dc3cb1_25.mode = true → ∀ s ∈ check_27b322dc3cb1_25.items, accounted check_27b322dc3cb1_25 e s = true) :=
  confirmed_iff check_27b322dc3cb1_25 e
set_option maxRecDepth 4096 in
example : tests check_27b322dc3cb1_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十一条（节选）　市、县（市、区）、乡镇（街道）森林警长履行以下职责：（一）加强法治宣传，指导责任区域内民警开展治安巡护，维护林区社会治安稳定；（二）依法打击破坏森林和野生动植物资源等违法犯罪行为；（三）其他林长制工作相关职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_76674ea6bbe2_11 : Rule :=
  ⟨"市、县（市、区）、乡镇（街道）森林警长履行以下职责：", .role, ["加强法治宣传，指导责任区域内民警开展治安巡护，维护林区社会治安稳定", "依法打击破坏森林和野生动植物资源等违法犯罪行为", "其他林长制工作相关职责"]⟩
theorem rule_76674ea6bbe2_11 (e : Evidence) :
    confirmed check_76674ea6bbe2_11 e = true ↔ e.sameCase = true ∧ e.common check_76674ea6bbe2_11.head = .yes ∧
      (∃ s ∈ check_76674ea6bbe2_11.items, matched check_76674ea6bbe2_11 e s = true) ∧
      (requiresAll check_76674ea6bbe2_11.mode = true → ∀ s ∈ check_76674ea6bbe2_11.items, accounted check_76674ea6bbe2_11 e s = true) :=
  confirmed_iff check_76674ea6bbe2_11 e
set_option maxRecDepth 4096 in
example : tests check_76674ea6bbe2_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第三十六条（节选）　本条例中下列用语的含义：（一）户外广告，是指设置人为了发布商业性或者公益性广告，利用户外场地、空间或者建（构）筑物、移动设施等载体，设置的具有户外可视性且面向公共空间的灯箱、霓虹灯、电子显示装置、展示牌、实物造型或者其他设施；（二）招牌，是指设置人为了展示其名称、字号、商号、标识、地址、经营范围、法定代表人或者负责人、联系方式等基本信息，在其办公、生产经营场所的建（构）筑物外立面或者用地范围内，设置的标牌、匾额、指示牌、灯箱等设施；（三）大型户外广告，是指面积大于五平方米的电子显示装置，以及三十平方米以上的其他户外广告；（四）设置人，是指户外广告和招牌的所有权人、使用权人或者管理人。
连续编号分项核对·列举事项的分项归属
-/
def check_3da722b0da77_36 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["户外广告，是指设置人为了发布商业性或者公益性广告，利用户外场地、空间或者建（构）筑物、移动设施等载体，设置的具有户外可视性且面向公共空间的灯箱、霓虹灯、电子显示装置、展示牌、实物造型或者其他设施", "招牌，是指设置人为了展示其名称、字号、商号、标识、地址、经营范围、法定代表人或者负责人、联系方式等基本信息，在其办公、生产经营场所的建（构）筑物外立面或者用地范围内，设置的标牌、匾额、指示牌、灯箱等设施", "大型户外广告，是指面积大于五平方米的电子显示装置，以及三十平方米以上的其他户外广告", "设置人，是指户外广告和招牌的所有权人、使用权人或者管理人"]⟩
theorem rule_3da722b0da77_36 (e : Evidence) :
    confirmed check_3da722b0da77_36 e = true ↔ e.sameCase = true ∧ e.common check_3da722b0da77_36.head = .yes ∧
      (∃ s ∈ check_3da722b0da77_36.items, matched check_3da722b0da77_36 e s = true) ∧
      (requiresAll check_3da722b0da77_36.mode = true → ∀ s ∈ check_3da722b0da77_36.items, accounted check_3da722b0da77_36 e s = true) :=
  confirmed_iff check_3da722b0da77_36 e
set_option maxRecDepth 4096 in
example : tests check_3da722b0da77_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第十二条（节选）　公民应当自觉遵守下列市容环境卫生文明行为规范：（一）不随地吐痰、便溺；（二）不乱倒垃圾，不乱扔果皮、纸屑、烟蒂、食物残渣、塑料袋等杂物，不随意抛弃动物尸体；（三）不在临街建筑物的阳台和窗外堆放、吊挂有碍市容的物品；（四）不乱泼污水、乱排油烟；（五）不在医疗服务场所、教学活动场所、公共交通工具、公共电梯间和其他禁止吸烟的场所内吸烟；（六）不在建筑物、构筑物、城市道路、交通工具、户外场地等城市空间，擅自采取安装、悬挂、张贴、绘制、放送、投映等形式设立发布广告；（七）文明殡葬、祭奠，不随意焚烧、抛洒祭奠物品；（八）法律、法规规定的其他公共环境卫生文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_6e514d429798_12 : Rule :=
  ⟨"公民应当自觉遵守下列市容环境卫生文明行为规范：", .duty, ["不随地吐痰、便溺", "不乱倒垃圾，不乱扔果皮、纸屑、烟蒂、食物残渣、塑料袋等杂物，不随意抛弃动物尸体", "不在临街建筑物的阳台和窗外堆放、吊挂有碍市容的物品", "不乱泼污水、乱排油烟", "不在医疗服务场所、教学活动场所、公共交通工具、公共电梯间和其他禁止吸烟的场所内吸烟", "不在建筑物、构筑物、城市道路、交通工具、户外场地等城市空间，擅自采取安装、悬挂、张贴、绘制、放送、投映等形式设立发布广告", "文明殡葬、祭奠，不随意焚烧、抛洒祭奠物品", "法律、法规规定的其他公共环境卫生文明行为规范"]⟩
theorem rule_6e514d429798_12 (e : Evidence) :
    confirmed check_6e514d429798_12 e = true ↔ e.sameCase = true ∧ e.common check_6e514d429798_12.head = .yes ∧
      (∃ s ∈ check_6e514d429798_12.items, matched check_6e514d429798_12 e s = true) ∧
      (requiresAll check_6e514d429798_12.mode = true → ∀ s ∈ check_6e514d429798_12.items, accounted check_6e514d429798_12 e s = true) :=
  confirmed_iff check_6e514d429798_12 e
set_option maxRecDepth 4096 in
example : tests check_6e514d429798_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十三条（节选）　在水土流失区内，禁止下列行为：（一）非抚育性、更新性采伐和破坏水土保持林以及与水土保持相关的植被；（二）在二十五度以上陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物;（三）全坡面开垦、顺坡开垦耕种等不合理的开发生产活动；（四）开垦、开发、占用和破坏植物保护带；（五）在崩塌、滑坡危险区、泥石流易发区和法律、法规禁止的其他区域，从事与治理工程无关的挖砂、取土、采石、挖土洗砂和其他可能造成水土流失的活动；（六）法律、法规规定在水土流失区内的其他禁止行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_02ca895d971c_13 : Rule :=
  ⟨"在水土流失区内，禁止下列行为：", .prohibited, ["非抚育性、更新性采伐和破坏水土保持林以及与水土保持相关的植被", "在二十五度以上陡坡地和饮用水水源一级保护区的山坡地开垦种植农作物", "全坡面开垦、顺坡开垦耕种等不合理的开发生产活动", "开垦、开发、占用和破坏植物保护带", "在崩塌、滑坡危险区、泥石流易发区和法律、法规禁止的其他区域，从事与治理工程无关的挖砂、取土、采石、挖土洗砂和其他可能造成水土流失的活动", "法律、法规规定在水土流失区内的其他禁止行为"]⟩
theorem rule_02ca895d971c_13 (e : Evidence) :
    confirmed check_02ca895d971c_13 e = true ↔ e.sameCase = true ∧ e.common check_02ca895d971c_13.head = .yes ∧
      (∃ s ∈ check_02ca895d971c_13.items, matched check_02ca895d971c_13 e s = true) ∧
      (requiresAll check_02ca895d971c_13.mode = true → ∀ s ∈ check_02ca895d971c_13.items, accounted check_02ca895d971c_13 e s = true) :=
  confirmed_iff check_02ca895d971c_13 e
set_option maxRecDepth 4096 in
example : tests check_02ca895d971c_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
