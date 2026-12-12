import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十七条（节选）　常务委员会应当推进基层立法联系点与人大代表联络站融合发展，加强对基层立法联系点的统筹协调和培训指导，促进基层立法联系点规范化、制度化、标准化、数字化建设。
并列三项任务
-/
def check_ef6133525b40_57 : Rule := ⟨"常务委员会", "推进基层立法联系点与人大代表联络站融合发展", "加强对基层立法联系点的统筹协调和培训指导", ["促进基层立法联系点规范化、制度化、标准化、数字化建设"]⟩
theorem rule_ef6133525b40_57 (x : Record) :
    review check_ef6133525b40_57 x = .missing ↔ gap check_ef6133525b40_57 x :=
  missing_iff check_ef6133525b40_57 x
example : tests check_ef6133525b40_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第六条（节选）　市、化州市人民政府应当建立化橘红保护工作联席会议制度，统筹推进化橘红保护和发展重大政策、重大项目实施，协调跨部门重大事项。
并列三项任务
-/
def check_b07f33457eb2_6 : Rule := ⟨"市、化州市人民政府", "建立化橘红保护工作联席会议制度", "统筹推进化橘红保护和发展重大政策、重大项目实施", ["协调跨部门重大事项"]⟩
theorem rule_b07f33457eb2_6 (x : Record) :
    review check_b07f33457eb2_6 x = .missing ↔ gap check_b07f33457eb2_6 x :=
  missing_iff check_b07f33457eb2_6 x
example : tests check_b07f33457eb2_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十条（节选）　市、化州市农业农村主管部门应当规范化州柚优良品种的繁育、示范和推广，推动依法设立化州柚良种繁育基地。
并列两项任务
-/
def check_b07f33457eb2_10 : Rule := ⟨"市、化州市农业农村主管部门", "规范化州柚优良品种的繁育、示范和推广", "推动依法设立化州柚良种繁育基地", []⟩
theorem rule_b07f33457eb2_10 (x : Record) :
    review check_b07f33457eb2_10 x = .missing ↔ gap check_b07f33457eb2_10 x :=
  missing_iff check_b07f33457eb2_10 x
example : tests check_b07f33457eb2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十三条（节选）　市、化州市农业农村主管部门应当推动依法设立优质化州柚生产基地，促进化州柚生产规模化、规范化。
并列两项任务
-/
def check_b07f33457eb2_13 : Rule := ⟨"市、化州市农业农村主管部门", "推动依法设立优质化州柚生产基地", "促进化州柚生产规模化、规范化", []⟩
theorem rule_b07f33457eb2_13 (x : Record) :
    review check_b07f33457eb2_13 x = .missing ↔ gap check_b07f33457eb2_13 x :=
  missing_iff check_b07f33457eb2_13 x
example : tests check_b07f33457eb2_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十三条（节选）　市、化州市人民政府应当加强化橘红地理标志等区域公用品牌的保护和运用，鼓励、支持和推动地理标志产品保护范围内的化橘红生产经营者申请、使用地理标志专用标志。
并列两项任务
-/
def check_b07f33457eb2_23 : Rule := ⟨"市、化州市人民政府", "加强化橘红地理标志等区域公用品牌的保护和运用", "鼓励、支持和推动地理标志产品保护范围内的化橘红生产经营者申请、使用地理标志专用标志", []⟩
theorem rule_b07f33457eb2_23 (x : Record) :
    review check_b07f33457eb2_23 x = .missing ↔ gap check_b07f33457eb2_23 x :=
  missing_iff check_b07f33457eb2_23 x
example : tests check_b07f33457eb2_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十七条（节选）　市、化州市人民政府应当培育化橘红产品交易市场，规范市场秩序，促进产销对接。
并列三项任务
-/
def check_b07f33457eb2_27 : Rule := ⟨"市、化州市人民政府", "培育化橘红产品交易市场", "规范市场秩序", ["促进产销对接"]⟩
theorem rule_b07f33457eb2_27 (x : Record) :
    review check_b07f33457eb2_27 x = .missing ↔ gap check_b07f33457eb2_27 x :=
  missing_iff check_b07f33457eb2_27 x
