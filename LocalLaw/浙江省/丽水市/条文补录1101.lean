import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十一条（节选）　知识产权主管部门应当推进市场化高价值专利培育，鼓励、引导企业、高等学校和科研机构等围绕重点产业开展高价值发明专利创造。
并列两项任务
-/
def check_c473d4a755b9_11 : Rule := ⟨"知识产权主管部门", "推进市场化高价值专利培育", "鼓励、引导企业、高等学校和科研机构等围绕重点产业开展高价值发明专利创造", []⟩
theorem rule_c473d4a755b9_11 (x : Record) :
    review check_c473d4a755b9_11 x = .missing ↔ gap check_c473d4a755b9_11 x :=
  missing_iff check_c473d4a755b9_11 x
example : tests check_c473d4a755b9_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十八条（节选）　市、县（市、区）人民政府应当统筹部署高层次人才引育工作，完善服务机制，推动科技领军人才、卓越工程师、高技能人才和领军型创新创业团队等高层次人才在本行政区域集聚。
并列三项任务
-/
def check_c473d4a755b9_18 : Rule := ⟨"市、县（市、区）人民政府", "统筹部署高层次人才引育工作", "完善服务机制", ["推动科技领军人才、卓越工程师、高技能人才和领军型创新创业团队等高层次人才在本行政区域集聚"]⟩
theorem rule_c473d4a755b9_18 (x : Record) :
    review check_c473d4a755b9_18 x = .missing ↔ gap check_c473d4a755b9_18 x :=
  missing_iff check_c473d4a755b9_18 x
example : tests check_c473d4a755b9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当促进服务科技创新的技术咨询、技术评估、技术转移、专利代理、科技信息等科技中介服务机构的发展，完善技术服务市场管理体制。
并列两项任务
-/
def check_c473d4a755b9_32 : Rule := ⟨"市、县（市、区）人民政府", "促进服务科技创新的技术咨询、技术评估、技术转移、专利代理、科技信息等科技中介服务机构的发展", "完善技术服务市场管理体制", []⟩
theorem rule_c473d4a755b9_32 (x : Record) :
    review check_c473d4a755b9_32 x = .missing ↔ gap check_c473d4a755b9_32 x :=
  missing_iff check_c473d4a755b9_32 x
example : tests check_c473d4a755b9_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第三十三条（节选）　知识产权主管部门应当建立健全知识产权风险预防、预警、应对和维权援助等机制，加强海外知识产权维权指导，支持企业依法维权。
并列三项任务
-/
def check_c473d4a755b9_33 : Rule := ⟨"知识产权主管部门", "建立健全知识产权风险预防、预警、应对和维权援助等机制", "加强海外知识产权维权指导", ["支持企业依法维权"]⟩
theorem rule_c473d4a755b9_33 (x : Record) :
    review check_c473d4a755b9_33 x = .missing ↔ gap check_c473d4a755b9_33 x :=
  missing_iff check_c473d4a755b9_33 x
example : tests check_c473d4a755b9_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第二十五条（节选）　市、县（市）文物行政主管部门应当加强对龙泉青瓷传统烧制技艺非物质文化遗产的保护，鼓励和扶持社会力量对大窑龙泉窑传统制瓷工艺进行研究、整理，支持教育、研究机构培养相关专业人才以及知名老艺人带徒授艺。
并列三项任务
-/
def check_81adc6cd3826_25 : Rule := ⟨"市、县（市）文物行政主管部门", "加强对龙泉青瓷传统烧制技艺非物质文化遗产的保护", "鼓励和扶持社会力量对大窑龙泉窑传统制瓷工艺进行研究、整理", ["支持教育、研究机构培养相关专业人才以及知名老艺人带徒授艺"]⟩
theorem rule_81adc6cd3826_25 (x : Record) :
    review check_81adc6cd3826_25 x = .missing ↔ gap check_81adc6cd3826_25 x :=
  missing_iff check_81adc6cd3826_25 x
example : tests check_81adc6cd3826_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当支持社会力量利用本地生态、景观、中医药等资源参与康养小镇、养老社区等建设，开展康复疗养、健康养生、旅居养老等康养服务。
并列两项任务
-/
def check_30d928cca349_28 : Rule := ⟨"市、县（市、区）人民政府", "支持社会力量利用本地生态、景观、中医药等资源参与康养小镇、养老社区等建设", "开展康复疗养、健康养生、旅居养老等康养服务", []⟩
theorem rule_30d928cca349_28 (x : Record) :
    review check_30d928cca349_28 x = .missing ↔ gap check_30d928cca349_28 x :=
  missing_iff check_30d928cca349_28 x
