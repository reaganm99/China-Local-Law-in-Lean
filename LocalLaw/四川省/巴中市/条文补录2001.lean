import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第十一条（节选）　供水、供电、供气、通信等公用企事业单位应当采取下列措施为企业提供服务：（一）通过线上线下平台公开服务范围、标准、收费依据、办理流程、完成时限以及投诉渠道等信息，并动态更新；（二）提供报装、维修、缴费等一站式服务；（三）推行公用基础设施接入提前介入，联合报装，简化报装程序，压缩报装时间，降低报装成本；（四）建立停止服务预警机制和故障抢修快速响应机制，公开预估修复时限并接受社会监督。
清单义务适用
-/
def check_d43d648e1cc1_11 : Rule := ⟨.duty, "供水、供电、供气、通信等公用企事业单位应当采取下列措施为企业提供服务：", ["通过线上线下平台公开服务范围、标准、收费依据、办理流程、完成时限以及投诉渠道等信息，并动态更新", "提供报装、维修、缴费等一站式服务", "推行公用基础设施接入提前介入，联合报装，简化报装程序，压缩报装时间，降低报装成本", "建立停止服务预警机制和故障抢修快速响应机制，公开预估修复时限并接受社会监督"]⟩
theorem rule_d43d648e1cc1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_d43d648e1cc1_11.items[k]? = some s) (a : eligible e s) :
    review check_d43d648e1cc1_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d43d648e1cc1_11 e k s h a
example : tests check_d43d648e1cc1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十六条（节选）　市、县级人民政府水利主管部门应当履行下列主要职责：（一）负责对城市饮用水水源保护区水域内采砂取石等行为的监督；（二）会同有关部门对城市饮用水水源保护区河道、库区内违法构（建）筑物拆除；（三）监督沿河、沿库乡镇和水库管理机构清除河道、库区的垃圾；（四）合理配置水资源，协调做好城市饮用水水源宏观调控工作，实施取水许可，对取水户实行计划用水管理；（五）加强城市饮用水水源地水土保持工作；（六）枯水季节或者重大旱情等造成水量不能满足取水要求的，优先保证饮用水取水；（七）法律、法规规定的其他监督管理职责。
清单义务适用
-/
def check_c5f5dd99b720_26 : Rule := ⟨.duty, "市、县级人民政府水利主管部门应当履行下列主要职责：", ["负责对城市饮用水水源保护区水域内采砂取石等行为的监督", "会同有关部门对城市饮用水水源保护区河道、库区内违法构（建）筑物拆除", "监督沿河、沿库乡镇和水库管理机构清除河道、库区的垃圾", "合理配置水资源，协调做好城市饮用水水源宏观调控工作，实施取水许可，对取水户实行计划用水管理", "加强城市饮用水水源地水土保持工作", "枯水季节或者重大旱情等造成水量不能满足取水要求的，优先保证饮用水取水", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_c5f5dd99b720_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_c5f5dd99b720_26.items[k]? = some s) (a : eligible e s) :
    review check_c5f5dd99b720_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c5f5dd99b720_26 e k s h a
example : tests check_c5f5dd99b720_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第二十八条（节选）　市、县级人民政府住房和城乡建设主管部门应当履行下列主要职责：（一）负责城市饮用水水源保护区及其上游区域生产生活垃圾的收运、处置设施建设及运行管理；（二）负责城市饮用水水源保护区及沿河、沿库乡镇污水收集处理设施的建设和监督管理；（三）根据国土空间规划，严格控制城市饮用水水源保护区内的项目建设；（四）发布饮用水安全状况信息；（五）法律、法规规定的其他监督管理职责。
清单义务适用
-/
def check_c5f5dd99b720_28 : Rule := ⟨.duty, "市、县级人民政府住房和城乡建设主管部门应当履行下列主要职责：", ["负责城市饮用水水源保护区及其上游区域生产生活垃圾的收运、处置设施建设及运行管理", "负责城市饮用水水源保护区及沿河、沿库乡镇污水收集处理设施的建设和监督管理", "根据国土空间规划，严格控制城市饮用水水源保护区内的项目建设", "发布饮用水安全状况信息", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_c5f5dd99b720_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_c5f5dd99b720_28.items[k]? = some s) (a : eligible e s) :
    review check_c5f5dd99b720_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c5f5dd99b720_28 e k s h a
example : tests check_c5f5dd99b720_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第三十三条（节选）　城市饮用水水源水库的管理机构应当履行下列主要职责：（一）配合生态环境、住房和城乡建设、卫生健康等部门在水库合理布设水质监测点，定期监测水质；（二）负责库区和取水工程设施的保护和管理；（三）依法制止损害水源、毁坏取水工程设施的行为；（四）对危害饮用水水源保护的违法行为进行劝阻、制止，并及时向有关部门报告；（五）做好水源保护法律、法规的宣传教育；（六）设置应急物资储备库，并在应急管理、水利、生态环境等部门的指导下，储备必要的应急物资；（七）其他应当履行的职责。
清单义务适用
-/
def check_c5f5dd99b720_33 : Rule := ⟨.duty, "城市饮用水水源水库的管理机构应当履行下列主要职责：", ["配合生态环境、住房和城乡建设、卫生健康等部门在水库合理布设水质监测点，定期监测水质", "负责库区和取水工程设施的保护和管理", "依法制止损害水源、毁坏取水工程设施的行为", "对危害饮用水水源保护的违法行为进行劝阻、制止，并及时向有关部门报告", "做好水源保护法律、法规的宣传教育", "设置应急物资储备库，并在应急管理、水利、生态环境等部门的指导下，储备必要的应急物资", "其他应当履行的职责"]⟩
theorem rule_c5f5dd99b720_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_c5f5dd99b720_33.items[k]? = some s) (a : eligible e s) :
    review check_c5f5dd99b720_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c5f5dd99b720_33 e k s h a