example : tests check_b07f33457eb2_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第三十四条（节选）　市、化州市人民政府及其有关部门应当组织推动化橘红与欧洲联盟地理标志产品等的经贸合作，鼓励化橘红生产经营者积极参与国内外博览会、交易会等活动，推进化橘红文化传播、应用与发展。
并列三项任务
-/
def check_b07f33457eb2_34 : Rule := ⟨"市、化州市人民政府及其有关部门", "组织推动化橘红与欧洲联盟地理标志产品等的经贸合作", "鼓励化橘红生产经营者积极参与国内外博览会、交易会等活动", ["推进化橘红文化传播、应用与发展"]⟩
theorem rule_b07f33457eb2_34 (x : Record) :
    review check_b07f33457eb2_34 x = .missing ↔ gap check_b07f33457eb2_34 x :=
  missing_iff check_b07f33457eb2_34 x
example : tests check_b07f33457eb2_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第三十六条（节选）　市、化州市人民政府应当建立健全化橘红繁育、种植、采收、加工、仓储、物流和商业贸易的全过程数字化质量管理和质量追溯平台，监督和指导化州柚种植者、化橘红生产经营者全面落实质量安全追溯制度。
并列两项任务
-/
def check_b07f33457eb2_36 : Rule := ⟨"市、化州市人民政府", "建立健全化橘红繁育、种植、采收、加工、仓储、物流和商业贸易的全过程数字化质量管理和质量追溯平台", "监督和指导化州柚种植者、化橘红生产经营者全面落实质量安全追溯制度", []⟩
theorem rule_b07f33457eb2_36 (x : Record) :
    review check_b07f33457eb2_36 x = .missing ↔ gap check_b07f33457eb2_36 x :=
  missing_iff check_b07f33457eb2_36 x
example : tests check_b07f33457eb2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第三十八条（节选）　市、化州市市场监督管理主管部门应当加强地理标志专用标志使用日常监督管理，规范使用地理标志专用标志的行为，依法查处地理标志违法行为。
并列三项任务
-/
def check_b07f33457eb2_38 : Rule := ⟨"市、化州市市场监督管理主管部门", "加强地理标志专用标志使用日常监督管理", "规范使用地理标志专用标志的行为", ["依法查处地理标志违法行为"]⟩
theorem rule_b07f33457eb2_38 (x : Record) :
    review check_b07f33457eb2_38 x = .missing ↔ gap check_b07f33457eb2_38 x :=
  missing_iff check_b07f33457eb2_38 x
example : tests check_b07f33457eb2_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十四条（节选）　市、化州市人民政府应当统筹建立化橘红质量检测中心，提升检测能力和服务质量。
并列两项任务
-/
def check_b07f33457eb2_44 : Rule := ⟨"市、化州市人民政府", "统筹建立化橘红质量检测中心", "提升检测能力和服务质量", []⟩
theorem rule_b07f33457eb2_44 (x : Record) :
    review check_b07f33457eb2_44 x = .missing ↔ gap check_b07f33457eb2_44 x :=
  missing_iff check_b07f33457eb2_44 x
example : tests check_b07f33457eb2_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第四十七条（节选）　市、化州市农业农村、市场监督管理等主管部门应当建立化橘红质量安全、知识产权保护、环境保护等的投诉举报制度，公开投诉举报渠道。
并列两项任务
-/
def check_b07f33457eb2_47 : Rule := ⟨"市、化州市农业农村、市场监督管理等主管部门", "建立化橘红质量安全、知识产权保护、环境保护等的投诉举报制度", "公开投诉举报渠道", []⟩
theorem rule_b07f33457eb2_47 (x : Record) :
    review check_b07f33457eb2_47 x = .missing ↔ gap check_b07f33457eb2_47 x :=
  missing_iff check_b07f33457eb2_47 x
example : tests check_b07f33457eb2_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第四条（节选）　市、区（县级市）人民政府应当加强危险化学品道路运输管理工作，建立由交通运输、应急管理、公安、自然资源、生态环境、住房城乡建设、卫生健康、市场监管、城管执法等部门和消防救援机构组成的管理协调工作机制，统筹协调管理工作中的重大问题和应急救援工作。
并列三项任务
-/
def check_b4388f7cdf3e_4 : Rule := ⟨"市、区（县级市）人民政府", "加强危险化学品道路运输管理工作", "建立由交通运输、应急管理、公安、自然资源、生态环境、住房城乡建设、卫生健康、市场监管、城管执法等部门和消防救援机构组成的管理协调工作机制", ["统筹协调管理工作中的重大问题和应急救援工作"]⟩
theorem rule_b4388f7cdf3e_4 (x : Record) :
    review check_b4388f7cdf3e_4 x = .missing ↔ gap check_b4388f7cdf3e_4 x :=
  missing_iff check_b4388f7cdf3e_4 x
