import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十二条（节选）　编制水系保护规划应当遵循以下原则：（一）符合本市国民经济和社会发展规划、城市总体规划和土地利用总体规划；（二）妥善处理水系开发利用与环境保护、生态文明建设与经济社会发展的关系；（三）注重传承与保护历史文化，发挥水系的文化、景观、休闲等功能。
清单义务适用
-/
def check_27ec65d568d8_12 : Rule := ⟨.duty, "编制水系保护规划应当遵循以下原则：", ["符合本市国民经济和社会发展规划、城市总体规划和土地利用总体规划", "妥善处理水系开发利用与环境保护、生态文明建设与经济社会发展的关系", "注重传承与保护历史文化，发挥水系的文化、景观、休闲等功能"]⟩
theorem rule_27ec65d568d8_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_27ec65d568d8_12.items[k]? = some s) (a : eligible e s) :
    review check_27ec65d568d8_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_27ec65d568d8_12 e k s h a
example : tests check_27ec65d568d8_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十三条（节选）　水系保护规划应当包括以下内容：（一）水环境保护和污染防治的目标、任务；（二）水系及重点区域的具体保护范围；（三）限制或者禁止开发利用的项目清单；（四）水污染防治、城镇排水与污水处理规划；（五）水工程设施、道路交通设施、市政管理设施等规划；（六）湿地保护和生态林建设规划；（七）法律、法规规定的其他内容。
清单义务适用
-/
def check_27ec65d568d8_13 : Rule := ⟨.duty, "水系保护规划应当包括以下内容：", ["水环境保护和污染防治的目标、任务", "水系及重点区域的具体保护范围", "限制或者禁止开发利用的项目清单", "水污染防治、城镇排水与污水处理规划", "水工程设施、道路交通设施、市政管理设施等规划", "湿地保护和生态林建设规划", "法律、法规规定的其他内容"]⟩
theorem rule_27ec65d568d8_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_27ec65d568d8_13.items[k]? = some s) (a : eligible e s) :
    review check_27ec65d568d8_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_27ec65d568d8_13 e k s h a
example : tests check_27ec65d568d8_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十二条（节选）　机动车排放检验，不得有以下行为：（一）伪造、篡改排放检验结果或者出具虚假排放检验报告；（二）临时加装或者更换污染控制装置；（三）用其他机动车替代检验；（四）减少被测气体的摄入量，或者稀释被测气体的浓度；（五）故意造成远程监控设备失真、失效；（六）其他弄虚作假、人为干扰正常排放检验的。
清单禁止适用
-/
def check_52e7d72d2274_22 : Rule := ⟨.prohibition, "机动车排放检验，不得有以下行为：", ["伪造、篡改排放检验结果或者出具虚假排放检验报告", "临时加装或者更换污染控制装置", "用其他机动车替代检验", "减少被测气体的摄入量，或者稀释被测气体的浓度", "故意造成远程监控设备失真、失效", "其他弄虚作假、人为干扰正常排放检验的"]⟩
theorem rule_52e7d72d2274_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_52e7d72d2274_22.items[k]? = some s) (a : eligible e s) :
    review check_52e7d72d2274_22 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_52e7d72d2274_22 e k s h a
example : tests check_52e7d72d2274_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第二十七条（节选）　热经营企业应当实行标准化管理和规范化服务，并履行下列义务：（一）按照安全生产法律法规和行业安全生产标准规范，组织安全生产，制定事故抢修和应急处理预案，保障集中供热期间安全、稳定、连续供热；（二）集中供热开始十五日前具备供热条件，三日前开始热态运行；（三）建立供热设施巡检制度，对管理范围内的供热设施进行定期检查，及时消除安全隐患；（四）合理布局、规范建设供热服务中心（站、点），配备与供热规模相适应的专业技术人员，加强日常业务技能和职业素养培训；（五）建立供热服务承诺制度，向社会公示服务内容、办事程序、收费标准、客服电话等，在集中供热期间实行二十四小时值守，并按照有关规定及时处理、答复热用户诉求；（六）通过设立便民收费点、开通网络支付、委托金融机构代收等方式为热用户交纳热费提供便利；（七）定期开展热用户室温抽测，记录测温情况，由检测员和热用户签字后存档；（八）工作人员对热用户室内供热设施进行检查、维修或者开展室温检测时，统一着装并佩戴统一标志、出示有效工作证件；（九）接受集中供热行政主管部门及有关部门对其履行义务情况的监督检查；（十）法律、法规规定的其他义务。
清单义务适用
-/
def check_c1de39ad20a4_27 : Rule := ⟨.duty, "热经营企业应当实行标准化管理和规范化服务，并履行下列义务：", ["按照安全生产法律法规和行业安全生产标准规范，组织安全生产，制定事故抢修和应急处理预案，保障集中供热期间安全、稳定、连续供热", "集中供热开始十五日前具备供热条件，三日前开始热态运行", "建立供热设施巡检制度，对管理范围内的供热设施进行定期检查，及时消除安全隐患", "合理布局、规范建设供热服务中心（站、点），配备与供热规模相适应的专业技术人员，加强日常业务技能和职业素养培训", "建立供热服务承诺制度，向社会公示服务内容、办事程序、收费标准、客服电话等，在集中供热期间实行二十四小时值守，并按照有关规定及时处理、答复热用户诉求", "通过设立便民收费点、开通网络支付、委托金融机构代收等方式为热用户交纳热费提供便利", "定期开展热用户室温抽测，记录测温情况，由检测员和热用户签字后存档", "工作人员对热用户室内供热设施进行检查、维修或者开展室温检测时，统一着装并佩戴统一标志、出示有效工作证件", "接受集中供热行政主管部门及有关部门对其履行义务情况的监督检查", "法律、法规规定的其他义务"]⟩
theorem rule_c1de39ad20a4_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_c1de39ad20a4_27.items[k]? = some s) (a : eligible e s) :
    review check_c1de39ad20a4_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c1de39ad20a4_27 e k s h a
example : tests check_c1de39ad20a4_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
