import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第六条（节选）　县（市、区）住房和城乡建设部门负责辖区内住宅物业管理服务活动的监督管理，并应当做好下列工作：（一）负责物业管理区域的划分；（二）指导街道办事处、乡镇人民政府依法开展相关工作；（三）依法制定管理规约、业主大会议事规则、物业服务合同、物业承接查验协议、房屋装饰装修管理服务协议等示范文本；（四）监督、管理建筑物及其附属设施的维修资金；（五）指导、监督业主大会和业主委员会依法履行职责；（六）采集、核查物业服务企业信用信息，建立相关物业管理档案；（七）组织开展相关工作人员培训；（八）法律、法规规定的其他工作。
清单义务适用
-/
def check_a0ee6a018fa7_6 : Rule := ⟨.duty, "县（市、区）住房和城乡建设部门负责辖区内住宅物业管理服务活动的监督管理，并应当做好下列工作：", ["负责物业管理区域的划分", "指导街道办事处、乡镇人民政府依法开展相关工作", "依法制定管理规约、业主大会议事规则、物业服务合同、物业承接查验协议、房屋装饰装修管理服务协议等示范文本", "监督、管理建筑物及其附属设施的维修资金", "指导、监督业主大会和业主委员会依法履行职责", "采集、核查物业服务企业信用信息，建立相关物业管理档案", "组织开展相关工作人员培训", "法律、法规规定的其他工作"]⟩
theorem rule_a0ee6a018fa7_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0ee6a018fa7_6.items[k]? = some s) (a : eligible e s) :
    review check_a0ee6a018fa7_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a0ee6a018fa7_6 e k s h a
example : tests check_a0ee6a018fa7_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第七条（节选）　街道办事处、乡镇人民政府应当落实属地管理责任，协调、监督辖区内住宅物业管理活动，并应当做好下列工作：（一）组织、指导、协调业主大会的成立和业主委员会的选举、换届；（二）指导监督业主大会和业主委员会依法履行职责；（三）指导监督物业管理项目的移交和接管；（四）指导监督物业服务企业依法履行义务；（五）组织召集物业管理联席会议，调处矛盾纠纷；（六）法律、法规规定的其他工作。
清单义务适用
-/
def check_a0ee6a018fa7_7 : Rule := ⟨.duty, "街道办事处、乡镇人民政府应当落实属地管理责任，协调、监督辖区内住宅物业管理活动，并应当做好下列工作：", ["组织、指导、协调业主大会的成立和业主委员会的选举、换届", "指导监督业主大会和业主委员会依法履行职责", "指导监督物业管理项目的移交和接管", "指导监督物业服务企业依法履行义务", "组织召集物业管理联席会议，调处矛盾纠纷", "法律、法规规定的其他工作"]⟩
theorem rule_a0ee6a018fa7_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0ee6a018fa7_7.items[k]? = some s) (a : eligible e s) :
    review check_a0ee6a018fa7_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a0ee6a018fa7_7 e k s h a
example : tests check_a0ee6a018fa7_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第十条（节选）　业主在物业管理服务活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费用；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_a0ee6a018fa7_10 : Rule := ⟨.duty, "业主在物业管理服务活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_a0ee6a018fa7_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0ee6a018fa7_10.items[k]? = some s) (a : eligible e s) :
    review check_a0ee6a018fa7_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a0ee6a018fa7_10 e k s h a
