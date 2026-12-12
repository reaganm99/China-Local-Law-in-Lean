import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第十八条（节选）　市、区人民政府应当组织社会力量开展维护城市市容活动，清除城市中的违法广告。
并列两项任务
-/
def check_966d6c2c0b57_18 : Rule := ⟨"市、区人民政府", "组织社会力量开展维护城市市容活动", "清除城市中的违法广告", []⟩
theorem rule_966d6c2c0b57_18 (x : Record) :
    review check_966d6c2c0b57_18 x = .missing ↔ gap check_966d6c2c0b57_18 x :=
  missing_iff check_966d6c2c0b57_18 x
example : tests check_966d6c2c0b57_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十七条（节选）　市、区人民政府应当制定相应措施，加强对供水、供电、供气、供热、电信、公交、市政等公共基础设施产权单位的监督指导。
并列两项任务
-/
def check_042c20f82110_17 : Rule := ⟨"市、区人民政府", "制定相应措施", "加强对供水、供电、供气、供热、电信、公交、市政等公共基础设施产权单位的监督指导", []⟩
theorem rule_042c20f82110_17 (x : Record) :
    review check_042c20f82110_17 x = .missing ↔ gap check_042c20f82110_17 x :=
  missing_iff check_042c20f82110_17 x
example : tests check_042c20f82110_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第八条（节选）　业主大会、业主委员会应当组织、督促业主、物业使用人、物业服务人遵守消防安全管理规定，监督落实防火安全公约和物业服务合同约定的消防安全事项，配合乡镇人民政府、街道办事处及村民委员会、居民委员会等做好消防安全工作。
并列三项任务
-/
def check_2fd8bc6eea64_8 : Rule := ⟨"业主大会、业主委员会", "组织、督促业主、物业使用人、物业服务人遵守消防安全管理规定", "监督落实防火安全公约和物业服务合同约定的消防安全事项", ["配合乡镇人民政府、街道办事处及村民委员会、居民委员会等做好消防安全工作"]⟩
theorem rule_2fd8bc6eea64_8 (x : Record) :
    review check_2fd8bc6eea64_8 x = .missing ↔ gap check_2fd8bc6eea64_8 x :=
  missing_iff check_2fd8bc6eea64_8 x
example : tests check_2fd8bc6eea64_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立健全综合整治、协调联动等工作机制，组织开展联合执法、重点监管等工作。
并列两项任务
-/
def check_bc323a212755_29 : Rule := ⟨"市、县（市、区）人民政府", "建立健全综合整治、协调联动等工作机制", "组织开展联合执法、重点监管等工作", []⟩
theorem rule_bc323a212755_29 (x : Record) :
    review check_bc323a212755_29 x = .missing ↔ gap check_bc323a212755_29 x :=
  missing_iff check_bc323a212755_29 x
example : tests check_bc323a212755_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强海绵城市建设管理，建立健全海绵城市建设管理机制，协调解决海绵城市建设管理工作中的重大问题。
并列三项任务
-/
def check_521d6bdf6a3e_4 : Rule := ⟨"市、县（市、区）人民政府", "加强海绵城市建设管理", "建立健全海绵城市建设管理机制", ["协调解决海绵城市建设管理工作中的重大问题"]⟩
theorem rule_521d6bdf6a3e_4 (x : Record) :
    review check_521d6bdf6a3e_4 x = .missing ↔ gap check_521d6bdf6a3e_4 x :=
  missing_iff check_521d6bdf6a3e_4 x
example : tests check_521d6bdf6a3e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励、支持、推广应用先进适用的技术、工艺、设备和材料，发挥科学技术在海绵城市建设管理中的支撑作用。
并列两项任务
-/
def check_521d6bdf6a3e_7 : Rule := ⟨"市、县（市、区）人民政府", "鼓励、支持、推广应用先进适用的技术、工艺、设备和材料", "发挥科学技术在海绵城市建设管理中的支撑作用", []⟩
theorem rule_521d6bdf6a3e_7 (x : Record) :
    review check_521d6bdf6a3e_7 x = .missing ↔ gap check_521d6bdf6a3e_7 x :=
  missing_iff check_521d6bdf6a3e_7 x
example : tests check_521d6bdf6a3e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立生态文明建设公众参与制度，鼓励公民、法人和其他组织参与生态文明建设，并保障其知情权、参与权和监督权。
并列三项任务
-/
def check_5aec7c0eed10_6 : Rule := ⟨"市、县（市、区）人民政府", "建立生态文明建设公众参与制度", "鼓励公民、法人和其他组织参与生态文明建设", ["并保障其知情权、参与权和监督权"]⟩
theorem rule_5aec7c0eed10_6 (x : Record) :
    review check_5aec7c0eed10_6 x = .missing ↔ gap check_5aec7c0eed10_6 x :=
  missing_iff check_5aec7c0eed10_6 x
example : tests check_5aec7c0eed10_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加大农业面源污染防治力度，开展农业节肥节药。
并列两项任务
-/
def check_5aec7c0eed10_21 : Rule := ⟨"市、县（市、区）人民政府", "加大农业面源污染防治力度", "开展农业节肥节药", []⟩
theorem rule_5aec7c0eed10_21 (x : Record) :
    review check_5aec7c0eed10_21 x = .missing ↔ gap check_5aec7c0eed10_21 x :=
  missing_iff check_5aec7c0eed10_21 x
example : tests check_5aec7c0eed10_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强城乡人居环境综合治理和城市精细化管理，完善污水、垃圾分类处理等环境卫生设施，推动建设畜禽、宠物尸体和医疗废物等无害化集中处置设施；
并列三项任务
-/
def check_5aec7c0eed10_24 : Rule := ⟨"市、县（市、区）人民政府", "加强城乡人居环境综合治理和城市精细化管理", "完善污水、垃圾分类处理等环境卫生设施", ["推动建设畜禽、宠物尸体和医疗废物等无害化集中处置设施"]⟩
theorem rule_5aec7c0eed10_24 (x : Record) :
    review check_5aec7c0eed10_24 x = .missing ↔ gap check_5aec7c0eed10_24 x :=
  missing_iff check_5aec7c0eed10_24 x
example : tests check_5aec7c0eed10_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强生态文化建设，开展生态文明宣传，普及生态文明知识，倡导生态文明行为，提高全社会生态文明意识。
并列五项任务
-/
def check_5aec7c0eed10_25 : Rule := ⟨"市、县（市、区）人民政府", "加强生态文化建设", "开展生态文明宣传", ["普及生态文明知识", "倡导生态文明行为", "提高全社会生态文明意识"]⟩
theorem rule_5aec7c0eed10_25 (x : Record) :
    review check_5aec7c0eed10_25 x = .missing ↔ gap check_5aec7c0eed10_25 x :=
  missing_iff check_5aec7c0eed10_25 x
example : tests check_5aec7c0eed10_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立科学有效的生态环境风险防范体系和突发环境事件应急机制，制定生态环境突发事件应急预案，完善应急处置措施。
并列三项任务
-/
def check_5aec7c0eed10_32 : Rule := ⟨"市、县（市、区）人民政府", "建立科学有效的生态环境风险防范体系和突发环境事件应急机制", "制定生态环境突发事件应急预案", ["完善应急处置措施"]⟩
theorem rule_5aec7c0eed10_32 (x : Record) :
    review check_5aec7c0eed10_32 x = .missing ↔ gap check_5aec7c0eed10_32 x :=
  missing_iff check_5aec7c0eed10_32 x
example : tests check_5aec7c0eed10_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
