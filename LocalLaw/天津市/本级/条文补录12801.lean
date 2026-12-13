import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第五条（节选）　下列事项可以作为代表议案提出：（一）要求制定、修改或者废止地方性法规；（二）法律、法规和市人民代表大会及其常务委员会通过的决议、决定在贯彻实施中涉及的重大问题；（三）本市行政区域内的重大事项需要由市人民代表大会及其常务委员会作决议、决定；（四）市人民代表大会及其常务委员会职权范围内的其他事项。
列举事项的分项归属
-/
def check_8b7fb74b7800_5 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["要求制定、修改或者废止地方性法规", "法律、法规和市人民代表大会及其常务委员会通过的决议、决定在贯彻实施中涉及的重大问题", "本市行政区域内的重大事项需要由市人民代表大会及其常务委员会作决议、决定", "市人民代表大会及其常务委员会职权范围内的其他事项"]⟩
theorem rule_8b7fb74b7800_5 (e : Evidence) :
    confirmed check_8b7fb74b7800_5 e = true ↔ e.sameCase = true ∧ e.common check_8b7fb74b7800_5.head = .yes ∧
      (∃ s ∈ check_8b7fb74b7800_5.items, matched check_8b7fb74b7800_5 e s = true) ∧
      (requiresAll check_8b7fb74b7800_5.mode = true → ∀ s ∈ check_8b7fb74b7800_5.items, accounted check_8b7fb74b7800_5 e s = true) :=
  confirmed_iff check_8b7fb74b7800_5 e
set_option maxRecDepth 4096 in
example : tests check_8b7fb74b7800_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四条（节选）　精神文明建设的主要任务是：（一）加强理想信念教育，筑牢团结奋斗的共同思想基础；（二）加强道德教育，推进社会公德、职业道德、家庭美德、个人品德建设；（三）加强文化教育，弘扬中华优秀传统文化，继承革命文化，发展社会主义先进文化；（四）加强纪律和法治教育，强化社会责任意识、规则意识，倡导契约精神，推进诚信建设；（五）普及科学知识、崇尚科学精神，推进移风易俗、弘扬时代新风；（六）推进志愿服务，倡导友爱互助，弘扬奉献精神；（七）开展群众性精神文明创建活动，推进全域创建文明城市、文明村镇、文明单位、文明家庭、文明校园等活动；（八）国家确定的其他精神文明建设工作。
职责清单中适用项目的记录
-/
def check_11b3d906f18f_4 : Rule :=
  ⟨"精神文明建设的主要任务是：", .role, ["加强理想信念教育，筑牢团结奋斗的共同思想基础", "加强道德教育，推进社会公德、职业道德、家庭美德、个人品德建设", "加强文化教育，弘扬中华优秀传统文化，继承革命文化，发展社会主义先进文化", "加强纪律和法治教育，强化社会责任意识、规则意识，倡导契约精神，推进诚信建设", "普及科学知识、崇尚科学精神，推进移风易俗、弘扬时代新风", "推进志愿服务，倡导友爱互助，弘扬奉献精神", "开展群众性精神文明创建活动，推进全域创建文明城市、文明村镇、文明单位、文明家庭、文明校园等活动", "国家确定的其他精神文明建设工作"]⟩
theorem rule_11b3d906f18f_4 (e : Evidence) :
    confirmed check_11b3d906f18f_4 e = true ↔ e.sameCase = true ∧ e.common check_11b3d906f18f_4.head = .yes ∧
      (∃ s ∈ check_11b3d906f18f_4.items, matched check_11b3d906f18f_4 e s = true) ∧
      (requiresAll check_11b3d906f18f_4.mode = true → ∀ s ∈ check_11b3d906f18f_4.items, accounted check_11b3d906f18f_4 e s = true) :=
  confirmed_iff check_11b3d906f18f_4 e
set_option maxRecDepth 4096 in
example : tests check_11b3d906f18f_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第六条（节选）　农民从事下列活动的，依法可以设立农民专业合作社：（一）种植、养殖、捕捞生产；（二）农产品销售、加工、贮藏和运输；（三）农业机械作业及维修服务；（四）农业科技推广服务；（五）农村家庭手工业；（六）农业休闲观光和乡村民俗文化旅游；（七）沼气等农村可再生能源利用；（八）其他农业生产经营服务活动。
列举事项的分项归属
-/
def check_d0155772349b_6 : Rule :=
  ⟨"农民从事下列活动的，依法可以设立农民专业合作社：", .candidate, ["种植、养殖、捕捞生产", "农产品销售、加工、贮藏和运输", "农业机械作业及维修服务", "农业科技推广服务", "农村家庭手工业", "农业休闲观光和乡村民俗文化旅游", "沼气等农村可再生能源利用", "其他农业生产经营服务活动"]⟩
