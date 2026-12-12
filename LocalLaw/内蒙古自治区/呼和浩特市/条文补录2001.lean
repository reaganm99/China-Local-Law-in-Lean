import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第六条（节选）　代表履行下列义务：（一）拥护中国共产党的领导，拥护中国特色社会主义制度，树立社会主义核心价值观，弘扬“蒙古马精神”、“三北精神”，全心全意为人民服务；（二）加强履职学习和调查研究，认真学习习近平新时代中国特色社会主义思想、习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，运用法治思维，提高执行代表职务的能力；（三）模范遵守宪法、法律、法规，保守国家秘密，维护国家利益，铸牢中华民族共同体意识，维护民族团结和祖国统一；（四）宣传国家法律、法规和市人民代表大会及其常务委员会的决议、决定，并协助实施；（五）按时出席市人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作；（六）积极参加市人民代表大会常务委员会组织的视察、专题调研、执法检查和代表联组、代表小组活动；（七）按照市人民代表大会常务委员会的安排，参加对市人民政府及其所属工作部门、市监察委员会、市中级人民法院、市人民检察院的评议活动；（八）与原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；（九）自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；（十）法律、法规规定的其他义务。
清单义务适用
-/
def check_271db2382d6f_6 : Rule := ⟨.duty, "代表履行下列义务：", ["拥护中国共产党的领导，拥护中国特色社会主义制度，树立社会主义核心价值观，弘扬“蒙古马精神”、“三北精神”，全心全意为人民服务", "加强履职学习和调查研究，认真学习习近平新时代中国特色社会主义思想、习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，运用法治思维，提高执行代表职务的能力", "模范遵守宪法、法律、法规，保守国家秘密，维护国家利益，铸牢中华民族共同体意识，维护民族团结和祖国统一", "宣传国家法律、法规和市人民代表大会及其常务委员会的决议、决定，并协助实施", "按时出席市人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，做好会议期间的各项工作", "积极参加市人民代表大会常务委员会组织的视察、专题调研、执法检查和代表联组、代表小组活动", "按照市人民代表大会常务委员会的安排，参加对市人民政府及其所属工作部门、市监察委员会、市中级人民法院、市人民检察院的评议活动", "与原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务", "自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责", "法律、法规规定的其他义务"]⟩
theorem rule_271db2382d6f_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_271db2382d6f_6.items[k]? = some s) (a : eligible e s) :
    review check_271db2382d6f_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_271db2382d6f_6 e k s h a
example : tests check_271db2382d6f_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第五条（节选）　制定地方性法规应当遵循以下指导思想和原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家；（二）坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平；（三）坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动呼和浩特市高质量发展，保障以中国式现代化全面推进中华民族伟大复兴；（四）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制统一、尊严、权威，不得同宪法、法律、行政法规和自治区地方性法规相抵触；（五）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
清单义务适用
-/
def check_6d9f1df4566d_5 : Rule := ⟨.duty, "制定地方性法规应当遵循以下指导思想和原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进中国特色社会主义法治体系建设，保障在法治轨道上全面建设社会主义现代化国家", "坚持以铸牢中华民族共同体意识为工作主线，全面推进中华民族共有精神家园建设，推动各民族共同走向社会主义现代化，促进各民族交往交流交融，提升民族事务治理体系和治理能力现代化水平", "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动呼和浩特市高质量发展，保障以中国式现代化全面推进中华民族伟大复兴", "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制统一、尊严、权威，不得同宪法、法律、行政法规和自治区地方性法规相抵触", "坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义"]⟩
theorem rule_6d9f1df4566d_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_6d9f1df4566d_5.items[k]? = some s) (a : eligible e s) :
    review check_6d9f1df4566d_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6d9f1df4566d_5 e k s h a
