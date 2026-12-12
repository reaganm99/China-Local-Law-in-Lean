import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十三条（节选）　市、县（市、区）人民政府应当推进乡村旅游智慧服务平台建设，建立乡村旅游信息和数据共享机制，完善乡村旅游预警机制。
并列三项任务
-/
def check_35e5170346a1_13 : Rule := ⟨"市、县（市、区）人民政府", "推进乡村旅游智慧服务平台建设", "建立乡村旅游信息和数据共享机制", ["完善乡村旅游预警机制"]⟩
theorem rule_35e5170346a1_13 (x : Record) :
    review check_35e5170346a1_13 x = .missing ↔ gap check_35e5170346a1_13 x :=
  missing_iff check_35e5170346a1_13 x
example : tests check_35e5170346a1_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十八条（节选）　市、县（市、区）人民政府有关部门应当组织开展推介会、交易会等活动，宣传推介乡村旅游特色产品，拓宽乡村旅游客源市场。
并列三项任务
-/
def check_35e5170346a1_18 : Rule := ⟨"市、县（市、区）人民政府有关部门", "组织开展推介会、交易会等活动", "宣传推介乡村旅游特色产品", ["拓宽乡村旅游客源市场"]⟩
theorem rule_35e5170346a1_18 (x : Record) :
    review check_35e5170346a1_18 x = .missing ↔ gap check_35e5170346a1_18 x :=
  missing_iff check_35e5170346a1_18 x
example : tests check_35e5170346a1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立健全区域乡村旅游合作机制，加强与对口合作地区及周边地区的乡村旅游合作与交流，整合乡村旅游资源，支持共同开发乡村旅游跨区域精品线路和产品，促进区域间资源互享、宣传互助、客源互送、信息互通，推动区域乡村旅游协同发展。
并列六项任务
-/
def check_35e5170346a1_21 : Rule := ⟨"市、县（市、区）人民政府", "建立健全区域乡村旅游合作机制", "加强与对口合作地区及周边地区的乡村旅游合作与交流", ["整合乡村旅游资源", "支持共同开发乡村旅游跨区域精品线路和产品", "促进区域间资源互享、宣传互助、客源互送、信息互通", "推动区域乡村旅游协同发展"]⟩
theorem rule_35e5170346a1_21 (x : Record) :
    review check_35e5170346a1_21 x = .missing ↔ gap check_35e5170346a1_21 x :=
  missing_iff check_35e5170346a1_21 x
example : tests check_35e5170346a1_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第二十三条（节选）　市、县（市、区）人民政府旅游主管部门应当开展乡村旅游资源普查和发展状况调查，建立乡村旅游资源数据库，并实施动态更新，指导乡村旅游资源差异化开发。
并列四项任务
-/
def check_35e5170346a1_23 : Rule := ⟨"市、县（市、区）人民政府旅游主管部门", "开展乡村旅游资源普查和发展状况调查", "建立乡村旅游资源数据库", ["并实施动态更新", "指导乡村旅游资源差异化开发"]⟩
theorem rule_35e5170346a1_23 (x : Record) :
    review check_35e5170346a1_23 x = .missing ↔ gap check_35e5170346a1_23 x :=
  missing_iff check_35e5170346a1_23 x
example : tests check_35e5170346a1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第四条（节选）　市人民政府应当加强对全市农村人居环境治理工作的组织领导，建立统筹协调机制，指导解决农村人居环境治理中的重大事项。
并列三项任务
-/
def check_b649b4c03e2e_4 : Rule := ⟨"市人民政府", "加强对全市农村人居环境治理工作的组织领导", "建立统筹协调机制", ["指导解决农村人居环境治理中的重大事项"]⟩
theorem rule_b649b4c03e2e_4 (x : Record) :
    review check_b649b4c03e2e_4 x = .missing ↔ gap check_b649b4c03e2e_4 x :=
  missing_iff check_b649b4c03e2e_4 x
example : tests check_b649b4c03e2e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十八条（节选）　县（市、区）人民政府应当明确乡（镇）人民政府、街道办事处农村人居环境治理工作机构，建立管理队伍，履行相关职责。
并列三项任务
-/
def check_b649b4c03e2e_18 : Rule := ⟨"县（市、区）人民政府", "明确乡（镇）人民政府、街道办事处农村人居环境治理工作机构", "建立管理队伍", ["履行相关职责"]⟩
theorem rule_b649b4c03e2e_18 (x : Record) :
    review check_b649b4c03e2e_18 x = .missing ↔ gap check_b649b4c03e2e_18 x :=
  missing_iff check_b649b4c03e2e_18 x
