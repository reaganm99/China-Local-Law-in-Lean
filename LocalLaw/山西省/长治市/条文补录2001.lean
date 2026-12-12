import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第十三条（节选）　个人养犬的，登记时应当提供以下材料：（一）个人身份证明、户口簿或者暂住证等身份证明材料；（二）房屋产权证明或者房屋租赁证明等住所证明材料；（三）犬只的免疫证明和照片。
清单义务适用
-/
def check_9dc1ad2a1490_13 : Rule := ⟨.duty, "个人养犬的，登记时应当提供以下材料：", ["个人身份证明、户口簿或者暂住证等身份证明材料", "房屋产权证明或者房屋租赁证明等住所证明材料", "犬只的免疫证明和照片"]⟩
theorem rule_9dc1ad2a1490_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_9dc1ad2a1490_13.items[k]? = some s) (a : eligible e s) :
    review check_9dc1ad2a1490_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9dc1ad2a1490_13 e k s h a
example : tests check_9dc1ad2a1490_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十条（节选）　城市照明设施的设置应当遵守下列城市照明建设要求：（一）符合光污染控制标准，与周围环境相协调；（二）符合市容、交通和消防安全要求；（三）符合建（构）筑物原有风格和结构安全要求，具有历史纪念意义的建（构）筑物，严禁使用大型泛光灯，避免破坏夜景整体景观；（四）城市功能照明设施的灯光不得直射居住建筑物窗户，因特殊情况与居住建筑物窗户距离较近的，应当采取遮光措施；（五）鼓励城市主要道路、景观河道两侧的单位和住宅实施内透照明，城市照明专项规划规定应当设置内透照明的区域，建筑物应当按照要求合理设置内透亮灯；（六）在文物建筑物周边安装照明设施的，应当遵循文物保护法律、法规相关规定；（七）灯具造型和灯光照明效果不得与道路交通、航空、铁路等特殊用途信号相同或者相似。
清单义务适用
-/
def check_d4a65dce4aa6_10 : Rule := ⟨.duty, "城市照明设施的设置应当遵守下列城市照明建设要求：", ["符合光污染控制标准，与周围环境相协调", "符合市容、交通和消防安全要求", "符合建（构）筑物原有风格和结构安全要求，具有历史纪念意义的建（构）筑物，严禁使用大型泛光灯，避免破坏夜景整体景观", "城市功能照明设施的灯光不得直射居住建筑物窗户，因特殊情况与居住建筑物窗户距离较近的，应当采取遮光措施", "鼓励城市主要道路、景观河道两侧的单位和住宅实施内透照明，城市照明专项规划规定应当设置内透照明的区域，建筑物应当按照要求合理设置内透亮灯", "在文物建筑物周边安装照明设施的，应当遵循文物保护法律、法规相关规定", "灯具造型和灯光照明效果不得与道路交通、航空、铁路等特殊用途信号相同或者相似"]⟩
theorem rule_d4a65dce4aa6_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4a65dce4aa6_10.items[k]? = some s) (a : eligible e s) :
    review check_d4a65dce4aa6_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4a65dce4aa6_10 e k s h a
example : tests check_d4a65dce4aa6_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十一条（节选）　城市照明主管部门应当履行下列管理与维护职责：（一）建立健全城市照明信息统计系统，完善城市照明设施的基本信息和统计制度；（二）按照国家技术标准和规范对城市功能照明和景观照明设施进行日常管理，主次干道、支路、快速路照明设施亮灯率应当不低于98%，确保城市照明设施保持良好的运行状态；（三）定期巡查、排查故障隐患，及时维修、更换照明设施，清理或者拆除废弃的照明设施；（四）定期对照明灯具进行清洁，改善照明效果；（五）受理对城市照明设施管理和维护的报修；（六）法律、法规规定的其他职责。
清单义务适用
-/
def check_d4a65dce4aa6_21 : Rule := ⟨.duty, "城市照明主管部门应当履行下列管理与维护职责：", ["建立健全城市照明信息统计系统，完善城市照明设施的基本信息和统计制度", "按照国家技术标准和规范对城市功能照明和景观照明设施进行日常管理，主次干道、支路、快速路照明设施亮灯率应当不低于98%，确保城市照明设施保持良好的运行状态", "定期巡查、排查故障隐患，及时维修、更换照明设施，清理或者拆除废弃的照明设施", "定期对照明灯具进行清洁，改善照明效果", "受理对城市照明设施管理和维护的报修", "法律、法规规定的其他职责"]⟩
theorem rule_d4a65dce4aa6_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4a65dce4aa6_21.items[k]? = some s) (a : eligible e s) :
    review check_d4a65dce4aa6_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d4a65dce4aa6_21 e k s h a