example : tests check_b4388f7cdf3e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市危险化学品道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
原文节选
第三十六条（节选）　市、区（县级市）人民政府应当组织有关部门制定本行政区域内危险化学品道路运输事故应急救援预案，建立应急救援体系，定期组织应急救援演练。
并列三项任务
-/
def check_b4388f7cdf3e_36 : Rule := ⟨"市、区（县级市）人民政府", "组织有关部门制定本行政区域内危险化学品道路运输事故应急救援预案", "建立应急救援体系", ["定期组织应急救援演练"]⟩
theorem rule_b4388f7cdf3e_36 (x : Record) :
    review check_b4388f7cdf3e_36 x = .missing ↔ gap check_b4388f7cdf3e_36 x :=
  missing_iff check_b4388f7cdf3e_36 x
example : tests check_b4388f7cdf3e_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第三十三条（节选）　市、区（县级市）人民政府及其有关部门应当加强古荔枝树保护的科学研究和应用技术推广，提高古荔枝树保护管理成效。
并列两项任务
-/
def check_d84363101a41_33 : Rule := ⟨"市、区（县级市）人民政府及其有关部门", "加强古荔枝树保护的科学研究和应用技术推广", "提高古荔枝树保护管理成效", []⟩
theorem rule_d84363101a41_33 (x : Record) :
    review check_d84363101a41_33 x = .missing ↔ gap check_d84363101a41_33 x :=
  missing_iff check_d84363101a41_33 x
example : tests check_d84363101a41_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十一条（节选）　市、区（县级市）人民政府应当鼓励开展市容和环境卫生的科学技术研究，推广使用先进技术和设备，提高市容和环境卫生水平。
并列三项任务
-/
def check_7b314c82ae9d_11 : Rule := ⟨"市、区（县级市）人民政府", "鼓励开展市容和环境卫生的科学技术研究", "推广使用先进技术和设备", ["提高市容和环境卫生水平"]⟩
theorem rule_7b314c82ae9d_11 (x : Record) :
    review check_7b314c82ae9d_11 x = .missing ↔ gap check_7b314c82ae9d_11 x :=
  missing_iff check_7b314c82ae9d_11 x
example : tests check_7b314c82ae9d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十二条（节选）　环境卫生协会应当协助有关主管部门做好我市市容和环境卫生管理工作，加强行业自律，建立健全行规行约，提高行业服务质量。
并列四项任务
-/
def check_7b314c82ae9d_12 : Rule := ⟨"环境卫生协会", "协助有关主管部门做好我市市容和环境卫生管理工作", "加强行业自律", ["建立健全行规行约", "提高行业服务质量"]⟩
theorem rule_7b314c82ae9d_12 (x : Record) :
    review check_7b314c82ae9d_12 x = .missing ↔ gap check_7b314c82ae9d_12 x :=
  missing_iff check_7b314c82ae9d_12 x
example : tests check_7b314c82ae9d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十九条（节选）　市、区（县级市）市容和环境卫生主管部门应当加强建筑外立面管理，规范楼宇牌匾的设置。
并列两项任务
-/
def check_7b314c82ae9d_19 : Rule := ⟨"市、区（县级市）市容和环境卫生主管部门", "加强建筑外立面管理", "规范楼宇牌匾的设置", []⟩
theorem rule_7b314c82ae9d_19 (x : Record) :
    review check_7b314c82ae9d_19 x = .missing ↔ gap check_7b314c82ae9d_19 x :=
  missing_iff check_7b314c82ae9d_19 x
example : tests check_7b314c82ae9d_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第六条（节选）　有森林防火任务的村民委员会、居民委员会应当推动将森林防火联防纳入村规民约、居民公约，公布森林防火联防联系人及其电话，协助政府及有关部门做好森林防火联防工作。
并列三项任务
-/
def check_5b644322a57e_6 : Rule := ⟨"有森林防火任务的村民委员会、居民委员会", "推动将森林防火联防纳入村规民约、居民公约", "公布森林防火联防联系人及其电话", ["协助政府及有关部门做好森林防火联防工作"]⟩
theorem rule_5b644322a57e_6 (x : Record) :
    review check_5b644322a57e_6 x = .missing ↔ gap check_5b644322a57e_6 x :=
  missing_iff check_5b644322a57e_6 x
