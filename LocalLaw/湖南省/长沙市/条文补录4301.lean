import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十二条（节选）　各级人民政府应当根据实际情况做好下列有关非物质文化遗产的普查、收集、整理工作：（一）湘剧、花鼓戏、长沙弹词、长沙评书、长沙渔鼓、长沙山歌、木偶戏、皮影戏、民间故事等地方文学艺术；（二）湘绣、湘菜、石雕、陶艺、剪纸等传统工艺；（三）老字号、百年名校等；（四）民俗风情等。
逐项履行核对
-/
def check_8cd18d6a2722_32 : Rule := ⟨.duty, "各级人民政府应当根据实际情况做好下列有关非物质文化遗产的普查、收集、整理工作：", ["湘剧、花鼓戏、长沙弹词、长沙评书、长沙渔鼓、长沙山歌、木偶戏、皮影戏、民间故事等地方文学艺术", "湘绣、湘菜、石雕、陶艺、剪纸等传统工艺", "老字号、百年名校等", "民俗风情等"]⟩
theorem rule_8cd18d6a2722_32 (e : Evidence) (k : Nat) (s : String) (h : check_8cd18d6a2722_32.items[k]? = some s) :
    (review check_8cd18d6a2722_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8cd18d6a2722_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8cd18d6a2722_32 e k s h, applicable check_8cd18d6a2722_32 e k s h⟩
example : probes check_8cd18d6a2722_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第八条（节选）　新建、改建、扩建的地下管线工程，建设单位应当在地下管线工程竣工验收后三个月内，向市城市建设档案馆移交下列档案材料：（一）地下管线工程规划、设计、施工批准文件及其他前期审批文件；（二）地下管线工程施工技术文件及施工原始记录；（三）地下管线测量成果及技术报告；（四）地下管线工程竣工图；（五）其他应当归档的文件材料。
逐项履行核对
-/
def check_d5d0d0730aab_8 : Rule := ⟨.duty, "新建、改建、扩建的地下管线工程，建设单位应当在地下管线工程竣工验收后三个月内，向市城市建设档案馆移交下列档案材料：", ["地下管线工程规划、设计、施工批准文件及其他前期审批文件", "地下管线工程施工技术文件及施工原始记录", "地下管线测量成果及技术报告", "地下管线工程竣工图", "其他应当归档的文件材料"]⟩
theorem rule_d5d0d0730aab_8 (e : Evidence) (k : Nat) (s : String) (h : check_d5d0d0730aab_8.items[k]? = some s) :
    (review check_d5d0d0730aab_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d5d0d0730aab_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d5d0d0730aab_8 e k s h, applicable check_d5d0d0730aab_8 e k s h⟩
example : probes check_d5d0d0730aab_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十八条（节选）　禁止下列影响公共安全和秩序、损害公共利益和他人权益的其他不文明行为：（一）故意损毁文化体育、环境卫生、园林绿化、道路交通、公益广告、安全防护等公共设施；（二）从建筑物中向外抛掷物品（高空抛物）；（三）占用公共区域、消防通道停车、堆放私人物品；（四）私拉乱接充电线路为电动车、电动自行车等充电；（五）强行插队，强占他人座位；（六）办理婚丧嫁娶事宜时，妨碍道路交通、占用住宅小区公共区域；（七）使用网络传播暴力、淫秽信息，编造虚假信息扰乱公共秩序，发表违反公共秩序、社会公德的言论，发布侵害他人名誉、隐私、知识产权和其他合法权益的信息；（八）通过电话、短信等方式向不特定人发送商业信息，干扰他人正常生活；（九）乘车人干扰客运车辆驾驶人安全驾驶，危害公共安全；（十）在本市规定的养犬严格管理区，携带犬只出户不用犬绳牵领，不为犬只佩戴嘴套，不即时清理犬只粪便；（十一）在公共交通工具、禁止吸烟的室内公共场所吸烟。
逐项禁令核对
-/
def check_e183ce488332_18 : Rule := ⟨.prohibition, "禁止下列影响公共安全和秩序、损害公共利益和他人权益的其他不文明行为：", ["故意损毁文化体育、环境卫生、园林绿化、道路交通、公益广告、安全防护等公共设施", "从建筑物中向外抛掷物品（高空抛物）", "占用公共区域、消防通道停车、堆放私人物品", "私拉乱接充电线路为电动车、电动自行车等充电", "强行插队，强占他人座位", "办理婚丧嫁娶事宜时，妨碍道路交通、占用住宅小区公共区域", "使用网络传播暴力、淫秽信息，编造虚假信息扰乱公共秩序，发表违反公共秩序、社会公德的言论，发布侵害他人名誉、隐私、知识产权和其他合法权益的信息", "通过电话、短信等方式向不特定人发送商业信息，干扰他人正常生活", "乘车人干扰客运车辆驾驶人安全驾驶，危害公共安全", "在本市规定的养犬严格管理区，携带犬只出户不用犬绳牵领，不为犬只佩戴嘴套，不即时清理犬只粪便", "在公共交通工具、禁止吸烟的室内公共场所吸烟"]⟩
theorem rule_e183ce488332_18 (e : Evidence) (k : Nat) (s : String) (h : check_e183ce488332_18.items[k]? = some s) :
    (review check_e183ce488332_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e183ce488332_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e183ce488332_18 e k s h, applicable check_e183ce488332_18 e k s h⟩
example : probes check_e183ce488332_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
