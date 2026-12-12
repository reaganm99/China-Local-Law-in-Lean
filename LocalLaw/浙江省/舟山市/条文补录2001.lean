import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_f406f8e72cc4_50 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_f406f8e72cc4_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_f406f8e72cc4_50.items[k]? = some s) (a : eligible e s) :
    review check_f406f8e72cc4_50 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f406f8e72cc4_50 e k s h a
example : tests check_f406f8e72cc4_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第九条（节选）　建设项目附属绿地面积占建设项目用地总面积的比例，应当符合以下标准：（一）新建居住区不低于30%，旧城改造的居住区不低于25%；（二）行政办公、学校、科研、体育、文化设施等用地不低于35%；（三）其他用地项目应当符合国家有关规范和标准，并符合国土空间详细规划要求。
清单义务适用
-/
def check_c4dc3e24eb88_9 : Rule := ⟨.duty, "建设项目附属绿地面积占建设项目用地总面积的比例，应当符合以下标准：", ["新建居住区不低于30%，旧城改造的居住区不低于25%", "行政办公、学校、科研、体育、文化设施等用地不低于35%", "其他用地项目应当符合国家有关规范和标准，并符合国土空间详细规划要求"]⟩
theorem rule_c4dc3e24eb88_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_c4dc3e24eb88_9.items[k]? = some s) (a : eligible e s) :
    review check_c4dc3e24eb88_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c4dc3e24eb88_9 e k s h a
example : tests check_c4dc3e24eb88_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第九条（节选）　户外广告设置专项规划应当包括以下内容：（一）禁止、限制和允许设置户外广告的区域、道路和建（构）筑物等，以及各区域的规划控制细则；（二）户外广告布局、总量、密度、种类的控制原则；（三）户外广告设置的位置、形式、规模、色彩、材料、亮化等基本设置要求。
清单义务适用
-/
def check_ac2e5769b9c7_9 : Rule := ⟨.duty, "户外广告设置专项规划应当包括以下内容：", ["禁止、限制和允许设置户外广告的区域、道路和建（构）筑物等，以及各区域的规划控制细则", "户外广告布局、总量、密度、种类的控制原则", "户外广告设置的位置、形式、规模、色彩、材料、亮化等基本设置要求"]⟩
theorem rule_ac2e5769b9c7_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_ac2e5769b9c7_9.items[k]? = some s) (a : eligible e s) :
    review check_ac2e5769b9c7_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ac2e5769b9c7_9 e k s h a
example : tests check_ac2e5769b9c7_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第二十三条（节选）　业主委员会应当向全体业主公布下列事项：（一）业主大会议事规则、管理规约；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）建筑物及其附属设施的维修资金的筹集、使用情况；（五）物业共有部分的使用和收益情况；（六）占用业主共有的道路或者其他场地用于停放汽车车位的处分情况；（七）业主大会和业主委员会工作经费的收支情况；（八）其他应当向业主公开的事项。
清单义务适用
-/
def check_74c4a0b62f43_23 : Rule := ⟨.duty, "业主委员会应当向全体业主公布下列事项：", ["业主大会议事规则、管理规约", "业主大会和业主委员会的决定", "物业服务合同", "建筑物及其附属设施的维修资金的筹集、使用情况", "物业共有部分的使用和收益情况", "占用业主共有的道路或者其他场地用于停放汽车车位的处分情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的事项"]⟩
theorem rule_74c4a0b62f43_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_74c4a0b62f43_23.items[k]? = some s) (a : eligible e s) :
    review check_74c4a0b62f43_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_74c4a0b62f43_23 e k s h a
example : tests check_74c4a0b62f43_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十七条（节选）　物业服务企业应当在前期物业管理期间履行以下职责：（一）查验物业共用部位、共用设施设备情况，建立物业共用部位、共用设施设备等工程信息资料，建立日常管理档案；（二）根据临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序；（三）配合做好业主大会成立的相关工作；（四）前期物业服务合同约定的其他事项。
清单义务适用
-/
def check_74c4a0b62f43_37 : Rule := ⟨.duty, "物业服务企业应当在前期物业管理期间履行以下职责：", ["查验物业共用部位、共用设施设备情况，建立物业共用部位、共用设施设备等工程信息资料，建立日常管理档案", "根据临时管理规约、前期物业服务合同的约定，向业主提供物业服务并引导业主遵守约定，维护物业公共利益和管理秩序", "配合做好业主大会成立的相关工作", "前期物业服务合同约定的其他事项"]⟩
theorem rule_74c4a0b62f43_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_74c4a0b62f43_37.items[k]? = some s) (a : eligible e s) :
    review check_74c4a0b62f43_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_74c4a0b62f43_37 e k s h a
example : tests check_74c4a0b62f43_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