example : tests check_b649b4c03e2e_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当制定扶持政策，鼓励畜禽分散养殖向集中养殖方式转变，鼓励有机肥生产企业、种植合作社、种植大户等对农业种植废弃物、养殖废弃物等进行集中收集、无害化处理和资源化利用，鼓励农户施用农家肥。
并列四项任务
-/
def check_b649b4c03e2e_38 : Rule := ⟨"市、县（市、区）人民政府", "制定扶持政策", "鼓励畜禽分散养殖向集中养殖方式转变", ["鼓励有机肥生产企业、种植合作社、种植大户等对农业种植废弃物、养殖废弃物等进行集中收集、无害化处理和资源化利用", "鼓励农户施用农家肥"]⟩
theorem rule_b649b4c03e2e_38 (x : Record) :
    review check_b649b4c03e2e_38 x = .missing ↔ gap check_b649b4c03e2e_38 x :=
  missing_iff check_b649b4c03e2e_38 x
example : tests check_b649b4c03e2e_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强农村道路交通安全管理工作的领导，建立农村道路交通安全工作协调和应急保障机制，制定农村道路交通安全网格化管理制度，并组织实施。
并列四项任务
-/
def check_909a72c6ec99_5 : Rule := ⟨"市、县（市、区）人民政府", "加强农村道路交通安全管理工作的领导", "建立农村道路交通安全工作协调和应急保障机制", ["制定农村道路交通安全网格化管理制度", "并组织实施"]⟩
theorem rule_909a72c6ec99_5 (x : Record) :
    review check_909a72c6ec99_5 x = .missing ↔ gap check_909a72c6ec99_5 x :=
  missing_iff check_909a72c6ec99_5 x
example : tests check_909a72c6ec99_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第十六条（节选）　市、县（市、区）人民政府交通运输部门、公安机关交通管理部门应当加强对农村客运班车、旅游包车、危化品运输车辆及重型货车的监管，依法查处非法营运、违规载客、超限超载及非法改装等行为。
并列两项任务
-/
def check_909a72c6ec99_16 : Rule := ⟨"市、县（市、区）人民政府交通运输部门、公安机关交通管理部门", "加强对农村客运班车、旅游包车、危化品运输车辆及重型货车的监管", "依法查处非法营运、违规载客、超限超载及非法改装等行为", []⟩
theorem rule_909a72c6ec99_16 (x : Record) :
    review check_909a72c6ec99_16 x = .missing ↔ gap check_909a72c6ec99_16 x :=
  missing_iff check_909a72c6ec99_16 x
example : tests check_909a72c6ec99_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第六条（节选）　餐饮行业协会应当依法制定厉行节约、反对浪费的行业自律公约，开展反餐饮浪费的培训和指导工作，引导餐饮企业发展健康、科学、节约型餐饮。
并列三项任务
-/
def check_771c1fab33d0_6 : Rule := ⟨"餐饮行业协会", "依法制定厉行节约、反对浪费的行业自律公约", "开展反餐饮浪费的培训和指导工作", ["引导餐饮企业发展健康、科学、节约型餐饮"]⟩
theorem rule_771c1fab33d0_6 (x : Record) :
    review check_771c1fab33d0_6 x = .missing ↔ gap check_771c1fab33d0_6 x :=
  missing_iff check_771c1fab33d0_6 x
example : tests check_771c1fab33d0_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第九条（节选）　市、区人民政府应当加强城址保护人才队伍建设，建立健全人才培养、使用、评价和激励制度。
并列两项任务
-/
def check_ad708deb756c_9 : Rule := ⟨"市、区人民政府", "加强城址保护人才队伍建设", "建立健全人才培养、使用、评价和激励制度", []⟩
theorem rule_ad708deb756c_9 (x : Record) :
    review check_ad708deb756c_9 x = .missing ↔ gap check_ad708deb756c_9 x :=
  missing_iff check_ad708deb756c_9 x
example : tests check_ad708deb756c_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十二条（节选）　市、区人民政府及城市管理有关部门应当创新城市管理的运行服务机制，引导和支持社会力量参与城市管理，推动市政设施建设和维护、园林绿化养护、环境卫生等公共服务社会化和市场化。
并列三项任务
-/
def check_3bc1c66bd82d_22 : Rule := ⟨"市、区人民政府及城市管理有关部门", "创新城市管理的运行服务机制", "引导和支持社会力量参与城市管理", ["推动市政设施建设和维护、园林绿化养护、环境卫生等公共服务社会化和市场化"]⟩
theorem rule_3bc1c66bd82d_22 (x : Record) :
    review check_3bc1c66bd82d_22 x = .missing ↔ gap check_3bc1c66bd82d_22 x :=
  missing_iff check_3bc1c66bd82d_22 x
example : tests check_3bc1c66bd82d_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十九条（节选）　卫生行政主管部门、医疗卫生机构应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，提升服务质量，加强医患沟通，维护公平有序的就医环境。
并列五项任务
-/
def check_54c40e0d3ebe_39 : Rule := ⟨"卫生行政主管部门、医疗卫生机构", "加强文明行医、文明就医宣传", "加强医护人员职业道德建设", ["提升服务质量", "加强医患沟通", "维护公平有序的就医环境"]⟩
theorem rule_54c40e0d3ebe_39 (x : Record) :
    review check_54c40e0d3ebe_39 x = .missing ↔ gap check_54c40e0d3ebe_39 x :=
  missing_iff check_54c40e0d3ebe_39 x
example : tests check_54c40e0d3ebe_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
