import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《平顶山市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d
原文节选
第十二条（节选）　电梯使用单位应当履行下列电梯安全管理责任：（一）按照规定设置电梯安全管理机构或者配备专职的电梯安全管理人员；（二）在电梯显著位置标明维护保养单位的名称和救援电话、电梯安全使用注意事项、警示标志、登记标志、定期检验标志、应急救援标志、投诉电话等；（三）制定电梯事故应急救援专项预案，每半年至少进行一次事故应急演练；（四）发现电梯出现故障、异常情况或者收到电梯乘用人求助后，立即通知电梯维护保养单位排除故障、实施救援；（五）电梯临时停用的，及时公示停用原因，并采取必要的安全防护措施；（六）法律、法规和安全技术规范规定的其他管理责任。
清单义务适用
-/
def check_9e69ad47517e_12 : Rule := ⟨.duty, "电梯使用单位应当履行下列电梯安全管理责任：", ["按照规定设置电梯安全管理机构或者配备专职的电梯安全管理人员", "在电梯显著位置标明维护保养单位的名称和救援电话、电梯安全使用注意事项、警示标志、登记标志、定期检验标志、应急救援标志、投诉电话等", "制定电梯事故应急救援专项预案，每半年至少进行一次事故应急演练", "发现电梯出现故障、异常情况或者收到电梯乘用人求助后，立即通知电梯维护保养单位排除故障、实施救援", "电梯临时停用的，及时公示停用原因，并采取必要的安全防护措施", "法律、法规和安全技术规范规定的其他管理责任"]⟩
theorem rule_9e69ad47517e_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_9e69ad47517e_12.items[k]? = some s) (a : eligible e s) :
    review check_9e69ad47517e_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9e69ad47517e_12 e k s h a
example : tests check_9e69ad47517e_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第二十七条（节选）　驾驶员除符合前款规定外，还应当符合以下条件：（一）取得与准驾车型相符的机动车驾驶证并且具有一年以上准驾车型的驾驶经历；（二）无交通肇事犯罪、危险驾驶犯罪记录，无饮酒后驾驶记录；（三）最近连续三个记分周期内没有记满十二分违规记录。
清单义务适用
-/
def check_010104d99d63_27 : Rule := ⟨.duty, "驾驶员除符合前款规定外，还应当符合以下条件：", ["取得与准驾车型相符的机动车驾驶证并且具有一年以上准驾车型的驾驶经历", "无交通肇事犯罪、危险驾驶犯罪记录，无饮酒后驾驶记录", "最近连续三个记分周期内没有记满十二分违规记录"]⟩
theorem rule_010104d99d63_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_010104d99d63_27.items[k]? = some s) (a : eligible e s) :
    review check_010104d99d63_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_010104d99d63_27 e k s h a
example : tests check_010104d99d63_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《平顶山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c
原文节选
第七条（节选）　应急管理部门应当履行下列消防安全职责：（一）加强消防法律、法规的宣传，督促、指导、协助有关单位做好消防宣传教育工作；（二）将消防救援机构在居民住宅区消防监督检查中发现的重大火灾隐患书面报告本级人民政府；（三）法律、法规规定的其他消防安全职责。
清单义务适用
-/
def check_9665922ead78_7 : Rule := ⟨.duty, "应急管理部门应当履行下列消防安全职责：", ["加强消防法律、法规的宣传，督促、指导、协助有关单位做好消防宣传教育工作", "将消防救援机构在居民住宅区消防监督检查中发现的重大火灾隐患书面报告本级人民政府", "法律、法规规定的其他消防安全职责"]⟩
theorem rule_9665922ead78_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_9665922ead78_7.items[k]? = some s) (a : eligible e s) :
    review check_9665922ead78_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9665922ead78_7 e k s h a
example : tests check_9665922ead78_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