example : tests check_6d9f1df4566d_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第七条（节选）　市人民政府物业行政主管部门负责本市住宅小区物业服务的监督管理工作，履行以下职责：（一）贯彻执行国家、自治区物业管理相关法律法规，研究制定本市物业管理相关政策并组织实施；（二）负责制定本市物业管理总体规划、物业服务相关标准和规范，并组织实施和监督检查；（三）指导旗县区物业行政主管部门开展物业服务活动的监督管理工作；（四）负责物业行业诚信管理；（五）提供管理规约、临时管理规约、业主大会议事规则、物业服务合同等文件的示范文本；（六）开展物业行业培训工作；（七）负责监督市辖区住宅专项维修资金的管理和使用，指导旗县人民政府物业行政主管部门开展监督住宅专项维修资金的管理和使用工作；（八）指导行业协会制定和实施自律性规范，开展行业自律工作；（九）法律、法规、规章规定的其他监督管理职责。
清单职责适用
-/
def check_09efb66b2d87_7 : Rule := ⟨.responsibility, "市人民政府物业行政主管部门负责本市住宅小区物业服务的监督管理工作，履行以下职责：", ["贯彻执行国家、自治区物业管理相关法律法规，研究制定本市物业管理相关政策并组织实施", "负责制定本市物业管理总体规划、物业服务相关标准和规范，并组织实施和监督检查", "指导旗县区物业行政主管部门开展物业服务活动的监督管理工作", "负责物业行业诚信管理", "提供管理规约、临时管理规约、业主大会议事规则、物业服务合同等文件的示范文本", "开展物业行业培训工作", "负责监督市辖区住宅专项维修资金的管理和使用，指导旗县人民政府物业行政主管部门开展监督住宅专项维修资金的管理和使用工作", "指导行业协会制定和实施自律性规范，开展行业自律工作", "法律、法规、规章规定的其他监督管理职责"]⟩
theorem rule_09efb66b2d87_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_09efb66b2d87_7.items[k]? = some s) (a : eligible e s) :
    review check_09efb66b2d87_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_09efb66b2d87_7 e k s h a
example : tests check_09efb66b2d87_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第八条（节选）　旗县区人民政府物业行政主管部门负责本行政区域内住宅小区物业服务的监督管理工作，具体履行以下职责：（一）贯彻执行物业管理相关法律法规和政策；（二）组织实施物业管理相关工作，配合处理物业服务纠纷；（三）负责物业管理区域划分、调整；（四）监督管理本行政区域内物业服务人依法履行义务，开展法律法规和职业培训；（五）负责物业服务人信用评价内容的审核工作；（六）负责物业管理招投标、物业服务人、物业服务合同、临时管理规约等文件的备案工作；（七）指导和监督建设单位和物业服务人依法开展物业承接查验以及物业服务用房移交工作，负责承接查验的备案；（八）法律、法规、规章规定的其他监督管理职责。
清单职责适用
-/
def check_09efb66b2d87_8 : Rule := ⟨.responsibility, "旗县区人民政府物业行政主管部门负责本行政区域内住宅小区物业服务的监督管理工作，具体履行以下职责：", ["贯彻执行物业管理相关法律法规和政策", "组织实施物业管理相关工作，配合处理物业服务纠纷", "负责物业管理区域划分、调整", "监督管理本行政区域内物业服务人依法履行义务，开展法律法规和职业培训", "负责物业服务人信用评价内容的审核工作", "负责物业管理招投标、物业服务人、物业服务合同、临时管理规约等文件的备案工作", "指导和监督建设单位和物业服务人依法开展物业承接查验以及物业服务用房移交工作，负责承接查验的备案", "法律、法规、规章规定的其他监督管理职责"]⟩
theorem rule_09efb66b2d87_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_09efb66b2d87_8.items[k]? = some s) (a : eligible e s) :
    review check_09efb66b2d87_8 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_09efb66b2d87_8 e k s h a
