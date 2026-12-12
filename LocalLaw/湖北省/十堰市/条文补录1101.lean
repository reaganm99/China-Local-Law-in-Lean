import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立执法责任清单制度，强化执法部门进小区责任制落实。
并列两项任务
-/
def check_2c1429b4073b_6 : Rule := ⟨"市、县（市、区）人民政府", "建立执法责任清单制度", "强化执法部门进小区责任制落实", []⟩
theorem rule_2c1429b4073b_6 (x : Record) :
    review check_2c1429b4073b_6 x = .missing ↔ gap check_2c1429b4073b_6 x :=
  missing_iff check_2c1429b4073b_6 x
example : tests check_2c1429b4073b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第五十条（节选）　物业服务人应当加强物业区域内养犬行为的监督，及时制止违法违规养犬行为。
并列两项任务
-/
def check_2c1429b4073b_50 : Rule := ⟨"物业服务人", "加强物业区域内养犬行为的监督", "及时制止违法违规养犬行为", []⟩
theorem rule_2c1429b4073b_50 (x : Record) :
    review check_2c1429b4073b_50 x = .missing ↔ gap check_2c1429b4073b_50 x :=
  missing_iff check_2c1429b4073b_50 x
example : tests check_2c1429b4073b_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立与农业面源污染防治任务相适应的财政投入保障制度，引导社会资本参与农业面源污染防治工作。
并列两项任务
-/
def check_2fa121d39c19_5 : Rule := ⟨"市、县（市、区）人民政府", "建立与农业面源污染防治任务相适应的财政投入保障制度", "引导社会资本参与农业面源污染防治工作", []⟩
theorem rule_2fa121d39c19_5 (x : Record) :
    review check_2fa121d39c19_5 x = .missing ↔ gap check_2fa121d39c19_5 x :=
  missing_iff check_2fa121d39c19_5 x
example : tests check_2fa121d39c19_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第九条（节选）　县（市、区）人民政府应当采取扶持措施，培育壮大辖区内以畜禽养殖废弃物为原料生产有机肥的市场主体，引导肥料使用者科学施用生物有机肥、缓控释肥料等新型肥料，推进化肥减量。
并列四项任务
-/
def check_2fa121d39c19_9 : Rule := ⟨"县（市、区）人民政府", "采取扶持措施", "培育壮大辖区内以畜禽养殖废弃物为原料生产有机肥的市场主体", ["引导肥料使用者科学施用生物有机肥、缓控释肥料等新型肥料", "推进化肥减量"]⟩
theorem rule_2fa121d39c19_9 (x : Record) :
    review check_2fa121d39c19_9 x = .missing ↔ gap check_2fa121d39c19_9 x :=
  missing_iff check_2fa121d39c19_9 x
example : tests check_2fa121d39c19_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立农业面源污染防治联席会议制度，统筹协调农业面源污染防治重大问题，研究部署信息共享、联合执法、应急预警、善后处理等工作。
并列三项任务
-/
def check_2fa121d39c19_25 : Rule := ⟨"市、县（市、区）人民政府", "建立农业面源污染防治联席会议制度", "统筹协调农业面源污染防治重大问题", ["研究部署信息共享、联合执法、应急预警、善后处理等工作"]⟩
theorem rule_2fa121d39c19_25 (x : Record) :
    review check_2fa121d39c19_25 x = .missing ↔ gap check_2fa121d39c19_25 x :=
  missing_iff check_2fa121d39c19_25 x
example : tests check_2fa121d39c19_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立燃气安全管理工作联席会议制度，统筹协调燃气安全管理工作重大问题，研究部署信息共享、安全检查、联合执法、应急处置、善后处理等工作。
并列三项任务
-/
def check_0a8b83b4af27_6 : Rule := ⟨"市、县（市、区）人民政府", "建立燃气安全管理工作联席会议制度", "统筹协调燃气安全管理工作重大问题", ["研究部署信息共享、安全检查、联合执法、应急处置、善后处理等工作"]⟩
theorem rule_0a8b83b4af27_6 (x : Record) :
    review check_0a8b83b4af27_6 x = .missing ↔ gap check_0a8b83b4af27_6 x :=
  missing_iff check_0a8b83b4af27_6 x
example : tests check_0a8b83b4af27_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十二条（节选）　市、县（市、区）人民政府应当建立政府统筹、燃气经营者实施、齐抓共管的市政燃气管道等老化更新改造工作机制，加大市政燃气管道等老化更新改造推进力度。
并列两项任务
-/
def check_0a8b83b4af27_12 : Rule := ⟨"市、县（市、区）人民政府", "建立政府统筹、燃气经营者实施、齐抓共管的市政燃气管道等老化更新改造工作机制", "加大市政燃气管道等老化更新改造推进力度", []⟩
theorem rule_0a8b83b4af27_12 (x : Record) :
    review check_0a8b83b4af27_12 x = .missing ↔ gap check_0a8b83b4af27_12 x :=
  missing_iff check_0a8b83b4af27_12 x
