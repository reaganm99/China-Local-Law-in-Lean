import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第三十一条（节选）　道路停车泊位的经营者应当遵守下列服务规范：（一）工作人员佩戴统一标识和工作牌证；（二）向车辆驾驶人出具停车凭证，引导车辆有序停放；（三）确保停车设施、设备的正常运行；（四）按照公示的停车种类提供停车服务；（五）严格执行价格主管部门核定的计费时段、计费方式和收费标准，开具税务部门统一监制的税务发票；（六）法律、法规规定的其他事项。
清单义务适用
-/
def check_d8bfaac483b1_31 : Rule := ⟨.duty, "道路停车泊位的经营者应当遵守下列服务规范：", ["工作人员佩戴统一标识和工作牌证", "向车辆驾驶人出具停车凭证，引导车辆有序停放", "确保停车设施、设备的正常运行", "按照公示的停车种类提供停车服务", "严格执行价格主管部门核定的计费时段、计费方式和收费标准，开具税务部门统一监制的税务发票", "法律、法规规定的其他事项"]⟩
theorem rule_d8bfaac483b1_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8bfaac483b1_31.items[k]? = some s) (a : eligible e s) :
    review check_d8bfaac483b1_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d8bfaac483b1_31 e k s h a
example : tests check_d8bfaac483b1_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十条（节选）　房屋建筑工程施工，除遵守本条例第九条规定外，还应当采取下列防尘措施：（一）施工现场外脚手架、围墙等除设置符合标准的密目式防尘网外，还应当按照规定安装和使用自动喷雾系统或者采取其他降尘措施；（二）清理楼层、高处平台的建筑垃圾，采取洒水、喷淋等防尘措施，采用密闭器具或者管道运输，禁止从高处向下倾倒或者抛撒；（三）按照规定在施工现场出入口安装监控摄像装置，在现场内安装扬尘在线监控设施，并保证正常运行。
清单义务适用
-/
def check_dda2eaa1bdba_10 : Rule := ⟨.duty, "房屋建筑工程施工，除遵守本条例第九条规定外，还应当采取下列防尘措施：", ["施工现场外脚手架、围墙等除设置符合标准的密目式防尘网外，还应当按照规定安装和使用自动喷雾系统或者采取其他降尘措施", "清理楼层、高处平台的建筑垃圾，采取洒水、喷淋等防尘措施，采用密闭器具或者管道运输，禁止从高处向下倾倒或者抛撒", "按照规定在施工现场出入口安装监控摄像装置，在现场内安装扬尘在线监控设施，并保证正常运行"]⟩
theorem rule_dda2eaa1bdba_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_dda2eaa1bdba_10.items[k]? = some s) (a : eligible e s) :
    review check_dda2eaa1bdba_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dda2eaa1bdba_10 e k s h a
example : tests check_dda2eaa1bdba_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十二条（节选）　城市道路挖掘和地下管线施工，除遵守本条例第九条规定外，还应当采取下列防尘措施：（一）采用分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施；（二）道路或者绿地内各类管线敷设完成后，及时修复破损路面或者绿化；（三）对车辆通行的临时便道进行硬化，定期洒水、清扫。
清单义务适用
-/
def check_dda2eaa1bdba_12 : Rule := ⟨.duty, "城市道路挖掘和地下管线施工，除遵守本条例第九条规定外，还应当采取下列防尘措施：", ["采用分段开挖、分段回填方式施工，已回填的沟槽，采取覆盖、洒水等防尘措施", "道路或者绿地内各类管线敷设完成后，及时修复破损路面或者绿化", "对车辆通行的临时便道进行硬化，定期洒水、清扫"]⟩
theorem rule_dda2eaa1bdba_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_dda2eaa1bdba_12.items[k]? = some s) (a : eligible e s) :
    review check_dda2eaa1bdba_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dda2eaa1bdba_12 e k s h a
example : tests check_dda2eaa1bdba_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十四条（节选）　城市道路保洁作业应当采取下列防尘措施：（一）推广使用清洁动力机械化清扫等低尘作业方式；（二）采用人工方式清扫的，应当符合市容环境卫生作业规范；（三）定期冲洗隔离栅栏、绿化带上附着的积尘，及时清理道路两侧的浮泥、砂石；（四）在高温、干燥等容易产生扬尘污染的气象条件下，增加洒水降尘或者冲洗作业的频次；（五）发生暴雨、洪水、内涝等情况后，及时清理道路渣土、废弃物。
清单义务适用
-/
def check_dda2eaa1bdba_14 : Rule := ⟨.duty, "城市道路保洁作业应当采取下列防尘措施：", ["推广使用清洁动力机械化清扫等低尘作业方式", "采用人工方式清扫的，应当符合市容环境卫生作业规范", "定期冲洗隔离栅栏、绿化带上附着的积尘，及时清理道路两侧的浮泥、砂石", "在高温、干燥等容易产生扬尘污染的气象条件下，增加洒水降尘或者冲洗作业的频次", "发生暴雨、洪水、内涝等情况后，及时清理道路渣土、废弃物"]⟩
theorem rule_dda2eaa1bdba_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_dda2eaa1bdba_14.items[k]? = some s) (a : eligible e s) :
    review check_dda2eaa1bdba_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dda2eaa1bdba_14 e k s h a
example : tests check_dda2eaa1bdba_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十五条（节选）　城市园林绿化施工和养护作业，应当采取下列防尘措施：（一）施工和养护作业结束后四十八小时内清运种植土、弃土；（二）栽植行道树所挖树穴在四十八小时内不能栽植的，对树穴和种植土采取覆盖、洒水等防尘措施；（三）对道路中心隔离带、分车带以及路边进行绿化，回填土边缘应当低于路缘石，防止回填土遗撒污染城市道路；（四）对绿化带、行道树下的裸露土地进行覆盖。
清单义务适用
-/
def check_dda2eaa1bdba_15 : Rule := ⟨.duty, "城市园林绿化施工和养护作业，应当采取下列防尘措施：", ["施工和养护作业结束后四十八小时内清运种植土、弃土", "栽植行道树所挖树穴在四十八小时内不能栽植的，对树穴和种植土采取覆盖、洒水等防尘措施", "对道路中心隔离带、分车带以及路边进行绿化，回填土边缘应当低于路缘石，防止回填土遗撒污染城市道路", "对绿化带、行道树下的裸露土地进行覆盖"]⟩
theorem rule_dda2eaa1bdba_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_dda2eaa1bdba_15.items[k]? = some s) (a : eligible e s) :
    review check_dda2eaa1bdba_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dda2eaa1bdba_15 e k s h a
example : tests check_dda2eaa1bdba_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