example : tests check_09efb66b2d87_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十七条（节选）　个人养犬应当符合下列条件：（一）有完全民事行为能力；（二）有规范养犬的知识；（三）在本市有固定的独户居住住所。
清单义务适用
-/
def check_56534298c201_17 : Rule := ⟨.duty, "个人养犬应当符合下列条件：", ["有完全民事行为能力", "有规范养犬的知识", "在本市有固定的独户居住住所"]⟩
theorem rule_56534298c201_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_56534298c201_17.items[k]? = some s) (a : eligible e s) :
    review check_56534298c201_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_56534298c201_17 e k s h a
example : tests check_56534298c201_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第八条（节选）　城市规划设置中小学、幼儿园用地，应当符合下列标准：（一）每2万人口区域内预留一所不低于36个班规模的中学建设用地；（二）每1万人口区域内预留一所不低于24个班规模的小学建设用地；（三）每3000—5000人口区域内预留一所不低于6个班规模的幼儿园建设用地。
清单义务适用
-/
def check_c2c3829f3f39_8 : Rule := ⟨.duty, "城市规划设置中小学、幼儿园用地，应当符合下列标准：", ["每2万人口区域内预留一所不低于36个班规模的中学建设用地", "每1万人口区域内预留一所不低于24个班规模的小学建设用地", "每3000—5000人口区域内预留一所不低于6个班规模的幼儿园建设用地"]⟩
theorem rule_c2c3829f3f39_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_c2c3829f3f39_8.items[k]? = some s) (a : eligible e s) :
    review check_c2c3829f3f39_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c2c3829f3f39_8 e k s h a
example : tests check_c2c3829f3f39_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十一条（节选）　新建房屋供热设施的设计应当达到下列要求：（一）与供热面积相适应；（二）符合国家、自治区和本市制定的建筑节能要求和供热系统节能标准；（三）安装分户控制装置、温度调控装置和热计量装置。
清单义务适用
-/
def check_56ef24c27cfe_11 : Rule := ⟨.duty, "新建房屋供热设施的设计应当达到下列要求：", ["与供热面积相适应", "符合国家、自治区和本市制定的建筑节能要求和供热系统节能标准", "安装分户控制装置、温度调控装置和热计量装置"]⟩
theorem rule_56ef24c27cfe_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_56ef24c27cfe_11.items[k]? = some s) (a : eligible e s) :
    review check_56ef24c27cfe_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_56ef24c27cfe_11 e k s h a
example : tests check_56ef24c27cfe_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十七条（节选）　以在建工程抵押的，抵押合同还应当载明以下内容：（一）《国有土地使用权证》和《建设工程规划许可证》编号；（二）已交纳的土地使用权出让金或者需交纳的相当于土地使用权出让金的款额；（三）已投入在建工程的工程款款额；（四）施工进度及工程竣工日期；（五）已完成的工作量和工程量。
清单义务适用
-/
def check_fc7e751185bc_17 : Rule := ⟨.duty, "以在建工程抵押的，抵押合同还应当载明以下内容：", ["《国有土地使用权证》和《建设工程规划许可证》编号", "已交纳的土地使用权出让金或者需交纳的相当于土地使用权出让金的款额", "已投入在建工程的工程款款额", "施工进度及工程竣工日期", "已完成的工作量和工程量"]⟩
theorem rule_fc7e751185bc_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_fc7e751185bc_17.items[k]? = some s) (a : eligible e s) :
    review check_fc7e751185bc_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fc7e751185bc_17 e k s h a
example : tests check_fc7e751185bc_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二十条（节选）　禁止从事下列危及排水设施安全的活动：（一）向雨水箅子等雨水排放设施中排放、倾倒餐厨油污、垃圾、生活污水；（二）向排水设施排放有害气体和烹饪油烟；（三）擅自向排水设施直接加压排水；（四）通过吸污车、槽车、储水罐等运输工具或者容器违规排放、倾倒生活污水或者向排水设施排放未达到城市污水处理设施处理工艺要求的工业废水；（五）法律、法规规定的其他危及排水设施安全的行为。
清单禁止适用
-/
def check_8b736f9ce5ff_20 : Rule := ⟨.prohibition, "禁止从事下列危及排水设施安全的活动：", ["向雨水箅子等雨水排放设施中排放、倾倒餐厨油污、垃圾、生活污水", "向排水设施排放有害气体和烹饪油烟", "擅自向排水设施直接加压排水", "通过吸污车、槽车、储水罐等运输工具或者容器违规排放、倾倒生活污水或者向排水设施排放未达到城市污水处理设施处理工艺要求的工业废水", "法律、法规规定的其他危及排水设施安全的行为"]⟩
theorem rule_8b736f9ce5ff_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_8b736f9ce5ff_20.items[k]? = some s) (a : eligible e s) :
    review check_8b736f9ce5ff_20 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_8b736f9ce5ff_20 e k s h a
