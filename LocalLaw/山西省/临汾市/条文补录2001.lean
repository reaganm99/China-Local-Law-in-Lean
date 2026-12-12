import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十五条（节选）　道路保洁的作业单位，应当采取以下措施防止扬尘污染：（一）按照道路保洁的有关规定进行作业，在干燥等容易产生扬尘的气象条件下，增加市区主要道路的洒水、冲洗次数；（二）城区主要道路实行高压清洗等机械化清扫冲刷方式，其他道路逐步推广机械化清扫冲刷方式；（三）人工方式清扫作业的，采取洒水等有效的抑尘措施。
清单义务适用
-/
def check_d442be7e0010_45 : Rule := ⟨.duty, "道路保洁的作业单位，应当采取以下措施防止扬尘污染：", ["按照道路保洁的有关规定进行作业，在干燥等容易产生扬尘的气象条件下，增加市区主要道路的洒水、冲洗次数", "城区主要道路实行高压清洗等机械化清扫冲刷方式，其他道路逐步推广机械化清扫冲刷方式", "人工方式清扫作业的，采取洒水等有效的抑尘措施"]⟩
theorem rule_d442be7e0010_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_d442be7e0010_45.items[k]? = some s) (a : eligible e s) :
    review check_d442be7e0010_45 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d442be7e0010_45 e k s h a
example : tests check_d442be7e0010_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第十条（节选）　建设单位对建筑工程施工扬尘污染防治承担下列职责：（一）将施工扬尘污染防治费用列入工程造价，在施工承包合同中明确相关内容，并按合同约定或者相关规定及时支付给施工单位；（二）建筑工程项目有两家及以上施工单位的，协调解决共用场地、道路的扬尘污染防治问题；（三）对暂时不能开工的建设用地的裸露地面进行覆盖，或者对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖；（四）法律、法规规定的其他职责。
清单职责适用
-/
def check_d3f127b8f70e_10 : Rule := ⟨.responsibility, "建设单位对建筑工程施工扬尘污染防治承担下列职责：", ["将施工扬尘污染防治费用列入工程造价，在施工承包合同中明确相关内容，并按合同约定或者相关规定及时支付给施工单位", "建筑工程项目有两家及以上施工单位的，协调解决共用场地、道路的扬尘污染防治问题", "对暂时不能开工的建设用地的裸露地面进行覆盖，或者对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖", "法律、法规规定的其他职责"]⟩
theorem rule_d3f127b8f70e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3f127b8f70e_10.items[k]? = some s) (a : eligible e s) :
    review check_d3f127b8f70e_10 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d3f127b8f70e_10 e k s h a
example : tests check_d3f127b8f70e_10 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第十一条（节选）　施工单位对建筑工程施工扬尘污染防治承担下列职责：（一）编制施工扬尘污染防治方案，并向主管部门备案；（二）落实施工扬尘污染防治措施，控制扬尘污染源；（三）对项目管理人员、作业人员进行施工扬尘污染防治措施的培训教育，规范施工行为；（四）合理使用施工扬尘污染防治费用，保证专款专用；（五）在施工现场出入口设立扬尘污染防治监管公示牌，公布扬尘污染防治措施、相关责任人、扬尘监督管理部门等信息；（六）开展施工现场扬尘污染在线监测，保证相关监测设备的正常运行；（七）定期开展施工扬尘污染防治检查和评估，对施工过程中存在的扬尘污染问题进行原因分析，制定相应整改、防范措施并跟踪落实；（八）收集整理施工扬尘污染防治的管理资料和检查记录；（九）法律、法规规定的其他职责。
清单职责适用
-/
def check_d3f127b8f70e_11 : Rule := ⟨.responsibility, "施工单位对建筑工程施工扬尘污染防治承担下列职责：", ["编制施工扬尘污染防治方案，并向主管部门备案", "落实施工扬尘污染防治措施，控制扬尘污染源", "对项目管理人员、作业人员进行施工扬尘污染防治措施的培训教育，规范施工行为", "合理使用施工扬尘污染防治费用，保证专款专用", "在施工现场出入口设立扬尘污染防治监管公示牌，公布扬尘污染防治措施、相关责任人、扬尘监督管理部门等信息", "开展施工现场扬尘污染在线监测，保证相关监测设备的正常运行", "定期开展施工扬尘污染防治检查和评估，对施工过程中存在的扬尘污染问题进行原因分析，制定相应整改、防范措施并跟踪落实", "收集整理施工扬尘污染防治的管理资料和检查记录", "法律、法规规定的其他职责"]⟩
theorem rule_d3f127b8f70e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3f127b8f70e_11.items[k]? = some s) (a : eligible e s) :
    review check_d3f127b8f70e_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d3f127b8f70e_11 e k s h a