example : tests check_5b644322a57e_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十一条（节选）　市、区（县级市）人民政府应当建立联合检查制度，定期组织林业、应急管理等部门检查各地森林防火联防工作。
并列两项任务
-/
def check_5b644322a57e_11 : Rule := ⟨"市、区（县级市）人民政府", "建立联合检查制度", "定期组织林业、应急管理等部门检查各地森林防火联防工作", []⟩
theorem rule_5b644322a57e_11 (x : Record) :
    review check_5b644322a57e_11 x = .missing ↔ gap check_5b644322a57e_11 x :=
  missing_iff check_5b644322a57e_11 x
example : tests check_5b644322a57e_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十一条（节选）　市、区（县级市）人民政府应当加强水利设施、海堤、渔港、避风港、防护林、锚地、锚位、紧急避难场所等防御基础设施建设，组织有关部门定期检查并维护各种设施的有效运行，做好地质灾害易发区域的警示和巡查等工作。
并列三项任务
-/
def check_ed55f0012df8_11 : Rule := ⟨"市、区（县级市）人民政府", "加强水利设施、海堤、渔港、避风港、防护林、锚地、锚位、紧急避难场所等防御基础设施建设", "组织有关部门定期检查并维护各种设施的有效运行", ["做好地质灾害易发区域的警示和巡查等工作"]⟩
theorem rule_ed55f0012df8_11 (x : Record) :
    review check_ed55f0012df8_11 x = .missing ↔ gap check_ed55f0012df8_11 x :=
  missing_iff check_ed55f0012df8_11 x
example : tests check_ed55f0012df8_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十二条（节选）　有关部门应当督促指导物业服务人制定物业小区内涝应急处置措施方案，明确应急管理人，配备防汛物资和完善防汛措施，做好住宅小区、地下车库等内涝防范、应急抽排和人员转移工作。
并列四项任务
-/
def check_ed55f0012df8_12 : Rule := ⟨"有关部门", "督促指导物业服务人制定物业小区内涝应急处置措施方案", "明确应急管理人", ["配备防汛物资和完善防汛措施", "做好住宅小区、地下车库等内涝防范、应急抽排和人员转移工作"]⟩
theorem rule_ed55f0012df8_12 (x : Record) :
    review check_ed55f0012df8_12 x = .missing ↔ gap check_ed55f0012df8_12 x :=
  missing_iff check_ed55f0012df8_12 x
example : tests check_ed55f0012df8_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第十三条（节选）　市、区（县级市）人民政府及有关部门应当加强农村雷电灾害防御工作，指导村民建设完善自建房的雷电防护装置，提高农村雷电灾害防御能力。
并列三项任务
-/
def check_ed55f0012df8_13 : Rule := ⟨"市、区（县级市）人民政府及有关部门", "加强农村雷电灾害防御工作", "指导村民建设完善自建房的雷电防护装置", ["提高农村雷电灾害防御能力"]⟩
theorem rule_ed55f0012df8_13 (x : Record) :
    review check_ed55f0012df8_13 x = .missing ↔ gap check_ed55f0012df8_13 x :=
  missing_iff check_ed55f0012df8_13 x
example : tests check_ed55f0012df8_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第三条（节选）　市、区（县级市）人民政府应当加强对烟花爆竹安全管理工作的组织领导，建立烟花爆竹安全管理联席会议制度，完善烟花爆竹安全管理工作责任制，制定烟花爆竹事故应急预案，保障烟花爆竹安全管理工作经费。
并列五项任务
-/
def check_e8afcb552413_3 : Rule := ⟨"市、区（县级市）人民政府", "加强对烟花爆竹安全管理工作的组织领导", "建立烟花爆竹安全管理联席会议制度", ["完善烟花爆竹安全管理工作责任制", "制定烟花爆竹事故应急预案", "保障烟花爆竹安全管理工作经费"]⟩
theorem rule_e8afcb552413_3 (x : Record) :
    review check_e8afcb552413_3 x = .missing ↔ gap check_e8afcb552413_3 x :=
  missing_iff check_e8afcb552413_3 x