example : tests check_30d928cca349_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第四条（节选）　社区(村)组织应当加强对文明行为的宣传和引导，配合乡（镇）人民政府、街道办事处推进文明行为促进工作。
并列两项任务
-/
def check_7526da03158f_4 : Rule := ⟨"社区(村)组织", "加强对文明行为的宣传和引导", "配合乡（镇）人民政府、街道办事处推进文明行为促进工作", []⟩
theorem rule_7526da03158f_4 (x : Record) :
    review check_7526da03158f_4 x = .missing ↔ gap check_7526da03158f_4 x :=
  missing_iff check_7526da03158f_4 x
example : tests check_7526da03158f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十七条（节选）　互联网信息管理部门应当完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测，协助公安机关查处利用网络散布、传播虚假有害信息等违法行为。
并列三项任务
-/
def check_7526da03158f_17 : Rule := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制", "加强对网络不文明行为的监测", ["协助公安机关查处利用网络散布、传播虚假有害信息等违法行为"]⟩
theorem rule_7526da03158f_17 (x : Record) :
    review check_7526da03158f_17 x = .missing ↔ gap check_7526da03158f_17 x :=
  missing_iff check_7526da03158f_17 x
example : tests check_7526da03158f_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第十五条（节选）　青田县人民政府应当建立健全青田稻鱼共生系统保护补偿机制，保障核心保护区的村民及其他利益相关方因从事遗产保护而获得合理的补偿。
并列两项任务
-/
def check_5fe519a4b377_15 : Rule := ⟨"青田县人民政府", "建立健全青田稻鱼共生系统保护补偿机制", "保障核心保护区的村民及其他利益相关方因从事遗产保护而获得合理的补偿", []⟩
theorem rule_5fe519a4b377_15 (x : Record) :
    review check_5fe519a4b377_15 x = .missing ↔ gap check_5fe519a4b377_15 x :=
  missing_iff check_5fe519a4b377_15 x
example : tests check_5fe519a4b377_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十八条（节选）　市场监督管理等主管部门应当加强对注册商标、地理标志专用标志使用的日常监督管理，依法查处制售假冒伪劣产品等行为。
并列两项任务
-/
def check_5fe519a4b377_28 : Rule := ⟨"市场监督管理等主管部门", "加强对注册商标、地理标志专用标志使用的日常监督管理", "依法查处制售假冒伪劣产品等行为", []⟩
theorem rule_5fe519a4b377_28 (x : Record) :
    review check_5fe519a4b377_28 x = .missing ↔ gap check_5fe519a4b377_28 x :=
  missing_iff check_5fe519a4b377_28 x
example : tests check_5fe519a4b377_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十九条（节选）　发展和改革、农业农村等主管部门应当推进稻渔综合种养生态产品价值实现，探索开展稻鱼米、田鱼等生态产品认证与管理，提升相关产品市场认可度。
并列三项任务
-/
def check_5fe519a4b377_29 : Rule := ⟨"发展和改革、农业农村等主管部门", "推进稻渔综合种养生态产品价值实现", "探索开展稻鱼米、田鱼等生态产品认证与管理", ["提升相关产品市场认可度"]⟩
theorem rule_5fe519a4b377_29 (x : Record) :
    review check_5fe519a4b377_29 x = .missing ↔ gap check_5fe519a4b377_29 x :=
  missing_iff check_5fe519a4b377_29 x
example : tests check_5fe519a4b377_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第三十条（节选）　县（市、区）人民政府应当支持生产经营主体参加国内外产品展销会、交易会、博览会等活动，鼓励和支持生产经营主体创新商业模式，推动品牌营销，拓宽销售渠道。
并列四项任务
-/
def check_5fe519a4b377_30 : Rule := ⟨"县（市、区）人民政府", "支持生产经营主体参加国内外产品展销会、交易会、博览会等活动", "鼓励和支持生产经营主体创新商业模式", ["推动品牌营销", "拓宽销售渠道"]⟩
theorem rule_5fe519a4b377_30 (x : Record) :
    review check_5fe519a4b377_30 x = .missing ↔ gap check_5fe519a4b377_30 x :=
  missing_iff check_5fe519a4b377_30 x
example : tests check_5fe519a4b377_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当组织协调生态环境、住房城乡建设、水行政、卫生健康等有关部门，整合饮用水水源水质监测机构和资源，完善监测信息系统和信息共享机制。
并列三项任务
-/
def check_e73df4ca2105_26 : Rule := ⟨"市、县（市、区）人民政府", "组织协调生态环境、住房城乡建设、水行政、卫生健康等有关部门", "整合饮用水水源水质监测机构和资源", ["完善监测信息系统和信息共享机制"]⟩
theorem rule_e73df4ca2105_26 (x : Record) :
    review check_e73df4ca2105_26 x = .missing ↔ gap check_e73df4ca2105_26 x :=
  missing_iff check_e73df4ca2105_26 x
example : tests check_e73df4ca2105_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