example : tests check_c5f5dd99b720_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十一条（节选）　城市道路、地下管线等市政工程施工，除符合本条例第十九条规定外，还应当符合下列防尘规定：（一）采取分段开挖、分段回填的方式施工，对已经回填的沟槽采取夯实、洒水、覆盖等措施；（二）实施路面切割、破碎、挖掘等作业以及清扫施工现场，采取不间断洒水、喷雾等措施；（三）道路或者绿地内管线铺设完毕，在三日内恢复路面或者实施绿化。
清单义务适用
-/
def check_8e7a61b3b04c_21 : Rule := ⟨.duty, "城市道路、地下管线等市政工程施工，除符合本条例第十九条规定外，还应当符合下列防尘规定：", ["采取分段开挖、分段回填的方式施工，对已经回填的沟槽采取夯实、洒水、覆盖等措施", "实施路面切割、破碎、挖掘等作业以及清扫施工现场，采取不间断洒水、喷雾等措施", "道路或者绿地内管线铺设完毕，在三日内恢复路面或者实施绿化"]⟩
theorem rule_8e7a61b3b04c_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e7a61b3b04c_21.items[k]? = some s) (a : eligible e s) :
    review check_8e7a61b3b04c_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8e7a61b3b04c_21 e k s h a
example : tests check_8e7a61b3b04c_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十四条（节选）　在城镇建成区进行室内装饰装修作业，应当符合下列防尘规定：（一）易产生扬尘的装饰装修材料采取覆盖措施，粉末状材料密封存放；（二）墙体拆改、开槽切割、喷涂涂料，采取局部覆盖、遮挡、喷淋等措施；（三）及时封闭清运装饰装修垃圾；（四）临街的，规范设置围挡；（五）法律法规的其他规定。
清单义务适用
-/
def check_8e7a61b3b04c_24 : Rule := ⟨.duty, "在城镇建成区进行室内装饰装修作业，应当符合下列防尘规定：", ["易产生扬尘的装饰装修材料采取覆盖措施，粉末状材料密封存放", "墙体拆改、开槽切割、喷涂涂料，采取局部覆盖、遮挡、喷淋等措施", "及时封闭清运装饰装修垃圾", "临街的，规范设置围挡", "法律法规的其他规定"]⟩
theorem rule_8e7a61b3b04c_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e7a61b3b04c_24.items[k]? = some s) (a : eligible e s) :
    review check_8e7a61b3b04c_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8e7a61b3b04c_24 e k s h a
example : tests check_8e7a61b3b04c_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十五条（节选）　城镇园林绿化和养护作业，应当符合下列防尘规定：（一）种植土、弃土、余土以及其他作业物料、垃圾当日清运，不能完成清运的，予以遮盖；（二）栽植行道树所挖树穴当日内不能栽植的，对种植土和树穴予以遮盖；（三）绿化带、行道树下的裸露地面，采取绿化、透水铺装或者遮盖等措施；（四）法律法规的其他规定。
清单义务适用
-/
def check_8e7a61b3b04c_25 : Rule := ⟨.duty, "城镇园林绿化和养护作业，应当符合下列防尘规定：", ["种植土、弃土、余土以及其他作业物料、垃圾当日清运，不能完成清运的，予以遮盖", "栽植行道树所挖树穴当日内不能栽植的，对种植土和树穴予以遮盖", "绿化带、行道树下的裸露地面，采取绿化、透水铺装或者遮盖等措施", "法律法规的其他规定"]⟩
theorem rule_8e7a61b3b04c_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e7a61b3b04c_25.items[k]? = some s) (a : eligible e s) :
    review check_8e7a61b3b04c_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8e7a61b3b04c_25 e k s h a
example : tests check_8e7a61b3b04c_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十八条（节选）　矿产资源开采、加工，应当符合下列防尘规定：（一）勘探、采矿以及选矿作业中所用设备，配备粉尘收集等降尘设施；（二）对开采区和加工区的道路、接入公路路网的运输通道、以及其他固定作业场地进行硬化，并辅以洒水、冲洗等措施；（三）对尾矿库、排土场、排岩场采取设置围挡、覆盖防尘布（网）或者其他适宜的抑尘措施。
清单义务适用
-/
def check_8e7a61b3b04c_28 : Rule := ⟨.duty, "矿产资源开采、加工，应当符合下列防尘规定：", ["勘探、采矿以及选矿作业中所用设备，配备粉尘收集等降尘设施", "对开采区和加工区的道路、接入公路路网的运输通道、以及其他固定作业场地进行硬化，并辅以洒水、冲洗等措施", "对尾矿库、排土场、排岩场采取设置围挡、覆盖防尘布（网）或者其他适宜的抑尘措施"]⟩
theorem rule_8e7a61b3b04c_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_8e7a61b3b04c_28.items[k]? = some s) (a : eligible e s) :
    review check_8e7a61b3b04c_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8e7a61b3b04c_28 e k s h a
example : tests check_8e7a61b3b04c_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
