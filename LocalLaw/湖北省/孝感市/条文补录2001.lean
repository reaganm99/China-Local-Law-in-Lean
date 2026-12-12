import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十九条（节选）　任何单位和个人不得实施下列妨碍机动车停放或者通行的行为：（一）擅自在道路上或者其他公共区域内设置地桩、地锁、石墩或者其他障碍物妨碍机动车停放或者通行；（二）擅自设置或者撤除停车泊位；（三）占用停车泊位从事机动车保洁、装饰、维修等经营活动；（四）破坏停车设施、设备；（五）其他妨碍机动车停放或者通行的行为。
清单禁止适用
-/
def check_eda5b6702c72_29 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列妨碍机动车停放或者通行的行为：", ["擅自在道路上或者其他公共区域内设置地桩、地锁、石墩或者其他障碍物妨碍机动车停放或者通行", "擅自设置或者撤除停车泊位", "占用停车泊位从事机动车保洁、装饰、维修等经营活动", "破坏停车设施、设备", "其他妨碍机动车停放或者通行的行为"]⟩
theorem rule_eda5b6702c72_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_eda5b6702c72_29.items[k]? = some s) (a : eligible e s) :
    review check_eda5b6702c72_29 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_eda5b6702c72_29 e k s h a
example : tests check_eda5b6702c72_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十二条（节选）　城市管理执法人员开展执法活动，可以依法采取下列措施：（一）以勘验、拍照、录音、摄像等方式进行现场取证；（二）在现场设置警示标志；（三）询问案件当事人、证人等；（四）查阅、调取、复制有关文件资料等；（五）依法查封、扣押与违法行为有关的场所、设施、财物；（六）法律法规规定的其他措施。
清单许可适用
-/
def check_43dd72750018_52 : Rule := ⟨.option, "城市管理执法人员开展执法活动，可以依法采取下列措施：", ["以勘验、拍照、录音、摄像等方式进行现场取证", "在现场设置警示标志", "询问案件当事人、证人等", "查阅、调取、复制有关文件资料等", "依法查封、扣押与违法行为有关的场所、设施、财物", "法律法规规定的其他措施"]⟩
theorem rule_43dd72750018_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_43dd72750018_52.items[k]? = some s) (a : eligible e s) :
    review check_43dd72750018_52 e (k+1) = resolve .option (e.acted s) :=
  applicable check_43dd72750018_52 e k s h a
example : tests check_43dd72750018_52 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十二条（节选）　建设项目应当安排配套绿化用地，其绿地率应当达到下列标准：（一）新建区的住宅项目不低于30%，旧城改建区的住宅项目不低于25%；（二）行政办公、文化、教育科研、体育、医疗卫生等项目不低于35%；（三）交通枢纽和公用设施项目不低于20%；（四）商业服务业设施项目不低于20%；（五）工业、物流仓储等项目为10%至15%；（六）城市主干道不低于20%，次干道不低于15%。
清单义务适用
-/
def check_9a0586dae762_12 : Rule := ⟨.duty, "建设项目应当安排配套绿化用地，其绿地率应当达到下列标准：", ["新建区的住宅项目不低于30%，旧城改建区的住宅项目不低于25%", "行政办公、文化、教育科研、体育、医疗卫生等项目不低于35%", "交通枢纽和公用设施项目不低于20%", "商业服务业设施项目不低于20%", "工业、物流仓储等项目为10%至15%", "城市主干道不低于20%，次干道不低于15%"]⟩
theorem rule_9a0586dae762_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_9a0586dae762_12.items[k]? = some s) (a : eligible e s) :
    review check_9a0586dae762_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9a0586dae762_12 e k s h a
example : tests check_9a0586dae762_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第十四条（节选）　建设项目应当落实下列海绵城市建设要求：（一）建筑与小区建设因地制宜推广采取屋顶绿化、透水铺装、植草沟、下沉式绿地、雨水桶、蓄水池等措施，提高对雨水的积存和滞蓄能力；（二）道路与广场建设改变雨水快排、直排方式，扩大使用透水铺装，利用人行道、绿化隔离带及相邻绿地对雨水进行下渗、滞蓄和净化；（三）公园和绿地建设采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝设施建设实施雨污分流，并结合雨水利用、排水防涝等要求，科学布局建设雨水调蓄设施；（五）海绵城市建设的其他要求。
清单义务适用
-/
def check_f565945dc484_14 : Rule := ⟨.duty, "建设项目应当落实下列海绵城市建设要求：", ["建筑与小区建设因地制宜推广采取屋顶绿化、透水铺装、植草沟、下沉式绿地、雨水桶、蓄水池等措施，提高对雨水的积存和滞蓄能力", "道路与广场建设改变雨水快排、直排方式，扩大使用透水铺装，利用人行道、绿化隔离带及相邻绿地对雨水进行下渗、滞蓄和净化", "公园和绿地建设采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝设施建设实施雨污分流，并结合雨水利用、排水防涝等要求，科学布局建设雨水调蓄设施", "海绵城市建设的其他要求"]⟩
theorem rule_f565945dc484_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_f565945dc484_14.items[k]? = some s) (a : eligible e s) :
    review check_f565945dc484_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f565945dc484_14 e k s h a
example : tests check_f565945dc484_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