example : tests check_8b736f9ce5ff_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第十三条（节选）　大青山前坡生态保护区域内，禁止下列建设活动：（一）建设住宅、别墅等各类房地产开发项目；（二）建设有损生态环境的工业项目；（三）开矿、采砂、取土；（四）建设工业固体废物集中贮存、处置设施及场所；（五）设置生活垃圾填埋场及处置设施；（六）建设其他污染环境、破坏生态的建筑物、构筑物。
清单禁止适用
-/
def check_ccca55c5d98f_13 : Rule := ⟨.prohibition, "大青山前坡生态保护区域内，禁止下列建设活动：", ["建设住宅、别墅等各类房地产开发项目", "建设有损生态环境的工业项目", "开矿、采砂、取土", "建设工业固体废物集中贮存、处置设施及场所", "设置生活垃圾填埋场及处置设施", "建设其他污染环境、破坏生态的建筑物、构筑物"]⟩
theorem rule_ccca55c5d98f_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_ccca55c5d98f_13.items[k]? = some s) (a : eligible e s) :
    review check_ccca55c5d98f_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_ccca55c5d98f_13 e k s h a
example : tests check_ccca55c5d98f_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第十二条（节选）　大黑河郊野公园生态保护区域内，除因公共利益需要实施生态保护建设活动外，禁止下列建设活动：（一）建设永久性建筑物或者实施其他各类房地产等商业开发行为；（二）建设各类工业项目；（三）挖沙、取土、围栏；（四）建设工业固体废物集中贮存、处置设施及场所；（五）设置生活垃圾填埋场及处置设施；（六）其他污染环境、破坏生态的建设活动。
清单禁止适用
-/
def check_e2fa5d33bf04_12 : Rule := ⟨.prohibition, "大黑河郊野公园生态保护区域内，除因公共利益需要实施生态保护建设活动外，禁止下列建设活动：", ["建设永久性建筑物或者实施其他各类房地产等商业开发行为", "建设各类工业项目", "挖沙、取土、围栏", "建设工业固体废物集中贮存、处置设施及场所", "设置生活垃圾填埋场及处置设施", "其他污染环境、破坏生态的建设活动"]⟩
theorem rule_e2fa5d33bf04_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2fa5d33bf04_12.items[k]? = some s) (a : eligible e s) :
    review check_e2fa5d33bf04_12 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e2fa5d33bf04_12 e k s h a
example : tests check_e2fa5d33bf04_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第十二条（节选）　用于出租汽车经营的车辆，应当符合以下条件：（一）安装具有卫星定位、行驶记录、应急报警、数据实时传输等功能的车载设施设备；（二）车辆技术性能符合运营安全相关标准要求，油气两用燃料汽车或者燃气汽车随车气瓶应当符合国家有关规定要求；（三）法律、法规规定的其他条件。
清单义务适用
-/
def check_36f1bc958b6e_12 : Rule := ⟨.duty, "用于出租汽车经营的车辆，应当符合以下条件：", ["安装具有卫星定位、行驶记录、应急报警、数据实时传输等功能的车载设施设备", "车辆技术性能符合运营安全相关标准要求，油气两用燃料汽车或者燃气汽车随车气瓶应当符合国家有关规定要求", "法律、法规规定的其他条件"]⟩
theorem rule_36f1bc958b6e_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_36f1bc958b6e_12.items[k]? = some s) (a : eligible e s) :
    review check_36f1bc958b6e_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_36f1bc958b6e_12 e k s h a
