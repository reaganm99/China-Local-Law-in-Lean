import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十五条（节选）　符合条件的老年人可以享受下列基本养老服务：（一）六十周岁以上老年人可以免费参观政府投资主办或者控股的博物馆、文化馆、美术馆、图书馆等，免费乘坐城市公共交通工具，免费获取政府购买的意外伤害综合保险；（二）六十五周岁以上老年人可以免费参观依托公共资源建设、实施政府定价或者政府指导价管理的旅游景区和景点，免费享受国家基本公共卫生服务项目内的健康体检；（三）八十周岁以上老年人可以领取政府高龄津贴；（四）国家、省和本市规定的其他基本养老服务。
清单许可适用
-/
def check_84d14424f208_15 : Rule := ⟨.option, "符合条件的老年人可以享受下列基本养老服务：", ["六十周岁以上老年人可以免费参观政府投资主办或者控股的博物馆、文化馆、美术馆、图书馆等，免费乘坐城市公共交通工具，免费获取政府购买的意外伤害综合保险", "六十五周岁以上老年人可以免费参观依托公共资源建设、实施政府定价或者政府指导价管理的旅游景区和景点，免费享受国家基本公共卫生服务项目内的健康体检", "八十周岁以上老年人可以领取政府高龄津贴", "国家、省和本市规定的其他基本养老服务"]⟩
theorem rule_84d14424f208_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_84d14424f208_15.items[k]? = some s) (a : eligible e s) :
    review check_84d14424f208_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_84d14424f208_15 e k s h a
example : tests check_84d14424f208_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第十三条（节选）　市区山体保护规划应当明确以下内容：（一）山体保护名录；（二）保护范围及界线；（三）保护图则；（四）分类保护措施；（五）可建设的项目类型。
清单义务适用
-/
def check_9579775e6cac_13 : Rule := ⟨.duty, "市区山体保护规划应当明确以下内容：", ["山体保护名录", "保护范围及界线", "保护图则", "分类保护措施", "可建设的项目类型"]⟩
theorem rule_9579775e6cac_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_9579775e6cac_13.items[k]? = some s) (a : eligible e s) :
    review check_9579775e6cac_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9579775e6cac_13 e k s h a
example : tests check_9579775e6cac_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十一条（节选）　户外广告设施设置专项规划应当明确以下内容：（一）户外广告设施的数量、形式、具体位置、规划点位编号；（二）户外公益广告设施比例、具体位置；（三）设施辨别标识印刻的位置；（四）户外广告设施的规格、材质等；（五）户外广告设施设置的道路交通安全、消防安全以及环境保护等要求。
清单义务适用
-/
def check_4b2525276af1_11 : Rule := ⟨.duty, "户外广告设施设置专项规划应当明确以下内容：", ["户外广告设施的数量、形式、具体位置、规划点位编号", "户外公益广告设施比例、具体位置", "设施辨别标识印刻的位置", "户外广告设施的规格、材质等", "户外广告设施设置的道路交通安全、消防安全以及环境保护等要求"]⟩
theorem rule_4b2525276af1_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b2525276af1_11.items[k]? = some s) (a : eligible e s) :
    review check_4b2525276af1_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b2525276af1_11 e k s h a
example : tests check_4b2525276af1_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十三条（节选）　以光电等形式设置的户外广告设施，还应当符合下列规定：（一）不得在交通信号灯、交通标志周围十米以内设置闪烁方式以及与交通信号灯颜色、切换频率相同的户外电子显示装置；（二）商业区夜间亮度值不得超过一千坎德拉/平方米，其他地区夜间亮度值不得超过四百坎德拉/平方米；（三）开启时间不得早于上午七时三十分，关闭时间不得超过晚上十时。
清单义务适用
-/
def check_4b2525276af1_13 : Rule := ⟨.duty, "以光电等形式设置的户外广告设施，还应当符合下列规定：", ["不得在交通信号灯、交通标志周围十米以内设置闪烁方式以及与交通信号灯颜色、切换频率相同的户外电子显示装置", "商业区夜间亮度值不得超过一千坎德拉/平方米，其他地区夜间亮度值不得超过四百坎德拉/平方米", "开启时间不得早于上午七时三十分，关闭时间不得超过晚上十时"]⟩
theorem rule_4b2525276af1_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b2525276af1_13.items[k]? = some s) (a : eligible e s) :
    review check_4b2525276af1_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b2525276af1_13 e k s h a
example : tests check_4b2525276af1_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第十五条（节选）　申请设置大型户外广告设施，应当提交以下材料：（一）申请设置表；（二）营业执照或者其他证明申请人主体资格的有效文件；（三）设施设置场地等载体使用权的证明文件；（四）设施位置四置图、设施设置依托的建筑物原貌图和设施设置电脑合成彩色效果图（日间及夜间）；（五）法律、法规规定的其他材料。
清单义务适用
-/
def check_4b2525276af1_15 : Rule := ⟨.duty, "申请设置大型户外广告设施，应当提交以下材料：", ["申请设置表", "营业执照或者其他证明申请人主体资格的有效文件", "设施设置场地等载体使用权的证明文件", "设施位置四置图、设施设置依托的建筑物原貌图和设施设置电脑合成彩色效果图（日间及夜间）", "法律、法规规定的其他材料"]⟩
theorem rule_4b2525276af1_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b2525276af1_15.items[k]? = some s) (a : eligible e s) :
    review check_4b2525276af1_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b2525276af1_15 e k s h a
example : tests check_4b2525276af1_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第三十四条（节选）　市、县（市、区）人民政府根据气象灾害应急处置的需要，可以依法采取下列一项或者多项应急处置措施：（一）决定停课、停工、停产、停运、停业；（二）组织具有特定专长的人员参加应急救援和处置工作；（三）临时征用房屋、运输工具、救援工具、通信设备和场地等；（四）将可能造成人员伤亡或者重大财产损失的区域临时确定为气象灾害危险区，组织设置警示标志，采取管控措施，并向社会公布；（五）组织可能因气象灾害影响人身安全的人员进行转移、疏散；（六）法律法规规定的其他应急处置措施。
清单许可适用
-/
def check_253c90111840_34 : Rule := ⟨.option, "市、县（市、区）人民政府根据气象灾害应急处置的需要，可以依法采取下列一项或者多项应急处置措施：", ["决定停课、停工、停产、停运、停业", "组织具有特定专长的人员参加应急救援和处置工作", "临时征用房屋、运输工具、救援工具、通信设备和场地等", "将可能造成人员伤亡或者重大财产损失的区域临时确定为气象灾害危险区，组织设置警示标志，采取管控措施，并向社会公布", "组织可能因气象灾害影响人身安全的人员进行转移、疏散", "法律法规规定的其他应急处置措施"]⟩
theorem rule_253c90111840_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_253c90111840_34.items[k]? = some s) (a : eligible e s) :
    review check_253c90111840_34 e (k+1) = resolve .option (e.acted s) :=
  applicable check_253c90111840_34 e k s h a
example : tests check_253c90111840_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
