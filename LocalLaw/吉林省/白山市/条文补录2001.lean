import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十三条（节选）　政府建设的农村人居环境治理基础设施可以选择以下运营维护方式：（一）由乡（镇）人民政府、街道办事处运营维护；（二）委托所在村（居）民委员会运营维护；（三）通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护。
清单许可适用
-/
def check_1b4b68a579c9_13 : Rule := ⟨.option, "政府建设的农村人居环境治理基础设施可以选择以下运营维护方式：", ["由乡（镇）人民政府、街道办事处运营维护", "委托所在村（居）民委员会运营维护", "通过招投标、竞争性谈判等公平竞争方式确定符合条件的单位运营维护"]⟩
theorem rule_1b4b68a579c9_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_1b4b68a579c9_13.items[k]? = some s) (a : eligible e s) :
    review check_1b4b68a579c9_13 e (k+1) = resolve .option (e.acted s) :=
  applicable check_1b4b68a579c9_13 e k s h a
example : tests check_1b4b68a579c9_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第十四条（节选）　城市管理行政执法部门在查处违法行为时，可以依法采取下列措施：（一）勘验、拍照、录音、摄像等；（二）现场设置警示标志；（三）询问案件当事人、证人等；（四）查阅、调取、复制有关文件资料等；（五）法律法规规定的其他措施。
清单许可适用
-/
def check_081176c8c6fd_14 : Rule := ⟨.option, "城市管理行政执法部门在查处违法行为时，可以依法采取下列措施：", ["勘验、拍照、录音、摄像等", "现场设置警示标志", "询问案件当事人、证人等", "查阅、调取、复制有关文件资料等", "法律法规规定的其他措施"]⟩
theorem rule_081176c8c6fd_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_081176c8c6fd_14.items[k]? = some s) (a : eligible e s) :
    review check_081176c8c6fd_14 e (k+1) = resolve .option (e.acted s) :=
  applicable check_081176c8c6fd_14 e k s h a
example : tests check_081176c8c6fd_14 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第九条（节选）　公民应当遵守下列公共环境卫生文明行为规范：（一）不得随地吐痰、便溺、乱扔垃圾；（二）不得在禁烟场所吸烟，不得随意丢弃烟蒂；（三）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性疾病时佩戴口罩；（四）文明如厕，维护公共厕所卫生，爱护设施设备；（五）不得在建筑物、构筑物以及树木、户外设施上涂写、刻画或者未经批准悬挂、张贴宣传品；（六）进行户外踏青、出游等活动，应当保护环境、爱护花草树木，主动回收产生的垃圾；（七）按照规定文明饲养宠物；（八）按照规定分类投放生活垃圾；（九）应当遵守的其他公共环境卫生文明行为规范。
清单义务适用
-/
def check_bc323a212755_9 : Rule := ⟨.duty, "公民应当遵守下列公共环境卫生文明行为规范：", ["不得随地吐痰、便溺、乱扔垃圾", "不得在禁烟场所吸烟，不得随意丢弃烟蒂", "在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性疾病时佩戴口罩", "文明如厕，维护公共厕所卫生，爱护设施设备", "不得在建筑物、构筑物以及树木、户外设施上涂写、刻画或者未经批准悬挂、张贴宣传品", "进行户外踏青、出游等活动，应当保护环境、爱护花草树木，主动回收产生的垃圾", "按照规定文明饲养宠物", "按照规定分类投放生活垃圾", "应当遵守的其他公共环境卫生文明行为规范"]⟩
theorem rule_bc323a212755_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc323a212755_9.items[k]? = some s) (a : eligible e s) :
    review check_bc323a212755_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bc323a212755_9 e k s h a
example : tests check_bc323a212755_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十三条（节选）　公民应当遵守下列家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，赡养老人；（二）家庭和睦，勤俭持家，培育和传承良好家风；（三）关心爱护未成年人健康成长，履行对未成年人的监护职责和抚养教育义务，培养其养成良好文明行为习惯；（四）应当遵守的其他家庭文明行为规范。
清单义务适用
-/
def check_bc323a212755_13 : Rule := ⟨.duty, "公民应当遵守下列家庭文明行为规范：", ["弘扬孝德文化，尊敬长辈，赡养老人", "家庭和睦，勤俭持家，培育和传承良好家风", "关心爱护未成年人健康成长，履行对未成年人的监护职责和抚养教育义务，培养其养成良好文明行为习惯", "应当遵守的其他家庭文明行为规范"]⟩
theorem rule_bc323a212755_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc323a212755_13.items[k]? = some s) (a : eligible e s) :
    review check_bc323a212755_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bc323a212755_13 e k s h a