example : tests check_d3f127b8f70e_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第十三条（节选）　房屋建筑工程施工单位除符合第十二条之规定外，还应当采取下列扬尘污染防治措施：（一）车辆出口处按照有关规定设置洗车台、冲洗设备、排水沟、泥浆沉淀池等车辆冲洗设施，出场车辆应当进行除泥冲洗；（二）建筑结构脚手架外侧应当设置符合标准的密目式安全网或者阻燃防尘网；（三）场内装卸的建筑土方、水泥、砂石等物料应当集中、分类堆放，并采取覆盖、密闭等防尘措施；（四）清理楼层、脚手架、高处平台等处的建筑垃圾应当采取洒水、喷雾（淋）等降尘措施，楼层内清扫出的建筑垃圾应当密封清运，不得高空抛撒；（五）施工现场出入口按照规定安装建筑垃圾和土方运输视频监控设备，场内按照规定安装扬尘在线监测设施。
清单义务适用
-/
def check_d3f127b8f70e_13 : Rule := ⟨.duty, "房屋建筑工程施工单位除符合第十二条之规定外，还应当采取下列扬尘污染防治措施：", ["车辆出口处按照有关规定设置洗车台、冲洗设备、排水沟、泥浆沉淀池等车辆冲洗设施，出场车辆应当进行除泥冲洗", "建筑结构脚手架外侧应当设置符合标准的密目式安全网或者阻燃防尘网", "场内装卸的建筑土方、水泥、砂石等物料应当集中、分类堆放，并采取覆盖、密闭等防尘措施", "清理楼层、脚手架、高处平台等处的建筑垃圾应当采取洒水、喷雾（淋）等降尘措施，楼层内清扫出的建筑垃圾应当密封清运，不得高空抛撒", "施工现场出入口按照规定安装建筑垃圾和土方运输视频监控设备，场内按照规定安装扬尘在线监测设施"]⟩
theorem rule_d3f127b8f70e_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3f127b8f70e_13.items[k]? = some s) (a : eligible e s) :
    review check_d3f127b8f70e_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d3f127b8f70e_13 e k s h a
example : tests check_d3f127b8f70e_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第十四条（节选）　市政基础设施建设工程施工单位除符合第十二条之规定外，还应当采取下列扬尘污染防治措施：（一）施工现场不能中断交通的，应当设置便民通道，并进行硬化处理；（二）市政道路施工时配备洒水车辆，对临时裸露、未固化场地等易产生扬尘污染的区域进行洒水降尘；（三）合理分段作业，采取分段开挖、分段回填的方式施工、路基土方填筑时，及时碾压并辅以洒水降尘；（四）实施路面切割、破碎、钻凿等作业时，应当采取围护、遮挡、喷雾（淋）等降尘措施。
清单义务适用
-/
def check_d3f127b8f70e_14 : Rule := ⟨.duty, "市政基础设施建设工程施工单位除符合第十二条之规定外，还应当采取下列扬尘污染防治措施：", ["施工现场不能中断交通的，应当设置便民通道，并进行硬化处理", "市政道路施工时配备洒水车辆，对临时裸露、未固化场地等易产生扬尘污染的区域进行洒水降尘", "合理分段作业，采取分段开挖、分段回填的方式施工、路基土方填筑时，及时碾压并辅以洒水降尘", "实施路面切割、破碎、钻凿等作业时，应当采取围护、遮挡、喷雾（淋）等降尘措施"]⟩
theorem rule_d3f127b8f70e_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3f127b8f70e_14.items[k]? = some s) (a : eligible e s) :
    review check_d3f127b8f70e_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d3f127b8f70e_14 e k s h a
example : tests check_d3f127b8f70e_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第十五条（节选）　建（构）筑物拆除工程施工单位除符合第十二条之规定外，还应当采取下列扬尘污染防治措施：（一）配备能满足拆除工程压尘需要的洒水车、雾炮机或者其他喷雾（淋）设备，拆除作业时持续洒水或者喷雾（淋）；（二）拆除建（构）筑物时，按照建（构）筑物实际高度采取防尘围护等措施，防止拆除中粉尘、废弃物飘散；（三）建筑垃圾应当集中堆放，采取洒水、遮盖等防尘措施并及时清运，不得在施工现场围挡外堆放。
清单义务适用
-/
def check_d3f127b8f70e_15 : Rule := ⟨.duty, "建（构）筑物拆除工程施工单位除符合第十二条之规定外，还应当采取下列扬尘污染防治措施：", ["配备能满足拆除工程压尘需要的洒水车、雾炮机或者其他喷雾（淋）设备，拆除作业时持续洒水或者喷雾（淋）", "拆除建（构）筑物时，按照建（构）筑物实际高度采取防尘围护等措施，防止拆除中粉尘、废弃物飘散", "建筑垃圾应当集中堆放，采取洒水、遮盖等防尘措施并及时清运，不得在施工现场围挡外堆放"]⟩
theorem rule_d3f127b8f70e_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_d3f127b8f70e_15.items[k]? = some s) (a : eligible e s) :
    review check_d3f127b8f70e_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d3f127b8f70e_15 e k s h a
example : tests check_d3f127b8f70e_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