example : tests check_a0ee6a018fa7_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第十五条（节选）　业主委员会应当向业主公开下列情况和资料：（一）管理规约、业主大会议事规则；（二）业主大会和业主委员会的决定；（三）物业服务合同；（四）物业专项维修资金的筹集、使用情况；（五）利用物业共用部位和共用设施设备经营和收益的相关情况；（六）业主大会和业主委员会工作经费的收支情况；（七）其他应当向业主公开的情况和资料。
清单义务适用
-/
def check_a0ee6a018fa7_15 : Rule := ⟨.duty, "业主委员会应当向业主公开下列情况和资料：", ["管理规约、业主大会议事规则", "业主大会和业主委员会的决定", "物业服务合同", "物业专项维修资金的筹集、使用情况", "利用物业共用部位和共用设施设备经营和收益的相关情况", "业主大会和业主委员会工作经费的收支情况", "其他应当向业主公开的情况和资料"]⟩
theorem rule_a0ee6a018fa7_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a0ee6a018fa7_15.items[k]? = some s) (a : eligible e s) :
    review check_a0ee6a018fa7_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a0ee6a018fa7_15 e k s h a
example : tests check_a0ee6a018fa7_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十四条（节选）　房屋建筑及其附属设施建设工程施工除符合本条例第十三条规定外，还应当采取下列扬尘污染防治措施：（一）建筑施工脚手架外侧设置不低于2000目/100平方厘米的密目防尘网，拆除时采取洒水、喷雾等防尘措施；（二）对楼层、高处平台等进行建筑垃圾清理时，采取洒水、喷淋等防尘措施。
清单义务适用
-/
def check_7b82deb6ddfb_14 : Rule := ⟨.duty, "房屋建筑及其附属设施建设工程施工除符合本条例第十三条规定外，还应当采取下列扬尘污染防治措施：", ["建筑施工脚手架外侧设置不低于2000目/100平方厘米的密目防尘网，拆除时采取洒水、喷雾等防尘措施", "对楼层、高处平台等进行建筑垃圾清理时，采取洒水、喷淋等防尘措施"]⟩
theorem rule_7b82deb6ddfb_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b82deb6ddfb_14.items[k]? = some s) (a : eligible e s) :
    review check_7b82deb6ddfb_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7b82deb6ddfb_14 e k s h a
example : tests check_7b82deb6ddfb_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十五条（节选）　城市道路、地下管线等市政工程施工除符合本条例第十三条规定外，还应当采取下列扬尘污染防治措施：（一）实施路面挖掘、切割、铣刨等作业的，采取洒水、喷淋等防尘措施；（二）采取分段开挖、分段回填方式施工，回填后的沟槽采取覆盖、洒水等防尘措施；（三）施工现场采用人工洒水清扫或者使用车辆洒水冲洗；（四）路面基层养护期间采取洒水、覆盖等防尘措施；（五）道路或者绿地内管线敷设工程完工后，在四十八小时内恢复原状，不得出现裸露地面；（六）道路、桥梁等工程施工时，对通行的临时道路进行硬化、洒水和清扫。
清单义务适用
-/
def check_7b82deb6ddfb_15 : Rule := ⟨.duty, "城市道路、地下管线等市政工程施工除符合本条例第十三条规定外，还应当采取下列扬尘污染防治措施：", ["实施路面挖掘、切割、铣刨等作业的，采取洒水、喷淋等防尘措施", "采取分段开挖、分段回填方式施工，回填后的沟槽采取覆盖、洒水等防尘措施", "施工现场采用人工洒水清扫或者使用车辆洒水冲洗", "路面基层养护期间采取洒水、覆盖等防尘措施", "道路或者绿地内管线敷设工程完工后，在四十八小时内恢复原状，不得出现裸露地面", "道路、桥梁等工程施工时，对通行的临时道路进行硬化、洒水和清扫"]⟩
theorem rule_7b82deb6ddfb_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b82deb6ddfb_15.items[k]? = some s) (a : eligible e s) :
    review check_7b82deb6ddfb_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7b82deb6ddfb_15 e k s h a
