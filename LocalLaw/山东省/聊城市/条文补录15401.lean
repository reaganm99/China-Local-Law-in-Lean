import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第四十四条（节选）　运输渣土应当遵守以下规定：（一）禁止使用未经核准的车辆运输建筑渣土；（二）运输渣土车辆安装卫星定位装置；（三）运输渣土车辆按照规定采取密闭措施，在运输过程中不得遗撒、泄漏；（四）运输渣土车辆按照规定的路线、时段行驶。
连续编号分项核对·逐项要求的履行记录
-/
def check_f51297b3b9c9_44 : Rule :=
  ⟨"运输渣土应当遵守以下规定：", .duty, ["禁止使用未经核准的车辆运输建筑渣土", "运输渣土车辆安装卫星定位装置", "运输渣土车辆按照规定采取密闭措施，在运输过程中不得遗撒、泄漏", "运输渣土车辆按照规定的路线、时段行驶"]⟩
theorem rule_f51297b3b9c9_44 (e : Evidence) :
    confirmed check_f51297b3b9c9_44 e = true ↔ e.sameCase = true ∧ e.common check_f51297b3b9c9_44.head = .yes ∧
      (∃ s ∈ check_f51297b3b9c9_44.items, matched check_f51297b3b9c9_44 e s = true) ∧
      (requiresAll check_f51297b3b9c9_44.mode = true → ∀ s ∈ check_f51297b3b9c9_44.items, accounted check_f51297b3b9c9_44 e s = true) :=
  confirmed_iff check_f51297b3b9c9_44 e