theorem rule_d0155772349b_6 (e : Evidence) :
    confirmed check_d0155772349b_6 e = true ↔ e.sameCase = true ∧ e.common check_d0155772349b_6.head = .yes ∧
      (∃ s ∈ check_d0155772349b_6.items, matched check_d0155772349b_6 e s = true) ∧
      (requiresAll check_d0155772349b_6.mode = true → ∀ s ∈ check_d0155772349b_6.items, accounted check_d0155772349b_6 e s = true) :=
  confirmed_iff check_d0155772349b_6 e
set_option maxRecDepth 4096 in
example : tests check_d0155772349b_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第七条（节选）　人大街道工委根据区人大常委会的安排和交办，在街道辖区内协助做好以下监督、选举和其他工作：（一）组织人大代表参加履职学习；（二）组织区人大代表听取街道办事处工作报告；（三）组织区人大代表对区级预算草案初步方案提出意见，听取预算执行情况、国有资产管理情况的报告；（四）组织对法律、法规实施情况进行检查，组织区人大代表在本街道开展视察和专题调研；（五）承担区人大代表选举、补选、罢免的有关工作；（六）组织区人大代表向原选区选民报告履职情况，按照规定做好代表履职登记工作；（七）做好人大代表之家、人大代表联络站等代表履职服务平台建设和管理运行服务，发挥好平台的功能作用；（八）区人大常委会安排和交办的其他工作。
列举事项的分项归属
-/
def check_ce5d489fbbe3_7 : Rule :=
  ⟨"人大街道工委根据区人大常委会的安排和交办，在街道辖区内协助做好以下监督、选举和其他工作：", .candidate, ["组织人大代表参加履职学习", "组织区人大代表听取街道办事处工作报告", "组织区人大代表对区级预算草案初步方案提出意见，听取预算执行情况、国有资产管理情况的报告", "组织对法律、法规实施情况进行检查，组织区人大代表在本街道开展视察和专题调研", "承担区人大代表选举、补选、罢免的有关工作", "组织区人大代表向原选区选民报告履职情况，按照规定做好代表履职登记工作", "做好人大代表之家、人大代表联络站等代表履职服务平台建设和管理运行服务，发挥好平台的功能作用", "区人大常委会安排和交办的其他工作"]⟩
theorem rule_ce5d489fbbe3_7 (e : Evidence) :
    confirmed check_ce5d489fbbe3_7 e = true ↔ e.sameCase = true ∧ e.common check_ce5d489fbbe3_7.head = .yes ∧
      (∃ s ∈ check_ce5d489fbbe3_7.items, matched check_ce5d489fbbe3_7 e s = true) ∧
      (requiresAll check_ce5d489fbbe3_7.mode = true → ∀ s ∈ check_ce5d489fbbe3_7.items, accounted check_ce5d489fbbe3_7 e s = true) :=
  confirmed_iff check_ce5d489fbbe3_7 e
set_option maxRecDepth 4096 in
example : tests check_ce5d489fbbe3_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十二条（节选）　本市历史文化名城的范围涵盖全部行政区域，保护对象主要包括：（一）世界文化遗产、不可移动文物；（二）历史文化名城、名镇、名村；（三）历史城区、历史文化街区、历史地段、历史建筑；（四）传统村落、工业遗产、农业文化遗产、红色资源、风景名胜区、历史名园、历史风貌建筑、古树名木；（五）非物质文化遗产、地名文化遗产；（六）法律、法规和本市历史文化名城保护规划规定的其他保护对象。
列举事项的分项归属
-/
def check_cb0a147a2168_12 : Rule :=
  ⟨"本市历史文化名城的范围涵盖全部行政区域，保护对象主要包括：", .candidate, ["世界文化遗产、不可移动文物", "历史文化名城、名镇、名村", "历史城区、历史文化街区、历史地段、历史建筑", "传统村落、工业遗产、农业文化遗产、红色资源、风景名胜区、历史名园、历史风貌建筑、古树名木", "非物质文化遗产、地名文化遗产", "法律、法规和本市历史文化名城保护规划规定的其他保护对象"]⟩
