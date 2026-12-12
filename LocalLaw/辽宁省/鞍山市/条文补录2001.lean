import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十条（节选）　控制性详细规划应当包括下列主要内容：（一）用地界线和建筑控制类型；（二）地块控制指标、基础设施配套要求、交通设计和管线综合；（三）城市设计指导原则；（四）土地使用和建筑管理规定。
清单义务适用
-/
def check_57c46b0142f8_10 : Rule := ⟨.duty, "控制性详细规划应当包括下列主要内容：", ["用地界线和建筑控制类型", "地块控制指标、基础设施配套要求、交通设计和管线综合", "城市设计指导原则", "土地使用和建筑管理规定"]⟩
theorem rule_57c46b0142f8_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_57c46b0142f8_10.items[k]? = some s) (a : eligible e s) :
    review check_57c46b0142f8_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_57c46b0142f8_10 e k s h a
example : tests check_57c46b0142f8_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第十九条（节选）　新建建筑物山墙与相邻住宅纵墙相对间距应当符合下列规定：（一）新建建筑物高度小于等于24米的，间距不得小于新建建筑物檐高的1倍，且不得小于15米，同时应当符合卫生视距要求；（二）新建建筑物高度大于24米的，间距不得小于新建建筑物檐高的0.5倍，且不得小于25米；（三）新建建筑物高度大于50米的，间距不得小于40米。
清单义务适用
-/
def check_57c46b0142f8_19 : Rule := ⟨.duty, "新建建筑物山墙与相邻住宅纵墙相对间距应当符合下列规定：", ["新建建筑物高度小于等于24米的，间距不得小于新建建筑物檐高的1倍，且不得小于15米，同时应当符合卫生视距要求", "新建建筑物高度大于24米的，间距不得小于新建建筑物檐高的0.5倍，且不得小于25米", "新建建筑物高度大于50米的，间距不得小于40米"]⟩
theorem rule_57c46b0142f8_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_57c46b0142f8_19.items[k]? = some s) (a : eligible e s) :
    review check_57c46b0142f8_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_57c46b0142f8_19 e k s h a
example : tests check_57c46b0142f8_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第十九条（节选）　供热单位应当履行下列职责：（一）科学合理地制定年度生产、供应计划，为社会提供持续、稳定、符合标准的供热服务；（二）做好供热能耗监测与分析，提高供热计量及科学调控能力；（三）向社会公布公开报修、服务、投诉电话，及时处理用户反映的问题；（四）检修、维护供热设施并保证其正常运行和稳定供热；（五）供热前应进行注水、打压、冷运等工作，注水时应提前通知用户；（六）按照国家安全生产法律法规和行业安全生产标准规范，组织安全生产，制定事故抢修抢险和应急处理预案，并公布抢修抢险电话。
清单义务适用
-/
def check_320040013689_19 : Rule := ⟨.duty, "供热单位应当履行下列职责：", ["科学合理地制定年度生产、供应计划，为社会提供持续、稳定、符合标准的供热服务", "做好供热能耗监测与分析，提高供热计量及科学调控能力", "向社会公布公开报修、服务、投诉电话，及时处理用户反映的问题", "检修、维护供热设施并保证其正常运行和稳定供热", "供热前应进行注水、打压、冷运等工作，注水时应提前通知用户", "按照国家安全生产法律法规和行业安全生产标准规范，组织安全生产，制定事故抢修抢险和应急处理预案，并公布抢修抢险电话"]⟩
theorem rule_320040013689_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_320040013689_19.items[k]? = some s) (a : eligible e s) :
    review check_320040013689_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_320040013689_19 e k s h a
