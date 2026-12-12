import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十七条（节选）　政府建设的农村人居环境治理基础设施可以选择以下运营维护方式：（一）由乡镇人民政府、街道办事处运营维护；（二）委托所在村（居）民委员会运营维护；（三）通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护。
清单许可适用
-/
def check_e94d9ca5beb4_17 : Rule := ⟨.option, "政府建设的农村人居环境治理基础设施可以选择以下运营维护方式：", ["由乡镇人民政府、街道办事处运营维护", "委托所在村（居）民委员会运营维护", "通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护"]⟩
theorem rule_e94d9ca5beb4_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_e94d9ca5beb4_17.items[k]? = some s) (a : eligible e s) :
    review check_e94d9ca5beb4_17 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e94d9ca5beb4_17 e k s h a
example : tests check_e94d9ca5beb4_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十五条（节选）　乡镇规划编制技术规定应当包含以下内容：（一）乡镇建设用地的分类与标准；（二）居住、公共管理与公共服务、商业服务业、工业、道路交通、公用设施、绿地与广场等各类用地布局规定；（三）防灾减灾、历史文化保护、绿化景观、环境卫生、管线综合等规划要求；（四）乡镇总体规划、镇控制性详细规划编制的具体要求。
清单义务适用
-/
def check_adfa622165bf_15 : Rule := ⟨.duty, "乡镇规划编制技术规定应当包含以下内容：", ["乡镇建设用地的分类与标准", "居住、公共管理与公共服务、商业服务业、工业、道路交通、公用设施、绿地与广场等各类用地布局规定", "防灾减灾、历史文化保护、绿化景观、环境卫生、管线综合等规划要求", "乡镇总体规划、镇控制性详细规划编制的具体要求"]⟩
theorem rule_adfa622165bf_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_adfa622165bf_15.items[k]? = some s) (a : eligible e s) :
    review check_adfa622165bf_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_adfa622165bf_15 e k s h a
example : tests check_adfa622165bf_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十七条（节选）　市、县（区）人民政府应当依据重污染天气的预警等级及时启动应急预案，根据应急需要可以采取下列应急措施：（一）责令应急预案中确定的有关企业停产或者限产；（二）限制部分机动车行驶、限制部分非道路移动机械使用；（三）停止工地土石方作业和建（构）筑物拆除施工；（四）停止在房屋建设、大型商业建筑装修、防水作业、外立面改造作业、道路沥青面层摊铺、管道以及栏杆喷涂作业中使用有机溶剂；（五）停止在汽车维修喷涂作业中使用有机溶剂；（六）组织开展人工影响天气作业等应急措施；（七）国家和省规定的其他应急措施。
清单许可适用
-/
def check_5ab7482024a3_37 : Rule := ⟨.option, "市、县（区）人民政府应当依据重污染天气的预警等级及时启动应急预案，根据应急需要可以采取下列应急措施：", ["责令应急预案中确定的有关企业停产或者限产", "限制部分机动车行驶、限制部分非道路移动机械使用", "停止工地土石方作业和建（构）筑物拆除施工", "停止在房屋建设、大型商业建筑装修、防水作业、外立面改造作业、道路沥青面层摊铺、管道以及栏杆喷涂作业中使用有机溶剂", "停止在汽车维修喷涂作业中使用有机溶剂", "组织开展人工影响天气作业等应急措施", "国家和省规定的其他应急措施"]⟩
theorem rule_5ab7482024a3_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_5ab7482024a3_37.items[k]? = some s) (a : eligible e s) :
    review check_5ab7482024a3_37 e (k+1) = resolve .option (e.acted s) :=
  applicable check_5ab7482024a3_37 e k s h a