theorem rule_cb0a147a2168_12 (e : Evidence) :
    confirmed check_cb0a147a2168_12 e = true ↔ e.sameCase = true ∧ e.common check_cb0a147a2168_12.head = .yes ∧
      (∃ s ∈ check_cb0a147a2168_12.items, matched check_cb0a147a2168_12 e s = true) ∧
      (requiresAll check_cb0a147a2168_12.mode = true → ∀ s ∈ check_cb0a147a2168_12.items, accounted check_cb0a147a2168_12 e s = true) :=
  confirmed_iff check_cb0a147a2168_12 e
set_option maxRecDepth 4096 in
example : tests check_cb0a147a2168_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第十条（节选）　下列地名不得重名：（一）区、乡、镇、街道办事处行政区划的名称；（二）新建主干路、次干路的名称；（三）外环线以内的地名；（四）外环线以外同一区内的村庄、道路、住宅地名；（五）同一乡镇、街道办事处所辖区域内的地名。
列举禁令的行为命中
-/
def check_1deeda4d6617_10 : Rule :=
  ⟨"下列地名不得重名：", .prohibited, ["区、乡、镇、街道办事处行政区划的名称", "新建主干路、次干路的名称", "外环线以内的地名", "外环线以外同一区内的村庄、道路、住宅地名", "同一乡镇、街道办事处所辖区域内的地名"]⟩
theorem rule_1deeda4d6617_10 (e : Evidence) :
    confirmed check_1deeda4d6617_10 e = true ↔ e.sameCase = true ∧ e.common check_1deeda4d6617_10.head = .yes ∧
      (∃ s ∈ check_1deeda4d6617_10.items, matched check_1deeda4d6617_10 e s = true) ∧
      (requiresAll check_1deeda4d6617_10.mode = true → ∀ s ∈ check_1deeda4d6617_10.items, accounted check_1deeda4d6617_10 e s = true) :=
  confirmed_iff check_1deeda4d6617_10 e
set_option maxRecDepth 4096 in
example : tests check_1deeda4d6617_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十八条（节选）　养老保险基金经办机构负责下列企业职工基本养老保险金具体营运工作：（一）负责基本养老保险基金的筹集、管理、支付、保值和增值工作；（二）定期编制基本养老保险基金预算、决算草案；（三）核算用人单位与缴纳养老保险基金有关的报表和账目；（四）接受用人单位和职工以及退休人员对养老保险的查询，做好服务工作；（五）应当办理的其他养老保险事宜。
列举事项的分项归属
-/
def check_8f06f2d45a09_28 : Rule :=
  ⟨"养老保险基金经办机构负责下列企业职工基本养老保险金具体营运工作：", .candidate, ["负责基本养老保险基金的筹集、管理、支付、保值和增值工作", "定期编制基本养老保险基金预算、决算草案", "核算用人单位与缴纳养老保险基金有关的报表和账目", "接受用人单位和职工以及退休人员对养老保险的查询，做好服务工作", "应当办理的其他养老保险事宜"]⟩
theorem rule_8f06f2d45a09_28 (e : Evidence) :
    confirmed check_8f06f2d45a09_28 e = true ↔ e.sameCase = true ∧ e.common check_8f06f2d45a09_28.head = .yes ∧
      (∃ s ∈ check_8f06f2d45a09_28.items, matched check_8f06f2d45a09_28 e s = true) ∧
      (requiresAll check_8f06f2d45a09_28.mode = true → ∀ s ∈ check_8f06f2d45a09_28.items, accounted check_8f06f2d45a09_28 e s = true) :=
  confirmed_iff check_8f06f2d45a09_28 e