example : tests check_bc323a212755_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十七条（节选）　单位和个人应当遵守下列餐饮文明行为规范：（一）机关、学校、企业事业等集中供餐单位应当建立健全节约用餐管理规范和监督检查制度，按用餐人数采购、配餐，减少浪费；（二）餐饮经营者应当科学合理设计菜单，提供小份菜和打包服务，提示消费者合理点餐；（三）集中供餐单位、餐饮经营者等应当建立节约用餐提醒制度，在醒目位置张贴或者摆放反食品浪费标识；（四）培养节约用餐消费习惯，适量点餐，剩餐打包，践行“光盘行动”；（五）讲究餐桌礼仪，提倡使用公筷公勺；（六）应当遵守的其他餐饮文明行为规范。
清单义务适用
-/
def check_bc323a212755_17 : Rule := ⟨.duty, "单位和个人应当遵守下列餐饮文明行为规范：", ["机关、学校、企业事业等集中供餐单位应当建立健全节约用餐管理规范和监督检查制度，按用餐人数采购、配餐，减少浪费", "餐饮经营者应当科学合理设计菜单，提供小份菜和打包服务，提示消费者合理点餐", "集中供餐单位、餐饮经营者等应当建立节约用餐提醒制度，在醒目位置张贴或者摆放反食品浪费标识", "培养节约用餐消费习惯，适量点餐，剩餐打包，践行“光盘行动”", "讲究餐桌礼仪，提倡使用公筷公勺", "应当遵守的其他餐饮文明行为规范"]⟩
theorem rule_bc323a212755_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_bc323a212755_17.items[k]? = some s) (a : eligible e s) :
    review check_bc323a212755_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bc323a212755_17 e k s h a
example : tests check_bc323a212755_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第八条（节选）　餐厨垃圾收运单位应当遵守下列规定：（一）按照环境卫生作业标准、规范和收运协议，及时收运餐厨垃圾，并根据餐厨垃圾产生量及时调整收运时间和频次；（二）收集餐厨垃圾作业后，应当及时清理作业场所；（三）使用专用密闭车辆收运餐厨垃圾，保持运输车辆及相关设施完好、整洁，并喷涂统一的标识标志；（四）按照规定路线和时间，运送餐厨垃圾至处理单位。
清单义务适用
-/
def check_807655db570e_8 : Rule := ⟨.duty, "餐厨垃圾收运单位应当遵守下列规定：", ["按照环境卫生作业标准、规范和收运协议，及时收运餐厨垃圾，并根据餐厨垃圾产生量及时调整收运时间和频次", "收集餐厨垃圾作业后，应当及时清理作业场所", "使用专用密闭车辆收运餐厨垃圾，保持运输车辆及相关设施完好、整洁，并喷涂统一的标识标志", "按照规定路线和时间，运送餐厨垃圾至处理单位"]⟩
theorem rule_807655db570e_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_807655db570e_8.items[k]? = some s) (a : eligible e s) :
    review check_807655db570e_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_807655db570e_8 e k s h a
example : tests check_807655db570e_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第九条（节选）　餐厨垃圾处理单位应当遵守下列规定：（一）按照国家有关规定和技术标准处理餐厨垃圾；（二）按照规定设立安全机构，配备安全管理人员，制定安全管理制度；（三）按照要求配备餐厨垃圾处理设施设备，并保证设施设备运行完好；（四）实施餐厨垃圾无害化处理应当严格遵守环境保护有关规定，防止产生二次污染；（五）应当按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开。
清单义务适用
-/
def check_807655db570e_9 : Rule := ⟨.duty, "餐厨垃圾处理单位应当遵守下列规定：", ["按照国家有关规定和技术标准处理餐厨垃圾", "按照规定设立安全机构，配备安全管理人员，制定安全管理制度", "按照要求配备餐厨垃圾处理设施设备，并保证设施设备运行完好", "实施餐厨垃圾无害化处理应当严格遵守环境保护有关规定，防止产生二次污染", "应当按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开"]⟩
theorem rule_807655db570e_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_807655db570e_9.items[k]? = some s) (a : eligible e s) :
    review check_807655db570e_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_807655db570e_9 e k s h a
example : tests check_807655db570e_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