set_option maxRecDepth 4096 in
example : tests check_f51297b3b9c9_44 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十一条（节选）　城市建成区内的裸露土地，按照下列规定确定责任人，由责任人进行绿化，不具备绿化条件的实施硬化或者覆盖：（一）单位范围内的，由所在单位负责；（二）市政道路、公共绿地、河道范围内的，由管理单位负责；（三）纳入土地储备的，由储备土地熟化主体负责；（四）空闲土地的，由土地使用权人负责；（五）其他区域的，由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_f51297b3b9c9_51 : Rule :=
  ⟨"城市建成区内的裸露土地，按照下列规定确定责任人，由责任人进行绿化，不具备绿化条件的实施硬化或者覆盖：", .candidate, ["单位范围内的，由所在单位负责", "市政道路、公共绿地、河道范围内的，由管理单位负责", "纳入土地储备的，由储备土地熟化主体负责", "空闲土地的，由土地使用权人负责", "其他区域的，由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_f51297b3b9c9_51 (e : Evidence) :
    confirmed check_f51297b3b9c9_51 e = true ↔ e.sameCase = true ∧ e.common check_f51297b3b9c9_51.head = .yes ∧
      (∃ s ∈ check_f51297b3b9c9_51.items, matched check_f51297b3b9c9_51 e s = true) ∧
      (requiresAll check_f51297b3b9c9_51.mode = true → ∀ s ∈ check_f51297b3b9c9_51.items, accounted check_f51297b3b9c9_51 e s = true) :=
  confirmed_iff check_f51297b3b9c9_51 e
set_option maxRecDepth 4096 in
example : tests check_f51297b3b9c9_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十六条（节选）　市、大运河沿线县（市、区）人民政府文化和旅游主管部门应当会同有关部门，采取下列措施，支持非物质文化遗产代表性项目的保护单位与代表性传承人开展传承、传播活动，推动聊城杂技、东昌葫芦雕刻、木版年画（东昌府、张秋）、临清贡砖烧制技艺、肘捶、临清驾鼓等特色非物质文化遗产代表性项目的活态传承：（一）提供必要的传承场所和经费资助，加强对传承人和后继人才的培养；（二）结合传统节日、民俗活动，在非物质文化遗产集聚区组织开展非物质文化遗产展示、展演和体验活动；（三）推动非物质文化遗产进校园、进社区、进村庄、进景区，支持非物质文化遗产代表性项目与旅游、教育、体育等产业融合发展；（四）鼓励创作能够体现大运河文化、聊城特色，具有创新性的非遗作品。
连续编号分项核对·列举事项的分项归属
-/
def check_3f97e241c666_16 : Rule :=
  ⟨"市、大运河沿线县（市、区）人民政府文化和旅游主管部门应当会同有关部门，采取下列措施，支持非物质文化遗产代表性项目的保护单位与代表性传承人开展传承、传播活动，推动聊城杂技、东昌葫芦雕刻、木版年画（东昌府、张秋）、临清贡砖烧制技艺、肘捶、临清驾鼓等特色非物质文化遗产代表性项目的活态传承：", .candidate, ["提供必要的传承场所和经费资助，加强对传承人和后继人才的培养", "结合传统节日、民俗活动，在非物质文化遗产集聚区组织开展非物质文化遗产展示、展演和体验活动", "推动非物质文化遗产进校园、进社区、进村庄、进景区，支持非物质文化遗产代表性项目与旅游、教育、体育等产业融合发展", "鼓励创作能够体现大运河文化、聊城特色，具有创新性的非遗作品"]⟩
theorem rule_3f97e241c666_16 (e : Evidence) :
    confirmed check_3f97e241c666_16 e = true ↔ e.sameCase = true ∧ e.common check_3f97e241c666_16.head = .yes ∧
      (∃ s ∈ check_3f97e241c666_16.items, matched check_3f97e241c666_16 e s = true) ∧
      (requiresAll check_3f97e241c666_16.mode = true → ∀ s ∈ check_3f97e241c666_16.items, accounted check_3f97e241c666_16 e s = true) :=
  confirmed_iff check_3f97e241c666_16 e
set_option maxRecDepth 4096 in
example : tests check_3f97e241c666_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十二条（节选）　公安机关履行下列消防安全职责：（一）在职权范围内依法查处相关消防违法行为；（二）协助维护消防救援现场治安秩序和保护火灾事故现场，协助消防救援部门开展火灾事故调查；（三）依照法律、法规应当履行的其他消防安全职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_3c46f8904565_12 : Rule :=
  ⟨"公安机关履行下列消防安全职责：", .role, ["在职权范围内依法查处相关消防违法行为", "协助维护消防救援现场治安秩序和保护火灾事故现场，协助消防救援部门开展火灾事故调查", "依照法律、法规应当履行的其他消防安全职责"]⟩
theorem rule_3c46f8904565_12 (e : Evidence) :
    confirmed check_3c46f8904565_12 e = true ↔ e.sameCase = true ∧ e.common check_3c46f8904565_12.head = .yes ∧
      (∃ s ∈ check_3c46f8904565_12.items, matched check_3c46f8904565_12 e s = true) ∧
      (requiresAll check_3c46f8904565_12.mode = true → ∀ s ∈ check_3c46f8904565_12.items, accounted check_3c46f8904565_12 e s = true) :=
  confirmed_iff check_3c46f8904565_12 e
set_option maxRecDepth 4096 in
example : tests check_3c46f8904565_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十条（节选）　鼓励在下列场所安装简易喷淋装置、独立式感烟火灾探测报警器：（一）小旅馆、群租房、居民家庭；（二）生产经营自建房；（三）按照规定允许住宿与生产、储存、经营场所合用的建筑物。
连续编号分项核对·列举事项的分项归属
-/
def check_3c46f8904565_30 : Rule :=
  ⟨"鼓励在下列场所安装简易喷淋装置、独立式感烟火灾探测报警器：", .candidate, ["小旅馆、群租房、居民家庭", "生产经营自建房", "按照规定允许住宿与生产、储存、经营场所合用的建筑物"]⟩
theorem rule_3c46f8904565_30 (e : Evidence) :
    confirmed check_3c46f8904565_30 e = true ↔ e.sameCase = true ∧ e.common check_3c46f8904565_30.head = .yes ∧
      (∃ s ∈ check_3c46f8904565_30.items, matched check_3c46f8904565_30 e s = true) ∧
      (requiresAll check_3c46f8904565_30.mode = true → ∀ s ∈ check_3c46f8904565_30.items, accounted check_3c46f8904565_30 e s = true) :=
  confirmed_iff check_3c46f8904565_30 e
set_option maxRecDepth 4096 in
example : tests check_3c46f8904565_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十三条（节选）　以下车辆应当安装、使用符合规定和国家标准、具有行驶记录功能的卫星定位装置：（一）旅游客车、包车客车、三类以上班线客车；（二）校车、出租汽车；（三）半挂牵引车、危险货物运输车和总质量为十二吨以上的普通货运汽车等车辆。
连续编号分项核对·列举事项的分项归属
-/
def check_c558358b5288_13 : Rule :=
  ⟨"以下车辆应当安装、使用符合规定和国家标准、具有行驶记录功能的卫星定位装置：", .candidate, ["旅游客车、包车客车、三类以上班线客车", "校车、出租汽车", "半挂牵引车、危险货物运输车和总质量为十二吨以上的普通货运汽车等车辆"]⟩
theorem rule_c558358b5288_13 (e : Evidence) :
    confirmed check_c558358b5288_13 e = true ↔ e.sameCase = true ∧ e.common check_c558358b5288_13.head = .yes ∧
      (∃ s ∈ check_c558358b5288_13.items, matched check_c558358b5288_13 e s = true) ∧
      (requiresAll check_c558358b5288_13.mode = true → ∀ s ∈ check_c558358b5288_13.items, accounted check_c558358b5288_13 e s = true) :=
  confirmed_iff check_c558358b5288_13 e
set_option maxRecDepth 4096 in
example : tests check_c558358b5288_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十一条（节选）　位山、彭楼、陶城铺、郭口等引黄灌区应当采取以下措施，加强节水型灌区建设，促进黄河水资源节约集约利用：（一）建立健全用水全过程节水管理制度；（二）加强渠系量测设施设备的建设，做好水量、含沙量、墒情等信息监测分析工作，为优化配置水资源提供依据；（三）对蓄水、输水等各类工程采取防渗漏措施，研究推广渠道衬砌、管道输水等节水技术，提高用水效率；（四）建立灌区智能应用平台，加强数字灌区建设，提高现代化管理水平。
连续编号分项核对·列举事项的分项归属
-/
def check_6f6df8c23dc0_11 : Rule :=
  ⟨"位山、彭楼、陶城铺、郭口等引黄灌区应当采取以下措施，加强节水型灌区建设，促进黄河水资源节约集约利用：", .candidate, ["建立健全用水全过程节水管理制度", "加强渠系量测设施设备的建设，做好水量、含沙量、墒情等信息监测分析工作，为优化配置水资源提供依据", "对蓄水、输水等各类工程采取防渗漏措施，研究推广渠道衬砌、管道输水等节水技术，提高用水效率", "建立灌区智能应用平台，加强数字灌区建设，提高现代化管理水平"]⟩
theorem rule_6f6df8c23dc0_11 (e : Evidence) :
    confirmed check_6f6df8c23dc0_11 e = true ↔ e.sameCase = true ∧ e.common check_6f6df8c23dc0_11.head = .yes ∧
      (∃ s ∈ check_6f6df8c23dc0_11.items, matched check_6f6df8c23dc0_11 e s = true) ∧
      (requiresAll check_6f6df8c23dc0_11.mode = true → ∀ s ∈ check_6f6df8c23dc0_11.items, accounted check_6f6df8c23dc0_11 e s = true) :=
  confirmed_iff check_6f6df8c23dc0_11 e
set_option maxRecDepth 4096 in
example : tests check_6f6df8c23dc0_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