example : tests check_7b82deb6ddfb_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第十七条（节选）　装饰装修施工，应当采取下列扬尘污染防治措施：（一）易产生扬尘的装饰装修材料应当采取覆盖措施，粉末状材料密封存放；（二）墙体拆改、机械开槽作业时应当采取局部覆盖、遮挡、喷淋等防尘措施；（三）装饰装修垃圾应当密封清运，禁止高空抛掷、扬撒。
清单义务适用
-/
def check_7b82deb6ddfb_17 : Rule := ⟨.duty, "装饰装修施工，应当采取下列扬尘污染防治措施：", ["易产生扬尘的装饰装修材料应当采取覆盖措施，粉末状材料密封存放", "墙体拆改、机械开槽作业时应当采取局部覆盖、遮挡、喷淋等防尘措施", "装饰装修垃圾应当密封清运，禁止高空抛掷、扬撒"]⟩
theorem rule_7b82deb6ddfb_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b82deb6ddfb_17.items[k]? = some s) (a : eligible e s) :
    review check_7b82deb6ddfb_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7b82deb6ddfb_17 e k s h a
example : tests check_7b82deb6ddfb_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十条（节选）　道路清扫保洁作业，应当采取下列扬尘污染防治措施：（一）城市主干道及其他具备条件的城市道路，应当采用清洁动力机械化吸尘清扫或者湿法作业；（二）实行人工方式清扫的，应当符合作业规范，避开行人行车高峰进行低尘作业；（三）清扫产生的垃圾、下水道疏浚作业产生的污泥应当当日清运，不得在道路上堆积。
清单义务适用
-/
def check_7b82deb6ddfb_20 : Rule := ⟨.duty, "道路清扫保洁作业，应当采取下列扬尘污染防治措施：", ["城市主干道及其他具备条件的城市道路，应当采用清洁动力机械化吸尘清扫或者湿法作业", "实行人工方式清扫的，应当符合作业规范，避开行人行车高峰进行低尘作业", "清扫产生的垃圾、下水道疏浚作业产生的污泥应当当日清运，不得在道路上堆积"]⟩
theorem rule_7b82deb6ddfb_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b82deb6ddfb_20.items[k]? = some s) (a : eligible e s) :
    review check_7b82deb6ddfb_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7b82deb6ddfb_20 e k s h a
example : tests check_7b82deb6ddfb_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第二十三条（节选）　矿产资源开发利用和生态环境恢复治理等项目，应当采取下列扬尘污染防治措施：（一）露天开采矿产资源采取喷淋、集中开采等防尘措施；（二）矿山企业对采矿场、排岩场等场地的运输道路进行铺装或者硬化处理，并及时洒水、清扫；（三）排岩优先采取外围排岩的作业方式，作业时采取湿法喷淋等防尘措施；（四）尾矿库、排岩场采取设置围档、砾石覆盖、覆盖防尘网（布）、复绿等防尘措施；（五）加工矿石、砂石等容易产生扬尘的物料的，应当密闭进行，配备防尘、抑尘、除尘设备或者采取湿法作业等防尘措施；（六）法律、法规规定应当采取的其他扬尘污染防治措施。
清单义务适用
-/
def check_7b82deb6ddfb_23 : Rule := ⟨.duty, "矿产资源开发利用和生态环境恢复治理等项目，应当采取下列扬尘污染防治措施：", ["露天开采矿产资源采取喷淋、集中开采等防尘措施", "矿山企业对采矿场、排岩场等场地的运输道路进行铺装或者硬化处理，并及时洒水、清扫", "排岩优先采取外围排岩的作业方式，作业时采取湿法喷淋等防尘措施", "尾矿库、排岩场采取设置围档、砾石覆盖、覆盖防尘网（布）、复绿等防尘措施", "加工矿石、砂石等容易产生扬尘的物料的，应当密闭进行，配备防尘、抑尘、除尘设备或者采取湿法作业等防尘措施", "法律、法规规定应当采取的其他扬尘污染防治措施"]⟩
theorem rule_7b82deb6ddfb_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b82deb6ddfb_23.items[k]? = some s) (a : eligible e s) :
    review check_7b82deb6ddfb_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7b82deb6ddfb_23 e k s h a
example : tests check_7b82deb6ddfb_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