example : tests check_36f1bc958b6e_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十八条（节选）　中标候选人公示信息应当与评标报告一致，依法必须进行招标的建设工程的中标候选人公示应当载明以下内容：（一）中标候选人排序、名称、投标报价、质量、工期（交货期）、投标所需的业绩证明；（二）中标候选人按照招标文件要求承诺的项目负责人姓名及其相关证书名称和编号；（三）中标候选人响应招标文件要求的资格能力条件的情况；（四）中标候选人的评分情况；（五）提出异议的渠道和方式；（六）招标文件规定公示的其他内容。
清单义务适用
-/
def check_ec59706402f5_38 : Rule := ⟨.duty, "中标候选人公示信息应当与评标报告一致，依法必须进行招标的建设工程的中标候选人公示应当载明以下内容：", ["中标候选人排序、名称、投标报价、质量、工期（交货期）、投标所需的业绩证明", "中标候选人按照招标文件要求承诺的项目负责人姓名及其相关证书名称和编号", "中标候选人响应招标文件要求的资格能力条件的情况", "中标候选人的评分情况", "提出异议的渠道和方式", "招标文件规定公示的其他内容"]⟩
theorem rule_ec59706402f5_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_ec59706402f5_38.items[k]? = some s) (a : eligible e s) :
    review check_ec59706402f5_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ec59706402f5_38 e k s h a
example : tests check_ec59706402f5_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第十八条（节选）　申请领取《村镇房屋建设准建证》应当具备下列条件：（一）批准用地权属证件；（二）放线、验线证明材料。
清单义务适用
-/
def check_5da3b8f500b4_18 : Rule := ⟨.duty, "申请领取《村镇房屋建设准建证》应当具备下列条件：", ["批准用地权属证件", "放线、验线证明材料"]⟩
theorem rule_5da3b8f500b4_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_5da3b8f500b4_18.items[k]? = some s) (a : eligible e s) :
    review check_5da3b8f500b4_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5da3b8f500b4_18 e k s h a
example : tests check_5da3b8f500b4_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十四条（节选）　水土保持实施计划应当包括以下主要内容：（一）组织领导与施工管理；（二）水土保持各项措施及实施进度安排；（三）水土保持年度投资安排。
清单义务适用
-/
def check_15edd20c3e19_14 : Rule := ⟨.duty, "水土保持实施计划应当包括以下主要内容：", ["组织领导与施工管理", "水土保持各项措施及实施进度安排", "水土保持年度投资安排"]⟩
theorem rule_15edd20c3e19_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_15edd20c3e19_14.items[k]? = some s) (a : eligible e s) :
    review check_15edd20c3e19_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_15edd20c3e19_14 e k s h a
example : tests check_15edd20c3e19_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第二十九条（节选）　市、旗县区人民政府住房和城乡建设、交通运输、水行政等主管部门，履行海绵城市建设监督检查职责时，可以采取下列措施：（一）要求被检查单位提供有关海绵城市建设工程的文件和资料；（二）进入被检查单位施工现场进行检查；（三）发现有影响海绵城市建设工程质量的问题时，责令改正。
清单许可适用
-/
def check_ca3361116b48_29 : Rule := ⟨.option, "市、旗县区人民政府住房和城乡建设、交通运输、水行政等主管部门，履行海绵城市建设监督检查职责时，可以采取下列措施：", ["要求被检查单位提供有关海绵城市建设工程的文件和资料", "进入被检查单位施工现场进行检查", "发现有影响海绵城市建设工程质量的问题时，责令改正"]⟩
theorem rule_ca3361116b48_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_ca3361116b48_29.items[k]? = some s) (a : eligible e s) :
    review check_ca3361116b48_29 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ca3361116b48_29 e k s h a
example : tests check_ca3361116b48_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
