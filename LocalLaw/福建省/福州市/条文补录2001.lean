import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十九条（节选）　市、县（市、区）人民政府根据防汛防台风预警等级和应急需要，可以采取下列相应的措施：（一）关闭城市公园、旅游景区；（二）关闭机场、高速公路、码头、渡口、跨海大桥，实行区域交通管制；（三）停止临海临港工程作业；（四）取消室外大型活动。
清单许可适用
-/
def check_7b43cc60864e_19 : Rule := ⟨.option, "市、县（市、区）人民政府根据防汛防台风预警等级和应急需要，可以采取下列相应的措施：", ["关闭城市公园、旅游景区", "关闭机场、高速公路、码头、渡口、跨海大桥，实行区域交通管制", "停止临海临港工程作业", "取消室外大型活动"]⟩
theorem rule_7b43cc60864e_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b43cc60864e_19.items[k]? = some s) (a : eligible e s) :
    review check_7b43cc60864e_19 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7b43cc60864e_19 e k s h a
example : tests check_7b43cc60864e_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十三条（节选）　建筑物拆除后，场地管理单位应当采取以下措施防止扬尘污染：（一）超过七日未清运的建筑垃圾，应当覆盖密目网；（二）堆存六十日以下的土方，应当采取覆盖、压实、洒水等防尘措施；（三）堆存超过六十日的土方，应当播撒快生草种进行复绿或者种植草坪。
清单义务适用
-/
def check_d6b2df6b6a33_23 : Rule := ⟨.duty, "建筑物拆除后，场地管理单位应当采取以下措施防止扬尘污染：", ["超过七日未清运的建筑垃圾，应当覆盖密目网", "堆存六十日以下的土方，应当采取覆盖、压实、洒水等防尘措施", "堆存超过六十日的土方，应当播撒快生草种进行复绿或者种植草坪"]⟩
theorem rule_d6b2df6b6a33_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_d6b2df6b6a33_23.items[k]? = some s) (a : eligible e s) :
    review check_d6b2df6b6a33_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d6b2df6b6a33_23 e k s h a
example : tests check_d6b2df6b6a33_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十条（节选）　户外广告设置专项规划应当明确下列内容：（一）户外广告设置的总体布局和控制目标；（二）户外广告设置的原则和类型；（三）户外广告设置的禁设区和严控区；（四）重要节点及风貌特色的规划指引；（五）其他需要纳入规划的要求和内容。
清单义务适用
-/
def check_b3f0046e0a4e_10 : Rule := ⟨.duty, "户外广告设置专项规划应当明确下列内容：", ["户外广告设置的总体布局和控制目标", "户外广告设置的原则和类型", "户外广告设置的禁设区和严控区", "重要节点及风貌特色的规划指引", "其他需要纳入规划的要求和内容"]⟩
theorem rule_b3f0046e0a4e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3f0046e0a4e_10.items[k]? = some s) (a : eligible e s) :
    review check_b3f0046e0a4e_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3f0046e0a4e_10 e k s h a
example : tests check_b3f0046e0a4e_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第十九条（节选）　申请大型户外商业广告设置许可的，应当向市建设行政主管部门提交下列材料：（一）户外广告建设项目申请表；（二）广告经营单位营业执照；（三）标注尺寸的广告位置立面彩色效果图；（四）广告位置使用合同；（五）载体权属或者使用权证明文件。
清单义务适用
-/
def check_b3f0046e0a4e_19 : Rule := ⟨.duty, "申请大型户外商业广告设置许可的，应当向市建设行政主管部门提交下列材料：", ["户外广告建设项目申请表", "广告经营单位营业执照", "标注尺寸的广告位置立面彩色效果图", "广告位置使用合同", "载体权属或者使用权证明文件"]⟩
theorem rule_b3f0046e0a4e_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3f0046e0a4e_19.items[k]? = some s) (a : eligible e s) :
    review check_b3f0046e0a4e_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3f0046e0a4e_19 e k s h a
example : tests check_b3f0046e0a4e_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第二十一条（节选）　申请设置大型户外招牌广告的，应当向所在区建设行政主管部门提交下列材料：（一）户外广告建设项目申请表；（二）营业执照或者其他证明主体资格合法有效的文件；（三）招牌广告位置示意图、现状照片、标注尺寸的广告立面彩色效果图；（四）载体权属或者使用权证明文件。
清单义务适用
-/
def check_b3f0046e0a4e_21 : Rule := ⟨.duty, "申请设置大型户外招牌广告的，应当向所在区建设行政主管部门提交下列材料：", ["户外广告建设项目申请表", "营业执照或者其他证明主体资格合法有效的文件", "招牌广告位置示意图、现状照片、标注尺寸的广告立面彩色效果图", "载体权属或者使用权证明文件"]⟩
theorem rule_b3f0046e0a4e_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_b3f0046e0a4e_21.items[k]? = some s) (a : eligible e s) :
    review check_b3f0046e0a4e_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b3f0046e0a4e_21 e k s h a