example : tests check_320040013689_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十七条（节选）　挖掘城市道路应当遵守下列规定：（一）充分考虑周边道路交通情况，必要时可以实施分段挖掘施工、分段恢复道路、分段质量验收；（二）挖掘管沟上口宽度大于下口宽度，管沟开口宽度不得小于800mm，宽度不足800mm的按照800mm标准予以恢复；（三）各种管线的敷设，其顶面高度应低于路床顶面以下500mm，否则应当采取加固措施。
清单义务适用
-/
def check_b94fc1686d07_17 : Rule := ⟨.duty, "挖掘城市道路应当遵守下列规定：", ["充分考虑周边道路交通情况，必要时可以实施分段挖掘施工、分段恢复道路、分段质量验收", "挖掘管沟上口宽度大于下口宽度，管沟开口宽度不得小于800mm，宽度不足800mm的按照800mm标准予以恢复", "各种管线的敷设，其顶面高度应低于路床顶面以下500mm，否则应当采取加固措施"]⟩
theorem rule_b94fc1686d07_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_b94fc1686d07_17.items[k]? = some s) (a : eligible e s) :
    review check_b94fc1686d07_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b94fc1686d07_17 e k s h a
example : tests check_b94fc1686d07_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十三条（节选）　道路与管线施工，除遵守本条例第二十一条的规定外，还应当遵守下列防尘规定：（一）施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施；（二）对已回填后的沟槽，应当采取洒水、覆盖等措施；（三）使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水。
清单义务适用
-/
def check_d40a66d9fc36_23 : Rule := ⟨.duty, "道路与管线施工，除遵守本条例第二十一条的规定外，还应当遵守下列防尘规定：", ["施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水等措施", "对已回填后的沟槽，应当采取洒水、覆盖等措施", "使用风钻挖掘地面或者清扫施工现场时，应当向地面洒水"]⟩
theorem rule_d40a66d9fc36_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_d40a66d9fc36_23.items[k]? = some s) (a : eligible e s) :
    review check_d40a66d9fc36_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d40a66d9fc36_23 e k s h a
example : tests check_d40a66d9fc36_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十四条（节选）　道路保洁作业应当遵守下列防尘规定：（一）城市主要道路、广场、停车场和其他公共场所，推行清洁动力机械化清扫和其他科学合理的低尘作业方式；（二）采用人工方式清扫道路的，应当符合市容环境卫生作业规范；（三）路面破损的，应当采取防尘措施，及时修复；（四）下水管道的清疏污泥应当在当日清运，不得在道路上堆积。
清单义务适用
-/
def check_d40a66d9fc36_24 : Rule := ⟨.duty, "道路保洁作业应当遵守下列防尘规定：", ["城市主要道路、广场、停车场和其他公共场所，推行清洁动力机械化清扫和其他科学合理的低尘作业方式", "采用人工方式清扫道路的，应当符合市容环境卫生作业规范", "路面破损的，应当采取防尘措施，及时修复", "下水管道的清疏污泥应当在当日清运，不得在道路上堆积"]⟩
theorem rule_d40a66d9fc36_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_d40a66d9fc36_24.items[k]? = some s) (a : eligible e s) :
    review check_d40a66d9fc36_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d40a66d9fc36_24 e k s h a
example : tests check_d40a66d9fc36_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十九条（节选）　矿山、填埋场、消纳场应当实施分区作业，堆放易产生扬尘物料的，应当遵守下列防尘规定：（一）场坪、路面应当进行硬化处理，并保持路面干净整洁；（二）周边应当配备高于堆存物料的围挡、防风抑尘墙等设施，大型堆场应当配置车辆清洗专用设施；（三）对物料应当采取相应的覆盖、喷淋等防风抑尘措施；（四）露天装卸物料应当采取洒水、喷淋等抑尘措施，密闭输送物料应当在装卸处配备吸尘、喷淋等设施。
清单义务适用
-/
def check_d40a66d9fc36_29 : Rule := ⟨.duty, "矿山、填埋场、消纳场应当实施分区作业，堆放易产生扬尘物料的，应当遵守下列防尘规定：", ["场坪、路面应当进行硬化处理，并保持路面干净整洁", "周边应当配备高于堆存物料的围挡、防风抑尘墙等设施，大型堆场应当配置车辆清洗专用设施", "对物料应当采取相应的覆盖、喷淋等防风抑尘措施", "露天装卸物料应当采取洒水、喷淋等抑尘措施，密闭输送物料应当在装卸处配备吸尘、喷淋等设施"]⟩
theorem rule_d40a66d9fc36_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_d40a66d9fc36_29.items[k]? = some s) (a : eligible e s) :
    review check_d40a66d9fc36_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d40a66d9fc36_29 e k s h a