set_option maxRecDepth 4096 in
example : tests check_8f06f2d45a09_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第八条（节选）　宗教团体具有下列职能：（一）协助人民政府和有关部门贯彻落实法律、法规、规章和政策，维护信教公民的合法权益，增强信教公民法治观念；（二）指导规范教务活动，建立健全规章制度并督促落实；（三）从事宗教文化研究，开展宗教思想建设，挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释；（四）加强宗教教职人员教育培训，提高宗教教职人员综合素质；（五）认定、管理宗教教职人员，并向市宗教事务部门备案，建立、完善宗教教职人员档案；（六）法律、法规、规章和宗教团体章程规定的其他职能。
职责清单中适用项目的记录
-/
def check_8b3b780d39d7_8 : Rule :=
  ⟨"宗教团体具有下列职能：", .role, ["协助人民政府和有关部门贯彻落实法律、法规、规章和政策，维护信教公民的合法权益，增强信教公民法治观念", "指导规范教务活动，建立健全规章制度并督促落实", "从事宗教文化研究，开展宗教思想建设，挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释", "加强宗教教职人员教育培训，提高宗教教职人员综合素质", "认定、管理宗教教职人员，并向市宗教事务部门备案，建立、完善宗教教职人员档案", "法律、法规、规章和宗教团体章程规定的其他职能"]⟩
theorem rule_8b3b780d39d7_8 (e : Evidence) :
    confirmed check_8b3b780d39d7_8 e = true ↔ e.sameCase = true ∧ e.common check_8b3b780d39d7_8.head = .yes ∧
      (∃ s ∈ check_8b3b780d39d7_8.items, matched check_8b3b780d39d7_8 e s = true) ∧
      (requiresAll check_8b3b780d39d7_8.mode = true → ∀ s ∈ check_8b3b780d39d7_8.items, accounted check_8b3b780d39d7_8 e s = true) :=
  confirmed_iff check_8b3b780d39d7_8 e
set_option maxRecDepth 4096 in
example : tests check_8b3b780d39d7_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十九条（节选）　居民会议职权：（一）听取和审议居民委员会的工作报告；（二）讨论制定居民公约；（三）撤换和补选居民委员会成员；（四）监督本居民委员会财产的管理和使用情况；（五）讨论决定涉及本居住地区居民利益的重要事项。
列举事项的分项归属
-/
def check_20c636b1e497_19 : Rule :=
  ⟨"居民会议职权：", .candidate, ["听取和审议居民委员会的工作报告", "讨论制定居民公约", "撤换和补选居民委员会成员", "监督本居民委员会财产的管理和使用情况", "讨论决定涉及本居住地区居民利益的重要事项"]⟩
theorem rule_20c636b1e497_19 (e : Evidence) :
    confirmed check_20c636b1e497_19 e = true ↔ e.sameCase = true ∧ e.common check_20c636b1e497_19.head = .yes ∧
      (∃ s ∈ check_20c636b1e497_19.items, matched check_20c636b1e497_19 e s = true) ∧
      (requiresAll check_20c636b1e497_19.mode = true → ∀ s ∈ check_20c636b1e497_19.items, accounted check_20c636b1e497_19 e s = true) :=
  confirmed_iff check_20c636b1e497_19 e