example : tests check_5ab7482024a3_37 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十四条（节选）　任何单位和个人不得有以下行为：（一）擅自在道路两侧施划停车泊位；（二）擅自在城市重点道路设置路缘接坡、隔离桩、地锁或者放置其他障碍物占用临时占道停车泊位；（三）占用道路、桥梁、广场、人行天桥、地下通道、绿地等公共场所堆放物料，影响市容和环境卫生；（四）占用道路、广场、绿地等公共场所弃置车辆和大型机械设备；（五）占用道路、桥梁、广场、人行天桥、地下通道及其他公共场所摆摊设点、兜售物品，影响市容和环境卫生；（六）在树木、市政公用设施或者其他临街公共空间晾晒、吊挂、缠绕物品，影响市容和环境卫生；（七）占用道路、绿地等公共场所从事棋牌等娱乐活动，影响市容和环境卫生；（八）在城市重点道路采取敲锣打鼓、车载广播等形式开展商业巡游宣传活动，影响市容和环境卫生。
清单禁止适用
-/
def check_97d3876da6a5_14 : Rule := ⟨.prohibition, "任何单位和个人不得有以下行为：", ["擅自在道路两侧施划停车泊位", "擅自在城市重点道路设置路缘接坡、隔离桩、地锁或者放置其他障碍物占用临时占道停车泊位", "占用道路、桥梁、广场、人行天桥、地下通道、绿地等公共场所堆放物料，影响市容和环境卫生", "占用道路、广场、绿地等公共场所弃置车辆和大型机械设备", "占用道路、桥梁、广场、人行天桥、地下通道及其他公共场所摆摊设点、兜售物品，影响市容和环境卫生", "在树木、市政公用设施或者其他临街公共空间晾晒、吊挂、缠绕物品，影响市容和环境卫生", "占用道路、绿地等公共场所从事棋牌等娱乐活动，影响市容和环境卫生", "在城市重点道路采取敲锣打鼓、车载广播等形式开展商业巡游宣传活动，影响市容和环境卫生"]⟩
theorem rule_97d3876da6a5_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_97d3876da6a5_14.items[k]? = some s) (a : eligible e s) :
    review check_97d3876da6a5_14 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_97d3876da6a5_14 e k s h a
example : tests check_97d3876da6a5_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第十条（节选）　业主在物业管理活动中享有以下权利：（一）按照物业服务合同的约定接受物业服务人提供的服务，并监督合同履行；（二）依法申请成立业主大会，选举业主委员会委员、候补委员，并依法享有被选举权；（三）对业主大会筹备组成员、换届小组成员人选提出意见；（四）参加业主大会会议并行使投票权，或者申请列席业主委员会会议，并提出工作建议；（五）提出制定和修改管理规约、业主大会议事规则的建议；（六）监督业主委员会工作，申请罢免业主委员会委员、候补委员；（七）对物业使用、维护、改造等方案进行监督；（八）要求业主委员会公开依法属于全体业主共有的车位、会所、架空层、广告位等租赁经营及其他公共收益的收支情况；（九）反映、举报、劝阻、制止物业服务区域内的违法建设、侵占绿地等行为；（十）法律、法规规定以及管理规约约定的其他权利。
清单权利适用
-/
def check_f8d46ccd85fa_10 : Rule := ⟨.right, "业主在物业管理活动中享有以下权利：", ["按照物业服务合同的约定接受物业服务人提供的服务，并监督合同履行", "依法申请成立业主大会，选举业主委员会委员、候补委员，并依法享有被选举权", "对业主大会筹备组成员、换届小组成员人选提出意见", "参加业主大会会议并行使投票权，或者申请列席业主委员会会议，并提出工作建议", "提出制定和修改管理规约、业主大会议事规则的建议", "监督业主委员会工作，申请罢免业主委员会委员、候补委员", "对物业使用、维护、改造等方案进行监督", "要求业主委员会公开依法属于全体业主共有的车位、会所、架空层、广告位等租赁经营及其他公共收益的收支情况", "反映、举报、劝阻、制止物业服务区域内的违法建设、侵占绿地等行为", "法律、法规规定以及管理规约约定的其他权利"]⟩
theorem rule_f8d46ccd85fa_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_f8d46ccd85fa_10.items[k]? = some s) (a : eligible e s) :
    review check_f8d46ccd85fa_10 e (k+1) = resolve .right (e.acted s) :=
  applicable check_f8d46ccd85fa_10 e k s h a
example : tests check_f8d46ccd85fa_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第三十条（节选）　市、区县人民政府环境保护主管部门履行下列职责：（一）组织编制集中式饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施；（二）组织编制城市集中式饮用水水源保护区划定和调整方案，经批准后监督实施；（三）定期开展水源地环境状况评估，安装在线监测装置，监测水环境质量。
清单职责适用
-/
def check_004236776583_30 : Rule := ⟨.responsibility, "市、区县人民政府环境保护主管部门履行下列职责：", ["组织编制集中式饮用水水源保护区环境保护和污染防治规划，经同级人民政府批准后组织实施", "组织编制城市集中式饮用水水源保护区划定和调整方案，经批准后监督实施", "定期开展水源地环境状况评估，安装在线监测装置，监测水环境质量"]⟩
theorem rule_004236776583_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_004236776583_30.items[k]? = some s) (a : eligible e s) :
    review check_004236776583_30 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_004236776583_30 e k s h a
example : tests check_004236776583_30 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