example : tests check_d40a66d9fc36_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十六条（节选）　承办单位办理诉求应当遵守下列规定：（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况；（二）依法履行职责，及时办理诉求。
清单义务适用
-/
def check_91d11344c4e4_16 : Rule := ⟨.duty, "承办单位办理诉求应当遵守下列规定：", ["及时联系诉求人，听取诉求人意见建议，了解诉求具体情况", "依法履行职责，及时办理诉求"]⟩
theorem rule_91d11344c4e4_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_91d11344c4e4_16.items[k]? = some s) (a : eligible e s) :
    review check_91d11344c4e4_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_91d11344c4e4_16 e k s h a
example : tests check_91d11344c4e4_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第八条（节选）　街道办事处、乡镇人民政府应当将物业管理活动纳入基层治理工作，配备物业管理专职工作人员，落实工作经费，履行以下职责：（一）组织成立首次业主大会筹备组，指导、协调和监督业主大会的成立，以及业主委员会的选举、换届、备案及其日常工作；（二）组织成立或者重新组建物业管理委员会；（三）指导、监督物业承接查验；（四）指导、监督辖区内物业管理项目、管理资料的移交和接管工作；（五）协调解决物业服务企业退出和交接过程中出现的问题；（六）建立辖区物业管理联席会议制度，协调物业管理与社区管理服务相关事宜，调解处理业主、业主委员会、物业服务企业、建设单位之间在物业管理活动中的纠纷、市民热线投诉和信访工作；（七）协调、指导老旧住宅区物业管理工作；（八）法律、法规规定的其他职责。
清单义务适用
-/
def check_88c5a80c8c16_8 : Rule := ⟨.duty, "街道办事处、乡镇人民政府应当将物业管理活动纳入基层治理工作，配备物业管理专职工作人员，落实工作经费，履行以下职责：", ["组织成立首次业主大会筹备组，指导、协调和监督业主大会的成立，以及业主委员会的选举、换届、备案及其日常工作", "组织成立或者重新组建物业管理委员会", "指导、监督物业承接查验", "指导、监督辖区内物业管理项目、管理资料的移交和接管工作", "协调解决物业服务企业退出和交接过程中出现的问题", "建立辖区物业管理联席会议制度，协调物业管理与社区管理服务相关事宜，调解处理业主、业主委员会、物业服务企业、建设单位之间在物业管理活动中的纠纷、市民热线投诉和信访工作", "协调、指导老旧住宅区物业管理工作", "法律、法规规定的其他职责"]⟩
theorem rule_88c5a80c8c16_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_88c5a80c8c16_8.items[k]? = some s) (a : eligible e s) :
    review check_88c5a80c8c16_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_88c5a80c8c16_8 e k s h a
example : tests check_88c5a80c8c16_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第十四条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守临时管理规约、管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家和省市有关规定交纳专项维修资金；（五）按照物业服务合同约定交纳物业服务费用；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_88c5a80c8c16_14 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守临时管理规约、管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护以及应对突发事件等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家和省市有关规定交纳专项维修资金", "按照物业服务合同约定交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_88c5a80c8c16_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_88c5a80c8c16_14.items[k]? = some s) (a : eligible e s) :
    review check_88c5a80c8c16_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_88c5a80c8c16_14 e k s h a
example : tests check_88c5a80c8c16_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十二条（节选）　评估报告应当包括以下内容：（一）建设项目概况；（二）建设项目的用水水源、用水工艺、用水设施（器具）、用水情况等；（三）建设项目节水方案的经济技术论证；（四）建设项目的经济、环境、社会效益分析。
清单义务适用
-/
def check_28f13bc2917b_12 : Rule := ⟨.duty, "评估报告应当包括以下内容：", ["建设项目概况", "建设项目的用水水源、用水工艺、用水设施（器具）、用水情况等", "建设项目节水方案的经济技术论证", "建设项目的经济、环境、社会效益分析"]⟩
theorem rule_28f13bc2917b_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_28f13bc2917b_12.items[k]? = some s) (a : eligible e s) :
    review check_28f13bc2917b_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_28f13bc2917b_12 e k s h a
example : tests check_28f13bc2917b_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