example : tests check_0a8b83b4af27_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第四十三条（节选）　市、县（市、区）燃气主管部门应当建立举报投诉制度，公开举报方式和途径，受理有关燃气安全管理、经营服务等方面的举报投诉并及时处理。
并列三项任务
-/
def check_0a8b83b4af27_43 : Rule := ⟨"市、县（市、区）燃气主管部门", "建立举报投诉制度", "公开举报方式和途径", ["受理有关燃气安全管理、经营服务等方面的举报投诉并及时处理"]⟩
theorem rule_0a8b83b4af27_43 (x : Record) :
    review check_0a8b83b4af27_43 x = .missing ↔ gap check_0a8b83b4af27_43 x :=
  missing_iff check_0a8b83b4af27_43 x
example : tests check_0a8b83b4af27_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当编制重点流域、河流、水库的水生态环境保护及水土保持规划，实施神定河、泗河、犟河、剑河、官山河、堵河、天河等流域综合整治。
并列两项任务
-/
def check_c55f873407d4_11 : Rule := ⟨"市、县（市、区）人民政府", "编制重点流域、河流、水库的水生态环境保护及水土保持规划", "实施神定河、泗河、犟河、剑河、官山河、堵河、天河等流域综合整治", []⟩
theorem rule_c55f873407d4_11 (x : Record) :
    review check_c55f873407d4_11 x = .missing ↔ gap check_c55f873407d4_11 x :=
  missing_iff check_c55f873407d4_11 x
example : tests check_c55f873407d4_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当制定水资源开发利用总量、用水效率控制和水功能区限制纳污红线，建立水资源水环境承载能力监测预警机制。
并列两项任务
-/
def check_c55f873407d4_12 : Rule := ⟨"市、县（市、区）人民政府", "制定水资源开发利用总量、用水效率控制和水功能区限制纳污红线", "建立水资源水环境承载能力监测预警机制", []⟩
theorem rule_c55f873407d4_12 (x : Record) :
    review check_c55f873407d4_12 x = .missing ↔ gap check_c55f873407d4_12 x :=
  missing_iff check_c55f873407d4_12 x
example : tests check_c55f873407d4_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第十四条（节选）　农业主管部门应当加强农业面源污染防治，实行农药化肥减量化，加强农药、肥料、种子、饲料、农膜等废弃包装物的回收和集中处置，依法查处违法使用剧毒、高毒、高残留农药的行为。
并列四项任务
-/
def check_c55f873407d4_14 : Rule := ⟨"农业主管部门", "加强农业面源污染防治", "实行农药化肥减量化", ["加强农药、肥料、种子、饲料、农膜等废弃包装物的回收和集中处置", "依法查处违法使用剧毒、高毒、高残留农药的行为"]⟩
theorem rule_c55f873407d4_14 (x : Record) :
    review check_c55f873407d4_14 x = .missing ↔ gap check_c55f873407d4_14 x :=
  missing_iff check_c55f873407d4_14 x
example : tests check_c55f873407d4_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强自然保护地的保护，维护生态系统的完整性。
并列两项任务
-/
def check_c55f873407d4_18 : Rule := ⟨"市、县（市、区）人民政府", "加强自然保护地的保护", "维护生态系统的完整性", []⟩
theorem rule_c55f873407d4_18 (x : Record) :
    review check_c55f873407d4_18 x = .missing ↔ gap check_c55f873407d4_18 x :=
  missing_iff check_c55f873407d4_18 x
example : tests check_c55f873407d4_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立餐厨垃圾资源化利用和无害化处理制度，实行餐厨垃圾统一收集、集中定点处理。
并列两项任务
-/
def check_c55f873407d4_23 : Rule := ⟨"市、县（市、区）人民政府", "建立餐厨垃圾资源化利用和无害化处理制度", "实行餐厨垃圾统一收集、集中定点处理", []⟩
theorem rule_c55f873407d4_23 (x : Record) :
    review check_c55f873407d4_23 x = .missing ↔ gap check_c55f873407d4_23 x :=
  missing_iff check_c55f873407d4_23 x
example : tests check_c55f873407d4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当加强生态文明宣传，普及生态文明知识，倡导生态文明行为，提高全社会的生态文明意识。
并列四项任务
-/
def check_c55f873407d4_34 : Rule := ⟨"市、县（市、区）人民政府", "加强生态文明宣传", "普及生态文明知识", ["倡导生态文明行为", "提高全社会的生态文明意识"]⟩
theorem rule_c55f873407d4_34 (x : Record) :
    review check_c55f873407d4_34 x = .missing ↔ gap check_c55f873407d4_34 x :=
  missing_iff check_c55f873407d4_34 x
example : tests check_c55f873407d4_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当加大生态文明建设的财政支持力度，设立生态文明建设专项资金。
并列两项任务
-/
def check_c55f873407d4_44 : Rule := ⟨"市、县（市、区）人民政府", "加大生态文明建设的财政支持力度", "设立生态文明建设专项资金", []⟩
theorem rule_c55f873407d4_44 (x : Record) :
    review check_c55f873407d4_44 x = .missing ↔ gap check_c55f873407d4_44 x :=
  missing_iff check_c55f873407d4_44 x
example : tests check_c55f873407d4_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