example : tests check_e8afcb552413_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第五条（节选）　单位、家庭和个人应当遵守生活垃圾分类的规定，依法履行生活垃圾源头减量和分类投放义务。
并列两项任务
-/
def check_c7d9b1925f80_5 : Rule := ⟨"单位、家庭和个人", "遵守生活垃圾分类的规定", "依法履行生活垃圾源头减量和分类投放义务", []⟩
theorem rule_c7d9b1925f80_5 (x : Record) :
    review check_c7d9b1925f80_5 x = .missing ↔ gap check_c7d9b1925f80_5 x :=
  missing_iff check_c7d9b1925f80_5 x
example : tests check_c7d9b1925f80_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第七条（节选）　市、区（县级市）人民政府及其有关部门应当组织开展生活垃圾分类宣传，教育引导公众养成生活垃圾分类习惯，督促和指导生活垃圾分类工作。
并列三项任务
-/
def check_c7d9b1925f80_7 : Rule := ⟨"市、区（县级市）人民政府及其有关部门", "组织开展生活垃圾分类宣传", "教育引导公众养成生活垃圾分类习惯", ["督促和指导生活垃圾分类工作"]⟩
theorem rule_c7d9b1925f80_7 (x : Record) :
    review check_c7d9b1925f80_7 x = .missing ↔ gap check_c7d9b1925f80_7 x :=
  missing_iff check_c7d9b1925f80_7 x
example : tests check_c7d9b1925f80_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三十条（节选）　市、区（县级市）城市管理和综合执法、住房城乡建设主管部门应当制定本行政区域生活垃圾收集、运输、处理应急预案，建立应急机制。
并列两项任务
-/
def check_c7d9b1925f80_30 : Rule := ⟨"市、区（县级市）城市管理和综合执法、住房城乡建设主管部门", "制定本行政区域生活垃圾收集、运输、处理应急预案", "建立应急机制", []⟩
theorem rule_c7d9b1925f80_30 (x : Record) :
    review check_c7d9b1925f80_30 x = .missing ↔ gap check_c7d9b1925f80_30 x :=
  missing_iff check_c7d9b1925f80_30 x
example : tests check_c7d9b1925f80_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第二十条（节选）　自然资源主管部门应当完善规模养殖设施用地政策，落实畜禽养殖产业园区用地。
并列两项任务
-/
def check_4f70fd66c3ac_20 : Rule := ⟨"自然资源主管部门", "完善规模养殖设施用地政策", "落实畜禽养殖产业园区用地", []⟩
theorem rule_4f70fd66c3ac_20 (x : Record) :
    review check_4f70fd66c3ac_20 x = .missing ↔ gap check_4f70fd66c3ac_20 x :=
  missing_iff check_4f70fd66c3ac_20 x
example : tests check_4f70fd66c3ac_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第九条（节选）　市人民政府、高州市人民政府及有关部门应当加强高州水库水质保护的宣传教育，提高公众的水环境保护意识。
并列两项任务
-/
def check_a7ad57ee3bcb_9 : Rule := ⟨"市人民政府、高州市人民政府及有关部门", "加强高州水库水质保护的宣传教育", "提高公众的水环境保护意识", []⟩
theorem rule_a7ad57ee3bcb_9 (x : Record) :
    review check_a7ad57ee3bcb_9 x = .missing ↔ gap check_a7ad57ee3bcb_9 x :=
  missing_iff check_a7ad57ee3bcb_9 x
example : tests check_a7ad57ee3bcb_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二十四条（节选）　市人民政府、高州市人民政府应当制定优惠政策和激励措施，鼓励社会力量通过捐助资金和设施设备等方式积极参与高州水库水质保护工作。
并列两项任务
-/
def check_a7ad57ee3bcb_24 : Rule := ⟨"市人民政府、高州市人民政府", "制定优惠政策和激励措施", "鼓励社会力量通过捐助资金和设施设备等方式积极参与高州水库水质保护工作", []⟩
theorem rule_a7ad57ee3bcb_24 (x : Record) :
    review check_a7ad57ee3bcb_24 x = .missing ↔ gap check_a7ad57ee3bcb_24 x :=
  missing_iff check_a7ad57ee3bcb_24 x
example : tests check_a7ad57ee3bcb_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