example : tests check_d4a65dce4aa6_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第二十九条（节选）　禁止从事下列影响城市照明设施安全和运行的行为：（一）在城市照明设施上刻划、涂污；（二）在城市照明设施安全距离内，擅自植树、挖坑、堆放物料，或者倾倒腐蚀性物质和液体；（三）擅自在城市照明设施上架设管线或者安置其他设施；（四）依附城市照明设施搭建建（构）筑物；（五）擅自操作城市照明开关设施或者改变其运行方式；（六）其他可能影响城市照明设施正常安全运行的行为。
清单禁止适用
-/
def check_d4a65dce4aa6_29 : Rule := ⟨.prohibition, "禁止从事下列影响城市照明设施安全和运行的行为：", ["在城市照明设施上刻划、涂污", "在城市照明设施安全距离内，擅自植树、挖坑、堆放物料，或者倾倒腐蚀性物质和液体", "擅自在城市照明设施上架设管线或者安置其他设施", "依附城市照明设施搭建建（构）筑物", "擅自操作城市照明开关设施或者改变其运行方式", "其他可能影响城市照明设施正常安全运行的行为"]⟩
theorem rule_d4a65dce4aa6_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_d4a65dce4aa6_29.items[k]? = some s) (a : eligible e s) :
    review check_d4a65dce4aa6_29 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d4a65dce4aa6_29 e k s h a
example : tests check_d4a65dce4aa6_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五条（节选）　市、县（区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行以下职责：（一）制定文明行为促进工作规划和计划；（二）指导、协调、监督、检查文明行为促进工作；（三）受理、办理有关建议、投诉，督促有关部门查处不文明行为；（四）组织开展文明行为先进典型宣传、表彰、舆论监督等活动；（五）召开联席会议，协调解决相关重大问题，通报工作情况；（六）其他有关职责。
清单职责适用
-/
def check_44829883b391_5 : Rule := ⟨.responsibility, "市、县（区）精神文明建设工作机构具体负责本行政区域内的文明行为促进工作，履行以下职责：", ["制定文明行为促进工作规划和计划", "指导、协调、监督、检查文明行为促进工作", "受理、办理有关建议、投诉，督促有关部门查处不文明行为", "组织开展文明行为先进典型宣传、表彰、舆论监督等活动", "召开联席会议，协调解决相关重大问题，通报工作情况", "其他有关职责"]⟩
theorem rule_44829883b391_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_44829883b391_5.items[k]? = some s) (a : eligible e s) :
    review check_44829883b391_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_44829883b391_5 e k s h a
example : tests check_44829883b391_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第十三条（节选）　海绵城市建设应当达到以下要求：（一）城市防洪排涝能力提升、设施逐步完善，城市易涝点消除；（二）自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解；（三）因地制宜实施雨污分流，有效控制径流污染、合流制溢流污染，消除城市黑臭水体；（四）雨水年径流总量控制率符合规划要求和国家相关标准，雨水积存蓄滞和收集利用能力提高；（五）其他应当符合海绵城市建设的要求。
清单义务适用
-/
def check_f0ec535b201b_13 : Rule := ⟨.duty, "海绵城市建设应当达到以下要求：", ["城市防洪排涝能力提升、设施逐步完善，城市易涝点消除", "自然河流、湖泊、湿地等水生态系统得到保护，受破坏的水生态系统修复，热岛效应缓解", "因地制宜实施雨污分流，有效控制径流污染、合流制溢流污染，消除城市黑臭水体", "雨水年径流总量控制率符合规划要求和国家相关标准，雨水积存蓄滞和收集利用能力提高", "其他应当符合海绵城市建设的要求"]⟩
theorem rule_f0ec535b201b_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0ec535b201b_13.items[k]? = some s) (a : eligible e s) :
    review check_f0ec535b201b_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0ec535b201b_13 e k s h a
example : tests check_f0ec535b201b_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二十六条（节选）　规划和自然资源、住房和城乡建设、城市管理、水行政等主管部门按照各自职责对海绵城市规划、建设和运行维护等情况进行监督检查，可以采取下列措施：（一）进入现场进行检查、监测；（二）查阅、复制有关文件和资料；（三）要求被监督检查的单位和个人就有关情况进行说明；（四）法律法规规定的其他措施。
清单许可适用
-/
def check_f0ec535b201b_26 : Rule := ⟨.option, "规划和自然资源、住房和城乡建设、城市管理、水行政等主管部门按照各自职责对海绵城市规划、建设和运行维护等情况进行监督检查，可以采取下列措施：", ["进入现场进行检查、监测", "查阅、复制有关文件和资料", "要求被监督检查的单位和个人就有关情况进行说明", "法律法规规定的其他措施"]⟩
theorem rule_f0ec535b201b_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0ec535b201b_26.items[k]? = some s) (a : eligible e s) :
    review check_f0ec535b201b_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_f0ec535b201b_26 e k s h a
example : tests check_f0ec535b201b_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