example : tests check_b3f0046e0a4e_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十一条（节选）　易受台风、暴雨影响的重点单位，除应当履行本办法第十条规定的责任之外，还应当履行下列气象灾害防御责任：（一）定期查验高空悬挂物、临时搭建物等设施的牢固情况，及时加固或者拆除；（二）定期核实港口码头设施、船舶锚泊、甲板设备固定以及人员撤离通道的畅通情况；（三）定期检查排水管道、低洼地带、地下空间等易涝区域，保持排水畅通；（四）配备应急排水、供电、通信设备，并维持其正常运行；（五）法律、法规规定的台风、暴雨灾害防御责任。
清单义务适用
-/
def check_f0340ce2a788_11 : Rule := ⟨.duty, "易受台风、暴雨影响的重点单位，除应当履行本办法第十条规定的责任之外，还应当履行下列气象灾害防御责任：", ["定期查验高空悬挂物、临时搭建物等设施的牢固情况，及时加固或者拆除", "定期核实港口码头设施、船舶锚泊、甲板设备固定以及人员撤离通道的畅通情况", "定期检查排水管道、低洼地带、地下空间等易涝区域，保持排水畅通", "配备应急排水、供电、通信设备，并维持其正常运行", "法律、法规规定的台风、暴雨灾害防御责任"]⟩
theorem rule_f0340ce2a788_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0340ce2a788_11.items[k]? = some s) (a : eligible e s) :
    review check_f0340ce2a788_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0340ce2a788_11 e k s h a
example : tests check_f0340ce2a788_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第九条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守社会公德、管理规约和业主大会议事规则；（二）遵守物业服务区域内物业共有部分的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费用；（六）维修、养护危害安全、妨碍公共利益以及影响其他物业正常使用的物业专有部分；（七）法律、法规规定的其他义务。
清单义务适用
-/
def check_e2cc5eec283e_9 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守社会公德、管理规约和业主大会议事规则", "遵守物业服务区域内物业共有部分的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "维修、养护危害安全、妨碍公共利益以及影响其他物业正常使用的物业专有部分", "法律、法规规定的其他义务"]⟩
theorem rule_e2cc5eec283e_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_e2cc5eec283e_9.items[k]? = some s) (a : eligible e s) :
    review check_e2cc5eec283e_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e2cc5eec283e_9 e k s h a
example : tests check_e2cc5eec283e_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十三条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物应当投放至可回收物收集容器或者交售给具备法定条件的再生资源回收企业；（二）厨余垃圾应当投放至专用收集容器；（三）有害垃圾应当在采取防止破损或者渗漏的措施后投放至专用收集容器或者专门设置的投放点；（四）大件垃圾应当堆放至指定场所；（五）其他垃圾应当投放至其他垃圾收集容器或者密闭收集点。
清单义务适用
-/
def check_f7489d76a3d3_13 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物应当投放至可回收物收集容器或者交售给具备法定条件的再生资源回收企业", "厨余垃圾应当投放至专用收集容器", "有害垃圾应当在采取防止破损或者渗漏的措施后投放至专用收集容器或者专门设置的投放点", "大件垃圾应当堆放至指定场所", "其他垃圾应当投放至其他垃圾收集容器或者密闭收集点"]⟩
theorem rule_f7489d76a3d3_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7489d76a3d3_13.items[k]? = some s) (a : eligible e s) :
    review check_f7489d76a3d3_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f7489d76a3d3_13 e k s h a
example : tests check_f7489d76a3d3_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十三条（节选）　闽菜技艺项目代表性传承人工作室应当具有传艺所需的场地和相应设备，并履行下列义务：（一）培养掌握相应技艺的高级技能人才；（二）到相关院校展示并传授该项技艺；（三）挖掘、整理该项技艺，编写相关菜谱，通过数字化等方式进行记录保存。
清单义务适用
-/
def check_00618cc66b09_13 : Rule := ⟨.duty, "闽菜技艺项目代表性传承人工作室应当具有传艺所需的场地和相应设备，并履行下列义务：", ["培养掌握相应技艺的高级技能人才", "到相关院校展示并传授该项技艺", "挖掘、整理该项技艺，编写相关菜谱，通过数字化等方式进行记录保存"]⟩
theorem rule_00618cc66b09_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_00618cc66b09_13.items[k]? = some s) (a : eligible e s) :
    review check_00618cc66b09_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_00618cc66b09_13 e k s h a
example : tests check_00618cc66b09_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