set_option maxRecDepth 4096 in
example : tests check_20c636b1e497_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十三条（节选）　必须招标的项目，招标人符合下列条件可以自行招标，并在招标前向有关行政监督部门备案：（一）具有法人资格；（二）具有与编制招标文件和组织评标活动相适应的专业人员；（三）具备完善的招标、评标管理制度；（四）法律、法规规定的其他条件。
列举事项的分项归属
-/
def check_ace1addfd1ec_13 : Rule :=
  ⟨"必须招标的项目，招标人符合下列条件可以自行招标，并在招标前向有关行政监督部门备案：", .candidate, ["具有法人资格", "具有与编制招标文件和组织评标活动相适应的专业人员", "具备完善的招标、评标管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_ace1addfd1ec_13 (e : Evidence) :
    confirmed check_ace1addfd1ec_13 e = true ↔ e.sameCase = true ∧ e.common check_ace1addfd1ec_13.head = .yes ∧
      (∃ s ∈ check_ace1addfd1ec_13.items, matched check_ace1addfd1ec_13 e s = true) ∧
      (requiresAll check_ace1addfd1ec_13.mode = true → ∀ s ∈ check_ace1addfd1ec_13.items, accounted check_ace1addfd1ec_13 e s = true) :=
  confirmed_iff check_ace1addfd1ec_13 e
set_option maxRecDepth 4096 in
example : tests check_ace1addfd1ec_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第四条（节选）　法治宣传教育的主要任务是：（一）学习宣传习近平法治思想，引导全社会坚定不移走中国特色社会主义法治道路；（二）宣传以宪法为核心的中国特色社会主义法律体系，普及宪法以及法律、法规基本知识；（三）宣传社会主义法治理念，营造和培养自觉尊法学法守法用法的法治氛围和法治习惯；（四）建设社会主义法治文化，传承中华优秀传统法律文化，弘扬社会主义核心价值观和中华民族传统美德；（五）宣传立法、执法、司法、守法等法治实践及其成果，推进法治宣传教育与依法治理相融合，提升社会治理法治化水平。
职责清单中适用项目的记录
-/
def check_aac27703cae1_4 : Rule :=
  ⟨"法治宣传教育的主要任务是：", .role, ["学习宣传习近平法治思想，引导全社会坚定不移走中国特色社会主义法治道路", "宣传以宪法为核心的中国特色社会主义法律体系，普及宪法以及法律、法规基本知识", "宣传社会主义法治理念，营造和培养自觉尊法学法守法用法的法治氛围和法治习惯", "建设社会主义法治文化，传承中华优秀传统法律文化，弘扬社会主义核心价值观和中华民族传统美德", "宣传立法、执法、司法、守法等法治实践及其成果，推进法治宣传教育与依法治理相融合，提升社会治理法治化水平"]⟩
theorem rule_aac27703cae1_4 (e : Evidence) :
    confirmed check_aac27703cae1_4 e = true ↔ e.sameCase = true ∧ e.common check_aac27703cae1_4.head = .yes ∧
      (∃ s ∈ check_aac27703cae1_4.items, matched check_aac27703cae1_4 e s = true) ∧
      (requiresAll check_aac27703cae1_4.mode = true → ∀ s ∈ check_aac27703cae1_4.items, accounted check_aac27703cae1_4 e s = true) :=
  confirmed_iff check_aac27703cae1_4 e
set_option maxRecDepth 4096 in
example : tests check_aac27703cae1_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第十五条（节选）　下列事项由业主大会决定：（一）制定、修改业主大会议事规则和管理规约；（二）选举、更换业主委员会成员，监督业主委员会的工作；（三）审定物业服务合同内容，选聘、解聘物业服务企业；（四）制定、修改、审议物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度或者物业服务企业提出的其他管理事项；（五）专项维修资金的筹集、使用方案，并监督实施；（六）改建、重建建筑物及其附属设施；（七）改变共有部分的用途或者利用共有部分从事经营活动；（八）涉及业主共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_d020bc3e5b24_15 : Rule :=
  ⟨"下列事项由业主大会决定：", .candidate, ["制定、修改业主大会议事规则和管理规约", "选举、更换业主委员会成员，监督业主委员会的工作", "审定物业服务合同内容，选聘、解聘物业服务企业", "制定、修改、审议物业管理区域内共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度或者物业服务企业提出的其他管理事项", "专项维修资金的筹集、使用方案，并监督实施", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "涉及业主共有和共同管理权利的其他重大事项"]⟩
theorem rule_d020bc3e5b24_15 (e : Evidence) :
    confirmed check_d020bc3e5b24_15 e = true ↔ e.sameCase = true ∧ e.common check_d020bc3e5b24_15.head = .yes ∧
      (∃ s ∈ check_d020bc3e5b24_15.items, matched check_d020bc3e5b24_15 e s = true) ∧
      (requiresAll check_d020bc3e5b24_15.mode = true → ∀ s ∈ check_d020bc3e5b24_15.items, accounted check_d020bc3e5b24_15 e s = true) :=
  confirmed_iff check_d020bc3e5b24_15 e
set_option maxRecDepth 4096 in
example : tests check_d020bc3e5b24_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第十四条（节选）　下列非生活用水户的用水计划指标和计划执行情况由市节水主管部门负责核定和考核：（一）直接从市管河道、渠道（暗渠）、水库等取水的；（二）从跨区引水工程取水的；（三）在中心城区直接取用地下水的；（四）取用矿泉水的；（五）从中心城区和东丽区、西青区、津南区、北辰区公共自来水管网取水的市属单位及其所属单位年取水量在一万立方米以上的；（六）从中心城区和东丽区、西青区、津南区、北辰区公共自来水管网取水的年取水量三万立方米以上且无主管部门的单位（不含特种行业）。
列举事项的分项归属
-/
def check_4d01c3ceb63c_14 : Rule :=
  ⟨"下列非生活用水户的用水计划指标和计划执行情况由市节水主管部门负责核定和考核：", .candidate, ["直接从市管河道、渠道（暗渠）、水库等取水的", "从跨区引水工程取水的", "在中心城区直接取用地下水的", "取用矿泉水的", "从中心城区和东丽区、西青区、津南区、北辰区公共自来水管网取水的市属单位及其所属单位年取水量在一万立方米以上的", "从中心城区和东丽区、西青区、津南区、北辰区公共自来水管网取水的年取水量三万立方米以上且无主管部门的单位（不含特种行业）"]⟩
theorem rule_4d01c3ceb63c_14 (e : Evidence) :
    confirmed check_4d01c3ceb63c_14 e = true ↔ e.sameCase = true ∧ e.common check_4d01c3ceb63c_14.head = .yes ∧
      (∃ s ∈ check_4d01c3ceb63c_14.items, matched check_4d01c3ceb63c_14 e s = true) ∧
      (requiresAll check_4d01c3ceb63c_14.mode = true → ∀ s ∈ check_4d01c3ceb63c_14.items, accounted check_4d01c3ceb63c_14 e s = true) :=
  confirmed_iff check_4d01c3ceb63c_14 e
set_option maxRecDepth 4096 in
example : tests check_4d01c3ceb63c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第二十四条（节选）　文化主管部门可以根据需要，采取下列措施支持非物质文化遗产代表性项目的保护单位和代表性传承人开展传承、传播活动：（一）提供必要的场所；（二）提供必要的保护补助费用；（三）支持开展知识和技艺传授、展示、讲学、学术研究和生产等活动；（四）组织开展非物质文化遗产培训、交流活动；（五）支持参与社会公益性活动；（六）支持开展传承、传播活动的其他措施。
列举事项的分项归属
-/
def check_15cc1f10c5cf_24 : Rule :=
  ⟨"文化主管部门可以根据需要，采取下列措施支持非物质文化遗产代表性项目的保护单位和代表性传承人开展传承、传播活动：", .candidate, ["提供必要的场所", "提供必要的保护补助费用", "支持开展知识和技艺传授、展示、讲学、学术研究和生产等活动", "组织开展非物质文化遗产培训、交流活动", "支持参与社会公益性活动", "支持开展传承、传播活动的其他措施"]⟩
theorem rule_15cc1f10c5cf_24 (e : Evidence) :
    confirmed check_15cc1f10c5cf_24 e = true ↔ e.sameCase = true ∧ e.common check_15cc1f10c5cf_24.head = .yes ∧
      (∃ s ∈ check_15cc1f10c5cf_24.items, matched check_15cc1f10c5cf_24 e s = true) ∧
      (requiresAll check_15cc1f10c5cf_24.mode = true → ∀ s ∈ check_15cc1f10c5cf_24.items, accounted check_15cc1f10c5cf_24 e s = true) :=
  confirmed_iff check_15cc1f10c5cf_24 e
set_option maxRecDepth 4096 in
example : tests check_15cc1f10c5cf_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三条（节选）　其主要任务是：（一）促进高新技术成果商品化、产业化、国际化；（二）吸引国内外高等学校、科研机构到园区从事高新技术的研究与开发，促进生产、教学、科研相结合；（三）应用高新技术改造传统产业；（四）引进国外高新技术、资金和现代管理方式，促进国内外经济技术合作，发展外向型经济；（五）深化高新技术企业产权、用工、分配和保险等制度的改革。
职责清单中适用项目的记录
-/
def check_680d457bf860_3 : Rule :=
  ⟨"其主要任务是：", .role, ["促进高新技术成果商品化、产业化、国际化", "吸引国内外高等学校、科研机构到园区从事高新技术的研究与开发，促进生产、教学、科研相结合", "应用高新技术改造传统产业", "引进国外高新技术、资金和现代管理方式，促进国内外经济技术合作，发展外向型经济", "深化高新技术企业产权、用工、分配和保险等制度的改革"]⟩
theorem rule_680d457bf860_3 (e : Evidence) :
    confirmed check_680d457bf860_3 e = true ↔ e.sameCase = true ∧ e.common check_680d457bf860_3.head = .yes ∧
      (∃ s ∈ check_680d457bf860_3.items, matched check_680d457bf860_3 e s = true) ∧
      (requiresAll check_680d457bf860_3.mode = true → ∀ s ∈ check_680d457bf860_3.items, accounted check_680d457bf860_3 e s = true) :=
  confirmed_iff check_680d457bf860_3 e
set_option maxRecDepth 4096 in
example : tests check_680d457bf860_3 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
